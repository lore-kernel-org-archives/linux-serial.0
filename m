Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410571;
	b=KPfVX8PMdd1nHPezabukfPl0UeDbJ1tTR3Sc/vC/SSORDLO8GmK2M1Kn1/nh/kgHK6Lq
	 7mJbwRkswHLZnHNgVSEBFT3WS/baelUhkF4ZfHYUgYwHOk1CTd1ZjssXvwureyPqMr/29
	 WRARjXspCPk798pWCQr57urX6fbLPuPMOQq1Ei3hcwt8hxKAj8IUnXwn5M+rdalLuM2G6
	 oq4MnalUQvO2g5ZfgeBZ2+p7PHutjTsBGqQ+xU0OsY9fWk55FSyAemaGOjypEQR5GJbcb
	 z2V0jrYyz2qyne8O2mZREFgtNGD7u0QmxFgTe2ODS36rwcG/X+dAXg6szNaPc4PXk7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k3f6Z4qSWxTXbpPriPrnNt+EUyZxsvQzg4z67GrUQVk=;
	b=yAt6otnAo3oRygn6RDaTTsYbfh786FTrUfXm/fT4YV0tkm3OEhEnEpj1mNJYqeXp79o4
	 IsZh3KlhT5bOKElhaE/AMoXmbCLN/zzGJgl3ZkqVEEQ+h7oL/r09IKvJ47myu4/ElL4EA
	 kCt+AQFcsyx16hGOlfLXiUnG6qbwNGF2Nla3qWCQz7q2pWVMZMo+cHy8i7F/LhRt60r5l
	 bWF7hBvaY5NxMdUYPb3z/eBq8OqMPaPyWO7VjBRB7E6KHT8P+qvhy4E6+/I/LBsolwB8H
	 chVQwM9QtzkblenfyRlTWMHPkH2Z7yEcfnNRwsvECVN80VHPjtIFPgPj15lLIF/mabg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIN1Hyoi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0F6606A31F;
	Wed, 16 Dec 2026 08:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIN1Hyoi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 835E71F00936;
	Wed, 16 Dec 2026 08:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410571;
	bh=k3f6Z4qSWxTXbpPriPrnNt+EUyZxsvQzg4z67GrUQVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lIN1HyoiniQZ0B6phAWnEJHURN6/NtkGVcqYuuQ+wv2mGcdfUGbANmgYKsOFluEGE
	 M2Thf8U07RaIlACJ9c1kbX9u6+GOHvcQMnt7ia5gppgiz6XoXd1xZFQmCTCIXH2Uk5
	 1czyH0qmDa/wTIqO+FZ2TLnRbLOIIHDBpV6kL1xTZ87mfX0MC4jaVNSJgKFpK94etX
	 fUQqzQHYeFqrGU/T6EHRnxLKshL27r6bw1BKDe0uTeX1RHHlN8YkZyHKXwxbIOcEGf
	 w3EcUPanpBg7JBeYABE3XvQ6R63FeJ5PhD/U0J7mjz/TyqN4CQRlxbDtc8ATY2xbeU
	 22V1c5xexYEaw==
Message-ID: <sashiko-outbox-272542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 9/9] serial: 8250: defer DMA cleanup if a channel
 fails to stop
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-9-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
 <20261215-submit-serial-8250-dma-cancel-v1-v17-9-24b663105f8d@gmail.com>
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
Date: Wed, 16 Dec 2026 08:42:51 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] serial: 8250: UAF of serial8250_dma_ctx without RCU grace
  period on release
- [Medium] serial: 8250: unbounded 1 Hz non-deferrable retry polling on
  DMA stop failure
- [Medium] serial: 8250: power-off and suspend proceed while deferred
  DMA is still active
- [Medium] serial: 8250: shutdown tears down LCR, FIFOs, and RX while
  DMA failed to stop
- [Medium] serial: 8250: CAP_SYS_ADMIN open bypasses
  serial8250_dma_busy() quarantine
--

commit a8f40614e0b4e03b67139844cc36a957dfe107af
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: defer DMA cleanup if a channel fails to stop

This commit allocates a per-open RCU-protected DMA callback context so that
if dmaengine_terminate_sync() fails during shutdown, serial8250_release_dma=
()
detaches the TX buffer, defers channel teardown to a delayed retry worker,
and rejects subsequent port startups with -EBUSY until cleanup completes.

Link: https://lore.kernel.org/r/20261029222734.3086943-2-rrangel@chromium.o=
rg/

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index c9b2bbeae2d7d..566107cc14f74 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> @@ -581,41 +631,148 @@ int serial8250_request_dma(struct uart_8250_port *=
p)

[ ... ]

> +static void serial8250_dma_retry(struct work_struct *work);
> +static DECLARE_DELAYED_WORK(serial8250_dma_work, serial8250_dma_retry);
> +
> +static void serial8250_dma_retry(struct work_struct *work)
> +{
> +	struct serial8250_dma_ctx *ctx, *next;

[ ... ]

> +	if (!list_empty(&serial8250_dma_pending))
> +		queue_delayed_work(system_freezable_wq, &serial8250_dma_work, HZ);
> +	mutex_unlock(&serial8250_dma_lock);
> +}

[Severity: Medium]
Does declaring serial8250_dma_work with DECLARE_DELAYED_WORK() and re-arming
it every second indefinitely cause perpetual idle wakeups on a permanent DMA
termination failure?

Because the timer is non-deferrable and has no backoff or retry cap, a
permanently stuck channel wakes idle CPUs at 1 Hz for the rest of system
uptime, blocking deep C-states and S0ix.  On providers such as
tegra186-gpc-dma, tegra_dma_terminate_all() also busy-polls
tegra_dma_stop_client() for 5 ms with interrupts disabled under tdc->vc.lock
and dumps channel registers on timeout, injecting repeated IRQ-disabled
stalls and continuous kernel log spam.  Using DECLARE_DEFERRABLE_WORK() with
exponential backoff or a bounded retry count would avoid this.

[ ... ]

> +	/* A failed terminate_sync() does not synchronize callbacks. */
> +	RCU_INIT_POINTER(ctx->port, NULL);
> +	done =3D serial8250_dma_stop(ctx, p->port.dev);
> +	if (!done)
> +		synchronize_rcu();

[Severity: High]
Can skipping synchronize_rcu() when serial8250_dma_stop() returns true cause
a use-after-free of ctx in a DMA completion callback?

dmaengine_terminate_sync() calls dmaengine_synchronize(), which is a no-op
when a DMA provider leaves device_synchronize NULL.  DesignWare DMA
(drivers/dma/dw/core.c, used with 8250_dw and 8250_lpss) leaves
device_synchronize NULL, does not kill dw->tasklet in dwc_terminate_all() or
dwc_free_chan_resources(), and invokes callbacks outside dwc->lock in
dwc_descriptor_complete():

CPU0 (softirq)                    CPU1
dw_dma_tasklet()
  dwc_descriptor_complete()
    unlock(&dwc->lock)
                                  serial8250_release_dma()
                                    RCU_INIT_POINTER(ctx->port, NULL)
                                    serial8250_dma_stop()
                                      dwc_terminate_all() -> 0
                                      dmaengine_synchronize() (no-op)
                                      dma_release_channel()
                                    kfree(ctx)
    serial8250_tx_dma_callback(ctx)
      rcu_dereference(ctx->port)  <-- use-after-free

serial8250_dma_retry() has the same race when it calls kfree(ctx) and
module_put(THIS_MODULE) right after serial8250_dma_stop() succeeds.  Freeing
ctx via kfree_rcu() or unconditionally calling synchronize_rcu() before
kfree(ctx) (and before module_put() in the retry worker) would close the
race.

>  	scoped_guard(uart_port_lock_irqsave, &p->port) {
> +		dma->ctx =3D NULL;
> +		dma->rxchan =3D NULL;
> +		dma->rx_buf =3D NULL;
>  		dma->rx_running =3D 0;
>  		dma->rx_terminating =3D false;
>  		dma->rx_pause_pending =3D false;
> -	}
> -	dma_free_coherent(dmaengine_get_dma_device(dma->rxchan), dma->rx_size,
> -			  dma->rx_buf, dma->rx_addr);
> -	dma_release_channel(dma->rxchan);
> -	dma->rxchan =3D NULL;
> -
> -	/* Release TX resources */
> -	dmaengine_terminate_sync(dma->txchan);
> -	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
> -			 UART_XMIT_SIZE, DMA_TO_DEVICE);
> -	dma_release_channel(dma->txchan);
> -	dma->txchan =3D NULL;
> -	scoped_guard(uart_port_lock_irqsave, &p->port) {
> +		dma->txchan =3D NULL;
>  		dma->tx_running =3D 0;
>  		dma->tx_terminating =3D false;
>  		dma->tx_paused_for_flush =3D false;
> -		uart_xmit_unblock(&p->port);
> +		if (ctx->txchan)
> +			ctx->tx_buf =3D uart_xmit_detach(&p->port);
> +		else
> +			uart_xmit_unblock(&p->port);
> +	}

[Severity: Medium]
As reported by Raul E Rangel on v9 [1], does clearing dma->rx_running and
dma->tx_running and returning void when serial8250_dma_stop() fails allow
shutdown to reset FIFOs and touch UART_RX while DMA is still active?

Immediately after serial8250_release_dma() returns, serial8250_do_shutdown()
(and omap_8250_shutdown()) still writes UART_LCR, calls
serial8250_clear_fifos(), and reads UART_RX.  On 8250_dw, writing UART_LCR
triggers dw8250_check_lcr() -> dw8250_idle_enter(), where dw8250_pause_dma()
becomes a no-op because rx_running and tx_running were already zeroed, so
loopback mode and FIFO resets run concurrently with the un-terminated DMA
transfer.

> +	if (done) {
> +		kfree(ctx);
> +		return;
>  	}
> =20
> -	dev_dbg_ratelimited(p->port.dev, "dma channels released\n");
> +	/* Keep the DMA slave and callback code alive beyond port removal. */
> +	ctx->dev =3D get_device(p->port.dev);
> +	ctx->mapbase =3D p->port.mapbase;
> +	ctx->iobase =3D p->port.iobase;
> +	__module_get(THIS_MODULE);
> +	guard(mutex)(&serial8250_dma_lock);
> +	list_add(&ctx->node, &serial8250_dma_pending);
> +	queue_delayed_work(system_freezable_wq, &serial8250_dma_work, HZ);
>  }

[Severity: Medium]
As reported by Raul E Rangel on v9 [1], does taking only get_device() here
still allow the UART to be powered off or suspended while deferred DMA is
active?

Once shutdown returns, serial core unconditionally calls
uart_change_pm(state, UART_PM_STATE_OFF) in uart_tty_port_shutdown() and
uart_suspend_port().  On 8250_dw, dw8250_runtime_suspend() then disables the
UART and APB clocks while the DMA channel is still targeting the FIFO; on
8250_mtk, mtk8250_runtime_suspend() can spin forever waiting on
MTK_UART_DEBUG0 if stuck TX DMA keeps the UART busy; and uart_suspend_port()
returns 0, letting system suspend freeze system_freezable_wq while the
channel remains active.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index b26a722520af3..5be415a1c084b 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> @@ -2464,6 +2458,10 @@ static int serial8250_startup(struct uart_port *po=
rt)
>  	struct uart_8250_port *up =3D up_to_u8250p(port);
>  	int ret;
> =20
> +	/* Even PIO must not race an old transfer on this UART. */
> +	if (serial8250_dma_busy(port))
> +		return -EBUSY;
> +

[Severity: Medium]
As reported by Raul E Rangel on v9 [1], can a CAP_SYS_ADMIN open bypass this
serial8250_dma_busy() quarantine?

When ops->startup() returns -EBUSY, uart_port_startup() converts any
non-zero return value into 1 for CAP_SYS_ADMIN callers, causing
uart_port_activate() to mark the port active and uart_open() to return 0.
On that open descriptor, TIOCSERCONFIG is dispatched in uart_ioctl() before
the tty_io_error() check and runs uart_do_autoconfig() -> release_port() and
serial8250_config_port() -> autoconfig(), which can unmap resources, enable
loopback, reset FIFOs, and read UART_RX while the deferred DMA transfer is
still running.

[1] https://lore.kernel.org/r/20261103161104.2449407-8-rrangel@chromium.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com?part=3D9
