Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243079;
	b=QUNCGZ5ODn8UYVHlkfPj5ZzvFowld32hhm5mNnbOG+VBbRX8jIZWnvCcU5gxq09zVrpo
	 lTifMITQz6mU1snqMi8DjTLZpt8rMEiyo7m1k+cVz67fGYGmn67uaMsOQ6F+3IaFMP0eE
	 1y80/5wJ5TXv+cVPL0g5hf8pKOxuQafdbL8NpgtNo7cDPN88t/Y22NwIBGjE+Q9VdhILQ
	 ubS6dW0DlWlJ0MCwYgxmRA1P0dM7Yn+2q4kD9ZodQvROtFFt2U8Y/FURv06HauHthHloJ
	 GnN8tz8pj8OLvpnksCIu7Yja5NatSs3IV6q5svX2Qh/R+VFK1p80StV856efxBO0iHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kj5MZlWxmOUNtpkI0J6Ek7oVoOYnDJHgbdlTKjIhK/g=;
	b=LmbmL6T6/3agTS4uj3PfU68CrfZin2dO95MLPD1lD1VrnkX1GoSdMp7MvEIAg1a4MIvI
	 hOFfrGikfMin0HPgasD77n8M8bhDdRd5x3qE3fYK44Ngs7cIO3YiZjrTn3+ghdCTdf59N
	 RJI8u6slg5WToaZFWvu8X4Q3qm4tjwLoM33ATlqfDFUEXljSRhz1JhwKBx2S82JXtDVtB
	 zrJYVZg7/nsgm/Cxz2Qa2OwZPk4+JsZwNEQNfZU7U1eT4hQiOleDp/L4d5mKQ5vD8I/Tt
	 fsYtLNlafV+sl3K3oLuz5tNkdkJLdV+zDuOGU+NWuqFn+OeeculT0XTHELr9iXZ4YRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSQxbPHA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF34606A327
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 10:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSQxbPHA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36D2F1F01565;
	Mon, 14 Dec 2026 10:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243079;
	bh=Kj5MZlWxmOUNtpkI0J6Ek7oVoOYnDJHgbdlTKjIhK/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WSQxbPHAkWpwuprnzhg/yCG6HrKcLGZ9EtL+p0/yMkddcnbI7Fl2yLg1atINKKAzH
	 oK2OzOSgwRpHucZDorImdSX5npDEfzKVRdJLCi3cDNtwe4pGeyikfbS8kfyn+5oeSu
	 4C6Iv3RQU4pabeAboeBTkLuvSS5pazyVe/LfS6cJRA6AoO+B5kvseD3RjFbuHNcWtB
	 PgYhM1wp4KQoEhFyo7LFnQ7n27lmTuLTw59eycE4ypodEhIiMwdB8zZzjNTMK7xKZI
	 ex1ysBVTnNXfBJ9EZJWH7H82m4GUaz4nU5+45jzVA5x3A/zYboTROS1eKYkKBde9Dy
	 yE+/ZoMKyqnxQ==
Message-ID: <sashiko-outbox-268271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] serial: 8250: enable auto flow control for XScale
 UARTs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SW1yZSBWw6FyYWRp?= <varadi@v-m.hu>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261214095959.40902-1-varadi@v-m.hu>
References: <20261214095959.40902-1-varadi@v-m.hu>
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
Date: Mon, 14 Dec 2026 10:11:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: 8250: autoconfig_16550a() omits UART_CAP_AFE for
  PORT_XSCALE
--

commit 0568f546a6cadd77d9523cfcddd4ae29d7d8ca5c
Author: Imre V=C3=A1radi <varadi@v-m.hu>

serial: 8250: enable auto flow control for XScale UARTs

This commit adds UART_CAP_AFE to uart_config[PORT_XSCALE].flags so that
XScale-type UARTs enable hardware RTS/CTS auto flow control when CRTSCTS
is requested.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 36b2b0a2c05cd..5fbaa5dd93977 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c
> @@ -149,7 +149,8 @@ static const struct serial8250_config uart_config[] =
=3D {
>  		.fifo_size	=3D 32,
>  		.tx_loadsz	=3D 32,
>  		.fcr		=3D UART_FCR_ENABLE_FIFO | UART_FCR_R_TRIG_10,
> -		.flags		=3D UART_CAP_FIFO | UART_CAP_UUE | UART_CAP_RTOIE,
> +		.flags		=3D UART_CAP_FIFO | UART_CAP_UUE | UART_CAP_RTOIE |
> +				  UART_CAP_AFE,

[Severity: Low]
Should autoconfig_16550a() also add UART_CAP_AFE to up->capabilities when
detecting PORT_XSCALE?

Right now autoconfig_16550a() only sets UART_CAP_UUE | UART_CAP_RTOIE for
PORT_XSCALE, unlike the PORT_16750 and PORT_U6_16550A branches.  When
autoconfig() runs on an XScale UART (for example via TIOCSERCONFIG), it
logs a spurious "detected caps 00003100 should be 00003900" warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214095959.4090=
2-1-varadi@v-m.hu?part=3D1
