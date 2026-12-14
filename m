Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266163;
	b=aQFMU1ebYN8CiGYp3IGJEkz2VrIrZLDKZOo6AIu/1VayvDdIeQSwE8HGwMxycbX7KvT1
	 LXEVlL7ArnvRJJs3xCPz9rOUTWX9U7xvtLfes9YjiMfWcFWhA1WZeT1QiJJBS4EM2CMlZ
	 zVydzTJXWZltDx3JRlHNm2hvN9G3A94gj9swPRWmCyekUSWuniKE3l9mf0yEOC0XHJW1z
	 vZWooPjL+X9Dv3Es6cN/UgVjjVMAkiuS8anLk2APnGb6//Al+zHlpvzDI2c5IvAlUT953
	 HcOJdQHqERCHpiFOY4yWBuukgDeVkl38GUmyaje0/b1QIJU+PFYmKFNbp0StBO1ANCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266163;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=heU4TkNjZg+kKgtXD5R13OfaZi5pNEZpFivqooIcr9s=;
	b=x8G6/JTI3uRK5UoWdU19BH4Gf4iPJK7fyfqv+yHik6QJZ6IzLV7jixlN9Jka9Wd5ep0H
	 t1gr4JOv+SCtW3lYVrtDJTM60sVyoGY7Ywe4G24i8AFS0JeON9YpCBFtsxupxkPUawDOV
	 K+O2eBoFN/eIvf1stCWQseGeCxcdX1sPJuPJUmLjdY4aEHc72Vlx6fxFZMVzJD6kDSvcg
	 NHmV/rHG/RSo5U89c5RmgwO24OV9OmV5xkqROrjN42D/0wXVyY5Xv0oPRpiQbWDeOFgsp
	 1v7B2M6iFhr95WN1DbNpsmpnZx88qtFwiyajVJuwp+r8yUa2Sl4tA3z2OUuzS2E2X2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dk+mGLsK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805D7606A334;
	Mon, 14 Dec 2026 16:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dk+mGLsK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F00471F0156A;
	Mon, 14 Dec 2026 16:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797266163;
	bh=heU4TkNjZg+kKgtXD5R13OfaZi5pNEZpFivqooIcr9s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dk+mGLsK6ZsKl6qGX76bPDsWaUQKw70kApC2N22BtWTbYgn6g3Iwb9j8ig/1Y7MOW
	 8Y9CyrP/VxJBA9KkujLUrcH3dvk/L8vp9bfEblLUFbmRCME2q3HpRO+WRlc0cTwYnD
	 so+qMHPw39kqDBStj4h8YENKe7MlaQI6kk5NarnY=
Date: Mon, 14 Dec 2026 17:31:22 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Tapio Reijonen <tapio.reijonen@vaisala.com>
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, Hugo Villeneuve <hugo@hugovil.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/4] serial: max310x: transmit path fixes
Message-ID: <2026121408-reggae-cruelty-7b91@gregkh>
References: <20261117-max310x-tx-fixes-v2-0-b395126fd23d@vaisala.com>
 <1b948244-06be-43a9-af5a-aa53ec0f5c71@vaisala.com>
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
In-Reply-To: <1b948244-06be-43a9-af5a-aa53ec0f5c71@vaisala.com>

On Mon, Dec 14, 2026 at 08:34:17AM +0200, Tapio Reijonen wrote:
> Hi Greg, Jiri,
> 
> A gentle ping on this series of four max310x transmit path fixes:
> 
>   1/4 stops the transmit work from advancing the TX fifo past a
>       flush, after which tcdrain() never returns. Cc stable.
>   2/4 to 4/4 fix 33632215e1bb ("serial: max310x: drive RTS in
>       software when hardware delays are too short"), which is new
>       in v7.4: data could leave after RTS was released or before
>       it was asserted, and a flush could leave RTS asserted.
> 
> There has been no review since v2 was posted on 2026-11-17.
> 
> The series still applies to tty-next as of today (9fad79584d4d). It
> and the max310x teardown fixes v2 of 2026-12-12 touch the same file
> and apply in either order.
> 
> Is anything else needed from my side?

Yes, handle all of the issues that sashiko found with this series.
