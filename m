Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721613;
	b=Bn7tDiQkFXQ20exRNCbmkgCTSUUFrJ9waXxgb4crx3pyB99xhH8yEKhsu0c/+IDX7J0B
	 zD/rKs5lTkAf28lsKJNhCbkdHZOQZX6oA1ZP85O9hv/tqAe5WsBr6GLQTfoMTSx2e95S6
	 wTSt0J1678MXESMDE0QkLqxmLPtGWI4ubg9ZYzl6IMowet57QnvwT9yqAohFPnoQgo48f
	 jRY4TC4RoOmx0LCEG9FoZCycl9IXSQ5JbeB/EE9+oVpiNLWO61VFbSa8QtBs2t4KQ6Zxl
	 vjJXOjicEHCmqTMCU7gtnCz5v4DLi7FYQeM+I+2rxntXgr6COzx4gi+Ii8Gsxd1xu6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=omgrfv6rY3YNx/QQlgwyVF9QJFT6NMdm5jyCzXGiEIE=;
	b=gOezdPLxN+4+DJsxA4Ly8Z8lKgb578YHucglnY9WKGm0BoZmZq45SfhwSWLrozi7TUkg
	 nX8ItUDSGxBU9/em8TYylIP9H7178+oEaZDU4G6a4N1n87z2HvvJrwX3TSnWaQbD/qR1T
	 X6/zJjIiCeZoeoBKkx7HN2yth5Uy5/SWtVncpKgA6KhEDRb6WNui+Uh1wD+0ZSsV6AIoa
	 SWJOaVHI7WpGG9rPh0rljEXOB+JzzoD5gib8vHJrkJe+4LgDoefsDbg71S7TgF1Jk6QEg
	 B0iK4OVu/D/200ZFfwgfjcDy6pRLEqJlczNMc4eeIVoV/9gpuzrkrLCyduckCHLK/nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGBJ+QgR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE98606A32F
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 23:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGBJ+QgR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C8C1F000D9;
	Sat, 19 Dec 2026 23:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721613;
	bh=omgrfv6rY3YNx/QQlgwyVF9QJFT6NMdm5jyCzXGiEIE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KGBJ+QgRwJwyyia52JjCGVUOGNn6o85NQskJ6BTCX7qKW45lC9jGXS7JBNRado3ML
	 ZrL25vWLdc7+/hHHBRRvD77U+NchRsHupDkY8t8G9jc+Y1qHbMpf1HIl8gNOeNp9en
	 wfLNoUxEhY6uxb95I620vITLwAuyGnVj1DRhgU8N0AoxUZnMseRe+cBwMViISt99S+
	 26WbEmssdIE72IT/OpKXFh04l17vLqQTTwsQW70iUYEwSkVQYyYMiD/5RiO1iR/1HJ
	 Wck3ejX7DBwp5BdNw0bEZ4I9dR3/geezuryNPFuq3Lmq5/VFn7cQf2CbjJsoOeTmiC
	 vqqja7XtreGMQ==
Message-ID: <sashiko-outbox-279924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 2/3] serial: 8250: do not enable auto flow
 control when RTS/CTS are GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SW1yZSBWw6FyYWRp?= <varadi@v-m.hu>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261219225522.14866-3-varadi@v-m.hu>
References: <20261219225522.14866-1-varadi@v-m.hu>
 <20261219225522.14866-3-varadi@v-m.hu>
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
Date: Sat, 19 Dec 2026 23:06:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] serial: 8250: serial8250_set_ier() never enables CTS GPIO IRQs
  on CRTSCTS
--

commit 8bbf52f79f0c082b72d30a72488decf6bb173d42
Author: Imre V=C3=A1radi <varadi@v-m.hu>

serial: 8250: do not enable auto flow control when RTS/CTS are GPIOs

This commit leaves UART_MCR_AFE cleared in serial8250_set_afe() when RTS
or CTS is configured as a GPIO, falling back to software flow control in
the serial core.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 5647ea54d5855..b12aac3d1fedb 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c
> @@ -2717,7 +2717,15 @@ static void serial8250_set_afe(struct uart_port *p=
ort, struct ktermios *termios)
>  		return;
> =20
>  	up->mcr &=3D ~UART_MCR_AFE;
> -	if (termios->c_cflag & CRTSCTS)
> +	/*
> +	 * MCR-based auto flow control acts on the native RTS/CTS pins. Leave
> +	 * it off if RTS or CTS is a GPIO: the native pin may be unused or
> +	 * muxed elsewhere, and an inactive native CTS would stop the
> +	 * transmitter. The serial core then handles flow control in software.
> +	 */
> +	if ((termios->c_cflag & CRTSCTS) &&
> +	    !mctrl_gpio_to_gpiod(up->gpios, UART_GPIO_RTS) &&
> +	    !mctrl_gpio_to_gpiod(up->gpios, UART_GPIO_CTS))
>  		up->mcr |=3D UART_MCR_AFE;
>  }

[Severity: High]
Are CTS GPIO interrupts actually enabled when CRTSCTS falls back to
software flow control on a CLOCAL open?

mctrl_gpio_init() marks modem-line GPIO IRQs with IRQ_NOAUTOEN, so CTS
GPIO interrupts stay disabled until mctrl_gpio_enable_ms() is called.  In
8250_port.c that only happens in serial8250_enable_ms(), which is not
reached through tty_port_carrier_raised() when CLOCAL is set.

serial8250_set_ier() only updates native UART_IER_MSI on UART_ENABLE_MS()
and never calls mctrl_gpio_enable_ms().  After uart_change_line_settings()
latches hw_stopped once from get_mctrl(), later CTS GPIO changes never
reach uart_handle_cts_change(), leaving TX stalled or ignoring CTS.

Should serial8250_set_ier() toggle the mctrl_gpio modem status interrupts
alongside UART_IER_MSI using mctrl_gpio_enable_ms() and
mctrl_gpio_disable_ms_no_sync()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219225522.1486=
6-1-varadi@v-m.hu?part=3D2
