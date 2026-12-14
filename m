Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231234;
	b=GMCcMTCLz5SY+7Gic0TU5w3bIcez8WutTiYaXGelZrlShnwz6An7zkC74YmYTu2HDVpy
	 MCRTMQpzEgDcdtGXUSh1lYpC0JUnFnXFgiVMIydI7Y6WX1HZs2ysa5hZS6hfgPZkrn+Om
	 tNU6FTnofK5Zah6mdukU7H7l+wHuYzvJZbDShiStJkJvXYCZRpFZPEmcJXrA9rkhMKCTE
	 NTNXBY/p1Lor59uYTC2brb1dAleSz56sJtG3XxLBffu7AnM3zM7rYIj0oKD6W0TogQ6G7
	 dvfEpj2WMVM60Or/IY3d2+vi1/Ofjd6jLaf8zJHJxneJRaamg4ZQsDUgb0/O+BDMYzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231234;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pCzQmSRHPZyDDSEDoUl0PnnW5DCYNXG01Yw04gtT+/4=;
	b=lsTtiic4PJ0eH1rO0kVdirm90xESp8vPEVq5vN//gTJWrTEJ87JgapvWf88ZOTqEgFus
	 OYIE9xd4yRKqBuU3GX3wNDsSWTDJeK+ZP3lQhxh8+W0w1C4a9gAY8Y1/lqY4FLYYaA0FY
	 NbHYHceAgjX4CPagWLHSBpEwOs3HbGCYaQr2YLEbGZojMo2smTTtUIUxOJbw8kfrAFycr
	 1bdAxkxlvP/bWhau1TIx/S1wl4j06C+yK7Rcmz6Jg0EqJoDtpgCnLYPQ7KE4IQ+auJ8U6
	 AIuKxpItktuLv1HpLMdrcnm5le/PV0LaocD94AMMbRnQ/cCo9uGrCew+gAxZ6NbndWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2fFWwkUT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA19A606A329;
	Mon, 14 Dec 2026 06:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2fFWwkUT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CECD1F01563;
	Mon, 14 Dec 2026 06:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797231233;
	bh=pCzQmSRHPZyDDSEDoUl0PnnW5DCYNXG01Yw04gtT+/4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=2fFWwkUTXwb8JjwiNOHskX7VQL9/IwyBH+4OthVOnVm1PyPOXgcYNxjp4lJcjqaKH
	 uHPPH+XZrbSChDDvd/A2k6+BA1HLvDkchVNOsLesyGRauGMWer33Vme+z9Fe/fYDBJ
	 bBUvc60s8M+i70fQbCMNQy84PwR1UmEaPXMY7TFs=
Date: Mon, 14 Dec 2026 07:51:33 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Tapio Reijonen <tapio.reijonen@vaisala.com>
Cc: Jiri Slaby <jirislaby@kernel.org>, Alexander Shiyan <shc_work@mail.ru>,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: [PATCH] serial: max310x: look at the port once after enabling
 its interrupts
Message-ID: <2026121445-charger-blinks-1d80@gregkh>
References: <20261120-max310x-startup-irq-status-v1-1-aee4e1416cf6@vaisala.com>
 <b89579ad-93c4-4f32-a4ed-e92d5f7f2924@vaisala.com>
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
In-Reply-To: <b89579ad-93c4-4f32-a4ed-e92d5f7f2924@vaisala.com>

On Mon, Dec 14, 2026 at 08:40:36AM +0200, Tapio Reijonen wrote:
> Hi Greg, Jiri,
> 
> A gentle ping on this patch; there has been no review since it was
> posted on 2026-11-20.

There is no context here.  Remember to always properly quote your
emails, and don't use a LLM to send responses.  Some of us get 2000+
emails a day, and need to be reminded of what is going on...

greg k-h
