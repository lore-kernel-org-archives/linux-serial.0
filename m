Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657214;
	b=Unh5lwTrLfhFbkoZy8lIrHHc7RIwkCjFKyolWgg6L9em51EwZzmF/8NH47rTq6XfQkho
	 zyr8uiNRlDVrIMdHUmDgzFMm7PKHtJc9CEa1rchpFz2gPt+7opnH273qOJ39iywAb4rhI
	 YLfgKsoy3/Dh8IiLpT3R1gQ5AFksDUiKvzWQlxwyGKf3qz5IZ7XodKdzJCl1HX+DLJKZI
	 c80+lx+hYTV7GxnEtYttjDs7LgzNDRSKErAiWS+rE3Qv0QFGOHxGH3IcJC8tJfMNLnmmw
	 0XGpwEbNkaXXVr9cpTS9UtD0W67+A+LMk9YDTJxnlVgoUnFhTKwaDYpOFEwjUjlbTbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657214;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dUn/LIWqMkuHsbPhWGa5tIH6vbYhMuVJEAucxGAiuG0=;
	b=a4ZjkyZCDk3t8cizacx7A3RiDxrled6vL31FqCz6d0H7nHwN2YdcfIAyAj7Hz/MfA/9k
	 6UZ0QsZiSaujjO0gJSbps+K9F2UX6gQvatyYsM01gIQruwzyxof4H2JyYuMLrRsg4Vy8C
	 AWmwQD5bCyftyTu+42Al3FjlbEpDPD58L9pTInxNBIzKmM05BcWKUmBahgdqCtgqAFKV/
	 +dgvaJJEBvCPIOKyBjkKhrGA0lH53Rx5D+ovuK/M+oKIrWSsGASqozsc/ggaeIniG/6t/
	 lT5iPtjfw0SFStqH4iwfIZSpOpIwZh9pySG9k7hD79OV9+X53A0VDc05HlTv+BT70uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5n6bRCo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64261606A32D;
	Sat, 19 Dec 2026 05:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5n6bRCo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BA861F000D9;
	Sat, 19 Dec 2026 05:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797657213;
	bh=dUn/LIWqMkuHsbPhWGa5tIH6vbYhMuVJEAucxGAiuG0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P5n6bRCorsmRQ2h4O5kpquBPSC5ac2PoSv9TbF+yXos/AWHJ/3K0eRcFWagMnwYt2
	 xbZUm241JvFqmJy9unf+HOnLiLHXVcIHxKzFXBXtz/Q28/k/woWhKmdVZzXLi0uEOq
	 TVe7dX/yZE+6FNV6GNOPmdrDU2Nnzt1CBbmPajJGTKK+sDDZA8PFbKv0p7lQ6tp2QK
	 gLpunF676BYTi/WFm/26FVc32QbkLHjI8jE1OXmrhoABEGVB6QI4d6nJZujkxJ2LQr
	 O5IVuGr9v1gTifM1Z9TPMQyFMY2uM849Mlx2FiwGHzladpqycSOwxmoA2fMnSoxotF
	 uJauGjiRes1ag==
Message-ID: <sashiko-outbox-279033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 13/15] serial: 8250: retire canceled RX DMA before
 reusing the receive buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-13-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
 <20261218-submit-serial-8250-dma-cancel-v1-v18-13-02f62c3f636f@gmail.com>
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
Date: Sat, 19 Dec 2026 05:13:33 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] serial: 8250_omap: RX DMA flush drops data when pause races
  completion
- [High] serial: 8250: synchronize_rcu on every RX timeout demotes
  bursty RX to PIO
- [Medium] serial: 8250: dev_warn called under uart_port_lock in RX DMA
  paths
- [Medium] serial: 8250: dev_err_ratelimited called under uart_port_lock
  in TX flush
- [Medium] serial: 8250_omap: non-EFR2 RX DMA stays disarmed after
  timeout flush
- [Medium] serial: 8250_omap: K3 RX timeouts trigger full
  udma_synchronize() reset
- [Medium] serial: 8250_omap: unnecessary port lock on non-timeout IRQs
  in omap8250_irq()
- [Low] serial: 8250: live reconfiguration skips rx_pause_pending flush
  retry
- [Low] serial: 8250: shared ratelimit in serial8250_rx_dma_flush_work()
--

commit 1b69db6c7b04c93b04153469e1f3d71df037331a
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: retire canceled RX DMA before reusing the receive buffer

This commit defers reuse of the 8250 RX DMA buffer and channel after a
canceled transfer until a workqueue item synchronizes the DMA channel,
adding pause-retry and error-recovery handling across the generic,
DesignWare, and OMAP 8250 drivers.

Link: https://lore.kernel.org/r/20261109162135.906262-1-rrangel@chromium.or=
g/

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 7d7500e3d856f..d1db5a9d834a8 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> +static void serial8250_dma_synchronize(struct dma_chan *chan)

[ ... ]

> +	if (chan->device->device_synchronize)
> +		dmaengine_synchronize(chan);
> +	else
> +		/* A tasklet may have detached a completion before termination. */
> +		synchronize_rcu();
> +}

[Severity: High]
Does calling serial8250_dma_synchronize() on every RX timeout flush
demote bursty RX traffic to PIO on controllers without
device_synchronize?

Every short packet ending in UART_IIR_RX_TIMEOUT sets
dma->rx_terminating and queues rx_flush_work on system_freezable_wq.
On 8250 DMA providers that omit device_synchronize (such as dw_dmac,
pl330, and sun6i-dma), serial8250_dma_synchronize() falls back to a
blocking synchronize_rcu() grace period while serial8250_rx_dma()
returns -EIO.  This forces incoming bursts onto byte-by-byte hardirq
PIO (increasing RX FIFO overrun risk at high baud rates) and drives
continuous RCU grace periods.

[ ... ]

> +				dma->rx_terminating =3D true;
> +				dev_warn_ratelimited(p->port.dev,
> +						     "RX DMA pause timed out: %d; discarding pending data\n",
> +						     ret);

[Severity: Low]
As reported by Andy Shevchenko on v9 [1], does dev_warn_ratelimited()
here share a single static ratelimit state across all UART ports?

Because rx_pause_deadline already bounds a single port to at most one
timeout warning per second (five per five seconds, below the default
burst of ten), this never throttles one port and only suppresses
warnings when multiple ports stall in parallel, hiding which devices
dropped data.  Plain dev_warn() would report each port independently.

[ ... ]

> +		if (dma->rx_err)
> +			dev_warn(p->port.dev, "RX DMA failed, using PIO\n");
> +	}

[Severity: Medium]
Can calling dev_warn() and dev_warn_ratelimited() while holding
p->port.lock trigger a lockdep recursive-locking warning?

Both warnings in serial8250_rx_dma_flush_work() and the
dev_warn_ratelimited() in omap_8250_shutdown() run under
uart_port_lock_irqsave/irq.  Since all uart_port spinlocks share the
port_lock_key lockdep class, synchronous printk output on any legacy
uart_port serial console acquires the same class and holds local IRQs
disabled across console flushing.  Recording a flag under the lock
and logging after dropping it would avoid this.

[ ... ]

> @@ -251,15 +417,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
>  	return ret;
>  }
> =20
> -static void serial8250_dma_synchronize(struct dma_chan *chan)
> -{
> -	if (chan->device->device_synchronize)
> -		dmaengine_synchronize(chan);
> -	else
> -		/* A tasklet may have detached a completion before termination. */
> -		synchronize_rcu();
> -}
> -
>  static void serial8250_tx_dma_flush_work(struct work_struct *work)

[Severity: Medium]
Does serial8250_tx_dma_flush_work() (introduced in commit "serial:
8250: drain canceled TX DMA before reusing its buffer") have the same
locking issue?

drivers/tty/serial/8250/8250_dma.c:serial8250_tx_dma_flush_work() {
...
	scoped_guard(uart_port_lock_irqsave, &p->port) {
		if (dma->shutting_down)
			return;
		if (dma->tx_retry && dmaengine_terminate_async(dma->txchan)) {
			dev_err_ratelimited(p->port.dev, "retrying TX DMA termination\n");
...
}

Calling dev_err_ratelimited() under uart_port_lock_irqsave() also
hits the shared port_lock_key lockdep class when printk flushes to a
legacy uart_port console and holds IRQs off across console output.

[ ... ]

> +	if (dma->flush_rx_dma) {
> +		ret =3D dma->flush_rx_dma(p);
> +		if (ret)
> +			serial8250_rx_dma_recover(p);
> +		else
> +			dma->rx_terminating =3D true;
> +		queue_delayed_work(system_freezable_wq, &dma->rx_flush_work, 0);
> +		return ret;
> +	}

[Severity: High]
As reported by Raul E Rangel on v7 [2], can this bypass of the
rx_pause_pending retry path drop completed RX data and permanently
disable RX DMA on OMAP4/5/DRA7/AM57xx?

On non-OMAP34xx SoCs using omap-dma, omap_dma_pause() calls
omap_dma_stop(), which returns -EINVAL once hardware clears
CCR_ENABLE at transfer completion.  If omap_8250_rx_dma_flush() runs
before omap_dma_irq() updates completed_cookie, dmaengine_tx_status()
still reports DMA_IN_PROGRESS and omap_8250_rx_dma_flush() returns
-EINVAL without copying the buffer.

Treating that return as an immediate error sets dma->rx_err and
dma->rx_terminating, causing the pending __dma_rx_complete() callback
to return early and rx_flush_work to discard the completed payload
while leaving RX DMA disabled until reopen.

> +	if (dma->rx_pause_pending) {
> +		/* Suspend owns the last chance to collect a completed transfer. */
> +		if (p->port.suspended)
> +			return serial8250_rx_dma_try_flush(p);
> +		return -EAGAIN;
> +	}

[Severity: Low]
Does checking only p->port.suspended here discard pending RX DMA data
during live port reconfiguration?

Paths like uart_set_info() and uart_do_autoconfig() call
serial8250_do_shutdown() with serial8250_keep_rx() true but
port->suspended clear.  If dma->rx_pause_pending is set,
serial8250_rx_dma_flush() returns -EAGAIN and serial8250_do_shutdown()
immediately sets shutting_down, preventing rx_flush_work from
collecting an already-completed transfer before release.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/825=
0/8250_omap.c
> index b3eb78d870a50..9381be0e39a7c 100644
> --- a/drivers/tty/serial/8250/8250_omap.c
> +++ b/drivers/tty/serial/8250/8250_omap.c

[ ... ]

> +	if (priv->habit & UART_RX_TIMEOUT_QUIRK) {
> +		guard(uart_port_lock)(port);
> +		omap8250_rx_timeout_quirk(up, iir);
>  	}

[Severity: Medium]
Does omap8250_irq() now acquire port->lock unconditionally on every
non-DMA interrupt on TI K3 SoCs?

omap8250_rx_timeout_quirk() immediately returns if (iir &
UART_IIR_RX_TIMEOUT) !=3D UART_IIR_RX_TIMEOUT, so every TX, normal RX,
modem, or spurious interrupt on K3 PIO UARTs and serial consoles pays
for an extra spinlock acquire/release.  Checking the local iir before
taking port->lock would avoid the extra lock contention.

[ ... ]

> +	/* Completion status can precede callback retirement in the provider. */
> +	ret =3D dmaengine_terminate_async(chan);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does unconditionally terminating the channel here trigger a full UDMA
channel and ring reset on every TI K3 RX timeout?

Even when status is already DMA_COMPLETE, omap_8250_rx_dma_flush()
calls dmaengine_terminate_async() and serial8250_rx_dma_flush()
schedules rx_flush_work, which runs udma_synchronize()
(udma_reset_chan() and udma_reset_rings()).  While the work item and
hardware reset run, dma->rx_terminating stays set and
am654_8250_handle_rx_dma() demotes arriving bursts to PIO.

[ ... ]

> @@ -1266,8 +1273,17 @@ static u16 omap_8250_handle_rx_dma(struct uart_825=
0_port *up, u8 iir, u16 status
>  {
>  	if ((status & (UART_LSR_DR | UART_LSR_BI)) &&
>  	    (iir & UART_IIR_RDI)) {
> +		bool running =3D serial8250_rx_dma_running(up);
> +
>  		if (handle_rx_dma(up, iir)) {
> -			status =3D serial8250_rx_chars(up, status);
> +			/*
> +			 * DMA may have drained the last byte. Refresh DR, but
> +			 * retain errors cleared by the IRQ handler's LSR read.
> +			 */
> +			if (running)
> +				status =3D serial_lsr_in(up) | (status & UART_LSR_BRK_ERROR_BITS);
> +			if (status & (UART_LSR_DR | UART_LSR_BI))
> +				status =3D serial8250_rx_chars(up, status);
>  			omap_8250_rx_dma(up);
>  		}
>  	}

[Severity: Medium]
Does this leave RX DMA disarmed after an RX timeout flush on non-EFR2
OMAP UARTs (such as AM335x and OMAP4)?

handle_rx_dma() calls serial8250_rx_dma_flush(), which clears
rx_running and sets rx_terminating, so the immediate
omap_8250_rx_dma() call always fails with -EIO.  When rx_flush_work
later runs, both rx_running and rx_pause_pending are clear, so
restore_rx is false and the worker exits without re-arming DMA.

The next UART_IIR_RDI then returns true from handle_rx_dma() and
drains the incoming burst via serial8250_rx_chars() in PIO before DMA
is finally re-armed.

[1] https://lore.kernel.org/r/auoa8OWBxqaQuKRq@ashevche-desk.local
[2] https://lore.kernel.org/r/20261028204847.3471382-3-rrangel@chromium.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-submit-ser=
ial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com?part=3D13
