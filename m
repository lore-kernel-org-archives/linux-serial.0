Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999412;
	b=eSbzFkR/Xn/sboF3gYBEHY1kTJoBfiRUF7al4/0UTLh1sYnLFVhSIblKrAy98Fmwnhuq
	 WaxK5oCFFWPVwig5tsVVNdHanJlFzLnrbsTrQhkYU4pb+XgH7XKjmRPz7Vm4REYANi4du
	 wjAr63V79trl40fUF/wbXeOR3TMuyGqJZWHaqsX6KBrrNvGn7mtTG+xY68bGaGHfQ9Euh
	 mRrCCrkzxpRSkX3RSRJ7Ae0MbqrsYjXMrGZdY7ALw96GRHO50RB/+qlD/IGF2EscceC+P
	 0JYnnvaQ07LWEQ7YYOq52bBo7SaN3JWrRUNhmc+rh6SkXt9xWgSvBjFhXRM5DPR/+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tHKamEiSFNRzDqDyd4PuC+g/P6lNGhpIgP9nLGwS3G0=;
	b=z6WyTyMJ+EEzrDSoyJDuHuqlK+Ni45LltLV8F5+5zwXdPVHX0/NFANTQ9/K5LNa3qYfQ
	 Y7yupsolavhssAtj/+JSTLPJrahk3BCMF7V7PBquvxyGpl397skJQe0jTvQ7uKRKL5hP2
	 UHsVklnbwoVUsaY1Zd0E4EDJ/uaPgLcqexwnpuMbnSUowqHttClYXl+pHozBBj3mo0aNU
	 eTrHb7maxnfJ8RXrSaoB1s9yNZrd/EIbijuiBmqWi3QALPPx/U5EjBA2wvbmTsR7/TyaG
	 lGH+xPeILcuycdDrF2XvBqpkL7bTuuP+7iM6+4AM+vq83ALmQWvkY34jCq2qxsLifng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GR9340m/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52E1606A333
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 04:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GR9340m/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF7EC1F000D9;
	Wed, 23 Dec 2026 04:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999411;
	bh=tHKamEiSFNRzDqDyd4PuC+g/P6lNGhpIgP9nLGwS3G0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GR9340m/BezVwgJ6YoiEv8SwbDqs13YlM3BCdB8XMJQTh7elRLwE+/HXculmp6pys
	 UfCRTAmt/+uBWCP6gblKE+GhlrjXO4lPYTtvFDmtJJzsPLed+cavLKyMQpOtnePmN7
	 Dk97Q9sAp0vvviSRD3H1eGz0MGdVhNMbRyAXn4jETRCC/hKDvxUaGrCu5+47eikI2h
	 npEyFj+9668OcodmesrOeVs7LsOqJ4sRqrbLo77u9KmJNvDsB6LcxF3iSqJrY2bMET
	 OhKHqcx+1vC2MletnccPqjoO1oC2df/JIs/qy35u+N+A9qUZtuo+SC8dtfgKRh+GP/
	 LNi5vb+BobfBA==
Message-ID: <sashiko-outbox-285464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 18/26] serial: 8250: drain canceled TX DMA before
 reusing its buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-18-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-18-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:16:51 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] serial: 8250: silent TX DMA demotion to PIO on pause-only DMA
  controllers
- [High] serial: 8250: terminating paused TX DMA omits
  dmaengine_resume()
- [Medium] serial: 8250: dev_err_ratelimited() called under port lock in
  tx_dma_flush_work
- [Medium] serial: 8250: 1-jiffy TX stall due to missing
  restart_after_termios handoff
- [Medium] serial: 8250: LSR_THRE check breaks x_char on TX-threshold
  UARTs
--

commit 3b9b636d7dee72b0ad372148d0ebca7a92aff8ed
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: drain canceled TX DMA before reusing its buffer

This commit introduces a port-locked TX DMA state machine that redirects
post-flush writers to a spare FIFO until delayed work terminates and
synchronizes the canceled transfer, and pauses live TX DMA across
shared-bank termios updates.

> diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/825=
0.h
> index 85bf206a89760..2f32fa2f8d9fa 100644
> --- a/drivers/tty/serial/8250/8250.h
> +++ b/drivers/tty/serial/8250/8250.h

[ ... ]

> +static inline bool serial8250_tx_dma_defer(struct uart_8250_dma *dma)
> +{
> +	if (dma->tx_state !=3D UART8250_TX_IDLE)
> +		return true;
> +	if (!dma->setting_termios && !dma->termios_pending &&
> +	    !READ_ONCE(dma->port->port.state->changing_termios))
> +		return false;
> +
> +	dma->tx_state =3D UART8250_TX_RESTART;
> +	serial8250_clear_THRI(dma->port);
> +	if (!dma->setting_termios)
> +		mod_delayed_work(system_percpu_wq, &dma->tx_flush_work,
> +				 dma->termios_pending ? 0 : 1);
> +	return true;
> +}

[Severity: Medium]
Can skipping state->restart_after_termios here stall TX for a full jiffy?

When serial8250_end_termios() queues tx_flush_work while
state->changing_termios is still set, or when a TX DMA completion or
start_tx() runs between serial8250_end_termios() unlocking port->lock and
uart_change_line_settings() clearing changing_termios,
serial8250_tx_dma_defer() parks tx_state in UART8250_TX_RESTART and arms
tx_flush_work with a 1-jiffy delay.  Because UART8250_TX_RESTART blocks
subsequent start_tx() calls until the worker runs, TX stalls for 1-10 ms
(depending on CONFIG_HZ) on workloads doing frequent tcsetattr(TCSANOW)
updates.  Handing off via state->restart_after_termios as
serial8250_tx_dma_resume() does would let uart_change_line_settings()
restart TX synchronously.

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 6541c32b5d414..def9802abc606 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> +/* The port lock protects the descriptor, but the barrier can sleep. */
> +static void serial8250_tx_dma_flush_work(struct work_struct *work)
> +{
> +	struct uart_8250_dma *dma =3D container_of(to_delayed_work(work), struc=
t uart_8250_dma,
> +						 tx_flush_work);
> +	struct uart_8250_port *p =3D dma->port;
> +	bool sync, replay;
> +	int pm_err;
> +
> +	scoped_guard(uart_port_lock_irqsave, &p->port) {
> +		if (dma->shutting_down)
> +			return;
> +
> +		switch (dma->tx_state) {
> +		case UART8250_TX_IDLE:
> +		case UART8250_TX_RUNNING:
> +			return;
> +		case UART8250_TX_PAUSED:
> +			serial8250_tx_dma_resume(p);
> +			return;
> +		case UART8250_TX_STOP_FAILED:
> +			/* Termination may have lost the completion callback. */
> +			if (dmaengine_terminate_async(dma->txchan)) {
> +				schedule_delayed_work(&dma->tx_flush_work, msecs_to_jiffies(100));
> +				dev_err_ratelimited(p->port.dev, "retrying TX DMA termination\n");
> +				return;
> +			}

[Severity: Medium]
Can calling dev_err_ratelimited() while holding p->port.lock trigger a
lockdep recursive-locking splat or deadlock?

uart_port_spin_lock_init() assigns every uart_port::lock to the shared
port_lock_key class, so synchronous printk() output to a legacy serial
console that takes uart_port_lock_irqsave() nests the same lock class (and
deadlocks if it is the same port).  Since this runs in workqueue context,
recording a flag under the lock and logging outside the scoped_guard avoids
calling printk() with port->lock held.

[ ... ]

> +	/* Termination can return before the transfer actually stops. */
> +	ret =3D dmaengine_terminate_async(dma->txchan);
> +	if (!ret)
> +		dma->tx_paused =3D false;
> +	dma->tx_state =3D ret ? UART8250_TX_STOP_FAILED : UART8250_TX_SYNCING;

[Severity: High]
Does terminating a paused TX channel without calling dmaengine_resume()
leave the hardware channel suspended on controllers like dw-axi-dmac?

In drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c, dma_chan_terminate_all()
disables the channel but never clears the hardware suspend bit or
chan->is_paused; only dma_chan_resume() does.  A flush or port close while
TX DMA is paused (for instance, with CTS deasserted after a termios update)
clears dma->tx_paused here, in serial8250_tx_dma_flush_work(), and in
serial8250_release_dma() without resuming the channel, which permanently
stalls future TX DMA on that channel even after close and reopen.

[ ... ]

> @@ -322,6 +622,13 @@ int serial8250_request_dma(struct uart_8250_port *p)
>  		goto err;
>  	}
> =20
> +	/*
> +	 * A shared register bank needs reversible pause for line changes.
> +	 * Live-bank variants can keep TX DMA and defer priority output until
> +	 * the current descriptor completes when pause is unavailable.
> +	 */
> +	dma->tx_pio =3D !dma->live_termios && (!caps.cmd_pause || !caps.cmd_res=
ume);

[Severity: High]
Does requiring both caps.cmd_pause and caps.cmd_resume silently demote TX
to PIO on shared-bank 8250 ports paired with pause-only DMA controllers?

Controllers such as ARM PL330 (used with 8250_dw on Rockchip, SoCFPGA, and
Broadcom SoCs) implement device_pause without device_resume, so
caps.cmd_resume is always false and every TX submission falls back to PIO
via serial8250_tx_dma().  That increases TX interrupts by 64x-128x per 4 KB
transfer while serial8250_request_dma() still holds the TX DMA channel,
allocates dma->tx_spare, and maintains an unused DMA mapping.

In addition, serial8250_tx_dma_callback() permanently latches dma->tx_pio
on any dmaengine_resume() error other than -EINVAL or -EPERM for the rest
of the open session.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 8b492913e3c04..e6fea9a6a0601 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

>  	if (port->x_char) {
> +		/* The backup timer can enter here before THRE is asserted. */
> +		if (!(serial_lsr_in(up) & UART_LSR_THRE))
> +			return;
>  		uart_xchar_out(port, UART_TX);
>  		return;
>  	}

[Severity: Medium]
Does gating port->x_char on UART_LSR_THRE here break priority XON/XOFF on
Altera 16550 UARTs configured with a non-zero TX FIFO low watermark?

serial8250_tx_threshold_handle_irq() calls serial8250_tx_chars() when
UART_IIR_THRI fires at the low watermark while bytes are still in the FIFO
and UART_LSR_THRE is clear.  Returning early leaves port->x_char unsent and
skips refilling the FIFO, stalling TX or causing repeated interrupts until
the FIFO drains; the THRE check belongs in serial8250_backup_timeout()
instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D18
