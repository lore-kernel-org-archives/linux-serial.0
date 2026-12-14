Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267597;
	b=Qbct0k1mYyJpqSLpoZqJhr2Zt2ZY/uqfcD4T+I+ujyAvSSljA8CVL06JeLihEuQG1OAq
	 jfnmLYTaE59XCs5nmAV0yC4beU/2uYuAdeazRL+yfdCBvRFzO4ds99s0NB2ZiF8DMMAyW
	 q3YiGzY2PmP601gakI5OWgRF2d2YReMLuWRmQsKdLGk7Yk7fKJJ+N0lVFO5N+OA4xdR5G
	 kpHwDVWmBZuQBwaqCGSBNWSDWFvaVwXT732gWqssvd7i4iD9zR17XtcRU5CuUp5AEC5w7
	 iBdr8P2vR41kYFibRyn9g18S/leDHkF9Ewx+l7z4xgyIpHYyjb+3LRUMlXndbozQAtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267597;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fELJyI3Ov9TizjP0DjdZj8cMrXfTJ2RDz700vZD7kE8=;
	b=BkQyx0bcIKH/ReFIYBRj1xyXbANrWb1T7Dnq4U/Dpc4GBdZc7v4oUJw5l83VmdAQH4Rm
	 6Ibw9WUBN3136FBOCWfkSxV5rcQ6JXIm8DoZTp7U/DEijVLTzj7hTNytzjWoTqlNWC5ZA
	 U0OOE5l739jaakoRSHrSa7xzqmIkD9HoBw/n/VeZlHA/v5MF1mrHQIDFzMujXbJipzUNR
	 c98YdRBdCjiCT0gO/0WNnmZTuWUK/zGdpAkmXVKrDojMY++8k9SKMBcud8iuBWewgpRlB
	 ibi7Qqm7OJreipFJOprpVyE3wT0PY1fske+8A6a1CpQT4RmO/W6jsipUu7g9Qr1ZLfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oU9fwxLi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA28D606A685;
	Mon, 14 Dec 2026 16:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oU9fwxLi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DB7E1F01564;
	Mon, 14 Dec 2026 16:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797267597;
	bh=fELJyI3Ov9TizjP0DjdZj8cMrXfTJ2RDz700vZD7kE8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oU9fwxLixCGxI9UUOuyKyxcmzB+a1+hRNpoJlJ36h7NzrQQxNwF+Ho0y2pdf/JYWm
	 efDYsqsQHF3KRq0cHV+s0/y7khmCz5T3Y0u+eTqzB1NTOqYVw2xp4nqpN1XLYzuUC0
	 dVZzffQzcjUSp5TTxIuX69nATogATaWZnBhpAPC0=
Date: Mon, 14 Dec 2026 17:53:37 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jiri Slaby <jirislaby@kernel.org>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Message-ID: <2026121420-ice-parcel-6020@gregkh>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev>
 <ax0FbCZrYomZaZlt@ashevche-desk.local>
 <20261213212818.21672-1-joseph@telaak.dev>
 <ax-ygBnSd5hm7Uy9@ashevche-desk.local>
 <20261214093152.59086-1-joseph@telaak.dev>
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
In-Reply-To: <20261214093152.59086-1-joseph@telaak.dev>

On Mon, Dec 14, 2026 at 04:31:52AM -0500, Joseph Telaak wrote:
> On Mon, Dec 14, 2026 at 11:10:24AM +0200, Andy Shevchenko wrote:
> > Wait, it has ACPI tables as well as DT? Or I didn't get the last part in the
> > parentheses about ACPI.
> 
> Yes, both. The firmware's DSDT describes the PCI buses but not the
> UARTs, so the UARTs come from DT, where a serdev device sits on one of
> them. Their interrupt is a PCI interrupt routed by the DSDT's _PRT, and
> a DT node can't refer to that, so the ports have no IRQ and are polled.

You can't hang platform devices off of a pci device, sorry.  Please fix
the firmware to be sane.

thanks,

greg k-h
