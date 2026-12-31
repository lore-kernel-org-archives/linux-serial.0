Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798758641;
	b=wTHhNit+qySmdYuTFXNvuL5KM6vCXRmY1yqFm9duQwjcUS+KBYU4g5DbNZorLH91zo9h
	 m64j/Yu/CyEmjBL4eyNKDL3yyFY1m9b9xhcPDym74en1MI1E7b6saRBFFcIKqoZ5AGEvX
	 wsZ6lxO6UbEgsafM69IRfY7hPzFVxbkZyzCqiZwTPhbXd4ojtI2NdvyXjHI+TUilO0KEm
	 hUi+X313oouCFbbJ3D7RWB7qbEs5k73EfKxK9FZVwOG6xnT9c4tMiap/guQJaCyilZz1p
	 22XRvKIlmNpD/pnZqPfvnBZ/a+l2hoFLodOXr7yHTHYWEn84alMXtvflViYyM2fyXVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798758641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=it7TZrUxwnPqN5fLNz/m3VsvUpD2h8QJQYA3TqCajAg=;
	b=gAAYWxUAssLeCRjqtb9k7dzKRQxYnmnnS0DASw+hc6U3dr60dhJHXg/RzxvFOHf+rxVl
	 lzPQYFO/L/XKdSnmASazLWdhWsCS1GlW7LceiaEBVg+HpLK+Ur+efxX30io7VXieCrdMo
	 l+BbItEZ9zrBwtJGlD83jQWNEDAaUNspszKvZsWI71frkTsJHyazK5HKVzZxvG71z/BER
	 jsD/PZdaW6TF74e3MhFKsqXOGpjy/3Z3tSTZOpYZQ3ZfjIZ+iv0bbLDGE43INAetNdcpI
	 FIZ730RSwRkUjI1CKA3giQMUBqMXEjUucbwBp/b6ebE/sE2Nair1gVAL850/rYjBAMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfVAlaoy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CF3606A31F
	for <linux-serial@vger.kernel.org>; Thu, 31 Dec 2026 23:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfVAlaoy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4A51F000C4;
	Thu, 31 Dec 2026 23:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798758640;
	bh=it7TZrUxwnPqN5fLNz/m3VsvUpD2h8QJQYA3TqCajAg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SfVAlaoyWCGLb7bCddJrbovck3SVtZnDlXiobLDCoYeaN7KfSORV6OWFSNsPSnw5p
	 eqGLa51fiuBbRkbUsrdbrliG08JMMLoGPou3/5JY4hywn1SmfmPxbRxGCXBv1Q6BAy
	 ViM26/b6COF2l+e7NVIzKuwwNvnKCY9i6/fGzZZEiaBSSpvc6SMIncCAF6N4FlFBaL
	 0bsr5s4HA8HcRcFXT3UAKcGtL3xOEaNeZpbFFA52sJUFjrseG5QzpUC/qqIjC9i5Vy
	 XxVKtqyG60nzvdhhKFV4E4kpz/paJieuoeCfZtat/ZvKsReIf3VZbbxoCTsOtOR5L/
	 8EHAJIkLW9i6A==
Message-ID: <sashiko-outbox-294300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: core: Resume the port before taking the port
 lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sen Wang" <sen@ti.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261231223927.3577062-1-sen@ti.com>
References: <20261231223927.3577062-1-sen@ti.com>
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
Date: Thu, 31 Dec 2026 23:10:40 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] serial: core: unchecked pm_runtime_get_sync() errors across
  modified ops
- [Medium] serial: core: overbroad runtime PM guard defeats sync suspend
  on teardown
- [Medium] serial: core: unconditional runtime PM ops contend on shared
  port->dev lock
- [Low] serial: core: uart_set_ldisc() resumes port before checking
  ops->set_ldisc
--

commit 76fd5ff241db921a157c4404298a921279a2ac9d
Author: Sen Wang <sen@ti.com>

serial: core: Resume the port before taking the port lock

This commit resumes the UART port via runtime PM before taking the port lock
in several serial_core paths so drivers do not attempt to resume from atomic
context.

Link: https://lore.kernel.org/r/alSv8BPCOiyKvOI2@tlindgre-MOBL1

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index 0b588273f9471..c706ff83b5ecf 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c
> @@ -184,6 +184,7 @@ uart_update_mctrl(struct uart_port *port, unsigned in=
t set, unsigned int clear)
>  {
>  	unsigned int old;
> =20
> +	guard(pm_runtime_active_auto)(port->dev);
>  	guard(uart_port_lock_irqsave)(port);
>  	old =3D port->mctrl;
>  	port->mctrl =3D (old & ~clear) | set;

[Severity: Medium]
Should the return value of pm_runtime_get_sync() be checked here and at the
other modified sites (including uart_wait_modem_status())?

guard(pm_runtime_active_auto)() expands to pm_runtime_get_sync() and discar=
ds
its error.  If runtime resume fails (for instance, parent resume returns
-EBUSY or the driver callback fails), rpm_resume() leaves runtime_status as
RPM_SUSPENDED without setting runtime_error.

Execution then takes the port lock and enters driver ops with clocks or pow=
er
domains still off.  On UART_CAP_RPM drivers such as 8250_omap, a nested
resume call inside the port lock still hits might_sleep_if() and can
re-enter omap8250_runtime_resume() -> guard(uart_port_lock_irq)(&up->port),
causing a self-deadlock.

In uart_set_rs485_config(), ignoring a resume failure also skips rolling ba=
ck
the RS485 termination and RX-during-TX GPIOs updated just before the guard.
PM_RUNTIME_ACQUIRE_AUTOSUSPEND() with PM_RUNTIME_ACQUIRE_ERR() propagates
resume errors while succeeding transparently when runtime PM is disabled.

[ ... ]

> @@ -1120,6 +1122,7 @@ static int uart_tiocmget(struct tty_struct *tty)
>  	    state->pm_state !=3D UART_PM_STATE_ON)
>  		return -EIO;
> =20
> +	guard(pm_runtime_active_auto)(uport->dev);
>  	guard(uart_port_lock_irq)(uport);
> =20
>  	return uport->mctrl | uport->ops->get_mctrl(uport);

[Severity: Medium]
Will calling guard(pm_runtime_active_auto)() unconditionally in
uart_tiocmget() and uart_update_mctrl() introduce cross-port lock contention
when runtime PM is disabled?

Even with disable_depth > 0, __pm_runtime_resume() and
pm_runtime_put_autosuspend() still take dev->power.lock with IRQs disabled
twice, update usage_count atomically, and call ktime_get_mono_fast_ns().
Multi-port controllers such as 8250_pci share one port->dev across all port=
s,
so concurrent TIOCMGET calls or RX throttling via uart_throttle() and
uart_unthrottle() will serialize on dev->power.lock.

Gating the runtime PM acquisition on pm_runtime_enabled(port->dev) (as
uart_port_start_tx() does) would avoid this overhead when runtime PM is
disabled.

[ ... ]

> @@ -1680,6 +1686,7 @@ static void uart_set_ldisc(struct tty_struct *tty)
>  	if (!uport || tty_io_error(tty))
>  		return;
> =20
> +	guard(pm_runtime_active_auto)(uport->dev);
>  	if (uport->ops->set_ldisc)
>  		uport->ops->set_ldisc(uport, &tty->termios);
>  }

[Severity: Low]
Could !uport->ops->set_ldisc be checked before guard(pm_runtime_active_auto=
)?
Most serial drivers leave ops->set_ldisc NULL, so TIOCSETD will otherwise
synchronously resume a suspended UART and schedule autosuspend when there is
no callback to invoke.

[ ... ]

> @@ -1777,6 +1784,7 @@ static void uart_tty_port_shutdown(struct tty_port =
*port)
>  	if (WARN(!uport, "detached port still initialized!\n"))
>  		return;
> =20
> +	guard(pm_runtime_active_auto)(uport->dev);
>  	scoped_guard(uart_port_lock_irq, uport)
>  		uport->ops->stop_rx(uport);
> =20
> @@ -2078,6 +2086,7 @@ static void uart_line_info(struct seq_file *m, stru=
ct uart_state *state)
>  		pm_state =3D state->pm_state;
>  		if (pm_state !=3D UART_PM_STATE_ON)
>  			uart_change_pm(state, UART_PM_STATE_ON);
> +		guard(pm_runtime_active_auto)(uport->dev);
>  		scoped_guard(uart_port_lock_irq, uport)
>  			status =3D uport->ops->get_mctrl(uport);
>  		if (pm_state !=3D UART_PM_STATE_ON)

[Severity: Medium]
Does holding guard(pm_runtime_active_auto)(uport->dev) across
uart_port_shutdown() and uart_change_pm() defeat synchronous runtime suspend
on teardown?

Drivers such as 8250_dw, 8250_mtk, stm32-usart, and qcom_geni_serial call
pm_runtime_put_sync() or pm_runtime_put_sync_suspend() in ops->shutdown() or
ops->pm(UART_PM_STATE_OFF) to gate clocks synchronously.  Because the outer
guard keeps usage_count above zero, those puts return without suspending, a=
nd
teardown is deferred to an asynchronous pm_runtime_put_autosuspend() on pm_=
wq
after port->mutex is released.

Scoping the runtime PM guard tightly around only the locked stop_rx() and
get_mctrl() sections preserves synchronous suspend semantics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231223927.3577=
062-1-sen@ti.com?part=3D1
