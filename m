Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999390;
	b=g2CxuoJJah/scKpAUeioy3wahoJ4lzyMKMyfUxqmasuyfA/3iFeD8eJQmEZC4iOXXNUM
	 XC+ce6Egtg3Z05+2LgYWij9sVBIvYIX1LK40wX5+PJQgeLt7AtsJAPG+D/MatZA2fYppt
	 MSoj4rwCNootN94pzs+2yAeopVmO3IVQKrW4DeNwiTjNXaUrPZDs1Nrs2a93KcZHJjBE8
	 D1kCOV4LDMNOGPZeoXkhaHTALHoubuzpErVRnpVDz5XdQJbwRmBm5Im7QF3U4QWHu6F7J
	 dgMft/3Jlwzh3gG7IP8k9NT9OSZnJ6dOUd46/WyKM/wRFMtqibVm09oG2cVjv9cSKRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999390;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BgjZvMjyO79DhTYCwTzYksoZnx5PnjFPTjc3SY3nwm0=;
	b=2sfRNV53Vrb0JWbZVfEoLawL5Xxo7if5qSSpXjAFgIX9QsvGj4cEuooXeDPTkw2wCktG
	 fTrjRrh7xjjoHW6AlkPiMdVLjfk9I0T0X13s3ANwuHBwaKMsUtd0o0Hj1sLChqvrzu3cz
	 iyaolWarRwMXxex8KdF3kQBVZ8PPWGEIMeMAC0UC7Jo96uARDiqfkSmhIxtVat21qubq3
	 3h12rMrfpg8H63Q4t3na0waZRPQUa0rjx7kXMQNEhboa9wLu27bGspl5KdVM5vMY5+nmz
	 HO9pmS5w/MpoqLz9cGhxf0F+9rMdoEIN9UsNMhCI15RUrCcwM8LtKtaJfKFvMHlManw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8CEmvCe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDC2606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 04:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8CEmvCe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756231F000D9;
	Wed, 23 Dec 2026 04:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999390;
	bh=BgjZvMjyO79DhTYCwTzYksoZnx5PnjFPTjc3SY3nwm0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d8CEmvCesu+WmXkDNoT87aV7c+qgeBySzA8lsapB8lv9dCFcrBvyE9O5uvZWyAXh3
	 aBjNdr7LJGYEqupTOgXstmPrTId8JW7hFZBBQR0BdipHLdWsGjsqElEAez5V4LZSI2
	 gJ3+QDmTLcAA8uqkF6IWTVjJk1O466YtEfyubAV/z7LdVtJYPZIxQ5NttMLfyLZnEb
	 +lEv1hkyxH2P6wiNW3yOHihx09b8VsnoKKaK3AmFiVafA2uQPbKSyN4xmZLXKj5KEB
	 uEdwP0TuQz0mTh0bGhTpvKxUBBB10n22R0hqt8q0+tQa4xKQOauFSHkO3CASKP8Lsm
	 pEEBwGhZ/JH7w==
Message-ID: <sashiko-outbox-285462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 19/26] serial: 8250: retire canceled RX DMA before
 reusing the receive buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-19-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-19-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:16:30 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] serial: 8250: missing dmaengine_resume() after RX pause -EAGAIN
  on DW AXI DMAC
- [Medium] serial: 8250: per-RX-timeout workqueue sync and PIO demotion
  in RX DMA flush
- [Medium] serial: 8250: dev_err_ratelimited() called under port lock in
  TX flush
- [Medium] serial: 8250: deferring half-duplex RS-485 TX onto normal wq
  adds latency
- [Low] serial: 8250: duplicate finish_rx_dma() call in
  serial8250_do_shutdown()
--

commit 6bb8e99edb8141c7d00d8659d954d70807f36b5c
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: retire canceled RX DMA before reusing the receive buffer

This commit separates RX DMA FIFO ownership from callback retirement so
the receive buffer is held until dmaengine_synchronize() completes while
PIO handles intervening bursts, and retries failed RX DMA pauses from
freezable delayed work.  It also defers half-duplex RS-485 TX until RX
DMA is retired and performs a bounded final RX drain on shutdown.

Link: https://lore.kernel.org/r/20261109162135.906262-1-rrangel@chromium.or=
g/

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index def9802abc606..18671e09125e2 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> @@ -174,55 +177,271 @@ static enum dma_status serial8250_rx_dma_status(st=
ruct uart_8250_port *p,

[ ... ]

> +	ret =3D dmaengine_pause(dma->rxchan);
> +	status =3D serial8250_rx_dma_status(p, &state);
> +	if (status =3D=3D DMA_ERROR) {
> +		ret =3D -EIO;
> +		goto recover;
> +	}
> +	if (ret && status !=3D DMA_COMPLETE) {
> +		if (ret =3D=3D -ENOSYS || ret =3D=3D -EOPNOTSUPP)
> +			goto recover;
> +		/*
> +		 * Hardware may be idle before the provider publishes completion.
> +		 * Leave the descriptor alive and retry outside interrupt context;
> +		 * copying its buffer is not safe until it stops.
> +		 */
> +		goto retry;
> +	}

[Severity: High]
Does retrying after dmaengine_pause() returns -EAGAIN leave DesignWare
AXI DMAC (dw-axi-dmac) stuck suspended?

In drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c, dma_chan_pause()
leaves CH_SUSP and chan->is_paused set when its poll times out and
returns -EAGAIN, and neither dma_chan_terminate_all() nor
axi_chan_enable() clears them.  Without calling
dmaengine_resume(dma->rxchan) on -EAGAIN (as serial8250_tx_dma_pause()
already does for TX), every retry fails until timeout, discarding
pending RX data and leaving CH_SUSP latched for subsequent RX DMA
transfers.

[ ... ]

> +	if (recover) {
> +		ret =3D dmaengine_terminate_async(dma->rxchan);
> +		if (ret) {
> +			dev_err_ratelimited(p->port.dev, "failed to stop RX DMA: %d\n", ret);
> +			guard(uart_port_lock_irqsave)(&p->port);
> +			dma->rx_err =3D true;
> +			if (!dma->shutting_down)
> +				serial8250_rx_dma_retry(dma, HZ);
> +			return;
> +		}
> +	}

[Severity: Medium]
While serial8250_rx_dma_flush_work() logs outside p->port.lock, does
serial8250_tx_dma_flush_work() (added by commit "serial: 8250: drain
canceled TX DMA before reusing its buffer") still call
dev_err_ratelimited() while holding p->port.lock with interrupts
disabled?

drivers/tty/serial/8250/8250_dma.c:serial8250_tx_dma_flush_work() {
	...
	scoped_guard(uart_port_lock_irqsave, &p->port) {
		...
		case UART8250_TX_STOP_FAILED:
			if (dmaengine_terminate_async(dma->txchan)) {
				schedule_delayed_work(&dma->tx_flush_work, msecs_to_jiffies(100));
				dev_err_ratelimited(p->port.dev, "retrying TX DMA termination\n");
				return;
			}
	...
}

uart_port_spin_lock_init() places all uart_port spinlocks in the shared
port_lock_key lockdep class, so synchronous printk output on a legacy
uart_port serial console (such as serial_omap_console_write()) acquires
another port_lock_key lock and triggers a lockdep recursive-locking
warning while holding p->port.lock with IRQs disabled.  Recording a flag
and logging after leaving scoped_guard() avoids this.

[ ... ]

> @@ -504,16 +726,19 @@ void serial8250_end_termios(struct uart_8250_port *=
up)

[ ... ]

> +	/* Keep draining via PIO until a half-duplex direction change starts. */
> +	if (dma->rx_err || dma->rx_terminating || dma->rx_tx_pending)
> +		return -EIO;

[ ... ]

> +	ret =3D serial8250_rx_dma_try_flush(p);
> +	if (ret) {
> +		queue_delayed_work(system_freezable_wq, &dma->rx_flush_work, 0);
> +	} else if (dma->rxchan->device->device_synchronize) {
> +		queue_work(system_freezable_wq, &dma->rx_retire_work);
> +	} else {
> +		/* No sleepable provider barrier. Callbacks check the live cookie. */
> +		dma->rx_terminating =3D false;
> +	}

[Severity: Medium]
Does queueing rx_retire_work on system_freezable_wq on every successful
RX timeout flush regress CPU overhead and RX throughput on bursty
high-baud links?

On any DMA controller implementing device_synchronize (including
virt-dma providers such as idma64, dw-axi-dmac, and hsu-dma), every
frame shorter than dma->rx_size (PAGE_SIZE) hits UART_IIR_RX_TIMEOUT ->
handle_rx_dma() -> serial8250_rx_dma_flush() and wakes a normal-priority
kworker to run dmaengine_synchronize() (tasklet_kill() on virt-dma).
Until that worker clears rx_terminating, serial8250_rx_dma() returns
-EIO and demotes incoming bursts to byte-by-byte PIO in
serial8250_rx_chars(), increasing hardirq rate, MMIO overhead, and RX
FIFO overrun risk under load.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index e6fea9a6a0601..5f8ee638369ed 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> @@ -1566,6 +1579,14 @@ static bool start_tx_rs485(struct uart_port *port)
>  	em485->active_timer =3D NULL;
> =20
>  	if (em485->tx_stopped) {
> +		/* Retire RX before changing direction or generating local echo. */
> +		if (!(port->rs485.flags & SER_RS485_RX_DURING_TX) &&
> +		    (serial8250_rx_dma_flush(up) || (up->dma && up->dma->rx_terminatin=
g))) {
> +			up->dma->rx_tx_pending =3D true;
> +			serial8250_clear_THRI(up);
> +			serial8250_rpm_put_tx(up);
> +			return false;
> +		}
>  		em485->tx_stopped =3D false;

[Severity: Medium]
Does deferring half-duplex RS-485 TX onto system_freezable_wq until
rx_retire_work finishes dmaengine_synchronize() add turnaround latency
spikes?

On DMA controllers with device_synchronize, every half-duplex RX-to-TX
turnaround now aborts synchronous TX start, drops the TX runtime PM
reference, and waits for normal-priority system_freezable_wq (not
WQ_HIGHPRI) to run dmaengine_synchronize() and reacquire runtime PM
before restarting TX.  Under CPU contention this risks turnaround delays
and protocol timeouts on strict-timing RS-485 buses such as Modbus RTU.

[ ... ]

> @@ -2672,11 +2711,10 @@ void serial8250_do_shutdown(struct uart_port *por=
t)
>  	 */
>  	scoped_guard(uart_port_lock_irqsave, port) {
>  		if (up->dma) {
> +			if (up->dma->rx_running && !up->dma->rx_pause_pending &&
> +			    up->dma->finish_rx_dma)
> +				up->dma->finish_rx_dma(up);
>  			up->dma->shutting_down =3D true;
> -			if (keep_rx)
> -				serial8250_rx_dma_flush(up);
> -			else
> -				up->dma->rx_running =3D 0;
>  		}

[Severity: Low]
Should this guard also check !up->dma->rx_terminating to avoid calling
finish_rx_dma() twice for the same transfer?

Both dma_rx_complete() on DMA_ERROR and serial8250_rx_dma_flush() on a
recovery error call finish_rx_dma() and enter serial8250_rx_dma_recover()
with rx_running =3D 1, rx_pause_pending =3D false, and rx_terminating =3D t=
rue.
If serial8250_do_shutdown() runs before rx_flush_work clears rx_running,
finish_rx_dma() is invoked a second time, violating the 1:1
prepare_rx_dma() / finish_rx_dma() contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D19
