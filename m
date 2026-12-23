Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998858;
	b=J19WqGva8GUmgvEHFc/MwWSzB6aSdeYh8ye1VCtze1ZK0Y62UbMAyo1F5XI62yGWbAML
	 WfYBOzjomA1jEyLC1FRcU2a4GlsutPbdTP3YxqCgSB6vZazlgwr8cOWL5zr2yUfhYE1hE
	 L32GU7iGlc35aZgpJdqr2IV78PQuKb6hrF5vs+DRXuNybAr2RbOvcg5APIN4cAlgBj2Vi
	 5a+7UEOA5JMqsFBSGTiUQ44o7RICetKu6qxrVv3GE9l+b6jbboEI+xM8tNdr2cdlyfRf2
	 xhwTM1dQ4mI7pmnB/HF+zx62TGkV7vNiU7GbDGKNQEjsL8hAlvcWmRmybhI4zipAzmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998858;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2tBaSDcsfwBWNQ75sx/RNbfY95RmiKUrrE7TN8WbVdM=;
	b=wAS6zj2IS/egfzku+3nTwNLXAayDUG+RFhrcPR5EJU+RhHOLJEI7EmjpaoZ7qN/VQOwt
	 sgNZ5LwBRViSgV00u3pUsGFqkYdXrdlDd6lvyes9LLhiPEdtCcUkfACZnG2Rp9b+fCuf+
	 9lwqi99jKQ0H1YqOPBIDlxQdXS5gBWzVf3uQmxmkjzNHULrYq3btRjgY+9OIbUk8/jn3O
	 fvNm0AU/l8AXz+/gC+RmkvIg2I++OwiTxJicVUQnR3qT2Qf70S2gdsjDxv0VhrhTdSEj4
	 2qwVbXnYmz7VDaMGmUSnJ3D8bdfvI4hlMoYFEmngpfhLzNI4O1BELnwuAnVryaZhkww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l09vQsRd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294E0606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 04:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l09vQsRd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1FE01F000DB;
	Wed, 23 Dec 2026 04:07:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998857;
	bh=2tBaSDcsfwBWNQ75sx/RNbfY95RmiKUrrE7TN8WbVdM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l09vQsRdUKzijYBnyMGp6oJjyG0Mud9VGadqalfVMQ+XgFnXNDFMPnRl7o/2rqeiY
	 CNKniMvnkqx2C2AlqCWD4pXbCuYEowg8ctHp4/pV4yMO7kC1pYxUDUAbTT2SX4cbMX
	 dU2JNqx0yhxNYXJuTU5mzrah7vetmrQNiTHu7V1X97jt0oJ1kg2tPuZZ93vXQqBRbf
	 UTlutJQ6K2KQtiUohogYEZqHC4TH6TtzE6MhXGSnkOdCm54KVGKKq91ShRQgC0yM2O
	 tHWVQkgaRu3+G/D9eE3MHZWuqG8bFYRDoED6cclyVHFgEnYni1GNjekPJQd6lFL4SP
	 1uXBiOP/YYXwg==
Message-ID: <sashiko-outbox-285441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 13/26] serial: 8250_omap: serialize RX DMA
 completion and runtime PM recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-13-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-13-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:07:37 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] serial: 8250: overrun backoff suppresses PM retry when
  rpm_suspended is set
- [Medium] serial: 8250_omap: omap8250_recover_reset() publishes
  RPM_ACTIVE before restore
- [Medium] serial: 8250_omap: omap8250_retry_irq_resume() ignores
  priv->irq_masked
- [Medium] serial: 8250_omap: race between reset recovery and
  omap_8250_startup()
- [Medium] serial: 8250_omap: omap8250_irq_resume() drops deferred
  register updates
- [Medium] serial: 8250_omap: omap_8250_shutdown() leaves stale
  priv->wer enabled
- [Medium] serial: 8250: serial8250_do_get_mctrl() passes delta bits to
  MSR_to_TIOCM
- [Low] serial: 8250_omap: omap8250_recover_reset() mixes guard(mutex)
  with goto
--

commit 178eed66c367f7c31e1802fb07ef1225a4cfa441
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_omap: serialize RX DMA completion and runtime PM recovery

This commit fences suspended UART register accesses under port.lock using
rpm_suspended across 8250_port, 8250_core, and 8250_omap, serializes OMAP RX
DMA handling under port.lock, and adds threaded IRQ and delayed-work
recovery for runtime PM and soft-reset failures.

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index e7e9a585dea6b..749b74ab08693 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c
> @@ -856,8 +856,9 @@ static void serial_8250_overrun_backoff_work(struct w=
ork_struct *work)
>  	if ((up->port.flags & UPF_DEAD) || !up->port.state || serial8250_rx_blo=
cked(up))
>  		return;
>  	up->ier |=3D UART_IER_RLSI | UART_IER_RDI;
> +	/* OMAP also replays the shadow on a subsequent successful resume. */
>  	err =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> -	if (err =3D=3D -EAGAIN || err =3D=3D -EBUSY || err =3D=3D -EACCES) {
> +	if (!up->rpm_suspended && (err =3D=3D -EAGAIN || err =3D=3D -EBUSY || e=
rr =3D=3D -EACCES)) {
>  		/* A failed parent resume can keep returning -EBUSY. */
>  		unsigned int delay =3D up->overrun_retry_ms ?: 100;
> =20
> @@ -866,7 +867,7 @@ static void serial_8250_overrun_backoff_work(struct w=
ork_struct *work)
>  		return;
>  	}
>  	up->overrun_retry_ms =3D 0;
> -	if (err)
> +	if (err || up->rpm_suspended)
>  		return;
>  	serial_out(up, UART_IER, up->ier);
>  }

[Severity: Medium]
Does gating this retry on !up->rpm_suspended defeat transient runtime PM
retries for OMAP?

If an OMAP UART autosuspends during the overrun backoff delay and
PM_RUNTIME_ACQUIRE_AUTOSUSPEND() transiently fails (for example -EBUSY from
a parent that failed to resume), omap8250_runtime_resume() does not run and
up->rpm_suspended stays true.  This skips rescheduling up->overrun_backoff,
leaving RX interrupts masked in hardware and wedging reception until an
unrelated event resumes the UART.  Cases that should not retry (err =3D=3D 0
during reset recovery or -ETIMEDOUT) already fail the errno check without
!up->rpm_suspended.

> diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/825=
0/8250_omap.c
> index 0dacc039d2bb0..bb5dbad7901f4 100644
> --- a/drivers/tty/serial/8250/8250_omap.c
> +++ b/drivers/tty/serial/8250/8250_omap.c

[ ... ]

> +static void omap8250_retry_irq_resume(struct work_struct *work)
> +{
> +	struct omap8250_priv *priv =3D container_of(to_delayed_work(work),
> +					    struct omap8250_priv, irq_resume_work);
> +	struct uart_8250_port *up =3D priv->uport;
> +	struct device *dev =3D up->port.dev;
> +	bool unmask, suspended;
> +
> +	if (pm_runtime_resume_and_get(dev)) {
> +		guard(uart_port_lock_irqsave)(&up->port);
> +		if (!priv->irq_shutdown)
> +			mod_delayed_work(system_freezable_wq, &priv->irq_resume_work,
> +					 msecs_to_jiffies(100));
> +		return;
> +	}
> +	scoped_guard(uart_port_lock_irqsave, &up->port) {
> +		suspended =3D up->rpm_suspended;
> +		if (suspended) {
> +			unmask =3D false;
> +			if (!priv->irq_shutdown)
> +				mod_delayed_work(system_freezable_wq, &priv->irq_resume_work,
> +						 msecs_to_jiffies(100));
> +		} else {
> +			unmask =3D omap8250_take_irq_unmask_locked(priv, false);
> +		}
> +	}
> +	if (suspended) {
> +		pm_runtime_put_noidle(dev);
> +		return;
> +	}
> +	if (unmask)
> +		enable_irq(up->port.irq);
> +	pm_runtime_mark_last_busy(dev);
> +	pm_runtime_put_autosuspend(dev);
> +}

[Severity: Medium]
Can omap8250_retry_irq_resume() wake an idle UART or poll indefinitely after
the IRQ has already been unmasked?

When another resume path succeeds before the 100 ms timer fires,
omap8250_irq_resume() clears priv->irq_masked and calls enable_irq() without
cancelling priv->irq_resume_work.  When the delayed work runs, it calls
pm_runtime_resume_and_get() without checking priv->irq_masked, and if that
call fails or observes up->rpm_suspended, both retry branches only check
!priv->irq_shutdown and keep re-arming every 100 ms even though no IRQ is
masked.

[ ... ]

> @@ -797,18 +952,36 @@ static void omap_8250_shutdown(struct uart_port *po=
rt)
>  				up->dma->rx_running =3D 0;
>  		}
>  		up->ier =3D 0;
> -		serial_out(up, UART_IER, 0);
> +		priv->irq_shutdown =3D true;
> +		port->status &=3D ~UPSTAT_SYNC_FIFO;
> +		if (accessible) {
> +			serial_out(up, UART_OMAP_WER, 0);
> +			if (priv->habit & UART_HAS_EFR2)
> +				serial_out(up, UART_OMAP_EFR2, 0x0);
> +			serial_out(up, UART_IER, 0);
> +		} else {
> +			up->lcr &=3D ~UART_LCR_SBC;
> +		}
>  	}

[Severity: Medium]
Should omap_8250_shutdown() also clear priv->wer to 0?

Neither branch updates priv->wer, so when reset recovery calls
omap8250_irq_resume(priv, true) or runtime suspend soft-resets the UART, the
stale non-zero priv->wer is written back to UART_OMAP_WER, re-enabling
module-level wakeups on a closed port.

[ ... ]

> +static void omap8250_irq_resume(struct omap8250_priv *priv, bool reset)
> +{
> +	struct uart_8250_port *up =3D priv->uport;
> +	bool unmask;
> =20
> -	if (!timeout) {
> -		dev_err(dev, "timed out waiting for reset done\n");
> -		return -ETIMEDOUT;
> +	if (!up)
> +		return;
> +
> +	scoped_guard(uart_port_lock_irqsave, &up->port) {
> +		if (reset || omap8250_lost_context(up)) {
> +			omap8250_restore_regs(up);
> +			if (reset)
> +				serial_out(up, UART_OMAP_WER, priv->wer);
> +		}
> +		if (priv->mctrl_pending) {
> +			__omap8250_set_mctrl(&up->port, priv->pending_mctrl);
> +			priv->mctrl_pending =3D false;
> +		}
> +		/* Publish register access in the same section as the last RX check. */
> +		if (up->dma && up->dma->rxchan && !(priv->habit & UART_HAS_EFR2) &&
> +		    !up->dma->rx_running)
> +			omap_8250_rx_dma(up);
> +
> +		/* stop_rx() may have updated only the shadow, even if SCR survived. */
> +		serial_out(up, UART_IER, up->ier);

[Severity: Medium]
Can omap8250_irq_resume() drop deferred register updates when the UART
retains context across idle?

Because guard(serial8250_rpm)(up) ignores pm_runtime_get_sync() errors,
callbacks such as omap_8250_set_termios_atomic(), omap_8250_pm(),
serial8250_do_break_ctl(), and omap_8250_shutdown() can run with
up->rpm_suspended true (for example on a transient -EBUSY or -EACCES) and
record changes only in software shadows.  On SoCs without soft reset on
suspend (such as OMAP2, OMAP3, and AM654), UART_OMAP_SCR survives idle, so
the next resume skips omap8250_restore_regs(up).  The bare UART_IER write
also cannot apply deferred UART_IERX_SLEEP without UART_EFR_ECB, leaving
hardware registers desynchronized from the shadow state.

[ ... ]

> +static void omap8250_recover_reset(struct work_struct *work)
> +{
> +	struct omap8250_priv *priv =3D container_of(to_delayed_work(work),
> +						  struct omap8250_priv, reset_work);
> +	struct uart_8250_port *up =3D priv->uport;
> +	struct device *dev =3D up->port.dev;
> +
> +	/* Failed force_suspend leaves runtime PM active and re-enabled. */
> +	if (READ_ONCE(priv->resume_after_reset)) {
> +		if (omap8250_runtime_resume(dev)) {
> +			queue_delayed_work(system_freezable_wq, &priv->reset_work, HZ);
> +			return;
> +		}
> +		serial8250_resume_port(up);
> +		WRITE_ONCE(priv->resume_after_reset, false);
> +		pm_runtime_put_autosuspend(dev);
> +		return;
> +	}

[Severity: Medium]
Can the resume_after_reset path race with a concurrent uart_open()?

After a failed console pm_runtime_force_suspend(), uport->suspended is 1,
TTY_PORT_INITIALIZED is cleared, and runtime PM is active.  Because
omap8250_recover_reset() clears up->rpm_suspended before
serial8250_resume_port() acquires port->mutex, a concurrent open can
activate the port before resume finishes:

CPU0 (kworker)                    CPU1 (open)
omap8250_recover_reset()
  omap8250_runtime_resume()
    up->rpm_suspended =3D false
                                  uart_open() -> omap_8250_startup()
                                    locks port->mutex
                                    activates port (uport->suspended =3D=3D=
 1)
                                    unlocks port->mutex
  serial8250_resume_port()
    locks port->mutex
    restores termios  <-- clobbers active TTY termios

In omap_8250_startup(), up->rpm_suspended is also read without holding
port->lock, racing with omap8250_irq_resume().  In addition, if
omap_8250_startup() returns early on PM error or up->rpm_suspended, it
leaves priv->irq_shutdown cleared to false because tty_port_open() does not
call shutdown() on activation failure.

> +	pm_runtime_get_noresume(dev);
> +	pm_runtime_barrier(dev);
> +	guard(mutex)(&up->port.state->port.mutex);
> +	if (!priv->reset_pending || !pm_runtime_enabled(dev))
> +		goto put;
> +
> +	if (!(uart_read(priv, UART_OMAP_SYSS) & OMAP_UART_SYSS_RESETDONE)) {
> +		queue_delayed_work(system_freezable_wq, &priv->reset_work, HZ);
> +		goto put;
> +	}
> +
> +	if (pm_runtime_set_active(dev)) {
> +		dev_err(dev, "Failed to reactivate UART after reset\n");
> +		queue_delayed_work(system_freezable_wq, &priv->reset_work, HZ);
> +		goto put;
> +	}
> +	priv->reset_pending =3D false;
> +	omap8250_irq_resume(priv, true);

[Severity: Medium]
Does calling pm_runtime_set_active(dev) before omap8250_irq_resume(priv, tr=
ue)
expose unrestored post-reset registers to concurrent callers?

pm_runtime_set_active() clears runtime_error while runtime_status is already
RPM_ACTIVE, so callers that do not hold port->mutex see pm_runtime_get_sync=
()
succeed before omap8250_irq_resume() restores registers and clears
up->rpm_suspended:

CPU0 (kworker)                    CPU1 (console setup)
omap8250_recover_reset()
  pm_runtime_set_active(dev)
                                  serial8250_console_setup()
                                    pm_runtime_get_sync() -> 0
                                    probe_baud()  <-- DLL/DLM =3D=3D 0, div=
 by 0
  omap8250_irq_resume(priv, true)
    omap8250_restore_regs(up)
    up->rpm_suspended =3D false

During the same window, uart_carrier_status() also sees runtime PM active
and falls back to stale msr_saved_flags while up->rpm_suspended is still
true.

> +	pm_runtime_put_autosuspend(dev);
> +	return;
> +put:
> +	pm_runtime_put_noidle(dev);
> +}

[Severity: Low]
This isn't a runtime bug, but omap8250_recover_reset() mixes guard(mutex)
with goto put unwinding, which also runs pm_runtime_put_noidle() while
port->mutex is still held.  Using scoped_guard(mutex, ...) avoids mixing
cleanup styles.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index a3fbdaab6025b..5f3f2c8d3a929 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> @@ -1988,8 +2008,14 @@ unsigned int serial8250_do_get_mctrl(struct uart_p=
ort *port)
>  	unsigned int status;
>  	unsigned int val;
> =20
> -	scoped_guard(serial8250_rpm, up)
> +	if (up->rpm_suspended) {
> +		status =3D up->msr_saved_flags;
> +	} else if (port->flags & UPF_RPM_MCTRL) {
>  		status =3D serial8250_modem_status(up);
> +	} else {
> +		guard(serial8250_rpm)(up);
> +		status =3D serial8250_modem_status(up);
> +	}
> =20
>  	val =3D serial8250_MSR_to_TIOCM(status);
>  	if (up->gpios)

[Severity: Medium]
Will serial8250_MSR_to_TIOCM(up->msr_saved_flags) always return 0 when
up->rpm_suspended is true?

up->msr_saved_flags only stores delta bits (MSR_SAVE_FLAGS is
UART_MSR_ANY_DELTA, bits 0..3), whereas serial8250_MSR_to_TIOCM() only tests
the level bits UART_MSR_DCD, UART_MSR_RI, UART_MSR_DSR, and UART_MSR_CTS
(bits 4..7).  During a recovery window where runtime PM reports RPM_ACTIVE
while up->rpm_suspended is still true (such as resume_after_reset),
uart_change_line_settings() sees TIOCM_CTS clear and sets hw_stopped =3D tr=
ue
under software CTS flow control, stalling TX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D13
