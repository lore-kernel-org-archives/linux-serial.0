Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817033;
	b=4FlnKzz5RKOyoCyqpwXk5t0eceoZiVwNBXxzuOlgfxhtZsi62lvyMrZDMRu+7hS6bpRm
	 xv4hSQdJOaAH67qh9Lboysbp+SUbrI2HH3YnKUyfup9CJ+Pz1Y4KvlVLLjoZaDzHvpnQx
	 kcQd2OE2W+RD6SVTZlJuumEZtobfnjR47oCqdXTjcAs9+yngKauSd1OSv55lJ70+gL5ze
	 mcLvrpZYNp9TDJWiU7WXLcc0/t3UYQBc8hwStyNtlSp3C09GsjXSOsB4xz/ZbnaIpF2w1
	 hZ/36ypCm4OKVQbTWpzLzkDCdY2yv2Sf1MkyUoC0NGYzUXCPWZ65mpRIH7GjfYNhxeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KsisT4woE8+uIoPwRhqnFUYSddor7+jOoOCujduomNA=;
	b=UTRpxEB1PkmWmQhhgsmJbNjHTIkq62+5cWFaRUatFgIA7QnlgkWBQyg6NgqEA2hU01TY
	 EBmZAXPqXFjGtiLkhqFjG5pGICOvRGiHTWhaTEFHRIOfzekJMy+Z0ZSRHrFKm2P0GSUW8
	 kz9Z9Zky7NVeit1/RQTf5jdznj47joez8K7Ed/lg6fNkVnPmL0ust0FKbf9DYViAD+bLF
	 A68FQ5x+ZK1oDUvs+i+fevpMvxtmDy8MbLr4yWvtEvGrNLLlysxOkHEK35xvIZxGNzydq
	 fZVy5OowcSjQiflF+ihLUT0WRjjE3OAEZHCD4NeZLD1ffig268xTsBlxnyd5FLfw/yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7PHpUGL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08866606A32D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 11:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7PHpUGL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37931F0092B;
	Wed,  9 Dec 2026 11:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817032;
	bh=KsisT4woE8+uIoPwRhqnFUYSddor7+jOoOCujduomNA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I7PHpUGLKWdMa6GTNzvspJmbORAIO4szSOeJ5tTbLyRhhlw9wsPbtYPSfkwxGNQ1m
	 5WrDjEOMIHdMT83DhnxhmVi9QNwc6SlyOYiriivVbNWhUDFfqwNzMqT7ux4vSJH4H3
	 q/lC50f8pq2dZo1/45iBYd9p7d1NuPXWROthH5D5/tPkFtV7NnO4rC4wLu/FZfCPTV
	 pOR3fwhX/h/13p/S01f/xfOKN6u9OUhhskfAibSfvUzX27tlhZrl8CZbnUKuht9U+/
	 ruzRQCFA3tCiigtql036ssyuawzhA8Ab8/WHXxS5rN//sdziojHP9NoF3omfzkOuIK
	 IsikLwNpOoGEg==
Message-ID: <sashiko-outbox-258633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: 8250_dw: Handle fractional divisor rounding
 carry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rui Wang" <wr574332525@163.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261209113600.446-1-wr574332525@163.com>
References: <20261209113600.446-1-wr574332525@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:50:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250_dw: fractional carry overflows 16-bit divisor
  latch to zero
--

commit 0b37604bd79b1eb01cf28137b7945630f02599d0
Author: Rui Wang <wr574332525@163.com>

serial: 8250_dw: Handle fractional divisor rounding carry

This commit carries into the integer divisor and zeroes the fractional
part in dw8250_get_divisor() when the rounded fractional divisor reaches
BIT(d->dlf_size).

> diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/82=
50/8250_dwlib.c
> index 9bb02a4ab11f6..b7defc6d10a71 100644
> --- a/drivers/tty/serial/8250/8250_dwlib.c
> +++ b/drivers/tty/serial/8250/8250_dwlib.c
> @@ -33,6 +33,11 @@ static unsigned int dw8250_get_divisor(struct uart_por=
t *p, unsigned int baud,
>  	rem =3D p->uartclk % base_baud;
>  	*frac =3D DIV_ROUND_CLOSEST(rem << d->dlf_size, base_baud);
> =20
> +	if (*frac =3D=3D BIT(d->dlf_size)) {
> +		*frac =3D 0;
> +		quot++;
> +	}

[Severity: Medium]
Can this carry overflow quot past the 16-bit UART_DIV_MAX (0xffff) limit?

serial8250_get_baud_rate() computes min =3D port->uartclk / 16 / UART_DIV_M=
AX
with truncating division, so a valid minimum baud rate (such as 50 baud with
a 52428795 Hz clock and 6-bit DLF) yields quot =3D=3D 0xffff and a remainde=
r that
rounds *frac up to BIT(d->dlf_size).

Incrementing quot to 0x10000 with *frac =3D 0 causes default_serial_dl_writ=
e()
to truncate the divisor to 0x00 in both UART_DLL and UART_DLM, disabling the
baud generator instead of keeping a working divisor of 0xffff.

Clamping to quot =3D UART_DIV_MAX and *frac =3D BIT(d->dlf_size) - 1 when
quot >=3D UART_DIV_MAX would avoid overflowing the 16-bit divisor latch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209113600.446-=
1-wr574332525@163.com?part=3D1
