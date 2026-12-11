Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986123;
	b=b6wY92jTB61hcWn5NVTiJwqSIL7wkZOBQpqhrucfXhQiFF0as55wWvKPlp4zoghvb3Ko
	 G/RxA1DsiReGWjk9ImUbuS4Viric/IMlHy3degswZFViAEyGbKZXxeYsVNGGmOddq2sDy
	 41zMYD2NX4Oy8EoSHSALA/uT3UFpuYVFBM9MQcvl2w4E30xofD93nd9QlT+81ckhUi56v
	 ga8Yp66jBwYzMXkPypS2JQ0ZUmllSCqhKBGdvkmGVeX/G/bOzY+VoeVkwIXxVy68MmGMZ
	 IixgnyH5V2yrI7mKyQzEbj0goxdEAV0Y1psyYjCITz2Y07gP0zy9BtQ4yKAbu3tg9Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986123;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2/N1DkhUII1fL7hiAtxOJAwP15IYMlYh4VsfWbRTklY=;
	b=Fx8kihlJNxcZq4aJqXX34ecUSnDPaWc+wP8W0GSxw4bHTXOwkwDNywNz8UFePV4UvVha
	 zIouIcHJEemXk3Wpcntp0d0e0kvUg14B6TsUZ6DorRRXY6nOkoSto2BRAGpf+QojJ8NBP
	 nkf2kCQi2CIQIwY+BUs0ixW0vGQrRlYSk8Blh7kFlCEhmHcdTl2mF1UhsxI6vtVrqkhma
	 yjP9NLGetzE74xMAzEnaRLV+0dcZNL3cxlj6ZGfOO5TmigNKcAidosIPksg89RZK9n+z1
	 EoUEcvJt76w7FpI9M6tGBq7MfPjH7y6n3u4HqYnfcPZvkMPyDYA17rD84l4MSFZsRvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rmnG3hbn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6818E606A32F
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 10:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rmnG3hbn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7422D1F0092B;
	Fri, 11 Dec 2026 10:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796986123;
	bh=2/N1DkhUII1fL7hiAtxOJAwP15IYMlYh4VsfWbRTklY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=rmnG3hbnqFMRkcN/TcktCR3VJp842JpQ158L6z0CGYxvVtIJtWgNk+0eZ4iPY2+6p
	 pH3xT1KErWivxcQqPJVGtlCrgX4jq3Q35mRFiRXjXRwCeUXBh1JGRiIHZI6DRu2/2G
	 eVNMXQrdUmJmf141tkrj/XYnIC7K0ZHfh5L3w3go=
Date: Fri, 11 Dec 2026 11:48:40 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, Chris Brannon <chris@the-brannons.com>,
	Kirk Reiser <kirk@reisers.ca>,
	Markus Probst <markus.probst@posteo.de>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	speakup@linux-speakup.org, William Hubbs <w.d.hubbs@gmail.com>
Subject: Re: [PATCH v3 00/11] tty: make tty_lock() reference-less and private
 to the tty core
Message-ID: <2026121102-unstamped-zoology-650f@gregkh>
References: <cover.1796975541.git.jirislaby@kernel.org>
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
In-Reply-To: <cover.1796975541.git.jirislaby@kernel.org>

On Fri, Dec 11, 2026 at 10:03:20AM +0100, Jiri Slaby (SUSE) wrote:
> tty_lock() has always done two things: it took tty::legacy_mutex and a
> reference to the tty (tty_kref_get()). tty_unlock() dropped both. Most
> of the users do not need the reference at all -- they operate on an
> open file, already hold a reference, or run in a context that is
> guaranteed to finish before the tty is freed. Taking and dropping the
> reference is a pointless atomic operation for them, and it hides the
> few places that really need it.
> 
> This series:
> * removes the remaining driver users of tty_lock(): amiserial switches
>   to tty_port::mutex, and the kernel users of ttys (speakup, serdev) now
>   use two new helpers, tty_kopen_finish() and tty_close(), instead of
>   open-coding ->open()/->close() under the tty lock,
> * renames the reference-taking variants to tty_lock_ref() &
>   co. and introduces tty_lock(), tty_lock_interruptible() and
>   tty_unlock() without the reference, plus a tty_lock guard,
> * converts all users that do not need the reference. The open paths,
>   tty_release() (incl. tty_lock_slave()) and __tty_hangup() keep the
>   reference. The commit messages explain why,
> * unexports the _ref variants and moves all the tty lock helpers into
>   the private drivers/tty/tty.h. Nothing tty-lock related remains in
>   include/linux/tty.h.

First 6 patches applied, but patch 7 had massive conflicts with the
serdev changes in my tty-next tree.  Can you rebase on tty-testing and
resend patches 7-11 so I can apply them?

thanks,

greg k-h
