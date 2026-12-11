Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947654;
	b=Y/bVB5MqDylvQokMQ1Ty7pW8prLK1YEAnU8/PmNwd6Kn5kGUFMY03G3gjD6Ln05NzAzq
	 qWo0YEjBVmBqHf/rTo/yhk7fsPP2U8sS6+vZOckE4w4ixaTkGv12oUyjp4YT1C+dZ/Hii
	 88q3osPvCs1Q+BKC0iHYK3ycxREhAP/8LHPOwCe9ve8SUd9Qc4GpQfAaKCQE8h0zPyMES
	 O93S3D6fIU3d+/bSTyuzWHwDzLkX3E0Cpi+tIFyaCG21LlJg7NsgRZo3Xlqb6jJp+OYpW
	 Pb8F55VssD5IimNNuCawifWQ3juMf/YAYkHAClrO0HzS2aapzkQXZC/860ppcr3Cbuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RlcAPGnxoncUU9heuEsPQamzlJf9ck1yNCK9K9wXsWM=;
	b=SjYnuephNFBk/N2Wy0h0awuDo4+1QR0A6Mtjp9GpcEd+khHz3OSJvdIkQs0zxAtzLYwK
	 JE+S7keqHvrYosxqG7tyXTbPJF2wVmTF8pOy1xvcCNcetirxbQtvBdVHtzGl2V6mrHZl2
	 tgYL1/XTf52A7fCzPdMrTZnaRmURquk19aQsr5pz9of7ENDoYnMXqdeT+nBvPZ2SSTell
	 cIf018+PsuFgl/3asMcn4IS2VTkvUfqodbVJOILXEq2vAPz2s3U+OChJiHq1Xj1f+twqO
	 m+if3ZjRBAAVXsPih7GbRQLIVJV5e6B6eWc4Mazr/ci95KvdS6M63FiqjaYoXY9z+EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UD84L/G1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3484606A327
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 00:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UD84L/G1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63B551F0092B;
	Fri, 11 Dec 2026 00:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947653;
	bh=RlcAPGnxoncUU9heuEsPQamzlJf9ck1yNCK9K9wXsWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UD84L/G1D/JgadmF6erfLeJIbEug2MdewnCCEax+e9sQUiOtrC5VGQjVUFZ568xRO
	 ZmMtRnavstywfIRIVwEkgzAhrHvNJ5V+yWAxyBo22IUBsAx/71TOsGxticHBOYAj3c
	 3owUiud+w/fyfoFTfSGxDbifYsc7lRwMm53MEVAVy9DJspvba36REB7MFQXwAKtl3r
	 TTQSO9/71IJIYP4MQqJPEMOOk1rbgv8wlaDru8GeyerxGjOodchASO4/CvT/QAFgek
	 tWOKzjjPIpCM9brThUI7czkiFzjGewj3LesAHdYzfhQUYimMQ5lUZ6PdS+AxawNUqN
	 2BpPhJavDJWNw==
Message-ID: <sashiko-outbox-262240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] serial: 8250: release the transmit PM reference on
 shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261210-submit-serial-8250-tx-pm-shutdown-v1-v3-1-4b7771301ee2@gmail.com>
References: <20261210-submit-serial-8250-tx-pm-shutdown-v1-v3-1-4b7771301ee2@gmail.com>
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
Date: Fri, 11 Dec 2026 00:07:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250: rs485_stop_tx() runs before shutdown disables
  TX IRQ and DMA
--

commit a0eac95a3c00f9179a8be285cb62bc26ea8f89ac
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: release the transmit PM reference on shutdown

This commit blocks new TX starts under the port lock during shutdown, cance=
ls
software RS-485 timers and stops an active RS-485 transmitter, and releases
any remaining TX runtime PM reference after low-level shutdown.  It also
reorders port removal to hang up the port before freeing RS-485 state.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 462441237a90b..2bd00507fc471 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> @@ -2463,10 +2475,35 @@ EXPORT_SYMBOL_GPL(serial8250_do_shutdown);
> =20
>  static void serial8250_shutdown(struct uart_port *port)
>  {
> +	struct uart_8250_port *up =3D up_to_u8250p(port);
> +	struct uart_8250_em485 *em485 =3D up->em485;
> +
> +	scoped_guard(uart_port_lock_irqsave, port) {
> +		/* A CTS change must not restart TX while the port is closed. */
> +		up->tx_shutdown =3D true;
> +		if (em485)
> +			em485->active_timer =3D NULL;
> +	}
> +	if (em485) {
> +		/* Both callbacks take the port lock. */
> +		hrtimer_cancel(&em485->start_tx_timer);
> +		hrtimer_cancel(&em485->stop_tx_timer);
> +
> +		guard(serial8250_rpm)(up);
> +		guard(uart_port_lock_irqsave)(port);
> +		if (!em485->tx_stopped) {
> +			up->rs485_stop_tx(up, false);
> +			em485->tx_stopped =3D true;
> +		}
> +	}
> +
>  	if (port->shutdown)
>  		port->shutdown(port);
>  	else
>  		serial8250_do_shutdown(port);
> +
> +	guard(uart_port_lock_irqsave)(port);
> +	serial8250_rpm_put_tx(up);
>  }

[Severity: Medium]
Can calling up->rs485_stop_tx() before low-level shutdown disables UART_IER
and TX DMA lose buffered transmit data?

During uart_suspend_port(), ops->stop_tx() runs before up->tx_shutdown is
set, so __stop_tx() returns early while THRE or TEMT is unset, leaving
UART_IER_THRI enabled and xmit_fifo populated for resume.

In serial8250_shutdown(), serial8250_em485_stop_tx() deasserts RTS and clea=
rs
the TX FIFO when SER_RS485_RX_DURING_TX is unset, asserting UART_LSR_THRE
while UART_IER_THRI is still active; serial8250_tx_chars() does not check
up->tx_shutdown:

CPU0                           CPU1
serial8250_shutdown()
  lock(port->lock)
  up->rs485_stop_tx(up, false)
  unlock(port->lock)
                               <hardirq>
                                 serial8250_tx_chars()
                                   writes xmit_fifo to UART_TX
                                     <-- transceiver in RX mode
  serial8250_do_shutdown()
    UART_IER =3D 0
    serial8250_clear_fifos()   <-- queued bytes lost

An in-flight TX DMA completion in __dma_tx_complete() or
omap_8250_dma_tx_complete() also does not check up->tx_shutdown and can
submit another TX DMA transfer or re-enable UART_IER_THRI before shutdown
releases DMA.

On bcm2835aux, bcm2835aux_rs485_stop_tx() ignores toggle_ier and re-enables
BCM2835_AUX_UART_CNTL_RXEN while UART_IER interrupts are still unmasked.

Would running up->rs485_stop_tx() after port->shutdown() or
serial8250_do_shutdown() has disabled UART_IER and released DMA avoid this
window?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-8250-tx-pm-shutdown-v1-v3-1-4b7771301ee2@gmail.com?part=3D1
