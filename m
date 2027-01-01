Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786597;
	b=YSPiHJBXNUbFF5p72u8BLRUmXGMR0aWpGfCiq0eJ/z/VMbYNcs0p374U3YuZL7XQabMJ
	 dZE7Mdp9UTTJVS35XCgxGrKziFqZDHptOBRRw2lI4enuFGDTPsylsr9FL3u9RnzO7/2Nh
	 ausMa/Xxy7lbY5C1sS9Pvdb5E72VQhWCDy9iG4KTiVyyvs64TMginOavsKwXNxEp8jT7g
	 BXWbCE651Dy/wje4kAyK6sHuFkhspnfvO8QtSMY7nB4gHC8oN7omruYSkf7OciFiqIp9y
	 xxzueSHNaiOxf93MSjuXqaSQPXW3Ws90Zl20zdPbJ8FyL3JNqaBGoN0VTSkCA3KEPTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786597;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1yQwNpCBd7PXrjK29Bx47srgl+JbdyPQ5yvDOoWjlxk=;
	b=nFhEssVkMkQA16WDUvSsaob7r7lOMFEGHjUJb9Gz9nTTeyvdlMEodaPpM7V1Oe87XxUj
	 71YoCCBu+mApU1RIEzgVMDWGT4o+fF+bFGiiqyYb6v9UJs930NJY6O+H26Ts5/3kq9ylw
	 mcakPxyqpGThfJJIYlIjF5FGMk1QxdNnrjWFltj8jSrm6TLI0s11loLapKR4HTLN45Izn
	 Vb0Z1N0EIufdCBDkywtR7yJxeEomxzr6nAbuOXbwkdCb9gBgLtD2UwcRCWqomFAzYRt32
	 DByxZHk/0dWoeTerI6NY5zBh/QyqGkq1TTjJhgI/LY6mmeQ1P4VD/4PVP8nbo5oIZQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L0E2JsPO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7E9606A31F;
	Fri,  1 Jan 2027 06:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L0E2JsPO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5E021F000C4;
	Fri,  1 Jan 2027 06:56:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798786597;
	bh=1yQwNpCBd7PXrjK29Bx47srgl+JbdyPQ5yvDOoWjlxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L0E2JsPOVhaJUz82lx/yG4dksY1sw7uPeXyuYylnEXKNbnvXA3wR3DwaWMYc0GrUD
	 CEYdMGqM7CtmWDu/YM75O3km9vl5W19p2HtjFRvGMOpeg3FiD6zI57wuOjBR8MMKZt
	 KH90K9mae94WCsLtsWcfVTo6VynaoYYPaaxEGRYw=
Date: Fri, 1 Jan 2027 07:51:38 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] tty: n_gsm: shut down timers before releasing DLCIs
Message-ID: <2027010101-defrost-uncle-6972@gregkh>
References: <20261231202956.3226757-1-0xbeac@gmail.com>
 <20261231214632.3341743-1-0xbeac@gmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231214632.3341743-1-0xbeac@gmail.com>

On Fri, Jan 01, 2027 at 05:46:32AM +0800, Yuansheng Yang wrote:
> Hi,
> 
> Please drop this patch. As pointed out in review, shutting down t2_timer
> early and reordering timer_setup()/tx_work cleanup introduces locking
> and UAF regressions and requires a broader rework.

Please don't use a LLM to send emails like this, there is no context at
all.

Also please point your "tool" at the mailing list archives for why you
should not even be looking at this file :)

thanks,

greg k-h
