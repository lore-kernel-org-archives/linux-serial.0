Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409944;
	b=t4ABfFyHV8+wUTLCpb1kKyP0KNDkm5qptV/YP1rRIF8sveHzAfB7Aj4++F2mCZAYGH8W
	 nxNt4XaEf0eKOO601ytvekLZL2AxzGu0zKf9DLQCiXsdF3n6DM5tsS9/w9vFQgNA9Jnv+
	 QTKYU9ZmJ9kOo01gmlG1mMhEVKP/bN2DG4TvQwi8dKEI8U6RzDzdLaDBjirArxqs75+3O
	 T/dZyjt4GpAp5SuzI1VkIcrFPNvFUoAllQc9lGuXcrLjVvpXVyDqpfJoCw8AR6jJ/rSyd
	 L5Oe6Z+AdvDWOx79r4f9ydZ643TjooI7jkB+TEXNutreZU+Grgr65kff/g0ReA8wWXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pB6B9x1AbX1a3UGykO0AGQrb42nFGRJUbreHwDWTYJs=;
	b=JcKzcW8a4giER6Zf1dg4RDU7UfuDXUzvRV4mFh708DKk06cUjl2Lo0iU6Us6n6vaHen9
	 RLByz8ooCfmASPCy+xVDEd29JS4fqxSmYVTBcymMT9HGFR8/qw0LO8+gw3dim345TZGsa
	 hgJGC5Vhq8TBsciFgUgzZaqiMyJ07ctf1nMNe7zo2l5vD0RlreT2iFNCAJcBauOAEm9lx
	 EwuWYVVNzEKUL2os2IMEK2DlUUVBxYXyPCN0qGYV3LhGBakxCdnvhbFTWL6JB7TY3bE7X
	 tH1kiuPa/xQsN2lpIuq3v/jLRZgVU6yG2hv/Pq0QR6dgsWF0+z3azkALR4AvHO2PfKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LE8wiQwu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0915606A31F;
	Wed, 16 Dec 2026 08:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LE8wiQwu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CF801F00936;
	Wed, 16 Dec 2026 08:32:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409943;
	bh=pB6B9x1AbX1a3UGykO0AGQrb42nFGRJUbreHwDWTYJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LE8wiQwu6VCC2c2185PoPLs5isBv1XNdu9A4dq33KZnsIfDL5qIwMIjDz5b3NoirM
	 xjhmVzMGjyv+qoeGnFUzQ2ivH3T/vt9Gwz8txPc8PWDA/x1FyRPYtJZ+IDsx77CMH0
	 iJs6QscQFkjqlc7jDAi7rXTXeeL94zDCQx/WAmNz0JIjMVm+7VyRfX1zb8ShVSpgs0
	 pjpuO+s1lUv2TYYqwG+jrOFCCKq7dzqdFBOCaka9BYz69mjbClU1UqAB0wBbETTx5H
	 tfPM8hxdV4/RWrO53LR69YMwfbf4ch6wEyj8fg8d1vNcr/96dZ6/Rk+gcbZ9CF8/+h
	 8F6mfS+pGI5Mw==
Message-ID: <sashiko-outbox-272517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 7/9] serial: 8250: retire canceled RX DMA before
 reusing the receive buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-7-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
 <20261215-submit-serial-8250-dma-cancel-v1-v17-7-24b663105f8d@gmail.com>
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
Date: Wed, 16 Dec 2026 08:32:22 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] serial: 8250: RLSI FIFOE soft lockup in
  serial8250_handle_irq_locked()
- [Medium] serial: 8250: serial8250_out_IER() leaves
  AMBARELLA_UART_IER_ETOI unmasked
- [Medium] serial: 8250: normal RX DMA flush queues system_long_wq and
  demotes to PIO
- [Medium] serial: 8250_dw: silent baud-rate and LCR drop during RX DMA
  recovery
- [Medium] serial: 8250_dw: RZN1_UART_RDMACR left enabled on PIO
  fallback and flush
- [Medium] serial: 8250: broken FIFO reset guard in
  serial8250_em485_stop_tx()
- [Medium] serial: 8250: rx_flush_work on non-freezable wq runs across
  system suspend
- [Low] serial: 8250: redundant port lock cycle in
  serial8250_rx_dma_flush_work()
--

commit a01ef5ef2c244274e5a28112fe3edfef41f45395
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: retire canceled RX DMA before reusing the receive buffer

This commit defers reuse of the 8250 RX DMA receive buffer until a
worker on system_long_wq has drained canceled callbacks or completed
synchronous channel termination after pause or DMA errors.  It also
masks RX interrupts during recovery via serial8250_out_IER() and
updates shutdown, DesignWare, and RS-485 paths to coordinate with the
new RX DMA state flags.

Link: https://lore.kernel.org/r/20261109162135.906262-1-rrangel@chromium.or=
g/

> diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/825=
0.h
> index 56b139bd43c55..47c5fd704af44 100644
> --- a/drivers/tty/serial/8250/8250.h
> +++ b/drivers/tty/serial/8250/8250.h

[ ... ]

> @@ -148,6 +158,30 @@ static inline void serial_out(struct uart_8250_port =
*up, int offset, int value)
>  	up->port.serial_out(&up->port, offset, value);
>  }
> =20
> +static inline bool serial8250_rx_dma_running(struct uart_8250_port *up)
> +{
> +	return up->dma && up->dma->rx_running;
> +}
> +
> +static inline bool serial8250_rx_dma_recovering(struct uart_8250_port *u=
p)
> +{
> +	return up->dma &&
> +	       (up->dma->rx_pause_pending ||
> +		((up->dma->rx_err || up->dma->rx_running) && up->dma->rx_terminating));
> +}
> +
> +/* Keep the desired enables in up->ier while RX DMA recovery masks hardw=
are. */
> +static inline void serial8250_out_IER(struct uart_8250_port *up, u8 ier)
> +{
> +	lockdep_assert_held_once(&up->port.lock);
> +
> +	if (up->dma && up->dma->shutting_down)
> +		ier =3D 0;
> +	else if (serial8250_rx_dma_recovering(up))
> +		ier &=3D ~(UART_IER_RDI | UART_IER_RLSI | UART_IER_RTOIE);
> +	serial_out(up, UART_IER, ier);
> +}

[Severity: Medium]
Does serial8250_out_IER() leave AMBARELLA_UART_IER_ETOI (BIT(5)) unmasked
during RX DMA recovery?

On Ambarella CV75 UARTs, dw8250_ier_mask_startup() sets
AMBARELLA_UART_IER_ETOI in up->ier for RX timeout interrupts.  While
rx_flush_work sleeps retrying pause or termination,
serial8250_handle_irq_locked() sets skip_rx =3D true without draining the
FIFO, so leaving ETOI enabled can cause a continuous RX timeout interrupt
storm for up to a second (or indefinitely if termination fails) and starve
rx_flush_work.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 18c7f53eba655..d53ee4d525d45 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> +static bool serial8250_rx_dma_retry_flush(struct uart_8250_port *p, ktim=
e_t start,
> +					int *timeout_error)
> +{
> +	struct uart_8250_dma *dma =3D p->dma;
> +	int ret;
> +
> +	guard(uart_port_lock_irqsave)(&p->port);
> +
> +	*timeout_error =3D 0;
> +	/* Shutdown cancels this work and drains both DMA channels. */
> +	if (dma->shutting_down)
> +		return false;
> +	/* Serialize reset with completion and shutdown notifications. */
> +	WRITE_ONCE(dma->rx_pause_wakeup, false);
> +	if (!dma->rx_pause_pending || dma->rx_terminating)
> +		return false;
> +
> +	ret =3D serial8250_rx_dma_try_flush(p);
> +	if (!dma->rx_pause_pending || dma->rx_terminating)
> +		return false;
> +	if (ktime_ms_delta(ktime_get(), start) < 1 * MSEC_PER_SEC)
> +		return true;
> +
> +	dma->rx_terminating =3D true;
> +	*timeout_error =3D ret;
> +	return false;
> +}
> +
> +static void serial8250_rx_dma_flush_work(struct work_struct *work)
> +{
> +	struct uart_8250_dma *dma =3D container_of(work, struct uart_8250_dma, =
rx_flush_work);
> +	struct uart_8250_port *p =3D dma->port;
> +	unsigned int delay_us =3D 1 * USEC_PER_MSEC;
> +	ktime_t start =3D ktime_get();
> +	bool recover, restore_rx, fallback;
> +	int timeout_error;
> +
> +	guard(serial8250_rpm)(p);
> +
> +	while (serial8250_rx_dma_retry_flush(p, start, &timeout_error)) {
> +		/* Notifications also cover completion or shutdown before sleeping. */
> +		wait_event_hrtimeout(dma->rx_pause_wait, READ_ONCE(dma->rx_pause_wakeu=
p),
> +				     ns_to_ktime(delay_us * NSEC_PER_USEC));
> +		delay_us =3D min(delay_us * 2, 1 * USEC_PER_SEC);
> +	}
> +
> +	scoped_guard(uart_port_lock_irqsave, &p->port) {
> +		if (dma->shutting_down)
> +			return;
> +		recover =3D dma->rx_err || (dma->rx_running && dma->rx_terminating);
> +		fallback =3D dma->rx_err;
> +	}

[Severity: Low]
Can serial8250_rx_dma_flush_work() avoid the redundant back-to-back port
lock cycle on normal flushes?

On every clean RX timeout flush, serial8250_rx_dma_retry_flush() acquires
and releases p->port.lock only to see rx_terminating is true and return
false, and serial8250_rx_dma_flush_work() immediately re-acquires
p->port.lock to snapshot recover and fallback.  Folding the initial check
and snapshot into one critical section avoids that extra lock cycle against
concurrent PIO interrupts.

Holding guard(serial8250_rpm)(p) across the entire worker also keeps
runtime PM active across dmaengine_synchronize() and the retry sleeps,
unlike serial8250_tx_dma_flush_work() which acquires it only when register
access is needed.

[ ... ]

> @@ -246,16 +425,26 @@ int serial8250_rx_dma(struct uart_8250_port *p)
>  	return 0;
>  }
> =20
> -void serial8250_rx_dma_flush(struct uart_8250_port *p)
> +int serial8250_rx_dma_flush(struct uart_8250_port *p)
>  {
>  	struct uart_8250_dma *dma =3D p->dma;
> +	int ret;
> =20
> -	if (!dma || !dma->rxchan || !dma->rx_running)
> -		return;
> +	lockdep_assert_held_once(&p->port.lock);
> =20
> -	dmaengine_pause(dma->rxchan);
> -	__dma_rx_complete(p, true);
> -	dmaengine_terminate_async(dma->rxchan);
> +	if (!serial8250_rx_dma_running(p))
> +		return 0;
> +	/* A late interrupt must not hand a still-active receiver to PIO. */
> +	if (dma->shutting_down)
> +		return -ESHUTDOWN;
> +	if (dma->rx_terminating)
> +		return -EIO;
> +	if (dma->rx_pause_pending)
> +		return -EAGAIN;
> +
> +	ret =3D serial8250_rx_dma_try_flush(p);
> +	queue_work(system_long_wq, &dma->rx_flush_work);
> +	return ret;
>  }

[Severity: Medium]
Will queueing every clean RX timeout flush onto system_long_wq demote
high-baud packetized serial workloads to hardirq PIO?

Because serial8250_rx_dma_try_flush() unconditionally sets
dma->rx_terminating =3D true, any burst arriving while rx_flush_work waits =
on
normal-priority system_long_wq fails serial8250_rx_dma() with -EIO and
falls back to PIO, increasing IRQ rate and FIFO overrun risk when packets
are smaller than dma->rx_size.  On DMA providers without a
device_synchronize callback (such as dw_dma, sun6i-dma, and pl330),
dmaengine_synchronize() is a no-op, so clean flushes pay this workqueue
round-trip and PIO demotion with no synchronization benefit.

[Severity: Medium]
Can rx_flush_work execute against suspended DMA hardware across system
suspend because system_long_wq is not freezable?

On wakeup-enabled serial ports, uart_suspend_port() returns early without
calling ops->shutdown() or cancel_work_sync(&dma->rx_flush_work) (and glue
drivers such as 8250_lpss, 8250_mid, and 8250_lpc18xx do not call
serial8250_suspend_port() at all).  If rx_flush_work is queued or sleeping
in wait_event_hrtimeout() when the DMA controller suspends and gates its
clocks (for example in dw_suspend_late()), it can still invoke
dmaengine_*() and UART IER writes on suspended hardware.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/=
8250_dw.c
> index 76fdb1d9272f8..8fd8c65f98f9c 100644
> --- a/drivers/tty/serial/8250/8250_dw.c
> +++ b/drivers/tty/serial/8250/8250_dw.c
> @@ -117,6 +117,10 @@ static int dw8250_pause_dma(struct uart_8250_dma *dm=
a)
>  	if (!dma)
>  		return 0;
> =20
> +	/* The RX worker owns pause and termination until the FIFO is safe. */
> +	if (dma->rx_running && (dma->rx_terminating || dma->rx_pause_pending))
> +		return -EBUSY;
> +
>  	/* A cancelled transfer may still write to THR until synchronized. */
>  	if (dma->tx_terminating && !dma->tx_paused_for_flush)
>  		return -EBUSY;

[Severity: Medium]
Can returning -EBUSY here cause dw8250_set_termios() to silently drop
baud-rate and LCR updates during RX DMA recovery?

When dw8250_pause_dma() returns -EBUSY during the rx_pause_pending or
rx_terminating recovery window, dw8250_idle_enter() fails and
dw8250_set_divisor() returns silently without writing DLL, DLH, or DLF
(and dw8250_check_lcr() similarly abandons LCR writes).  Because
dw8250_set_termios() has already updated d->clk and p->uartclk and
serial8250_do_set_termios() still encodes the requested baud rate,
userspace sees success while hardware stays at a mismatched clock/divisor
rate with no deferred re-application after recovery finishes.

[ ... ]

> @@ -498,7 +506,9 @@ static int dw8250_handle_irq(struct uart_port *p)
>  	}
> =20
>  	/* Manually stop the Rx DMA transfer when acting as flow controller */
> -	if (quirks & DW_UART_QUIRK_IS_DMA_FC && up->dma && up->dma->rx_running =
&& rx_timeout) {
> +	if ((quirks & DW_UART_QUIRK_IS_DMA_FC) && rx_timeout &&
> +	    serial8250_rx_dma_running(up) &&
> +	    !up->dma->rx_terminating && !up->dma->rx_pause_pending) {
>  		status =3D serial_lsr_in(up);
> =20
>  		if (status & (UART_LSR_DR | UART_LSR_BI)) {

[Severity: Medium]
On Renesas RZ/N1 (DW_UART_QUIRK_IS_DMA_FC), is RZN1_UART_RDMACR left
enabled when RX DMA stops outside an RX timeout interrupt?

dw8250_prepare_rx_dma() sets RZN1_UART_xDMACR_DMA_EN in RZN1_UART_RDMACR,
and this block in dw8250_handle_irq() is the only place that clears it.
When DMA_ERROR in dma_rx_complete() latches PIO fallback, or when
serial8250_rx_dma_flush() runs on an RLSI/RDI interrupt or during
serial8250_do_shutdown(), RZN1_UART_RDMACR is never cleared and remains
enabled in hardware for the rest of the session.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 8a6ebde2ca023..b26a722520af3 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> @@ -1318,7 +1318,9 @@ void serial8250_em485_stop_tx(struct uart_8250_port=
 *p, bool toggle_ier)
>  	 * Enable previously disabled RX interrupts.
>  	 */
>  	if (!(p->port.rs485.flags & SER_RS485_RX_DURING_TX)) {
> -		serial8250_clear_and_reinit_fifos(p);
> +		/* The console clears its own IER and never uses DMA. */
> +		if (!toggle_ier || !serial8250_rx_dma_recovering(p))
> +			serial8250_clear_and_reinit_fifos(p);

[Severity: Medium]
Should this FIFO reset check serial8250_rx_dma_running(p) instead of
serial8250_rx_dma_recovering(p), and defer the clear when skipped?

serial8250_em485_start_tx() calls serial8250_stop_rx(), which only masks
RX interrupts and leaves an active RX DMA transfer running, so
serial8250_rx_dma_recovering(p) is false and the FIFO can still be reset
underneath active DMA.  Conversely, when recovery skips the reset here,
serial8250_rx_dma_flush_work() unmasks RX interrupts without a deferred
FIFO clear, leaving half-duplex RS-485 TX echo bytes to be delivered as
spurious received data.

[ ... ]

> @@ -1857,15 +1858,22 @@ void serial8250_handle_irq_locked(struct uart_por=
t *port, unsigned int iir)
> =20
>  	lockdep_assert_held_once(&port->lock);
> =20
> +	if (up->dma && up->dma->shutting_down)
> +		return;
> +
>  	status =3D serial_lsr_in(up);
> =20
>  	/*
>  	 * Recover from no-data-ready and FIFO error condition to avoid getting
>  	 * stuck in the ISR.
>  	 */
> -	if (!(status & UART_LSR_DR) && (status & UART_LSR_FIFOE))
> +	if (!(status & UART_LSR_DR) && (status & UART_LSR_FIFOE) &&
> +	    !serial8250_rx_dma_running(up))
>  		serial8250_clear_and_reinit_fifos(up);

[Severity: High]
Does gating the FIFOE reset on !serial8250_rx_dma_running(up) reintroduce
the RLSI soft lockup fixed by commit 0c6bf45e5a34 ("serial: 8250: fix
possible ISR soft lockup")?

During normal active RX DMA (rx_running =3D=3D 1), UART_IER_RLSI remains
unmasked.  When !(status & UART_LSR_DR) && (status & UART_LSR_FIFOE)
occurs, this skips serial8250_clear_and_reinit_fifos(up), and because
neither UART_LSR_DR nor UART_LSR_BI is set, handle_rx_dma() is skipped as
well.  Nothing clears UART_LSR_FIFOE, flushes RX DMA, or masks
UART_IER_RLSI, so the level-triggered interrupt immediately re-fires in an
infinite hardirq loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com?part=3D7
