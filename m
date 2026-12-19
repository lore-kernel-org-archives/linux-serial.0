Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657639;
	b=qKklPsE6xSMj/HP7veLYzv+n81zZMd8O6cDybra+VzJ+Bt/tYM4UYommSIo0TC9WRPP1
	 /+gzH9wyRT9FgGS2e6YZyzsmoPPl5dRHqxrIRlzIG5gqzXeJbXcrBDUSFuE3b16CsHNto
	 izFn8+p7yWb98XolyA1OM5rVqgA1rVao1esgTwdaewCgAln7CmBbh1fjjzLdYoZN4wKDO
	 39nUfGS3MGvM9kIZLr0GD+cfDrlKd3EHsohvKTyZN6NxJVSr8ZZ6iZ2sd+x/qRFBXss0q
	 UENhtCKdMUfqhJBFuOXllAaNS7JFTzXlziJ2MXyiH6JLKIyO+UxKr5QTPj1/3Q11PPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=it7V3gN+MFYS4yWEzEKtKC1EddbRnaDx2YwgaY52V2g=;
	b=ns+M9vVUpAMc3NVidzQRKiFQQiWAu2/lmAcm0tm7w6Ti7nROrNTNt1lh+8/sIRFy6TJs
	 uZuVNVK7txLD913aGn/rr6ZrFZVJutV7w1YoCqOVYQNNNDoid/89fGjuBG7hroV+sjBgb
	 fTnH4K6hmhRloyxZa3oW0Ym6zQdi/ec809OPtWMaC9aSNi+AGg3RnpGTU4Y3v1/CVjiJS
	 gzBylYcvNh+4+KTULKgcfJuR9pzM8avqSbujhaViTLJ4D4WG7DJO5EYdYQ3x+8MDQfolp
	 aqqiB65Rqt1V3cbWRJw/FPGmkgF7VlNklhjqjM6wH9gtooAehzxjlrrhThypL3giB6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWdqQm1U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A641606A32D;
	Sat, 19 Dec 2026 05:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWdqQm1U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34DB61F000DA;
	Sat, 19 Dec 2026 05:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797657639;
	bh=it7V3gN+MFYS4yWEzEKtKC1EddbRnaDx2YwgaY52V2g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aWdqQm1UxbKP60AnLlKiIQ94mTx9xGdwKNP/Q/4cxGVijC0Tbw/06/2fuQqAMQIb7
	 jl/91SW6oPXwwbo9UXgiULUwjocncB/54Y0r1iQp+coFpUtNEFyNiIfV+YjIGfP4E4
	 nm8EuJbwg5Ladb9SdEPqN1w1BPjVStMhkKtc6cjFx4YPMLkN14ZXwMpVuAL75jW5hW
	 KEMpk+qhNmUDnM+qK13+DilQlB8DH1fpcpURvDH+AYd633SZqoZ/Afh7kZNnOfpl33
	 DUCtxjKLhkbbPd2wK/U6C9YP8BPRVUqp5Onqt0jmqtOGOoOUww+rZLd8vll0cRJyuX
	 pBN8gBPMtPbFQ==
Message-ID: <sashiko-outbox-279035@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 15/15] serial: 8250: defer DMA cleanup if a channel
 fails to stop
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-15-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
 <20261218-submit-serial-8250-dma-cancel-v1-v18-15-02f62c3f636f@gmail.com>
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
Date: Sat, 19 Dec 2026 05:20:38 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] serial: 8250: suspend deadlock between serial8250_dma_wait()
  and freezable wq
- [Medium] serial: 8250: clearing port.dev on busy fallback skips
  serial8250_dma_wait()
- [Medium] serial: 8250: stale dma->stop_failed breaks DW LCR recovery
  after cleanup
- [Medium] serial: 8250: unconditional synchronize_rcu() in
  serial8250_dma_stop()
- [Medium] serial: core: missing uart_shutdown_pending() check in
  uart_poll_init()
- [Medium] serial: core: uart_set_info() and uart_do_autoconfig() leak
  PM ref on -EBUSY
- [Low] serial: 8250: uart_change_pm() desynchronizes pm_state when
  sleep is skipped
- [Low] serial: core: uart_set_info() misses target DMA-busy check
  before port change
--

commit e286b200fc0cfb900bcfab8c163a7be48ff5f6ec
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: defer DMA cleanup if a channel fails to stop

This commit defers DMA channel and buffer release to a freezable retry work
item when device_terminate_all() fails during 8250 shutdown, while blocking
port startup, reconfiguration, suspend, and removal teardown until cleanup
completes.

Link: https://lore.kernel.org/r/20261029222734.3086943-2-rrangel@chromium.o=
rg/

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index 86a7c7ed6e309..b53696bc408c1 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c

[ ... ]

> @@ -951,7 +962,30 @@ struct uart_8250_port *serial8250_register_8250_port=
(const struct uart_8250_port
>  	if (uart->port.type =3D=3D PORT_8250_CIR)
>  		return ERR_PTR(-ENODEV);
> =20
> -	ret =3D __serial8250_register_8250_port(uart, up);
> +	/* Preserve specified console flow control. */
> +	cons_flow =3D uart_cons_flow_enabled(&uart->port);
> +	if (uart->port.dev) {
> +		if (serial8250_dma_busy(&uart->port))
> +			return ERR_PTR(-EBUSY);
> +		if (uart->port.port_dev) {
> +			scoped_guard(mutex, &uart->port.state->port.mutex) {
> +				/* Do not remove an open DMA port before it has stopped. */
> +				if (serial8250_dma_busy(&uart->port) ||
> +				    (uart->dma && uart->dma->ctx))
> +					return ERR_PTR(-EBUSY);
> +				/* Exclude both open and ioctl-driven restarts. */
> +				uart->port.flags |=3D UPF_DEAD;
> +			}
> +		}
> +		uart_remove_one_port(&serial8250_reg, &uart->port);
> +		if (serial8250_dma_busy(&uart->port)) {
> +			uart->port.dev =3D NULL;
> +			uart->gpios =3D NULL;
> +			return ERR_PTR(-EBUSY);
> +		}
> +	}

[Severity: Medium]
Can clearing uart->port.dev to NULL on the post-removal busy fallback cause
serial8250_unregister_port() to skip serial8250_dma_wait()?

If the existing port is suspended, its dma->ctx is already NULL, so the
check under port->mutex passes.  uart_resume_port() does not check UPF_DEAD
before calling ops->startup(uport), so a concurrent resume on the original
owner device can race in after port->mutex is dropped:

CPU0                                  CPU1
serial8250_register_8250_port()
  lock(&port->mutex)
  uart->port.flags |=3D UPF_DEAD
  unlock(&port->mutex)
                                      uart_resume_port()
                                        lock(&port->mutex)
                                        ops->startup() -> requests DMA
                                        unlock(&port->mutex)
  uart_remove_one_port()
    ... -> serial8250_release_dma()
      stop fails; queues ctx->dev
  uart->port.dev =3D NULL
                                      serial8250_unregister_port()
                                        dev =3D uart->port.dev (NULL)
                                        serial8250_dma_wait(NULL)
                                          <-- returns immediately

When the original owner later unbinds, serial8250_dma_wait(NULL) does not
match ctx->dev and returns immediately, allowing remove and devres teardown
to disable clocks, assert reset, and unmap MMIO while DMA is still active.

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 3d4763c6c0f55..29f49b1f5a09f 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> +	/*
> +	 * A failed stop can leave readers of ctx->port. Providers without
> +	 * device_synchronize can also have a tasklet between dropping the
> +	 * channel lock and entering the callback, even on a successful stop.
> +	 * Wait before releasing channels, callback storage or module text.
> +	 */
> +	if (disconnect ||
> +	    (ctx->rxchan && !rx && !ctx->rxchan->device->device_synchronize) ||
> +	    (ctx->txchan && !tx && !ctx->txchan->device->device_synchronize))
> +		synchronize_rcu();

[Severity: Medium]
Does calling synchronize_rcu() unconditionally here introduce a full RCU
grace-period stall on every normal close, suspend, and port removal for
DMA providers without device_synchronize?

Many 8250 DMA controllers omit device_synchronize, including DesignWare AHB
DMAC (drivers/dma/dw/core.c), MediaTek UART APDMA, and ARM PL330.  On those
systems, every clean close(), each active port in uart_suspend_port(), and
__serial8250_unregister_port() (while holding global serial_mutex) will now
block for an RCU grace period even when no DMA transfer was submitted, and
serial8250_dma_retry() pays one per pending port in its loop.

[ ... ]

> +	if (!list_empty(&serial8250_dma_pending))
> +		queue_delayed_work(system_freezable_wq, &serial8250_dma_work, delay);

[Severity: High]
Can queuing serial8250_dma_work on system_freezable_wq deadlock system
suspend against device removal waiting in serial8250_dma_wait()?

Device removal holds device_lock(dev) across serial8250_unregister_port()
and blocks uninterruptibly in wait_event() until serial8250_dma_retry()
clears the pending entry.  If system suspend starts during hot-unplug or
another non-freezable removal path, freeze_kernel_threads() freezes
system_freezable_wq before dpm_suspend() acquires device_lock(dev):

CPU0 (hot-unplug)                     CPU1 (system suspend)
device_lock(dev)
serial8250_unregister_port()
  serial8250_dma_wait(dev)
    wait_event(...)
                                      freeze_kernel_threads()
                                        freezes system_freezable_wq
                                      dpm_suspend()
                                        device_suspend(dev)
                                          device_lock(dev)  <-- deadlock

Because serial8250_dma_retry() cannot run while system_freezable_wq is
frozen and thaw_kernel_threads() cannot run until dpm_suspend() completes,
suspend hangs permanently (or trips dpm_watchdog).  For userspace unbind or
rmmod, waiting uninterruptibly across backoff intervals up to 60 seconds
can also exceed freeze_timeout_msecs and fail process freezing.

> diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/=
8250_dw.c
> index be234224e82eb..12ee8b21409e8 100644
> --- a/drivers/tty/serial/8250/8250_dw.c
> +++ b/drivers/tty/serial/8250/8250_dw.c

[ ... ]

> @@ -308,6 +310,17 @@ static void dw8250_check_lcr(struct uart_port *p, un=
signed int offset, u32 value
>  	if ((value & ~UART_LCR_SPAR) =3D=3D (lcr & ~UART_LCR_SPAR))
>  		return;
> =20
> +	/*
> +	 * Never enter the FIFO-clearing recovery path after a DMA stop
> +	 * failure. Try the shadow break register if this UART has one.
> +	 */
> +	if (up->dma && up->dma->stop_failed) {
> +		if (!(value & UART_LCR_SBC) && d->data.srbr !=3D UART_RX)
> +			dw8250_writel_ext(p, DW_UART_SBCR, 0);
> +		d->break_clear_failed =3D !!(serial_port_in(p, UART_LCR) & UART_LCR_SB=
C);
> +		return;
> +	}

[Severity: Medium]
Does dma->stop_failed remain stale on DesignWare ports after deferred DMA
cleanup finishes, breaking later UART_LCR busy recovery?

On 8250_dw, up->dma stays non-NULL across dw8250_shutdown(), and
dma->stop_failed is only cleared inside serial8250_request_dma().  Once
serial8250_dma_retry() releases the channels, reopening the port runs
serial8250_do_startup() -> serial8250_initialize(), which writes UART_LCR
before serial8250_request_dma() runs, and TIOCSERCONFIG runs
serial8250_config_port() -> autoconfig() without calling
serial8250_request_dma() at all.

If USR.BUSY is set during those writes, dw8250_check_lcr() skips
dw8250_idle_enter() recovery, leaving UART_LCR unprogrammed while
spuriously clearing DW_UART_SBCR and overwriting d->break_clear_failed.
Clearing dma->stop_failed once shutdown's break-clear write completes
would avoid leaving it set past shutdown.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 98d007df96549..8a34faf909764 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> @@ -3153,7 +3163,8 @@ void serial8250_do_pm(struct uart_port *port, unsig=
ned int state,
>  {
>  	struct uart_8250_port *p =3D up_to_u8250p(port);
> =20
> -	serial8250_set_sleep(p, state !=3D 0);
> +	if (!serial8250_dma_busy(port))
> +		serial8250_set_sleep(p, state !=3D 0);
>  }

[Severity: Low]
Does skipping serial8250_set_sleep() here (and returning early in
omap_8250_pm()) leave state->pm_state desynchronized from hardware sleep
mode?

uart_change_pm() unconditionally sets state->pm_state =3D UART_PM_STATE_OFF
after calling port->ops->pm().  When serial8250_dma_retry() later releases
the channels, nothing programs UART_IERX_SLEEP, and subsequent
uart_change_pm(state, UART_PM_STATE_OFF) calls such as on suspend become
no-ops because state->pm_state is already UART_PM_STATE_OFF, leaving the
UART out of hardware sleep mode until reopened and cleanly closed.

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index c63a8a760280a..adc6864a3acc7 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> @@ -412,6 +441,9 @@ static int uart_port_startup(struct tty_struct *tty, =
struct uart_state *state,
>  	struct uart_port *uport =3D uart_port_check(state);
>  	int retval;
> =20
> +	/* Even a configuration-only open must wait for hardware release. */
> +	if (uart_shutdown_pending(uport))
> +		return -EBUSY;
>  	if (uport->type =3D=3D PORT_UNKNOWN)
>  		return 1;

[Severity: Medium]
Should uart_poll_init() also check uart_shutdown_pending() under
tport->mutex?

drivers/tty/serial/serial_core.c:uart_poll_init() {
	...
	port =3D uart_port_check(state);
	if (!port || port->type =3D=3D PORT_UNKNOWN ||
	    !(port->ops->poll_get_char && port->ops->poll_put_char))
		return -1;

	pm_state =3D state->pm_state;
	uart_change_pm(state, UART_PM_STATE_ON);
	...
}

Attaching kgdboc at runtime via tty_find_polling_driver() to a UART with
pending DMA cleanup powers on the port, calls poll_init() and
uart_set_options() -> set_termios(), and permits polling reads/writes on
FIFOs and data registers still owned by DMA.

[ ... ]

> @@ -1128,6 +1160,8 @@ static int uart_set_info(struct tty_struct *tty, st=
ruct tty_port *port,
>  		 * port/type/irq combination.
>  		 */
>  		uart_shutdown(tty, state);
> +		if (uart_shutdown_pending(uport))
> +			return -EBUSY;
>  	}
> =20
>  	if (change_port) {

[Severity: Low]
Can TIOCSSERIAL mutate uport and claim IO/MMIO resources for a DMA-busy
target address before uart_startup() rejects it?

The check above tests uart_shutdown_pending(uport) only against the old
address.  If an unused non-fixed slot is retargeted via uart_change_port()
to a DMA-busy port's mapbase or iobase whose region was released before
serial8250_dma_wait(), serial8250_request_port() (which does not check
serial8250_dma_busy()) claims the region and uart_set_info() updates uport
before uart_startup() returns -EBUSY without rolling back.

[ ... ]

> @@ -1300,14 +1334,16 @@ static int uart_do_autoconfig(struct tty_struct *=
tty, struct uart_state *state)
>  	 */
>  	scoped_cond_guard(mutex_intr, return -ERESTARTSYS, &port->mutex) {
>  		uport =3D uart_port_check(state);
> -		/* As in uart_set_info(), only refuse a hung up port. */
> -		if (!uport || !tty_port_active(port))
> +		/* As in uart_set_info(), exclude hangup and removal. */
> +		if (!uport || (uport->flags & UPF_DEAD) || !tty_port_active(port))
>  			return -EIO;
> =20
>  		if (tty_port_users(port) !=3D 1)
>  			return -EBUSY;
> =20
>  		uart_shutdown(tty, state);
> +		if (uart_shutdown_pending(uport))
> +			return -EBUSY;

[Severity: Medium]
Does returning -EBUSY here (and on the matching path in uart_set_info())
leak the open path's runtime PM reference?

uart_shutdown() clears tty_port_initialized(port) without calling
uart_change_pm(state, UART_PM_STATE_OFF).  When userspace later closes the
tty, tty_port_shutdown_locked() sees !tty_port_initialized(port) and skips
uart_tty_port_shutdown(), so uart_change_pm(state, UART_PM_STATE_OFF) is
never called.  On drivers such as 8250_dw (dw8250_do_pm()) and 8250_mtk,
this leaks the pm_runtime_get_sync() reference taken at open and keeps
UART clocks enabled even after deferred DMA cleanup finishes and the port
is closed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-submit-ser=
ial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com?part=3D15
