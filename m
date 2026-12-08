Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717448;
	b=oH8wevwldzwiEo0zcXhEM8yIoyidfMHYH4vdgQ623yAI66nK/e+UQFmfJynRaWwDitfV
	 FgZT3QFzeQLkmQbGgHngAo+Unwvf6vKOcP8FmK6cn1V4BLzjjPXEzsXbB5e8SFKUDrDoX
	 pqGnDEOepW8BkeJjSuKtdjd+ZIn/UZvE/g7TViNYJ/oHzj3nsj4up3LI648NezGopESYx
	 6ZIi8AixiolTMXrN6nUkvXMa0czQPxSuJLiEEllLTydR2FTAPJBb4REm7P+PzWHOZ80Xs
	 XHO1llR2/9Eb4pfJC8RoDeIiayNHjtSdV9r0dqIPLsun5dfC1kGzGN6BWXCBf1wuCCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717448;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UYE/rw/1gREM+sdstqfnGkF0HjyllsxUxbu2WT3LCPQ=;
	b=bWaohy3dAXGNYp8kRChhHAcnPMUIeMYGwaTgNOh0z/3oCKKvkZrNmgYnJkbAs5gUjzHq
	 oBgkDriOnF5hfCw4jXQP5GE3NQMFTXhWTOT1cVCzNLYmVepYsz1DxF5rKilE5lHBjx2kD
	 gn67i6edLp/3xtaVjHORB9yahVE6jT61njSfY4k4y5yBdef1Oi+XhxsZJTU0ZXPOTdcMZ
	 TT0oG0fjiobiBkmMFuYa9ACGoJsgSqGnfllEvgLtjTCWaZnlez04eg81HRYnyAwJrnAp/
	 OCgbU87eHA8l+USR6QIln/ZfxPs+jIA8eu+f8D73388Oj1FVlN8ypEzodx80KvdPQWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DQE5WSVX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A89F606A31D;
	Tue,  8 Dec 2026 08:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DQE5WSVX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6D9A1F0092B;
	Tue,  8 Dec 2026 08:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796717448;
	bh=UYE/rw/1gREM+sdstqfnGkF0HjyllsxUxbu2WT3LCPQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DQE5WSVXkm5zaSOTqRwN5OtIsm32BOqNZgv+kTsVwmvPoiQ9/V0nQKMY+dzHJFtKc
	 mo3G73cfJx7ce0M9jknaAAFLDxMQEfhYmnyAYH7yag2e+g16Z1s3sv2OyhJbIDq1ZM
	 Dfc2WJRyXGuiof40J02ML/nBUWqDdg3O8m99ULTc=
Date: Tue, 8 Dec 2026 17:10:46 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, Zijie Zhao <zijie4@illinois.edu>
Subject: Re: [PATCH RESEND] serial: 8250_pci: don't re-enable an enabled
 device on resume
Message-ID: <2026120825-revival-yelp-4de0@gregkh>
References: <20261208-c3-n108-v1-1-a3f3a7d95f5d@illinois.edu>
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
In-Reply-To: <20261208-c3-n108-v1-1-a3f3a7d95f5d@illinois.edu>

On Tue, Dec 08, 2026 at 12:44:39AM -0600, Weidong Wang wrote:
> pciserial_resume_one() calls pci_enable_device() on every resume. Probe
> already enabled the device with pcim_enable_device() and suspend does
> not disable it, so each suspend/resume cycle adds one to enable_cnt
> that nothing drops. After N cycles, unbinding the driver leaves
> enable_cnt at N and the device enabled.
> 
> Only re-enable the device when it is actually disabled.
> 
> Found by an AI code review agent (an LLM-based bug-finding tool
> developed by Zijie Zhao and the submitter) and confirmed on an
> unmodified kernel, without error injection, on x86_64 under QEMU with
> the "pci-serial" device (1b36:0002), which 8250_pci drives: after five
> s2idle cycles with pm_test=devices, /sys/bus/pci/devices/.../enable
> read 6, and 5 after unbinding the driver; without the suspend
> cycles it read 1, and 0 after unbinding.
> 
> With this patch it stays at 1 across the cycles and drops to 0 on
> unbind.
> 
> The reproducer, fix and changelog were drafted with AI assistance
> (Claude), then reviewed and tested by the submitter.
> 
> Cc: Zijie Zhao <zijie4@illinois.edu>
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> Tested on v7.4-rc1 (05441d697f7f), x86_64, QEMU/KVM with -device
> pci-serial (1b36:0002), pm_test=devices, five suspend-to-idle cycles
> and then an unbind of the serial driver:

For stuff like this, you HAVE to test with real hardware, not fake/qemu
stuff.  Please do so.

Also "unbind" is a root only thing, not anything that normally ever
happens in the real world.  in fact your tool shouldn't really test it
as it is known to not be something to rely on, but rather only a
developer option.

thanks,

greg k-h
