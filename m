Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256025;
	b=kmgI7/q1Dsslpu5nai4qsiqtl6EzuzAH5NvaVowFd7ztCtEWoYw/gIuLLMNfIjLGsPn4
	 HK8KhWe1a6ADOjQwh/qU3HH1ywDqxlP58lFON+ZIBDI5z6QqddZv+GEayD4OYHwHLcMIV
	 3bHwDC9xozWXSAx20lMKoOj81+ODw0BYePkQcxRFBtcYg4s3kXNKqM0JpUEkyXWljijQF
	 7CrVhDOuTgvq3LWmEO31YV78pjpaROxvPQ8hvfb5oAckugxZ04KmPj3tMZT6D/X1tc0yX
	 iIN9qt8vlixISSDP2uAiXfeuWdWGjsS1c561w5Abfqm1uGXXIFmP/gW8GqIoT2RCW4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256025;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v7Nh3ceLVIeWvb74qUm/oo8ojhqatDole1JhRyVqbio=;
	b=teQmBSs/PDRXQL1J0f965nUDQdCIffhpJ3kj2s17PnsXvBeQYacKXVCAhlopFig2hlUr
	 3nnJlw6/nEDb+2hVdPGn/MDZAjcty9My3PYPc0MOFmiogM5xkK2TrTsIzZLo6J1Z1SsQb
	 2GoHaaG/xY9hKMksfeIc4ErqCjmBa27qwplcaGwOE0vRQd9GwCRk7aJiXIY5X1azIaWyt
	 U7YajlJQ9G5t0LHA3W8yH8mdebz2OgoErLe5ZYWKPdoQ46WizvnB2bRSrydj6PZezWtPp
	 M+9u1qfNeqoqlKYQas7fWVOk0LPA48knij5R79ebuJHii5V3SLeDERepCCUsjN55iiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ze5lOBMp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5F5606A31D
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 13:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ze5lOBMp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779D01F00936;
	Mon, 14 Dec 2026 13:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797256025;
	bh=v7Nh3ceLVIeWvb74qUm/oo8ojhqatDole1JhRyVqbio=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ze5lOBMp45MVorcEy0x0eQsYt6KYJu+SiBhgewskyzaeCdXDc5+h42Sx71nMV0xFi
	 37AHqrZUKL5ee2tvS8cf+busEsf24dppBUQcsTotvHjd0HgnVVL+5CV+P+LO+XfkTH
	 169Cj2o8sMGGZswFEPU69eHYdR/UZ8/QVYl4tDVBeJPydnoP09QlgZSxPy+Loz7+UI
	 iWRBN3bhONAcRKe9pEWLhe4jOYoNXUckNv9/CInAHfk2AcKVLVVfpGDhIL+02VC0oR
	 QUeRSrrQ/dunWrRIAa/4vgGaLdDtc3b+XWoDraHgQwgc65m6n/RXLU3NAp1I55HHV8
	 R3wq3XHv7o5UA==
Message-ID: <sashiko-outbox-268640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2] serial: 8250: enable auto flow control for
 XScale UARTs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SW1yZSBWw6FyYWRp?= <varadi@v-m.hu>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261214133342.69714-1-varadi@v-m.hu>
References: <20261214133342.69714-1-varadi@v-m.hu>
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
Date: Mon, 14 Dec 2026 13:47:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250: serial8250_set_afe() enables AFE with
  cts-gpios/rts-gpios
--

commit 39dcc52795025d23da065386f8bc0f2042f84c7f
Author: Imre V=C3=A1radi <varadi@v-m.hu>

serial: 8250: enable auto flow control for XScale UARTs

This commit adds UART_CAP_AFE to uart_config[PORT_XSCALE] and to the
PORT_XSCALE branch of autoconfig_16550a() so that XScale UARTs enable
hardware auto flow control when CRTSCTS is requested.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 462441237a90b..d9d843083593f 100644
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
>  	},

[Severity: Medium]
Can this break PORT_XSCALE boards that use cts-gpios or rts-gpios with
CRTSCTS?

__serial8250_register_8250_port() initializes mctrl GPIOs for non-ACPI
8250 ports, but serial8250_set_afe() sets UART_MCR_AFE whenever CRTSCTS
is requested without checking up->gpios.

On a board where the native CTS pin is unused or muxed elsewhere and flow
control uses cts-gpios, enabling UART_MCR_AFE activates hardware auto-CTS
on the native pin and stalls TX if that pin reads inactive.

Should serial8250_set_afe() skip setting UART_MCR_AFE when UART_GPIO_CTS
or UART_GPIO_RTS is configured in up->gpios, as omap_8250_set_termios()
does?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214133342.6971=
4-1-varadi@v-m.hu?part=3D1
