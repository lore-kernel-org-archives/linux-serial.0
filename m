Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193258;
	b=pIZ85rjMnUAPCBqohPICJk6EUXOujWIlQ79NivL+F1fn8q05TBsVClZXsAX6Kt5rE+rc
	 UP6hIVzCvMEfx5VTbBR7C8SWVjTgxpkqXvaN4GLvQexbGuby9wBvqW+ZSqJOEQnIsUiE3
	 btQ2JfGMPrSHzsSL+Bln6Pb3RFwcgYVVgjTVrDprDx0bOaAVh2i2f1Paa52HWrPhEzuYV
	 VvIahAN9gqHHZQVsO4+qulc+FIhhur9WC3x3l3QL2QvuUq5WUaMpIulDNlaJZD5VcIdGG
	 aFu1rw6H/dmAIoTRk1uQvmkNLt/QJ+6CNa+na3YssKoaey1rxB3fdmmkYKM454jB9Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pWUIxCaCppXOlDslcKnvpBtT1sRs78F8atJ2YMPatjg=;
	b=r/3Hua0txHK/568WeZAqk2cjX4qHO/3qinIZx32fpwmuUgSD9/I2Fr/i/73JpwGOKexd
	 DP4dMrHxzEw1TQNJuUxAbQsxicmknjrWeBfPzbRUjqexoSfgaOfqq3bIr4y4tlSp9cOkW
	 /Ra2FREy+dVRzO627NzDYmRFTfRxQNybmrG3/8At3KhCWXnd3F6ZwWIenIKkeJTAuW4hw
	 z7Qoc1gcq2nPmLpiNqWlHujc7AvjfucD7+4BNmedllQBXv0E74Pw+S4zzCNYhvpw9BB/5
	 JsT/1MTVPuYdVjAKz3FWE9VLC9OMZ3WL8cZWdFZG/8pKRvscUfgixlAUwytxhI/O9Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8kkhNeN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C8F606A31D
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 20:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8kkhNeN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1429E1F00936;
	Sun, 13 Dec 2026 20:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193257;
	bh=pWUIxCaCppXOlDslcKnvpBtT1sRs78F8atJ2YMPatjg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q8kkhNeNwO31ALdLOWLvLAPNjWZg4z9vjQCTuAX6EhYCSnWtx25F6et5LhXj0kMYh
	 EYOi/GrgWIh716n1eDQAzLOGZHR3xXn0lY0cfh5qXSYO+DtbETtJi4zYeomqrk72Y0
	 no+wdkw3wVHUrH+vHPdi7rLrobl3dU4H6WbxrTmGbOK8YUB9tCzn9DhGvoPD5HjOnd
	 65NuoePiMMM6quDoPAMdEkuNjYiSf38YvfHxLbYpspbfKRY7Y8dv2oUZYS3S3X9LHJ
	 5Brw8pffrTbRwgRxsyLFHv+GXACDXEHpuEA4HxGWyphvwbRBerX9Spko5hvcpkdPGf
	 LZYWD09MFu/TA==
Message-ID: <sashiko-outbox-267213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: meson: Restore the port after hibernation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-serial@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261213-b4-meson-uart-pm-v1-1-af88955dc669@iav.lv>
References: <20261213-b4-meson-uart-pm-v1-1-af88955dc669@iav.lv>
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
Date: Sun, 13 Dec 2026 20:20:56 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] serial: meson: meson_uart_startup() starts TX before resume
  restores termios
- [High] serial: meson: suspend/resume omits UART clock disable and
  re-enable
- [Medium] serial: meson: no_console_suspend hibernation resume stalls
  pending TX
- [Medium] serial: meson: meson_uart_start_rx() enables RX on closed
  console ports
- [Medium] serial: meson: console resume fails to restore AML_UART_TX_EN
--

commit 7646116fc0a22ef0c1b76da05159f6e776dae9da
Author: Igor Velkov <iav@iav.lv>

serial: meson: Restore the port after hibernation

This commit adds system suspend and resume callbacks to meson_uart using
uart_suspend_port() and uart_resume_port(), and implements start_rx() to
restore AML_UART_MISC and re-enable RX and RX interrupts on resume.

> diff --git a/drivers/tty/serial/meson_uart.c b/drivers/tty/serial/meson_u=
art.c
> index 03faa39de51aa..7cfe8acbbbe28 100644
> --- a/drivers/tty/serial/meson_uart.c
> +++ b/drivers/tty/serial/meson_uart.c
> @@ -122,6 +122,19 @@ static void meson_uart_stop_rx(struct uart_port *por=
t)
>  	writel(val, port->membase + AML_UART_CONTROL);
>  }
> =20
> +static void meson_uart_start_rx(struct uart_port *port)
> +{
> +	u32 val;
> +
> +	/* A hibernation restore leaves these as the boot stages set them */
> +	writel(AML_UART_RECV_IRQ(1) | AML_UART_XMIT_IRQ(port->fifosize / 2),
> +	       port->membase + AML_UART_MISC);
> +
> +	val =3D readl(port->membase + AML_UART_CONTROL);
> +	val |=3D AML_UART_RX_EN | AML_UART_RX_INT_EN;
> +	writel(val, port->membase + AML_UART_CONTROL);
> +}

[Severity: Medium]
Can pending TX bytes stall after hibernation restore when
no_console_suspend is enabled?

With no_console_suspend, uart_suspend_port() returns early after
stop_rx() without draining TX or marking the port suspended, so unsent
data in tport->xmit_fifo or port->x_char can remain in the image.  On
restore, uart_resume_port() calls only set_termios() and start_rx(),
skipping startup() and start_tx().

Although meson_uart_start_rx() restores AML_UART_XMIT_IRQ in
AML_UART_MISC, AML_UART_TX_INT_EN stays cleared and
meson_uart_interrupt() gates TX draining on it, leaving queued output
stalled until a later write triggers uart_start().

[Severity: Medium]
Should meson_uart_start_rx() avoid enabling RX and RX interrupts when
the console tty is closed?

Under no_console_suspend, uart_resume_port() calls ops->start_rx() even
when tty_port_initialized(port) is false and no IRQ is registered.
Bytes can then accumulate in AML_UART_RFIFO while closed and be read on
a later open, because meson_uart_startup() does not reset the RX FIFO.

In addition, meson_uart_start_rx() does not pulse AML_UART_CLEAR_ERR, so
sticky boot-stage error bits in AML_UART_STATUS can be attributed to the
first received byte.

Because Meson UART interrupts are rising-edge triggered, OR'ing
AML_UART_RX_INT_EN without draining the RX FIFO or cycling
AML_UART_RX_INT_EN can also miss an edge if bytes are already queued.

[ ... ]

> @@ -805,6 +819,23 @@ static void meson_uart_remove(struct platform_device=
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
> +
> +static int meson_uart_resume(struct device *dev)
> +{
> +	struct uart_port *port =3D dev_get_drvdata(dev);
> +
> +	return uart_resume_port(meson_uart_current(port->private_data), port);
> +}

[Severity: High]
Does omitting clock disable/re-enable in meson_uart_suspend() and
meson_uart_resume() hang resume when the UART pclk gate is off?

meson_uart_probe_clocks() enables pclk, xtal, and baud once via
devm_clk_get_enabled() and discards the clk handles, and the Meson clock
drivers do not restore gate registers across deep sleep or hibernation.

On EE-domain UARTs where deep sleep resets clock gates or the restore
kernel leaves pclk gated off, uart_resume_port() accesses MMIO registers
with pclk disabled.  If AML_UART_STATUS reads 0, meson_uart_tx_empty()
returns 0 and meson_uart_change_speed() spins forever with IRQs disabled.

[Severity: High]
Can meson_uart_resume() transmit buffered data before termios and baud
rate are restored?

For an open port with unsent bytes in tport->xmit_fifo across suspend,
uart_resume_port() calls meson_uart_startup() before restoring line
settings.  Since startup() sets AML_UART_TX_INT_EN before request_irq(),
meson_uart_interrupt() fires immediately and calls meson_uart_start_tx().

Those bytes are written before AML_UART_REG5 and AML_UART_CONTROL are
restored, corrupting output.  If CTS is deasserted or the baud clock is
unconfigured, meson_uart_change_speed() then spins forever waiting for
meson_uart_tx_empty() with port->lock held and IRQs disabled.

Since meson_uart_start_tx() already sets AML_UART_TX_INT_EN and
uart_resume_port() calls ops->start_tx() after restoring line settings,
meson_uart_startup() should not enable AML_UART_TX_INT_EN.

[Severity: Medium]
Can console output hang on resume if AML_UART_TX_EN was cleared across
deep sleep or hibernation?

uart_resume_port() calls set_termios() and console_resume() before
ops->startup(), and skips startup() altogether when the console tty is
closed or no_console_suspend is set.  Neither set_termios() nor
start_rx() sets AML_UART_TX_EN.

If the UART is not initialized by the restore kernel or loses register
state in deep sleep, AML_UART_TX_EN remains 0 and meson_console_putchar()
spins forever on AML_UART_TX_FULL with port->lock held and IRQs disabled
once the TX FIFO fills.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-b4-meson-u=
art-pm-v1-1-af88955dc669@iav.lv?part=3D1
