Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656864;
	b=ByR21UaT1710Vq5bXsVwVUVWyk7IdUIYcN/Zu9rMtvZG01tPUsHq8e6hV2tqDBFVG4lL
	 rQey14SZNQ7gJb0s2CIXwQO0rICGANlgMEf8VaI7vec7Iv0/N06XM02awe/lq5Cr61FMs
	 1H0rjjLpvUnKPGPYNRptnJqHn4C9NRBJRsXyM3VK2ZNOL5Lnmy/ZUuzNYXb/bCjAEPj03
	 RM14UeTe5dva3uTPVKi+g+aqulgE9C3CBA5Vn9Ajc76HdVfxLZ4Vq48mt5uKE1oXVj7DU
	 7mkFF8rB17RlW1ZhDEoo63Jw6xqwiT2Udj+KRkdxeKPk6ZFoakzNZ0ko155oz/AOFBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2eeTi2gkvCioewa9Kc9HB4eMXeUDeyUlIctMs7kf2xI=;
	b=VaVBd+q6+xVlEn82mYVZglbgtuZyr7FT1B2T6QCLuXy1UY6+nK0n7/UvJTxFOXaHtPEy
	 Q215BDB7WmPDZqcC+hIx9T7QKLolFA2b+mzsVHOzwvM/YJCvP7QOQmCk//z5rxCP50zVd
	 80jP2wbypaegEmVnQuedlAgNSswo6nvl8yri+cxV55h08Pp+HKg6STnrvZ1QoCsnaC8zw
	 5IZoy9oCMJJycMGqTm2xJMLJ97ykYLTahSDBNRHrhlXnrBb8ZvuuHdyX0ptpFC9G0e6H6
	 7g5wNpc5mIIXfa5wB5Pa/PG4sTvH/vxU/Pm9EXTGfLDkC+dTOrPShdUd6YEPDXvw1CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bx51GICy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6FF606A32D;
	Sat, 19 Dec 2026 05:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bx51GICy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 173551F000D9;
	Sat, 19 Dec 2026 05:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656864;
	bh=2eeTi2gkvCioewa9Kc9HB4eMXeUDeyUlIctMs7kf2xI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bx51GICyd3mW6l2c5RqekYWDhLy8LWEW27d9+6/siBPmX34XNMzbNTD+YH+6/tpb/
	 l+5PAWwMvkUV42LrPm4fOrSlyElgtvWmYX3I+opWYUIULdemcqSALh/uGyL+mTSiiO
	 OHjS+fxRXoGIHX/c7NtpgjmrP1h/vQVCJhS/G5YBBrGYkugyLjt/1eJjGJ3Q6BAEs8
	 HBJQSNnuDQQ/akjJFHwVA6Lxg13D+5waY3zBqbrU/Bv1OcYoI9xDRrAGH8YhTzHueT
	 aXP3h9B+cx68/VJf22QzylBpMT3xoKyyipvhl96RHR8X++Vyruu0x//7nrupyOQvXG
	 4vD7BwYFYBtRw==
Message-ID: <sashiko-outbox-279031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 12/15] serial: 8250: drain canceled TX DMA before
 reusing its buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-12-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
 <20261218-submit-serial-8250-dma-cancel-v1-v18-12-02f62c3f636f@gmail.com>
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
Date: Sat, 19 Dec 2026 05:07:43 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] serial: 8250: deferred set_termios() breaks tcsetattr() and
  glitches DTR/RTS
- [Medium] serial: 8250: synchronize_rcu() fallback misses queued DMA
  tasklets
- [Medium] serial: 8250: synchronize_rcu() fallback stalls TX flush on
  DMA providers
- [Medium] serial: 8250: tx_flush_work re-runs DMA sync on 10ms termios
  replay retries
- [Medium] serial: 8250: sticky dma->shutting_down skips set_termios()
  on closed ports
- [Low] serial: 8250: serial8250_tx_dma_flush() gates pause on
  p->rs485_start_tx
- [Low] serial: 8250: uart_set_info() misses uart_update_b0() on
  deferred B0 fallback
--

commit dc285eecc934ed51c062225197a3ea665721d2f7
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: drain canceled TX DMA before reusing its buffer

This commit extends asynchronous TX DMA flush synchronization to all 8250
DMA ports, switches the transmit FIFO to a spare buffer while cancellation
drains, and defers conflicting termios updates for replay once the DMA
channel is quiescent.

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 00cbccf0539e3..7d7500e3d856f 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> @@ -170,17 +251,56 @@ int serial8250_tx_dma(struct uart_8250_port *p)
>  	return ret;
>  }
> =20
> +static void serial8250_dma_synchronize(struct dma_chan *chan)
> +{
> +	if (chan->device->device_synchronize)
> +		dmaengine_synchronize(chan);
> +	else
> +		/* A tasklet may have detached a completion before termination. */
> +		synchronize_rcu();
> +}

[Severity: Medium]
As reported by Raul E Rangel on v1 [1], does the synchronize_rcu() fallback
actually drain a queued completion tasklet on DMA providers without
device_synchronize?

synchronize_rcu() waits for tasklets already running in softirq context,
but not for a tasklet deferred to ksoftirqd (for example under softirq load
or threadirqs).  On dw_dma (drivers/dma/dw/core.c), dwc_terminate_all()
does not clear RAW.XFER or kill dw->tasklet:

CPU0                                CPU1
                                    dw_dma_interrupt() (xfer 1)
                                      tasklet_schedule(&dw->tasklet)
                                      (deferred to ksoftirqd/1)
serial8250_tx_dma_flush()
  dwc_terminate_all()
    dwc_chan_disable()
serial8250_tx_dma_flush_work()
  synchronize_rcu()
  dma->tx_terminating =3D false
  serial8250_tx_dma_restart()
                                    ksoftirqd/1: dw_dma_tasklet()
                                      reads stale RAW.XFER
                                      dwc_complete_all()  <-- aborts xfer 2
                                      serial8250_tx_dma_callback()

When the deferred tasklet runs, it sees the stale RAW.XFER bit, forcibly
disables the channel mid-transfer, and invokes serial8250_tx_dma_callback()
while tx_terminating is false, advancing xmit_fifo past unsent bytes and
silently losing TX data.

[Severity: Medium]
Does falling back to synchronize_rcu() here stall every active TX DMA flush
across a full RCU grace period on providers without device_synchronize?

Common 8250 DMA engines including dw_dma, pl330, and sun6i-dma do not
implement device_synchronize.  Because serial8250_tx_dma_flush() now queues
tx_flush_work with dma->tx_terminating set on all DMA ports, every flush
blocks new TX submissions, serial8250_tx_empty(), and port close or suspend
for tens of milliseconds waiting on a global synchronize_rcu().

> +
>  static void serial8250_tx_dma_flush_work(struct work_struct *work)
>  {
> -	struct uart_8250_dma *dma =3D container_of(work, struct uart_8250_dma, =
tx_flush_work);
> +	struct uart_8250_dma *dma =3D container_of(to_delayed_work(work), struc=
t uart_8250_dma,
> +						 tx_flush_work);
>  	struct uart_8250_port *p =3D dma->port;
> +	bool replay;
> +
> +	/* A failed stop may have discarded the descriptor and its callback. */
> +	scoped_guard(uart_port_lock_irqsave, &p->port) {
> +		if (dma->shutting_down)
> +			return;
> +		if (dma->tx_retry && dmaengine_terminate_async(dma->txchan)) {
> +			dev_err_ratelimited(p->port.dev, "retrying TX DMA termination\n");
> +			schedule_delayed_work(&dma->tx_flush_work, msecs_to_jiffies(100));
> +			return;
> +		}
> +		dma->tx_retry =3D false;
> +	}
> =20
> -	dmaengine_synchronize(dma->txchan);
> +	serial8250_dma_synchronize(dma->txchan);
> +
> +	/* Keep TX fenced, but DLAB is safe once the channel is quiescent. */
> +	scoped_guard(uart_port_lock_irqsave, &p->port) {
> +		if (dma->shutting_down)
> +			return;
> +		dma->tx_paused_for_flush =3D true;
> +		replay =3D dma->termios_pending;
> +	}
> +	if (replay && !uart_try_reapply_termios(&p->port)) {
> +		schedule_delayed_work(&dma->tx_flush_work, msecs_to_jiffies(10));
> +		return;
> +	}

[Severity: Medium]
Why does serial8250_tx_dma_flush_work() re-run serial8250_dma_synchronize()
on every 10ms retry when uart_try_reapply_termios() returns false?

Once the channel is synchronized and dma->tx_paused_for_flush is set,
dma->tx_terminating prevents any new TX DMA transfer from starting.
Skipping synchronization on retry avoids paying another full
synchronize_rcu() grace period on each 10ms backoff while TX stays fenced.

[ ... ]

> @@ -189,57 +309,31 @@ void serial8250_tx_dma_flush(struct uart_8250_port =
*p)
>  {
>  	struct uart_8250_dma *dma =3D p->dma;
>  	bool paused;
> -	int ret;

[ ... ]

> +	/* Keep the divisor latch accessible while cancellation drains. */
> +	paused =3D p->rs485_start_tx && !dmaengine_pause(dma->txchan);

[Severity: Low]
Should dmaengine_pause() still be gated on p->rs485_start_tx now that DLAB
protection during flush applies to all DMA ports?

DesignWare UARTs with hardware RS-485 support (dw8250_setup_port()), as
well as 8250_lpss, 8250_mid, and 8250_lpc18xx, leave p->rs485_start_tx
NULL.  On those ports tx_paused_for_flush stays false throughout
cancellation even when the DMA channel supports pause, forcing concurrent
set_termios() calls onto the deferred replay path and causing
dw8250_idle_enter() to return -EBUSY.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 40b831fd1d0c9..47396cca52fa9 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c
> @@ -2792,6 +2792,57 @@ static unsigned int serial8250_get_baud_rate(struc=
t uart_port *port,
>  	return uart_get_baud_rate(port, termios, old, min, max);
>  }
> =20
> +/*
> + * Check before a variant changes its clock or CTS mode. Flushing the FI=
FO
> + * still switches buffers immediately, but delay cancellation until the
> + * variant has finished programming the divisor. Otherwise a failed stop
> + * can leave an unpaused DMA transfer targeting the divisor latch.
> + */
> +static bool serial8250_begin_termios(struct uart_8250_port *up,
> +				    const struct ktermios **old)
> +{
> +	struct uart_8250_dma *dma =3D up->dma;
> +
> +	if (!dma)
> +		return true;
> +
> +	guard(uart_port_lock_irqsave)(&up->port);
> +	if (dma->shutting_down)
> +		return false;

[Severity: Medium]
Can a sticky dma->shutting_down cause serial8250_set_termios() to silently
skip programming a closed port?

Non-OMAP 8250 DMA drivers keep up->dma non-NULL across open/close cycles.
serial8250_do_shutdown() sets dma->shutting_down =3D true and
serial8250_release_dma() leaves it set until a later startup() calls
serial8250_request_dma().  After a port has been opened and closed once, a
closed-port caller such as uart_poll_init() -> uart_set_options() (used by
kgdboc) silently skips hardware programming while reporting success.
Clearing dma->shutting_down and dma->termios_pending once
serial8250_release_dma() finishes tearing down the channels would prevent
this.

> +	/* A pending full update will also pick up the new UART clock. */
> +	if (!old && dma->termios_pending)
> +		return false;
> +	if (dma->tx_terminating && !dma->tx_paused_for_flush) {
> +		/* Later requests replace settings that were never programmed. */
> +		if (!dma->termios_pending)
> +			dma->old_termios_valid =3D false;
> +		if (old && *old && !dma->old_termios_valid) {
> +			dma->old_termios =3D **old;
> +			dma->old_termios_valid =3D true;
> +		}
> +		dma->termios_pending =3D true;
> +		return false;
> +	}

[Severity: High]
Does deferring serial8250_set_termios() break synchronous tcsetattr() /
tcgetattr() semantics and glitch DTR/RTS on the wire?

When serial8250_begin_termios() returns false, serial8250_set_termios()
skips baud validation and hardware programming, yet
uart_change_line_settings() immediately updates UPSTAT_CTS_ENABLE and
hw_stopped against stale UPSTAT_AUTOCTS, uart_set_termios() calls
uart_update_b0() on the unvalidated termios, and TCSETS returns 0.  An
immediate tcgetattr() then observes unvalidated settings while hardware
still uses the old configuration until uart_try_reapply_termios() mutates
tty->termios asynchronously.

If the port is at B0 and userspace requests an unsupported baud rate,
uart_set_termios() asserts DTR and RTS immediately, and deferred replay
later restores B0 and drops them again, pulsing the modem lines.  Keeping
only the first dma->old_termios across consecutive deferred requests also
mis-resolves fallbacks: B0 -> valid B115200 -> unsupported baud falls back
to B0 and unexpectedly hangs up the port.  Waiting synchronously for TX DMA
cancellation in set_termios() would preserve POSIX semantics without
deferring validation across serial_core.

> +	if (dma->termios_pending && dma->old_termios_valid)
> +		*old =3D &dma->old_termios;
> +	dma->setting_termios =3D true;
> +	return true;
> +}
> +
> +static void serial8250_end_termios(struct uart_8250_port *up)
> +{
> +	struct uart_8250_dma *dma =3D up->dma;
> +
> +	if (!dma)
> +		return;
> +
> +	guard(uart_port_lock_irqsave)(&up->port);
> +	dma->setting_termios =3D false;
> +	dma->termios_pending =3D false;
> +	if (dma->tx_flushed && dma->tx_running)
> +		serial8250_tx_dma_flush(up);
> +}

[Severity: Low]
Can a racing TIOCSSERIAL ioctl consume termios_pending and leave DTR and
RTS asserted when baud validation restores B0?

After a deferred tcsetattr() from B0 to an unsupported baud raises DTR and
RTS in uart_set_termios(), uart_set_info() can run once tx_paused_for_flush
becomes true and before uart_try_reapply_termios() acquires the locks.
serial8250_begin_termios() then substitutes the saved B0 old_termios and
serial8250_end_termios() clears termios_pending, so uart_set_info()
reverts tty->termios to B0 via uart_change_line_settings() without calling
uart_update_b0(), leaving DTR and RTS asserted.

[1] https://lore.kernel.org/r/20261022152019.1621716-1-rrangel@chromium.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-submit-ser=
ial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com?part=3D12
