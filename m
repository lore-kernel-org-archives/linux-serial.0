Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435863;
	b=CA9vkM84zLJpQtFt6bGDHVjg41QB7vVTPmSmdreKxuSnfNYyl3Lq6dNpNCtkUppwtlRb
	 CbZwCql5nFSmHMW0pTv8GwdMg2Ha1EJtBLAY5LXYXztzJ7Iv7gekosiZWuD5BxwA/tv+j
	 P4uDP//nv8QpSZLTYWyc9tZVlzMWmsJNZmlcj42QcJYYEC41UuC2PL3PrPRgq4H71sQfA
	 ShWEL8C0RBpd423lNW4S+WVYpTki0vVP8Xs7KZ11y64ng5opO2+EwIwiEOrlBHCp699b3
	 E9XF5K4FqCS0mpxZ4UaMWbRqoZHwf/76ovsdAq4ITT8cDJ7qBUAAZ4VK0lLG6Wv2v4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435863;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mMK3TAjUSpvxWh40Y1mFdtRjeC4cUs+VhrdXH6OzysM=;
	b=z8uM9l1w5Oaczf/U3s+RhELyvXaWXnTNVftbblk5pSyohqwnlQKrRtL0ycwh/aG8w88i
	 bZxiTuHJ67iDJpC3TL/Be/TdMj/gqtkpsmLt6e0+vzA8F3Cp7SnFujsy1rcDWvlV5MyrE
	 ZfTbZx0r/fXJvA1DgRJy+TES6d64vWo5/P+ycvW9jR7LRoocmrhln5eK5eQyElO78dw6p
	 Xqz8qLIZ0A6esAdVGIGk8y91dgiMGMRa0A9nblKO/yiEGiqp1p1jpCrbuKXaKCJiLdXxc
	 RBQubMc9V5hpJu6ZnlLHsjbt/ZB/yagT9yMuFctBGfkN6rCArQiv96d/xDzVJLQyFcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="iUdRh/Dh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBADB606A32C;
	Sat,  5 Dec 2026 01:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iUdRh/Dh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59EB41F0092B;
	Sat,  5 Dec 2026 01:57:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796435863;
	bh=mMK3TAjUSpvxWh40Y1mFdtRjeC4cUs+VhrdXH6OzysM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iUdRh/DhRerWdvBEBEad7+imPJrJsjFg7eEbBx+bc6tRnS21P9FGBG4/WpfinlMlt
	 XxbzLBmJckk5BwKCJHl5x5ZaUMiImTChWxiSWQAJPGV+lD0AZeLRB5wOY0+WGSQetM
	 S/NqEJC7CJ44jKSd3KvcALql74/GNaK16i+D5K48=
Date: Sat, 5 Dec 2026 10:56:28 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Austin Schlegel <schlegelas@outlook.com>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-serial@vger.kernel.org, linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] serial: tegra: fix DMA descriptor use-after-free
 and stale completions
Message-ID: <2026120517-crepe-shorten-f520@gregkh>
References: <20261022-serial-tegra-dma-uaf-v3-0-129f6d67f673@outlook.com>
 <SA1PR20MB994539C2F59F5AA2DD008F3F89D14B2@SA1PR20MB994539.namprd20.prod.outlook.com>
 <2026120532-configure-bulginess-8202@gregkh>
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
In-Reply-To: <2026120532-configure-bulginess-8202@gregkh>

On Sat, Dec 05, 2026 at 10:55:55AM +0900, Greg Kroah-Hartman wrote:
> On Thu, Dec 03, 2026 at 04:33:50PM -0500, Austin Schlegel wrote:
> > Gentle ping on this series.
> 
> what series?  There is no context here.
> 
> What email client are you using that sent out a context-less message?

Ah, a bot drove this?

{sigh}
