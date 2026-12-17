Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520814;
	b=FIqYQPpsFAJNmu4m3pmd6TcOKBuG4IZ1tIbA39D9dvRHA2zykzp958YzIc+4KrVX/LBk
	 vyQ+pD8sKR3TCZ8BcFYI/jfMJy3Qj0sHr6IgL4u/+QyTUOc/dV4W8q9EhT9QOppOLTA9+
	 7g0IPGHBhJC3C9n6ibqU2J6XWTWjiA3folDwUAKcoVKpIHyoVw7TDB2OdflXwSD4ii1ps
	 OU/aVRoxULdqssHC1eOucvXvVkUPCa7YJviSb5xVCErAy3jtjR8SvOWcyHNpgHlU99mV/
	 ir/cZmu3fx7OIYyfnxhU0Xyb2AdX26YR5cokEimASfXVyYIz2R5vh3UCyshnA3vqwoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5NWFsKuIh9bsfDrx1Gzp1Rlfua05zVUgC0U743/exiQ=;
	b=DHJiqC7ZLeLz0BrydeZvK3Dy+NmUMKW4mUD7RYe5uUBptDmDJsCVCpSvlmPHVh9exu8k
	 zq5pQ5hZs7/l+dl0G501vmXaojA/vkVGu9XjCixa4QI7TQpi4Hqv7FhiGzR0L+0bEzfIS
	 DN06fCBRImmbsh+aUFUBQepov8VcM1ZltHsDvWv8kndfCJe/98hN02wyy5FJVF0VKcMDY
	 /vqk7u/QaFXYFR0MUo/IWazkPjnSGEN4c15xj2mGHT5OpWDhTMikeEHTLwRq3TKYfypj5
	 p+3tHmooUO6WLU7bxkAekiKs1YakaSPaNi9y7bXvGO/NL7/X6pNo9S493Xqop1pwOAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCZRkMC+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F05B606A329
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 15:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCZRkMC+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469611F000D9;
	Thu, 17 Dec 2026 15:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520814;
	bh=5NWFsKuIh9bsfDrx1Gzp1Rlfua05zVUgC0U743/exiQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lCZRkMC+wZiZTvlbTru3z12o7zRYIMMJM42quIvJ9Pp4wR06vkJAyqi5mPvPXQHSe
	 cakklcK/UparM34oaSD4+d/+H6DptZZOH3kJwhlZFh2c8MlRp1dMUgGBMgUhQRVEBv
	 H94iBmMs9jJYRQRLO1RsXclFb+uYHzc7gzDHpLfvYQd06z+qe+R6uwdEfWeHkyI4Dt
	 FPOExdpnYjQIJT5Pyw8phVlZr5PXVhub7xfalRVni5gZX8sKJlq1NnIZq+WpQtokQh
	 0LhszwCv4MvkDQufHKFlQSjd2ucI2r9QjomAQ2DcSQgLUzxOSxrTWFbxjznxupB1qu
	 YeiH9tUrN4OZw==
Message-ID: <sashiko-outbox-275549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: qcom-geni: allow the console on any serial
 alias
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emanuele Ghidoli" <ghidoliemanuele@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261217145925.1129184-1-ghidoliemanuele@gmail.com>
References: <20261217145925.1129184-1-ghidoliemanuele@gmail.com>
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
Date: Thu, 17 Dec 2026 15:20:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: qcom-geni: unlocked live console setup and lock
  reinit on multi-port
--

commit ed42dcd4489f45cf85c19087a6dac36cd8195cc3
Author: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>

serial: qcom-geni: allow the console on any serial alias

This commit replaces the single static console port with an array indexed
by the device tree serial alias, allowing the debug console on any alias
and enabling multiple debug UARTs to probe.  It also changes
qcom_geni_console_setup() to check uport->type =3D=3D PORT_UNKNOWN instead =
of
!uport->membase.

Link: https://docs.toradex.com/116801-aquila_family_specification.pdf [1]

> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/q=
com_geni_serial.c
> index 123d1395c7ce3..9ea623385bb99 100644
> --- a/drivers/tty/serial/qcom_geni_serial.c
> +++ b/drivers/tty/serial/qcom_geni_serial.c
> @@ -84,7 +84,11 @@
>  #define UART_OVERSAMPLING		32
>  #define STALE_TIMEOUT			16
>  #define DEFAULT_BITS_PER_CHAR		10
> +#ifdef CONFIG_SERIAL_QCOM_GENI_CONSOLE
> +#define GENI_UART_CONS_PORTS		CONFIG_SERIAL_QCOM_GENI_UART_PORTS
> +#else
>  #define GENI_UART_CONS_PORTS		1
> +#endif
>  #define DEF_FIFO_DEPTH_WORDS		16
>  #define DEF_TX_WM			2
>  #define DEF_FIFO_WIDTH_BITS		32

[ ... ]

> @@ -1616,7 +1621,7 @@ static int qcom_geni_console_setup(struct console *=
co, char *options)
> =20
>  	uport =3D &port->uport;
> =20
> -	if (unlikely(!uport->membase))
> +	if (unlikely(uport->type =3D=3D PORT_UNKNOWN))
>  		return -ENXIO;
> =20
>  	ret =3D pm_runtime_resume_and_get(uport->dev);

[Severity: Medium]
Can probing a second debug UART re-initialize uport->lock and reconfigure a
live console port without holding its locks?

With GENI_UART_CONS_PORTS now greater than 1, multiple debug UARTs can probe
on qcom_geni_console_driver while sharing the single cons_ops console.  If
Port A (matching cons_ops.index) is already open and active, and cons_ops
was unregistered via sysfs console_store(), uportA->type remains PORT_MSM
and uportA->console_reinit stays 0.

When Port B later probes, uart_configure_port() sees cons_ops is not
registered and calls register_console(&cons_ops) while holding Port B's
port.mutex rather than Port A's:

CPU0 (Port A active)         CPU1 (Port B probe)
qcom_geni_serial_isr()       qcom_geni_serial_probe()
  uart_port_lock(uportA)       uart_add_one_port()
                                 ...
                                 register_console(&cons_ops)
                                   qcom_geni_console_setup()
                                     uart_set_options(uportA, ...)
                                       uart_port_spin_lock_init(uportA)
                                         <-- re-inits held lock
                                       qcom_geni_serial_set_termios()
                                         <-- unlocked register writes
  uart_port_unlock(uportA)

Because qcom_geni_console_setup() only checks uport->type =3D=3D PORT_UNKNO=
WN,
it proceeds onto live Port A and reaches uart_set_options():

drivers/tty/serial/serial_core.c:uart_set_options() {
    ...
	if (!uart_console_registered_locked(port) && !port->console_reinit)
		uart_port_spin_lock_init(port);
    ...
}

This re-initializes uportA->lock while it may be held by active TTY traffic
or qcom_geni_serial_isr(), risking spinlock corruption or deadlock, and
races hardware and clock reconfiguration in qcom_geni_serial_set_termios()
against Port A's ongoing operations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217145925.1129=
184-1-ghidoliemanuele@gmail.com?part=3D1
