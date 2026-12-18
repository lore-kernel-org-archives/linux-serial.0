Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576473;
	b=aLOKpf8oEacwFRW16xc2wkPbWmjXs6rolzDXETgsGxsW4UQBrGPUaF92ezMerf35Djvo
	 KAZA/VBcLXVdYIOUDjueLteEr9SsGr0XPL1d1xOfTwTJWG34qQvuI9aG7bh2ukeyve8iI
	 vqmvm+bl16NwODi223BbAFj1PN0KOq5iNiKHIVgLkGBSWGnP8geE1ehH8CTUKv273uMne
	 jphl6zfyOJmKDMEQxDScfY+Q+IhDstBhMjzIuZCg0tYl3k2hXieM2V4kpNR7vPOzDk9M9
	 RDMs9ICfyXqmZH0AZIErnFQDIOoePYkTb2px3UBV2I21H6pPLiDU6F+sDH5l6qsOBVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JwA0mFG2wX76/MPTGnd4d5ExssfLafKi030BjIvX1fM=;
	b=1uPpoX363fDT4ufLy+szg3AJydBpFGzK9lKKN952CWqpnyXuTZn0pn4vi4qSDqOh+RXB
	 Zv4fqQSuoK2C0X38ZyV+3SV5ZErT9yoaBv/VqVbBTx5gx8QSfWoLyquzADQLlnVhTx/0x
	 fYx5YP4gRHnW9vdDkftvcQ2wHkVTvApALnXRH8JLxAgb4xKbjQ5IqC+52SkCmKYmPRJ2q
	 Cil1XKvUj1SUhM4BejINNmAH1+Fl8gcRQinAhn+98TLC24UpNWMhvNx0vNsOAQhVLqcYv
	 52h2nXIlPXFWYILKaqZ5FoPrrowHeXpA1sGWZGlgavxuIfgdrNvlGa2gJ3lZq2i+y/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8RWelcM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B5C606A32D
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 06:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8RWelcM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63A0E1F000D9;
	Fri, 18 Dec 2026 06:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576472;
	bh=JwA0mFG2wX76/MPTGnd4d5ExssfLafKi030BjIvX1fM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F8RWelcMvb18ABHoCUCYpUGpE0ARZ8UdpgbmTsJZ39MybGRUWbBSqlFIvImCl5Il6
	 qIkQipUgpXAd0cxBtpm7slOQ9nuoU3K8sZt6LU+t0MH1PmoU+I4MSdmd+iUaaBkLHY
	 Kf4rdeEK31Mzd7Ro4FQYYaBC2xFyWJc1NjjLm7AXYUF950GLj0zk1jIW7AWOTsH/6z
	 BlEI2GNjRO9CpMnrTdUUW1u5RgSE2yeTsd9wI4bx9uoeYiOOfr1juc90DUb7MQLdSI
	 ts6h+5+74rzwUEAboxVrJJuwrmRsyl4sVg55tlspSX94v5AZ/iGHb4CQWuTd9T5G92
	 U+P91TEfIOZ3w==
Message-ID: <sashiko-outbox-276851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] serial: meson: Restore the port after hibernation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-serial@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-b4-meson-uart-pm-v2-1-9ce0b456dc23@iav.lv>
References: <20261218-b4-meson-uart-pm-v2-1-9ce0b456dc23@iav.lv>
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
Date: Fri, 18 Dec 2026 06:47:51 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] serial: meson: suspend/resume omits UART clock disable and
  re-enable
- [High] serial: meson: meson_uart_startup() starts TX before resume
  restores termios
- [Medium] serial: meson: console resume fails to restore AML_UART_TX_EN
- [Medium] serial: meson: no_console_suspend hibernation resume stalls
  pending TX
- [Low] serial: meson: meson_uart_stop_rx() leaves AML_UART_RX_INT_EN
  enabled
--

commit d16e1132b5469f423d3798988cfeaaacb76e41fc
Author: Igor Velkov <iav@iav.lv>

serial: meson: Restore the port after hibernation

This patch adds system sleep callbacks for meson_uart using
uart_suspend_port() and uart_resume_port(), and implements
meson_uart_start_rx() to restore the console receiver under
no_console_suspend.

> diff --git a/drivers/tty/serial/meson_uart.c b/drivers/tty/serial/meson_u=
art.c
> index 03faa39de51aa..05f3087c050e6 100644
> --- a/drivers/tty/serial/meson_uart.c
> +++ b/drivers/tty/serial/meson_uart.c
> @@ -122,6 +122,27 @@ static void meson_uart_stop_rx(struct uart_port *por=
t)
>  	writel(val, port->membase + AML_UART_CONTROL);
>  }
> =20
> +static void meson_uart_start_rx(struct uart_port *port)
> +{
> +	u32 val;
> +
> +	/* A closed port has no handler for the RX interrupt */
> +	if (!tty_port_initialized(&port->state->port))
> +		return;
> +
> +	/* A hibernation restore leaves the IRQ thresholds of the boot stages */
> +	writel(AML_UART_RECV_IRQ(1) | AML_UART_XMIT_IRQ(port->fifosize / 2),
> +	       port->membase + AML_UART_MISC);
> +
> +	/* Drop the bytes and errors left from before the sleep */
> +	val =3D readl(port->membase + AML_UART_CONTROL);
> +	val &=3D ~(AML_UART_RX_RST | AML_UART_CLEAR_ERR);
> +	writel(val | AML_UART_RX_RST | AML_UART_CLEAR_ERR,
> +	       port->membase + AML_UART_CONTROL);
> +	val |=3D AML_UART_RX_EN | AML_UART_RX_INT_EN;
> +	writel(val, port->membase + AML_UART_CONTROL);
> +}

[Severity: Medium]
Can queued TX data stall after hibernation restore when no_console_suspend
is set?

Under no_console_suspend, uart_suspend_port() returns after stop_rx()
without draining TX or marking the port suspended, so uart_resume_port()
only runs set_termios() and start_rx() and skips startup() and start_tx().

If the boot kernel leaves AML_UART_TX_INT_EN cleared, meson_uart_start_rx()
never re-enables it or kicks meson_uart_start_tx().  Because
meson_uart_interrupt() gates TX on AML_UART_TX_INT_EN, unsent bytes in
tport->xmit_fifo or port->x_char stall until a new write arrives.

[ ... ]

> @@ -516,6 +537,7 @@ static const struct uart_ops meson_uart_ops =3D {
>  	.start_tx	=3D meson_uart_start_tx,
>  	.stop_tx	=3D meson_uart_stop_tx,
>  	.stop_rx	=3D meson_uart_stop_rx,
> +	.start_rx	=3D meson_uart_start_rx,
>  	.startup	=3D meson_uart_startup,
>  	.shutdown	=3D meson_uart_shutdown,
>  	.set_termios	=3D meson_uart_set_termios,

[Severity: Low]
Should meson_uart_stop_rx() also clear AML_UART_RX_INT_EN now that
.start_rx is wired up?

With .start_rx present, uart_suspend_port() calls meson_uart_stop_rx()
under no_console_suspend without shutting down the port or freeing the IRQ.
Because meson_uart_stop_rx() only clears AML_UART_RX_EN, a byte already in
the RX FIFO or finishing reception can still raise an RX IRQ during suspend.

[ ... ]

> @@ -805,6 +827,23 @@ static void meson_uart_remove(struct platform_device=
 *pdev)
>  	uart_unregister_driver(uart_driver);
>  }
> =20
> +static int meson_uart_suspend(struct device *dev)
> +{
> +	struct uart_port *port =3D dev_get_drvdata(dev);
> +
> +	return uart_suspend_port(meson_uart_current(port->private_data), port);
> +}

[Severity: High]
Should suspend and resume also disable and re-enable the UART clocks
(pclk, xtal, and baud)?

meson_uart_probe_clocks() enables those clocks once via
devm_clk_get_enabled() and discards the handles, and no Meson clock driver
restores peripheral UART pclk gates on resume.

On SoCs where EE-domain clock gates reset in deep sleep or stay gated in
the loader kernel (such as C3 and T7 peripheral UARTs), meson_uart_resume()
runs MMIO with pclk off.  If AML_UART_STATUS reads 0,
meson_uart_change_speed() spins forever under port->lock with IRQs disabled.

> +
> +static int meson_uart_resume(struct device *dev)
> +{
> +	struct uart_port *port =3D dev_get_drvdata(dev);
> +
> +	return uart_resume_port(meson_uart_current(port->private_data), port);
> +}

[Severity: Medium]
Does console resume restore AML_UART_TX_EN before console output resumes?

uart_resume_port() runs set_termios(), start_rx() (under
no_console_suspend), and console_resume() before calling ops->startup(),
and never calls ops->startup() on a closed console or under
no_console_suspend.  None of those paths set AML_UART_TX_EN.

If deep sleep or hibernation restore leaves AML_UART_TX_EN cleared on a
console UART (for example on an EE-domain console UART),
meson_console_putchar() fills AML_UART_WFIFO and then spins forever on
AML_UART_TX_FULL under port->lock with IRQs disabled.

[Severity: High]
Can meson_uart_startup() start transmitting buffered data during resume
before termios and baud rate are restored?

uart_resume_port() calls ops->startup() before uart_change_line_settings()
and ops->start_tx().  Because meson_uart_startup() sets AML_UART_TX_INT_EN
before request_irq(), meson_uart_interrupt() fires immediately on an empty
TX FIFO and calls meson_uart_start_tx() if tport->xmit_fifo has unsent data.

Those bytes enter AML_UART_WFIFO before AML_UART_REG5 and AML_UART_CONTROL
are restored, corrupting output and risking an infinite busy-wait in
meson_uart_change_speed() under port->lock with IRQs disabled if the FIFO
cannot drain.

Since meson_uart_start_tx() already sets AML_UART_TX_INT_EN,
meson_uart_startup() should not need to enable it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-meson-u=
art-pm-v2-1-9ce0b456dc23@iav.lv?part=3D1
