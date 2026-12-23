Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999295;
	b=EXAbUs9xIV13YM6l8xS89utXs9FkBEckdL1UrIkKYpmEc+EDqmKJhSSqltH9C72qL1pF
	 OFKMFfH9oy5xLFTMloCt+YEuZwOpsN+DjBDKpQnlQteE+304mMCwnkiPU+6ix1sjazkCQ
	 E++FB2vh9sqvYZZpedtz8tJ/WFn0HhgHpePzoinO6k1AXde/MArh4x3s90opqMbE/+e7E
	 jwYQBRYWtRZX41psb+pv1MeNOTXeYErNO+JH350dH7Y0sk3HBLqKwcpqCu9OR3862qkMm
	 LrSr0F+ZuEFVzpR2V5GZv0OCbthNLWQ4clGKTpJaRNaxWX3DXQB7x74bMgcF4vYl70A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999295;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kGUMF8j23U+VPm0wcmrTpsqrRVfI9wcDRjXmpHLtNec=;
	b=fvlYKuuYtJvO31C1K74lqoJ1tsIDhQKaJn+z/qBV2HJWOsLKEV0rQtV+Y6nIGV5Iz6RK
	 bq+2eGQSgTwxf5H5NnAwFS9kpnOpakjVwxj3j4zKOiR8Xtr06a2RJV253eVdDGMQSJyPM
	 YIzhJoxykXssQ+hyf0qeoI/YCDexNc6MS+9JDWqPUhJUwxvE4iE5s5YeYyDnZDz0bfDwr
	 9RBOuy7QqYm5SsI3ua38/CPnSVMCR2X1DYfpcFETQnIHwWqSud2FmPvgIiXf0hF8PE3Sw
	 wcEweUhGLVU9U+e8InHFG4H94MxZDj3/RM8FQQrtJYAtQd63wnJ5UWIHevXG2mvtI9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TFtBQsL/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957B5606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 04:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFtBQsL/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EC9B1F000D9;
	Wed, 23 Dec 2026 04:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999295;
	bh=kGUMF8j23U+VPm0wcmrTpsqrRVfI9wcDRjXmpHLtNec=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TFtBQsL/CyV6NrR8BvJLf0+xrrr1OQCiNAbPWNH8z7JWq8FSFSZcOnXpvKHny2WVw
	 TKUfhubkjjKTNwIkyLi8SV7uzsx/4Rt4XH9ybLEAJ2ypfTQF8cqO0pa3lvKhDbPuJW
	 ZGXQVtJqnnBfXlzXNWjlwttY5vOFMfiB0PJM0fab9GAcy/1GTDU8bOAlO0aR+csXZm
	 HU/II1jt28Jw3QCsqg/bNKPFO25SjKlPhfPab16nOEkfyp634fu0YOEIqD8Zx2TZm5
	 r8WysYheE1f5zZxg2Q/SJgkswqp52v8ZH0M4CYzvARI6y8xviK1lxXwBSUgOcrYr6R
	 v+SRcshjXEy1g==
Message-ID: <sashiko-outbox-285460@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 20/26] serial: 8250_omap: retire canceled K3 and
 SDMA RX transfers
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-20-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-20-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:14:55 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] serial: 8250_omap: omap_8250_rx_dma_flush() stalls and drops K3
  in-flight RX
- [High] serial: 8250_omap: K3 checkpoint leaves periodic EFR2 timeouts
  firing when idle
- [Medium] serial: 8250_omap: SDMA/EDMA RX timeouts defer DMA re-arm to
  workqueue
- [Medium] serial: 8250_omap: omap8250_runtime_suspend() always bounces
  via -EBUSY on K3
- [Low] serial: 8250_omap: Fixes trailer cites unrelated locking cleanup
  789898416749
--

commit 995dbe743699e96420f3752a7b68dc586b2cc5a0
Author: James Hilliard <james.hilliard1@gmail.com>

> serial: 8250_omap: retire canceled K3 and SDMA RX transfers
>
> When an OMAP K3 or SDMA receive transfer is flushed on timeout,
> suspend or shutdown, reusing the receive buffer before the canceled
> callback retires can corrupt incoming bytes, and on K3 reading the
> buffer while DMA writes are still in flight can deliver stale memory.
>
> Hook OMAP into the generic RX flush, retirement and recovery workers
> via flush_rx_dma, rx_retired and rx_recovered. On K3, deliver new
> bytes and resume the descriptor on timeout when no writes remain in
> flight; during a full flush retain the committed prefix on timeout,
> deliver the tail once counters settle and refuse runtime suspend while
> failed-flush recovery owns the receiver.
>
> Retire descriptors even if DMA_COMPLETE races before the callback,
> restore RX interrupts and apply the K3 empty-timeout workaround on
> PIO fallback, and rearm SDMA on active ports while leaving suspended
> ports to resume.
>
> Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dm=
a_rx_do_complete()")
> Cc: Tony Lindgren <tony@atomide.com>
> Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> Cc: Peter Ujfalusi <peter.ujfalusi@ti.com>
> Cc: Vignesh Raghavendra <vigneshr@ti.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  789898416749 ("serial:
8250: 8250_omap: Move locking out from __dma_rx_do_complete()") only
hoisted rx_dma_lock out of __dma_rx_do_complete() without changing DMA
teardown or in-flight byte handling.  The asynchronous termination
without callback retirement and the bounded in-flight poll were
introduced by:

  Fixes: 7cf4df30a981 ("serial: 8250: 8250_omap: Terminate DMA before pushi=
ng data on RX timeout")
  Fixes: 4bcf59a5dea0 ("serial: 8250: 8250_omap: Account for data in flight=
 during DMA teardown")

> diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/825=
0/8250_omap.c
> index 4387a9fced38b..54debccfe786e 100644
> --- a/drivers/tty/serial/8250/8250_omap.c
> +++ b/drivers/tty/serial/8250/8250_omap.c

[ ... ]

> @@ -1184,44 +1235,89 @@ static void __dma_rx_complete(void *param)

[ ... ]

> +	/*
> +	 * K3 pauses the peer, not the outstanding writes to memory. Keep
> +	 * the descriptor and retry from work until the counters agree.
> +	 */
> +	if (state.in_flight_bytes) {
> +		/*
> +		 * K3 residue counts memory writes. Keep the committed prefix
> +		 * even if outstanding peer bytes never drain before timeout.
> +		 */
> +		if ((priv->habit & UART_HAS_EFR2) && state.residue <=3D dma->rx_size) {
> +			dma_rmb();
> +			omap_8250_rx_dma_deliver(p, dma->rx_size - state.residue);
> +		}
> +		return -EAGAIN;
> +	}
> +	ret =3D dmaengine_terminate_async(chan);

[Severity: High]
Can returning -EAGAIN before dmaengine_terminate_async() stall K3 RX for
a second and drop in-flight bytes?

On K3 UARTs, PDMA buffers short RX bursts internally and reports them in
state.in_flight_bytes until teardown runs.  udma_pause() only sets
UDMA_PEER_RT_EN_PAUSE; flushing those buffered bytes to memory requires
UDMA_PEER_RT_EN_TEARDOWN in udma_stop(), which is only invoked by
dmaengine_terminate_async().

When an RX timeout sees non-zero in_flight_bytes,
omap_8250_rx_dma_checkpoint() calls serial8250_rx_dma_flush().
Returning -EAGAIN leaves PDMA paused, so serial8250_rx_dma_flush_work()
retries with RX masked for a second, then times out and drops the tail.

[ ... ]

> @@ -1395,8 +1496,7 @@ static bool handle_rx_dma(struct uart_8250_port *up=
, unsigned int iir)
>  	case UART_IIR_RLSI:
>  	case UART_IIR_RX_TIMEOUT:
>  	case UART_IIR_RDI:
> -		omap_8250_rx_dma_flush(up);
> -		return true;
> +		return !serial8250_rx_dma_flush(up);
>  	}
>  	return omap_8250_rx_dma(up);
>  }
> @@ -1405,8 +1505,17 @@ static u16 omap_8250_handle_rx_dma(struct uart_825=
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
Will routing SDMA and EDMA RX timeouts through serial8250_rx_dma_flush()
defer DMA re-arming to a workqueue and fall back to PIO on short bursts?

Both omap-dma and edma implement device_synchronize via
vchan_synchronize(), so serial8250_rx_dma_flush() leaves
dma->rx_terminating set and queues dma->rx_retire_work on
system_freezable_wq.

As a result, the omap_8250_rx_dma(up) call right after handle_rx_dma()
always fails with -EIO.  On framed traffic shorter than the 48-byte
trigger, every RX timeout wakes a kworker to run tasklet_kill() and
demotes incoming traffic to PIO until omap_8250_rx_retired() re-arms DMA.

> @@ -1439,20 +1548,31 @@ static void am654_8250_handle_rx_dma(struct uart_=
8250_port *up, u8 iir,

[ ... ]

>  	} else if ((iir & 0x3f) =3D=3D UART_IIR_RX_TIMEOUT) {
>  		/*
> -		 * Disable RX timeout, read IIR to clear
> -		 * current timeout condition, clear EFR2 to
> -		 * periodic timeouts, re-enable interrupts.
> +		 * Acknowledge the timeout with RX interrupts masked. A
> +		 * resumed descriptor still needs DMA timeouts for the next
> +		 * short burst while RHR interrupts are suppressed.
>  		 */
>  		up->ier &=3D ~(UART_IER_RLSI | UART_IER_RDI);
> -		serial_out(up, UART_IER, up->ier);
> -		omap_8250_rx_dma_flush(up);
> +		serial8250_out_IER(up, up->ier);
> +		if (omap_8250_rx_dma_checkpoint(up))
> +			return;
>  		serial_in(up, UART_IIR);
>  		serial_out(up, UART_OMAP_EFR2, 0x0);
> +		if (up->dma->rx_running)
> +			serial_out(up, UART_OMAP_EFR2, UART_OMAP_EFR2_TIMEOUT_BEHAVE);
>  		omap_8250_enable_rx(up);
>  	} else {

[Severity: High]
Can re-enabling UART_OMAP_EFR2_TIMEOUT_BEHAVE while up->dma->rx_running
is set trigger a continuous RX timeout interrupt storm on an idle K3
port?

With UART_OMAP_EFR2_TIMEOUT_BEHAVE set, K3 UARTs fire periodic
UART_IIR_RX_TIMEOUT interrupts even when the RX FIFO is empty.  After a
short burst under 2048 bytes, omap_8250_rx_dma_checkpoint() resumes the
descriptor with rx_running still 1, so this handler re-arms EFR2 on every
timeout.

While the line stays idle, each periodic timeout re-runs the checkpoint
for zero new bytes and calls pm_runtime_mark_last_busy() in
omap8250_irq(), permanently blocking runtime PM autosuspend.

Moving the UART_OMAP_EFR2_TIMEOUT_BEHAVE write into omap_8250_rx_dma()
also triggers the same idle timeout storm when omap_8250_unthrottle()
calls rx_dma() on an idle K3 port.

[ ... ]

> @@ -2104,13 +2230,10 @@ static int omap8250_runtime_suspend(struct device=
 *dev)
>  	}
> =20
>  	/* Never reset the UART while RX DMA may still own the FIFO. */
> -	if (flush_rx && up->dma->rx_running) {
> -		omap_8250_rx_dma_flush(up);
> -		/* The flush consumed the completion that would unmask RX. */
> -		if (priv->habit & UART_HAS_EFR2) {
> -			serial_in(up, UART_IIR);
> -			serial_out(up, UART_OMAP_EFR2, 0);
> -			omap_8250_enable_rx(up);
> +	if (flush_rx && (up->dma->rx_running || serial8250_rx_dma_recovering(up=
))) {
> +		if (serial8250_rx_dma_flush(up)) {
> +			uart_port_unlock_irqrestore(&up->port, flags);
> +			return -EBUSY;
>  		}
>  	}

[Severity: Medium]
Will omap8250_runtime_suspend() now always fail its first attempt with
-EBUSY on an idle K3 port with an active RX descriptor?

In omap_8250_rx_dma_flush(), K3 unconditionally sets
dma->rx_pause_pending =3D true even after a clean flush, so
serial8250_rx_dma_try_flush() returns -EINPROGRESS and queues
dma->rx_flush_work.

Every idle-to-suspend transition therefore bounces through
system_freezable_wq and a second autosuspend cycle, rather than refusing
suspend only during failed-flush recovery as the commit message says.

On SDMA and EDMA ports, if a flush returns -EAGAIN during suspend,
omap_8250_rx_recovered() also immediately submits a new RX descriptor
right before serial8250_rpm_put() retries suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D20
