Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998477;
	b=YEEyIrBujhmTeHVvzpB06T36cSoCJ0YXb9Eiah6JvAKT0M73/QDbEGYlhgSNLbe0tjqb
	 6zUeI0gOQRTAMqUU1If+/JXVbY9FRNPQil09NmYgX6QV7zLPATgLRv6pU59ArgDIaCw56
	 yWv4kIc9or38rH2iQbw3Nf/RAHeuMPuzJyjSFxu1V8owr1FiiiOy9a+uQbPh/ymtNVky6
	 d2UkmdFIz1PeOKoK1w1hNIGGDAfFeS2pOTYOB2/e8OOL5CL1kxaRSTEMeNL3nmhyi/kes
	 gMb483u6B+K+oC7MZfGvSMCLFJL729ouaD8G9dUHu1F2JYPRKbG6+Zk1P2GpGTFWWeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998477;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=urgP1ozbVdc8ggS2f3ZRulba29WiXXHODeoFaNpSjbs=;
	b=RkC64Fy6g4mCx2w84zpuBsgv7TklAVWPTY5imW4ynKnng8Z65HjgBABbVnhvE+2mDmi9
	 NO+HD6E9NklzwH/khS16Beus+EDqUQXYCa1ErSNGbvZRrmSVpWRLZ7TckNXuJeAyaMJdS
	 IX1KgFABPsEwdk8ItaQQW7C9d7Rt5yNnN7Ao2T6ETDEeVdhAKzTjTYWp02z4dM+XxsI6s
	 JXUys0aPmyYYR/egg4fgaL1Mhn1kjJFuIWnwu5Tw+009w2GY3x4LmFs6upBYFEsb1YSYg
	 5jR2qwk0t/iPVs7hRFfmiK/IL69CtJ7XT/aeY965UxiVNhm34ca2DR2AfIdoaJJuQGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQNpnXKf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA74606A33D
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 04:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQNpnXKf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4DD11F000DC;
	Wed, 23 Dec 2026 04:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998477;
	bh=urgP1ozbVdc8ggS2f3ZRulba29WiXXHODeoFaNpSjbs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YQNpnXKfRJWDKSNuAXcG6Md0lfpyTQD4XuLaRdnDR7Aer8ko7/fzHBNld2rySYihM
	 Tt8Up8rDJ+fhIfEqU6Cag9v4OUg7G+jm4BZ8qLUNBOdCOViX0vmhRCF6guzmoB/V3P
	 evtXHT/UfDjEs3N+Bjr3unp2JyrBZX9iXQi49GWAXWNHtGOamJOm4AAUzHe9a5i3ki
	 j20LSKffkHnimJmuclHE+IqtiAif8zWst3X5GNvQn1TauuNxE9hRwpa29Pj/2S0fXC
	 ktqo0ljBkA6j/OUOb8kwbXejTbCQbobyTm6AeiRxitRRWLuEDJ6qzDCS3r10QQgEi8
	 SQkHXuu/eBTmA==
Message-ID: <sashiko-outbox-285431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 07/26] serial: atmel: serialize modem status and
 bound interrupt work
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-7-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-7-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:01:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] serial: atmel: irqsave port lock across DMA/PDC tasklets and
  shared IRQs
- [Medium] serial: atmel: hardirq re-entry storm from unmasked RXRDY in
  atmel_interrupt()
- [Medium] serial: atmel: atmel_tx_chars() ignores port->x_char when TX
  is stopped
- [Low] serial: atmel: atmel_rx_from_pdc() re-enables IRQs despite
  tasklet reschedule
--

commit bdbd7ae31862a88ee9f346ba88fd482773ed42db
Author: James Hilliard <james.hilliard1@gmail.com>

serial: atmel: serialize modem status and bound interrupt work

This commit replaces lock_suspended with the uart port lock across the
Atmel interrupt handler, tasklets, and suspend/resume paths so modem
status updates are serialized.  It also bounds RX and TX PIO/PDC work
per pass, updates cyclic DMA ring draining, and switches SysRq handling
to uart_prepare_sysrq_char() with an irqsave check-sysrq guard.

> diff --git a/drivers/tty/serial/atmel_serial.c b/drivers/tty/serial/atmel=
_serial.c
> index 3888e59cfda91..e90a23991e8fb 100644
> --- a/drivers/tty/serial/atmel_serial.c
> +++ b/drivers/tty/serial/atmel_serial.c

[ ... ]

> @@ -836,10 +837,10 @@ static void atmel_tx_chars(struct uart_port *port)
>  	bool pending;
>  	u8 ch;
> =20
> -	pending =3D uart_port_tx(port, ch,
> +	pending =3D uart_port_tx_limited(port, ch, ATMEL_PIO_BUDGET,
>  		atmel_uart_readl(port, ATMEL_US_CSR) & ATMEL_US_TXRDY,
> -		atmel_uart_write_char(port, ch));
> -	if (pending) {
> +		atmel_uart_write_char(port, ch), ({}));
> +	if (pending && !uart_tx_stopped(port)) {
>  		/* we still have characters to transmit, so we should continue
>  		 * transmitting them when TX is ready, regardless of
>  		 * mode or duplexity
> @@ -849,7 +850,7 @@ static void atmel_tx_chars(struct uart_port *port)
>  		/* Enable interrupts */
>  		atmel_uart_writel(port, ATMEL_US_IER,
>  				  atmel_port->tx_done_mask);
> -	} else {
> +	} else if (!pending) {
>  		if (atmel_uart_is_half_duplex(port))
>  			atmel_port->tx_done_mask &=3D ~ATMEL_US_TXRDY;
>  	}

[Severity: Medium]
Can this strand port->x_char with TX interrupts disabled when TX is
stopped?

Because atmel_pops has no .send_xchar callback, uart_send_xchar() sets
port->x_char and calls atmel_start_tx() even while uart_tx_stopped(port)
is true.  uart_port_tx_limited() checks ATMEL_US_TXRDY before sending
port->x_char, so if ATMEL_US_TXRDY is clear on entry (for example in
ISO7816 mode when ATMEL_US_NACK or ATMEL_US_ITERATION in tx_done_mask
triggers atmel_handle_transmit() while a byte is still shifting out),
the loop exits with port->x_char still set.

Since atmel_handle_transmit() already masked tx_done_mask in
ATMEL_US_IDR, skipping ATMEL_US_IER leaves TX interrupts disabled and
stalls software flow control until TX is unstopped.  Checking
port->x_char || (pending && !uart_tx_stopped(port)) avoids stranding
port->x_char.

[ ... ]

> @@ -1396,8 +1394,8 @@ static irqreturn_t atmel_interrupt(int irq, void *d=
ev_id)
>  	struct atmel_uart_port *atmel_port =3D to_atmel_uart_port(port);
>  	unsigned int status, pending, mask, pass_counter =3D 0;
> =20
> -	spin_lock(&atmel_port->lock_suspended);
> -
> +	/* Reading CSR clears modem change bits, so sample only under the lock.=
 */
> +	guard(uart_port_lock)(port);
>  	do {
>  		status =3D atmel_uart_readl(port, ATMEL_US_CSR);
>  		mask =3D atmel_uart_readl(port, ATMEL_US_IMR);
> @@ -1410,16 +1408,17 @@ static irqreturn_t atmel_interrupt(int irq, void =
*dev_id)
>  			atmel_port->pending_status =3D status;
>  			atmel_uart_writel(port, ATMEL_US_IDR, mask);
>  			pm_system_wakeup();
> -			break;
> +			return IRQ_HANDLED;
>  		}
> =20
>  		atmel_handle_receive(port, pending);
>  		atmel_handle_status(port, pending, status);
>  		atmel_handle_transmit(port, pending);
> +		/* RXRDY is level triggered. Leave any further bytes for the next IRQ.=
 */
> +		if (pending & ATMEL_US_RXRDY)
> +			return IRQ_HANDLED;
>  	} while (pass_counter++ < ATMEL_ISR_PASS_LIMIT);
> =20
> -	spin_unlock(&atmel_port->lock_suspended);
> -
>  	return pass_counter ? IRQ_HANDLED : IRQ_NONE;
>  }

[Severity: Medium]
Does returning with ATMEL_US_RXRDY still unmasked defeat the new PIO RX
budget and starve tasklet_rx?

When sustained PIO RX traffic keeps ATMEL_US_RXRDY asserted past
ATMEL_PIO_BUDGET (256) reads in atmel_rx_chars(), atmel_rx_chars()
schedules tasklet_rx and atmel_interrupt() returns IRQ_HANDLED without
masking ATMEL_US_RXRDY in ATMEL_US_IDR.

Because ATMEL_US_RXRDY is level-triggered and __do_softirq() re-enables
hard IRQs before running tasklet_rx, the UART immediately re-enters
atmel_interrupt() on the same CPU.  After four 256-byte bursts fill the
1024-entry rx_ring, atmel_buffer_rx_char() silently drops incoming bytes
without incrementing port->icount.overrun while tasklet_rx is starved.

[ ... ]

> @@ -1585,6 +1587,7 @@ static void atmel_rx_from_pdc(struct uart_port *por=
t)
>  	struct tty_port *tport =3D &port->state->port;
>  	struct atmel_dma_buffer *pdc;
>  	int rx_idx =3D atmel_port->pdc_rx_idx;
> +	unsigned int budget =3D ARRAY_SIZE(atmel_port->pdc_rx);
>  	unsigned int head;
>  	unsigned int tail;
>  	unsigned int count;
> @@ -1643,10 +1646,12 @@ static void atmel_rx_from_pdc(struct uart_port *p=
ort)
>  			rx_idx =3D !rx_idx;
>  			atmel_port->pdc_rx_idx =3D rx_idx;
>  		}
> -	} while (head >=3D pdc->dma_size);
> +	} while (head >=3D pdc->dma_size && --budget);
> =20
>  	tty_flip_buffer_push(tport);
> =20
> +	if (!budget)
> +		atmel_tasklet_schedule(atmel_port, &atmel_port->tasklet_rx);
>  	atmel_uart_writel(port, ATMEL_US_IER,
>  			  ATMEL_US_ENDRX | ATMEL_US_TIMEOUT);
>  }

[Severity: Low]
Should ATMEL_US_IER only be written in an else branch when !budget did
not reschedule tasklet_rx?

When both 512-byte PDC buffers are full, the loop exits with budget =3D=3D =
0,
reschedules tasklet_rx, and still unmasks ATMEL_US_ENDRX |
ATMEL_US_TIMEOUT immediately.  Any pending or arriving ENDRX/TIMEOUT
event then fires a spurious atmel_interrupt() that takes port->lock,
masks ATMEL_US_IDR again, and redundantly reschedules the already-queued
tasklet_rx.

> @@ -1700,10 +1705,8 @@ static void atmel_tasklet_rx_func(struct tasklet_s=
truct *t)
>  							  tasklet_rx);
>  	struct uart_port *port =3D &atmel_port->uart;
> =20
> -	/* The interrupt handler does not take the lock */
> -	uart_port_lock(port);
> +	guard(uart_port_lock_check_sysrq_irqsave)(port);
>  	atmel_port->schedule_rx(port);
> -	uart_port_unlock(port);
>  }
> =20
>  static void atmel_tasklet_tx_func(struct tasklet_struct *t)
> @@ -1712,10 +1715,8 @@ static void atmel_tasklet_tx_func(struct tasklet_s=
truct *t)
>  							  tasklet_tx);
>  	struct uart_port *port =3D &atmel_port->uart;
> =20
> -	/* The interrupt handler does not take the lock */
> -	uart_port_lock(port);
> +	guard(uart_port_lock_irqsave)(port);
>  	atmel_port->schedule_tx(port);
> -	uart_port_unlock(port);
>  }

[Severity: Medium]
Does holding an irqsave port lock across schedule_rx() and schedule_tx()
regress hardirq latency across DMA and PDC work?

In atmel_rx_from_dma(), local hard IRQs are now masked across
dmaengine_tx_status() (where at_xdmac_tx_status() busy-waits on the
hardware DMA FIFO flush AT_XDMAC_CIS_FIS), two 4KB
dma_sync_single_for_cpu/device() cache syncs, and the flip-buffer copy.
Likewise, atmel_tx_dma() and atmel_tx_pdc() now run
dmaengine_prep_slave_sg() and 4KB dma_sync_single_for_device() sweeps
with hard IRQs disabled.

On UP systems, masking hard IRQs across atmel_rx_from_ring() also
prevents hardirq atmel_rx_chars() from preempting it, increasing the
risk of hardware ATMEL_US_OVRE overruns on 1-byte-RHR ports.

In addition, because atmel_startup() registers atmel_interrupt() with
IRQF_SHARED, taking guard(uart_port_lock)(port) before checking pending
adds unconditional port->lock contention to unrelated shared interrupts
(such as AT91 DBGU sharing the SYSC line with timer/RTC/PMC/WDT).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D7
