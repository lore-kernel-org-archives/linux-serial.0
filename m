Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314731;
	b=kNNa2/sWtZ7eKoa1smOvzbK8TjPmMJbOqbckOr/W23Mi/LVNP5rBwaMmCY/evR3fNpMV
	 HTX6QrcrPqM4QwFMXCivcHXEgZzv2LFgJfh4egU5U5YYA6NhoHq8gNWosY6USPVDuTo8d
	 ru0zuPiw4tuJnHHOPsuQ62U7S+kXPwqi7RGWVYGmnAk/TMpbYIYWZwD16X6wX5ylKb2sk
	 6joPBpKF6fHzZpwwzsTwU2WgQIEmYttNkH8pELVsPxGywHiiQdmgGfUMH1drDkV+Jn0ZT
	 QGGFbSrFWBNZs+wG8BZg4iMIkO8FlwEV0gIfmu3O2S/WZBLOf5KP53ya/lYO9OaNn7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xMWC26WLAzkCBobGShzMqJ+Lv+f9/oN7T6yt3R/pqpw=;
	b=2K726P2d8PZKd8c/DsPs67FwoMDeUJlZ4ycj3rEqAh/PZoYcZ5K3Uy929xyTZaQQsHoz
	 O3fITXanqkOIkwAbQMCcC7ga5vMYENZ1Q4IdkF8Ys9gDuzZsIhYQQqAOwzIhIAWXyJZET
	 2tjI8AgMHf6D8h5L3lmSfv+Q0owgwBz6ctpJhM14TjhbVrEQs7prciC6CXvrhXlzjE9fB
	 JQd323wijjvN4vEDhjPtbOgRDOCCm3iw8RTZG2QuJWlkj2kBkctsCWnYNHHpFPWP8s1mo
	 uiBZmOQ58FAxhmyW3GM+fEMjDPsfRozhoGESB01OYBXuKEHKx2GTcyY5hyCD2t+FEdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNryn21Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE73606A31D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 06:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNryn21Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97FE11F00936;
	Tue, 15 Dec 2026 06:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797314730;
	bh=xMWC26WLAzkCBobGShzMqJ+Lv+f9/oN7T6yt3R/pqpw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hNryn21YZ56c6X3J58sbFsz5C7+uWmRYHL4bXsKu/RHZkrvvNusyytzRTL8DqL4Ao
	 m7nCRZ4l6KI9LGRQY8A1l7tYeIQNBIHkJZA6ZT93BNv6/LWAwuMBcrOB4i3+ULAcAz
	 z9T1LQpwhCApZB4Neif+Dhw+I7Ja5v1WH0C+1XxLUgQ7FMkYn9EjWT4PlUNWVfcdsH
	 zsYK4kiZNUB1gQIu6xN2yjvfgAI9IN177vKO8nLfS1rfQyzElE2t4dQ9qOm6Kaptl2
	 6DQdQ15oqHEHQH8qXzAkAMuygzm5kekuRq+oAVr5JqTXeqCPIwFwz+6LXR1hMAHAB6
	 Jl2SfMKAPstNw==
Message-ID: <sashiko-outbox-270034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] serial: 8250_bcm7271: release DMA IRQ before freeing
 buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <tencent_7BDF3FCF906E60EB3A78A24BD84A3C877108@qq.com>
References: <sashiko-outbox-267728@kernel.org>
 <tencent_7BDF3FCF906E60EB3A78A24BD84A3C877108@qq.com>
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
Date: Tue, 15 Dec 2026 06:05:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: 8250_bcm7271: brcmuart_quiesce_dma() does not wait
  for DMA aborts
- [Medium] serial: 8250_bcm7271: quiesce and free_irq() before
  unregister race with TTY
--

commit 95adfd21f8073e3c64b4dc7f104a5408be584ebb
Author: Lingfei Cheng <chenglingfei@foxmail.com>

serial: 8250_bcm7271: release DMA IRQ before freeing buffers

This commit switches the named DMA IRQ from devm_request_irq() to
request_irq(), adds brcmuart_quiesce_dma() to stop DMA and mask
interrupts, and frees the DMA IRQ before serial8250_unregister_port() in
brcmuart_remove().  It also makes brcmuart_isr() return early once
priv->shutdown is set.

Link: https://lore.kernel.org/r/tencent_70081D455165EC179E8BB8BE9F2A4835300=
7@qq.com

> diff --git a/drivers/tty/serial/8250/8250_bcm7271.c b/drivers/tty/serial/=
8250/8250_bcm7271.c
> index 65df87a65a469..267ad60a00fb3 100644
> --- a/drivers/tty/serial/8250/8250_bcm7271.c
> +++ b/drivers/tty/serial/8250/8250_bcm7271.c

[ ... ]

> @@ -949,6 +955,21 @@ static void brcmuart_init_debugfs(struct brcmuart_pr=
iv *priv,
>  }
> =20
> =20
> +static void brcmuart_quiesce_dma(struct brcmuart_priv *priv)
> +{
> +	struct uart_8250_port *up =3D priv->uport;
> +	unsigned long flags;
> +
> +	uart_port_lock_irqsave(&up->port, &flags);
> +	priv->shutdown =3D true;
> +	stop_rx_dma(up);
> +	stop_tx_dma(up);
> +	udma_writel(priv, REGS_DMA_ISR, UDMA_INTR_MASK_SET,
> +		    UDMA_RX_INTERRUPTS | UDMA_TX_INTERRUPTS);
> +	udma_writel(priv, REGS_DMA_ISR, UDMA_INTR_CLEAR, 0xffffffff);
> +	uart_port_unlock_irqrestore(&up->port, flags);
> +}

[Severity: Medium]
Does brcmuart_quiesce_dma() return before the DMA engines have actually
halted?

stop_rx_dma() and stop_tx_dma() only set UDMA_RX_CTRL_ABORT and
UDMA_TX_CTRL_ABORT, which complete asynchronously, and neither clears
UDMA_RX_CTRL_ENA or UDMA_TX_CTRL_ENA.  Without polling hardware status to
confirm both engines are idle, in-flight DMA transfers can still access
the coherent buffers after brcmuart_free_bufs() calls dma_free_coherent(),
causing memory corruption or an IOMMU fault.

There are three smaller issues in the same helper:

- stop_rx_dma() checks only priv->rx_running instead of the hardware
  enable bit and never clears priv->rx_running, so it does nothing if an
  RX error already cleared priv->rx_running while RX DMA is still enabled.
- Writing UDMA_INTR_CLEAR immediately after requesting abort can clear
  status before the asynchronous aborts finish, letting abort status bits
  latch afterward.
- Masking only UDMA_RX_INTERRUPTS | UDMA_TX_INTERRUPTS instead of
  0xffffffff leaves the other dma_intr2 interrupt bits unmasked if the
  device is removed without ever being opened.

[ ... ]

> @@ -1117,6 +1139,10 @@ static void brcmuart_remove(struct platform_device=
 *pdev)
>  	struct brcmuart_priv *priv =3D platform_get_drvdata(pdev);
> =20
>  	debugfs_remove_recursive(priv->debugfs_dir);
> +	if (priv->dma_enabled) {
> +		brcmuart_quiesce_dma(priv);
> +		free_irq(priv->dma_irq, &priv->uport->port);
> +	}
>  	serial8250_unregister_port(priv->uport);
>  	hrtimer_cancel(&priv->hrt);
>  	brcmuart_free_bufs(&pdev->dev, priv);

[Severity: Medium]
Can calling brcmuart_quiesce_dma() and free_irq() before
serial8250_unregister_port() race with live tty operations?

Until serial8250_unregister_port() unregisters and hangs up the tty
device, a concurrent open() can re-enable DMA and unmask interrupts after
the DMA IRQ handler has already been detached:

CPU0                              CPU1
brcmuart_remove()
  brcmuart_quiesce_dma()
    priv->shutdown =3D true;
  free_irq(priv->dma_irq, ...)
                                  tty_open() -> brcmuart_startup()
                                    priv->shutdown =3D false;
                                    brcmuart_init_dma_hardware()
                                    start_rx_dma()  <-- no IRQ handler
  serial8250_unregister_port()
  brcmuart_free_bufs()

Because the DMA IRQ uses IRQF_SHARED, unmasking interrupts with no
registered brcmuart_isr() can cause an unhandled interrupt storm.  If
serial8250_do_startup() fails during that racing open(),
tty_port_initialized() stays false so uart_shutdown() skips
brcmuart_shutdown(), leaving RX DMA active across brcmuart_free_bufs().

On an already-open port, brcmuart_quiesce_dma() clears priv->tx_running
without clearing up->dma, so a concurrent write() into brcmuart_tx_dma()
or TCSETS into brcmstb_set_termios() can also restart TX or RX DMA because
neither checks priv->shutdown.  Consider blocking DMA restarts with a
permanent removal flag checked under port->lock (and clearing up->dma), or
tying the DMA IRQ lifecycle to port startup and shutdown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_7BDF3FCF906=
E60EB3A78A24BD84A3C877108@qq.com?part=3D1
