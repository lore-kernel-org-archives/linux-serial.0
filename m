Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656243;
	b=coS2bkwXgqQhLaEKX7u0n9MMfvj+oMWP16zo32G9v8DxZX8TVB3PKO9QY5kTRQwvhkOI
	 uA6vIxLaUUpORq4vWvj/IrW5y3G7XseoEoLYAp6/dlcHbuypVf3TteVwewE9jgauq89Xj
	 Vs0jYZ5L4SQNP0wIqy96xWqr1yv0P8XRF0e2fBoZ59raMDImIlDUa07O2SYUA0cHp5jir
	 ZWtVDW4Shc8A/vEAwFFqk4vUPlJib5QOKWmYSkUBOnYC6jwCg1aRJjYnc+ad74AxVVapI
	 tGHR4JlFp8ZLHDqXYwmNt7geNeFWCzDqlOtSBKx9cFvEkMVfOriy7RinPl6FMm8aGSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656243;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A3AGTbitrcJW8pr0Z6EajAGvMXJ1uWbFDL9JNTjpDl8=;
	b=Y6Pod03BkRiTG2RAaKzU/+RBSGBUrXTAZ20CcnFlejeFoB9jG6ZQwM5A4Xx7UfN8I08f
	 0QVwocmZ9ZAjnjfQ9kH2/1opyy/8JKWkEAYnJ4MhR+rh82HDy1nBsZ/i+GUpAU3iv2IXq
	 iw0/fCOfYVAv9K1g5m8xVQyUI0vbUyQbiviA19pMg6/wahnLsIN+tkCWdu51MTWEuqtyN
	 K+TOev8r1C+sBV3z4KCunhlLpHcTIg+IQ3ZEEjhAGnYAF5Xj7YgtmyZYfjafowUpVoINO
	 2H7wNHUwdlLJlHSm27hDKichYp+J3AE+SHCLQ/pDVID+O6E5RzhxgpZAeWdmqpXWbzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/j8fLcR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C39606A32D;
	Sat, 19 Dec 2026 04:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/j8fLcR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 716AD1F000D9;
	Sat, 19 Dec 2026 04:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656242;
	bh=A3AGTbitrcJW8pr0Z6EajAGvMXJ1uWbFDL9JNTjpDl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z/j8fLcRSr7eLWF0QJItA/K7vj44Vp5uHSOcHMoout4pK7Kzlg9eEaGXdyknclenl
	 N6Voxo5PJgKQMU2vXyrPvTVSqOAbT4dOnu4EmqzjuPFiGrx59nRtC5rK1UVPSfsTo/
	 YA3biP3q/tE6tcBVOdOY8LyJuixGcfYGzVsi8eLtsbFIcMMdO75H890s4UAZHMwHfw
	 k4oynLN/HcFSgLOhCYZnC7wG4SS0M9eCb91c3IiqQrKis1DN9eXt5D5ArC23OHy2B2
	 Y0WHhWowa/TgxzAYrMNVrmsJhNqY/hhaYqG+ZzgX22wH9QREvpkBCloHgPuyslZ44N
	 iZJ0qBxENxrKw==
Message-ID: <sashiko-outbox-279024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 09/15] serial: 8250_omap: serialize RX DMA
 completion and flushing
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-9-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
 <20261218-submit-serial-8250-dma-cancel-v1-v18-9-02f62c3f636f@gmail.com>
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
Date: Sat, 19 Dec 2026 04:57:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] serial: 8250_omap: missing EFR2/IIR clear before unmasking RX
  on suspend
- [Medium] serial: 8250_omap: IRQ can rearm RX DMA or set active during
  runtime suspend
- [Low] serial: 8250_omap: lost rx_throttled state on console resume in
  startup
--

commit 819af145d754c1fa114b9f3cff2d5fbb9e8afa71
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_omap: serialize RX DMA completion and flushing

This commit replaces the private rx_dma_lock in 8250_omap with the port
lock across RX DMA completion, submission, and runtime suspend flushes,
adding a delayed autosuspend retry when the lock is contended.  It also
tracks RX stop and throttle state separately across startup, shutdown,
overrun backoff, and RS-485 turnaround.

> diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/825=
0/8250_omap.c
> index 3039773b1b30a..dbbba5af69f80 100644
> --- a/drivers/tty/serial/8250/8250_omap.c
> +++ b/drivers/tty/serial/8250/8250_omap.c

[ ... ]

> @@ -749,11 +777,21 @@ static int omap_8250_startup(struct uart_port *port)
>  		up->dma =3D NULL;
>  	}
> =20
> -	/* Synchronize UART_IER access against the console. */
> +	/* Hangup can clear TTY_THROTTLED without calling unthrottle(). */
> +	tty =3D tty_port_tty_get(&port->state->port);
>  	scoped_guard(uart_port_lock_irq, port) {
> -		up->ier =3D UART_IER_RLSI | UART_IER_RDI;
> +		up->rx_stopped =3D false;
> +		up->rx_throttled =3D tty && tty_throttled(tty) &&
> +			((C_CRTSCTS(tty) && (port->status & UPSTAT_AUTORTS)) ||
> +			 (I_IXOFF(tty) && (port->status & UPSTAT_AUTOXOFF)));
> +		if (up->rx_throttled)
> +			port->status |=3D UPSTAT_SYNC_FIFO;
> +		else
> +			port->status &=3D ~UPSTAT_SYNC_FIFO;
> +		up->ier =3D omap_8250_rx_blocked(up) ? 0 : UART_IER_RLSI | UART_IER_RD=
I;
>  		serial_out(up, UART_IER, up->ier);
>  	}
> +	tty_kref_put(tty);

[Severity: Low]
Can omap_8250_startup() lose the RX throttle state when a console UART
resumes from system suspend?

For a registered console UART, uart_resume_port() calls set_termios()
with the console termios before ops->startup(), and only restores the
tty's termios via uart_change_line_settings() afterward.  Because
omap_8250_set_termios_atomic() clears UPSTAT_AUTORTS and
UPSTAT_AUTOXOFF, both flags are cleared when omap_8250_startup() checks
port->status unless the console itself enabled hardware flow control.

If the tty was open with CRTSCTS or IXOFF and throttled before suspend,
up->rx_throttled evaluates to false and UART_IER_RLSI | UART_IER_RDI
are unmasked, allowing FIFO reads to drop bytes into a full flip buffer
until the next unthrottle and throttle cycle.

[ ... ]

> @@ -1800,9 +1836,20 @@ static int omap8250_runtime_suspend(struct device =
*dev)
>  		}
>  	}
> =20
> -	if (up && up->dma && up->dma->rxchan)
> +	if (flush_rx && up->dma->rx_running) {
>  		omap_8250_rx_dma_flush(up);
> +		/* The flush consumed the completion that would unmask RX. */
> +		omap_8250_enable_rx(up);
> +	}

[Severity: Medium]
Should UART_IIR be read and UART_OMAP_EFR2 cleared before calling
omap_8250_enable_rx() on UART_HAS_EFR2 ports?

On AM654/K3, am654_8250_handle_rx_dma() sets UART_OMAP_EFR2_TIMEOUT_BEHAVE
when arming RX DMA and clears UART_OMAP_EFR2 to 0x0 after reading UART_IIR
before unmasking RX.  That is why omap_8250_rx_dma_flush() skips
omap_8250_enable_rx() when UART_HAS_EFR2 is set.

AM654 does not soft-reset on runtime suspend and omap8250_restore_regs()
never writes UART_OMAP_EFR2.  Unmasking RX here leaves timeout behavior
armed with dma->rx_running cleared, causing spurious periodic RX timeout
interrupts on an empty FIFO and defeating autosuspend.

> +out_unlock:
> +	if (flush_rx)
> +		uart_port_unlock_irqrestore(&up->port, flags);
> +	if (ret) {
> +		dev_err(dev, "timed out waiting for reset done\n");
> +		return ret;
> +	}
> =20
> +	cancel_delayed_work(&priv->suspend_retry_work);
>  	priv->latency =3D PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
>  	schedule_work(&priv->qos_work);
>  	atomic_set(&priv->active, 0);

[Severity: Medium]
Can omap8250_irq() rearm RX DMA after uart_port_unlock_irqrestore() while
runtime suspend is still completing?

On SoCs without UART_ERRATA_CLOCK_DISABLE (such as AM654/K3 and OMAP2/3),
RX interrupts are unmasked before unlocking up->port.lock:

CPU0                                CPU1
omap8250_runtime_suspend()
  omap_8250_rx_dma_flush()
  omap_8250_enable_rx()
  uart_port_unlock_irqrestore()
                                    omap8250_irq()
                                      pm_runtime_get_noresume()
                                      omap_8250_dma_handle_irq()
                                        omap_8250_rx_dma()  <-- rearms DMA
                                      pm_runtime_put()
  atomic_set(&priv->active, 0)
  return 0
rpm_suspend() -> RPM_SUSPENDED      <-- clocks gated with RX DMA active

Neither pm_runtime_get_noresume() nor pm_runtime_put() sets
dev->power.deferred_resume, so rpm_suspend() still finishes suspending
the device.  The later RX DMA callback then accesses UART registers while
clocks are gated and without a runtime PM reference.

If omap8250_irq() fires after atomic_set(&priv->active, 0) instead, it
sets priv->active to 1 before suspend completes, causing the next
omap8250_runtime_resume() to return early and skip omap8250_restore_regs()
and RX DMA restart.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-submit-ser=
ial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com?part=3D9
