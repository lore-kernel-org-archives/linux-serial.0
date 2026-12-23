Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063154;
	b=XtVSEQDu5bOPB3TtAv25wzd+jvQUCwk5TtVTrDXmt56iQNWH96CImS4Uu2Dxp24fRNuL
	 p7haNNxha8zjY2xpfz00UNwtEBpJ1bmvT7zW3rSOb/RyTlaIFzwhhhn6vgAA/yNOjP1e3
	 8g5dvN7qekm8NDDNHdCI5L6aU83Mq0p9vYutcd50jLaXQry2u2lAQ/Yqbl3tpq4G3wCDh
	 2VIu3JDqvXvIpl9F9Yua2ZChzKsHR0wTfyX0o0PweKrIH6zGCjrIJTtSTDg6LtrQhO2Ec
	 m0zT+K9mZk5Yt8m28qD/ym/zeC6oSBed1ILwbxWcSJqfA5vi2A0PkLLfYspqnUvRk/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063154;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=Wb8EgikiEl23984fISFI6Zz3uHjBNtSchwUuh52+K98=;
	b=uxT4G6Ax1/h1YRhsc/H68Yf9x+ua3ICWEYdJaBC5LiJ2oeODh8tO9epiRrkrsZB62lCH
	 API7HHRV5TX5FAYzDsYyCiouhh7Ck+C3mxrlBM7oTUg8LgvKGaIdHDh4xBj5BfOdeLLqj
	 yZlrJPzisrlJkw4ZAHEdvGWzEkT3Pd8H5MS1ZhSPONs91/efPSQf68knQp2gz6Iu7y41I
	 6e7Ava7Q1fDjOon/0SRHSIvrAs/0cwJCqj7oeOz0U04cgiL5ulR4nSIVMzKWFEXwrSRvc
	 scPKMpOUnyHq07Z5TeHJDxt9+cZbg64yy9V+rQJdqW682m/2FACYyKpC348jXjXWOSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=L0mQWI0f;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="/olDz9/N";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDE0606A31A;
	Wed, 23 Dec 2026 21:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=L0mQWI0f;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/olDz9/N
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798063145;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Wb8EgikiEl23984fISFI6Zz3uHjBNtSchwUuh52+K98=;
	b=L0mQWI0fuRQ8I235kXOcWeHBoGRa5q+2s8RXPyk1uucrrQroO4RmJtaTBf0s6aGXRsAWWN
	NSIsG+cgXEGfm7Ph56/C+1SFOwj5sBc7qlppeAWeLM3TY3LKGbWk3liHJtf7AeWFD9W3hE
	hW5MCcATNS0Klx7i2NIOANWmykYaLkcyr6XXZDn6Wy2+hl91EuER9GfR+kaGSlIJWJLNHi
	hgxtTJXHh9jQV5SnH1zzTdiVyjw4LrtFU8tXvVkw15O59d3guMwNmI4ML+s/VMAmeIuCap
	2VM2WdZanM6ExRdGJgZT8a8Zl17sgMRlG938VhiTDhCbcsGoA8pevMm8pLpdDw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798063145;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Wb8EgikiEl23984fISFI6Zz3uHjBNtSchwUuh52+K98=;
	b=/olDz9/Nx+jx75QXem+A0WKtni6PX9j969KcXNzfg54Fs7uakCLdYFyoXIU+UtAA7qbYpF
	nLnwBMaC5otzaiDA==
To: Bramuel Barack <bramwelbarack89@gmail.com>
Cc: Bramuel Barack <bramwelbarack89@gmail.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, Petr
 Mladek <pmladek@suse.com>, linux-serial@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] serial: touch watchdogs in nbcon write_atomic()
In-Reply-To: <20261223182225.13668-1-bramwelbarack89@gmail.com>
References: <20261220182158.29193-1-bramwelbarack89@gmail.com>
 <87zetyzmyx.fsf@jogness.linutronix.de>
 <20261223182225.13668-1-bramwelbarack89@gmail.com>
Date: Wed, 23 Dec 2026 23:05:04 +0106
Message-ID: <87zetvk6af.fsf@jogness.linutronix.de>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 2026-12-23, Bramuel Barack <bramwelbarack89@gmail.com> wrote:
> On Mon, Dec 21, 2026 at 06:12:41PM +0100, John Ogness wrote:
>> If all write_atomic() implementations are going to include
>> touch_nmi_watchdog() at the end, should we perhaps perform this in the
>> generic nbcon code instead?
>
> Yes, putting it once in generic nbcon code is much cleaner and covers
> any future write_atomic() drivers too.
>
> Should touch_nmi_watchdog() run only after checking !wctxt->outbuf (i.e.,
> once we know the record was actually emitted)?

I would put it as in my suggestion... immediately after the
write_atomic() call. It is only needed for the atomic case. It does not
matter if ownership was lost during the write_atomic().

> If you and Petr agree, I will send a v2 doing this in kernel/printk/nbcon.c
> (and removing the now-redundant call from amba-pl011.c).

Thanks, that would be great.

John
