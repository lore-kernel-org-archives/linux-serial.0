Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132015;
	b=o9f+Z7tMCv1ERSkU93sqx5LIqVKj5SjhzuTGbcSFybFlBA2Z2UtJsN1KmF/rYN4JZiJ6
	 M1eYqazeSQjHqoyEsroA2AmW4iXHoDHH6bxLNblj8F2AY9xdK22omERdasH9jldynkqII
	 f2hTg4l0QEvxMsYyepfYyaJHRxL4IqXoAcSSD80le57G5IVDmSkEMuOhPslNtW9Gj4LrS
	 7Nq/TFVWFKR5zRC68s130xgp4fFGRtxWEAwLCrIlbm4AdqJSEFGNtIkZK2WSnRwOsc4Db
	 NKfse4sPFPM6TwkXCws+5snmMbpcqIi3Hfxkj/2BYaedqykJCvr4KaVbNsne1caiB1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sooceDE/TwBqJ8h3FgJPH0JMF+71NJF/QNGsR2gWwVA=;
	b=vMGB21FL4TV8NVZXHxdPFn8cHO/LthzlqsJSd88Pb1OXtrV/b8qOteg3GUov63MSX3q9
	 hJNeQPuDbvhFUfPzCQ+lmly2LUhcaGnCpqG2X5K8MsR7k1sAt9WRsQXTdunhNRO822zx7
	 eQ6oW+l/NftWKRWMSBXYPBM0kzQDQm3XWGgPlz1r1ku/IE5P6S/oWbcjLd9dFBFK5CtXH
	 Lxbk/CyD+G6q4hO7UXQVvn11zzUDIOJfucfL+6U0cuK1j18NIHUxVRR4btO2mwGywqBr8
	 Rbbs9BUj4in6gGrOAzTuJC/xPPw8lVRl+1qPXsxWEchKoAv9BnKgNTqizgkRHTUIoog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EaG9DDH6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26123606A31D;
	Sun, 13 Dec 2026 03:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EaG9DDH6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 688F31F00936;
	Sun, 13 Dec 2026 03:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797132014;
	bh=sooceDE/TwBqJ8h3FgJPH0JMF+71NJF/QNGsR2gWwVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EaG9DDH6tNDvsXas3gw3swqdNmUPaYDLsFSyhH39R/v2bPM1DAA6n+qsDGs+1wbJ7
	 hm9SphX30Ts3H1qmiElZ9g+iXERWvtCJh3DVji4xOtgWI3P9vAPcCUQkWCHjHZMS9H
	 ubmlfiMMmsu0nCkaLPKL18HFZ7gFsxkDLtdg873acSenkXvFTXOhRTv5i0MHKRx32E
	 k4WxqFnA2FQj/1bhvIk76cR6lVCbWxmgMjRkBFjcE5C4kA8gO0RzdatJvZ5TqvckXu
	 OZxMZ1PV/Pc8G8D2beTJIGSQsrHdJfQ5MsFP8beziOQr7PneHRFLYDh5oz8HoVhmmm
	 Hb9GajnXtWhJg==
Message-ID: <sashiko-outbox-266250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: 8250: Fix RS485 timer cancellation deadlock
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>, linux-serial@vger.kernel.org, linux-rt-devel@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261213030458.123667-1-shanshanzhang711@gmail.com>
References: <20261213030458.123667-1-shanshanzhang711@gmail.com>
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
Date: Sun, 13 Dec 2026 03:20:14 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] serial: 8250: missing EXPORT_SYMBOL_GPL for
  serial8250_em485_destroy_flush()
- [High] serial: 8250: unregister flushes em485 before
  uart_remove_one_port()
- [High] serial: 8250: stale stop_tx_timer calls serial8250_rpm_get()
  before check
- [Medium] serial: 8250: port re-registration does not destroy or flush
  em485
- [Medium] serial: 8250: serial8250_em485_init() returns spurious -EBUSY
  on re-enable
- [Medium] serial: 8250: serial8250_suspend_port() omits
  em485_destroy_work flush
- [Low] serial: 8250: Fixes trailer cites e490c9144cfa instead of
  6e0a5de2136b
--

commit f27fec6a471b4c71459c0bfa1f996123fa3d24d7
Author: ShanShanZhang <shanshanzhang711@gmail.com>

> serial: 8250: Fix RS485 timer cancellation deadlock
>
> serial8250_em485_destroy() can be called from ->rs485_config() while the
> UART port lock is held.  It calls hrtimer_cancel(), which waits for a
> running hrtimer callback to finish.  Both em485 hrtimer callbacks take
> the same UART port lock, so the following lock cycle is possible:
>
>     CPU A: ->rs485_config()
>            hold uart port lock
>            hrtimer_cancel() waits for callback
>
>     CPU B: hrtimer callback
>            waits for uart port lock
>
> The wait path can sleep on PREEMPT_RT and busy-waits otherwise, so it is
> not valid under the interrupt-disabled port lock.  Simply changing to
> hrtimer_try_to_cancel() is also insufficient because a callback that is
> already running may still dereference the em485 instance if it is freed.
>
> Detach the em485 state under the port lock and mark its timers stale.
> Queue a work item to cancel and free it after dropping the lock.  The
> callbacks ignore detached instances, so a still pending timer can fire
> safely while waiting for cleanup.  Re-enabling software RS485 returns
> -EBUSY until the old instance has been released.
>
> serial8250_unregister_port() flushes the cleanup work before the port is
> removed or potentially reinitialized.
>
> Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

[Severity: Low]
The Fixes: tag cites e490c9144cfa ("tty: Add software emulated RS485 support
for 8250"), which used non-waiting del_timer() calls in
serial8250_em485_destroy().  The hrtimer_cancel() calls that introduce this
deadlock were added in 6e0a5de2136b ("serial: 8250: Use hrtimers for rs485
delays").  Should this be:

  Fixes: 6e0a5de2136b ("serial: 8250: Use hrtimers for rs485 delays")

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index 42319843cb5b0..685ce7b0fcf7f 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c
> @@ -951,6 +951,7 @@ void serial8250_unregister_port(struct uart_8250_port=
 *uart)
>  		guard(uart_port_lock_irqsave)(&uart->port);
>  		serial8250_em485_destroy(uart);
>  	}
> +	serial8250_em485_destroy_flush(uart);
> =20
>  	uart_remove_one_port(&serial8250_reg, &uart->port);
>  	if (serial8250_isa_devs) {

[Severity: High]
Can a concurrent TIOCSRS485 ioctl race with serial8250_unregister_port()
because em485 is destroyed and flushed before uart_remove_one_port()?

uart_ioctl(TIOCSRS485) -> uart_set_rs485_config() does not take serial_mutex
and remains reachable until uart_remove_one_port() hangs up the tty and
drains state->refcount:

CPU0                              CPU1
serial8250_unregister_port()
  if (uart->em485) ...
  serial8250_em485_destroy_flush()
                                  uart_ioctl(TIOCSRS485)
                                    serial8250_em485_init()
                                    serial8250_em485_destroy()
                                      queue_work(..., em485_destroy_work)
  uart_remove_one_port()
  serial8250_init_port()
    INIT_WORK(&up->em485_destroy_work, ...)  <-- corrupts queued work

In addition, the unlocked if (uart->em485) check can observe NULL after a
concurrent serial8250_em485_destroy() clears p->em485 but before it calls
queue_work(), causing flush_work() to return before the work is queued.
When serial8250_isa_devs is NULL, subdrivers such as
of_platform_serial_remove() also assert reset and disable runtime PM right
after serial8250_unregister_port() returns.

Destroying and flushing em485 after uart_remove_one_port() completes, and
before serial8250_init_port() or clearing uart->port.dev, would close both
races.

[Severity: Medium]
Does __serial8250_register_8250_port() also need to destroy and flush em485
when reusing an existing port slot?

When serial8250_register_8250_port() replaces a matching slot,
__serial8250_register_8250_port() calls uart_remove_one_port() and then
overwrites uart->capabilities, uart->port.dev, and the RS485 callbacks
without holding uart->port.lock (and clears uart->port.dev on error).
Unflushed detached timers from the previous port can still run against those
fields, and a non-NULL uart->em485_zombie causes uart_rs485_config() on the
new port to receive -EBUSY and wipe port->rs485 and its GPIOs.

[Severity: Medium]
Should serial8250_suspend_port() (and serial8250_suspend() in
8250_platform.c) also flush em485_destroy_work before uart_suspend_port()?

Because serial8250_em485_destroy() now defers hrtimer_cancel() to system_wq,
disabling RS485 shortly before system suspend can leave a detached
stop_tx_timer armed after uart_suspend_port() powers down the port, allowing
its callback to call serial8250_rpm_get() on a suspending or suspended
device.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 36b2b0a2c05cd..ec331ebaa1240 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> @@ -571,6 +573,10 @@ static int serial8250_em485_init(struct uart_8250_po=
rt *p)
>  	/* Port locked to synchronize UART_IER access against the console. */
>  	lockdep_assert_held_once(&p->port.lock);
> =20
> +	/* A previous instance is still being released by em485_destroy_work. */
> +	if (READ_ONCE(p->em485_zombie))
> +		return -EBUSY;
> +
>  	if (p->em485)
>  		goto deassert_rts;
> =20
> @@ -604,21 +610,41 @@ static int serial8250_em485_init(struct uart_8250_p=
ort *p)
>   *	The function is supposed to be called from .rs485_config callback
>   *	or from any other callback protected with p->port.lock spinlock.
>   *
> + *	hrtimer_cancel() may wait for a callback which takes p->port.lock, so
> + *	the timers cannot be waited for while holding that lock.  Detach the
> + *	instance and release it from em485_destroy_work() instead.  A later
> + *	serial8250_em485_init() returns -EBUSY until the instance is freed.
> + *
>   *	See also serial8250_em485_init()
>   */
>  void serial8250_em485_destroy(struct uart_8250_port *p)
>  {
> -	if (!p->em485)
> +	struct uart_8250_em485 *em485 =3D p->em485;
> +
> +	if (!em485)
>  		return;
> =20
> -	hrtimer_cancel(&p->em485->start_tx_timer);
> -	hrtimer_cancel(&p->em485->stop_tx_timer);
> +	em485->active_timer =3D NULL;
> +	em485->tx_stopped =3D true;
> =20
> -	kfree(p->em485);
> +	WRITE_ONCE(p->em485_zombie, em485);
>  	p->em485 =3D NULL;
> +
> +	queue_work(system_wq, &p->em485_destroy_work);
>  }
>  EXPORT_SYMBOL_GPL(serial8250_em485_destroy);

[Severity: Medium]
Will back-to-back TIOCSRS485 disable and re-enable calls now fail with
spurious -EBUSY?

serial8250_em485_destroy() unconditionally defers release to system_wq even
when neither timer is armed or running, and serial8250_em485_init() returns
-EBUSY until em485_destroy_work clears p->em485_zombie.  Previously
serial8250_em485_destroy() completed synchronously, so this is a
timing-dependent UAPI regression for userspace callers.  Trying
hrtimer_try_to_cancel() on the fast path, or keeping struct uart_8250_em485
allocated for the port lifetime, would avoid the spurious -EBUSY.

> +/**
> + * serial8250_em485_destroy_flush() - wait for detached em485 instances
> + * @p:	uart_8250_port port instance
> + *
> + * This function may sleep and must not be called with p->port.lock held.
> + */
> +void serial8250_em485_destroy_flush(struct uart_8250_port *p)
> +{
> +	flush_work(&p->em485_destroy_work);
> +}

[Severity: High]
Is EXPORT_SYMBOL_GPL(serial8250_em485_destroy_flush) missing here?

When CONFIG_SERIAL_8250=3Dm, 8250_port.o is linked into 8250_base.ko while
8250_core.o is linked into 8250.ko, so the call from
serial8250_unregister_port() fails modpost with an undefined symbol error.

[ ... ]

> @@ -1360,6 +1386,9 @@ static enum hrtimer_restart serial8250_em485_handle=
_stop_tx(struct hrtimer *t)
>  	guard(serial8250_rpm)(p);
>  	guard(uart_port_lock_irqsave)(&p->port);
> =20
> +	if (p->em485 !=3D em485)
> +		return HRTIMER_NORESTART;
> +
>  	if (em485->active_timer =3D=3D &em485->stop_tx_timer) {
>  		p->rs485_stop_tx(p, true);
>  		em485->active_timer =3D NULL;

[Severity: High]
Can a stale stop_tx_timer callback still invoke pm_runtime_get_sync() in
hardirq context before checking p->em485 !=3D em485?

guard(serial8250_rpm)(p) runs before acquiring p->port.lock and checking
whether em485 was detached, contradicting the comment in
serial8250_em485_destroy_work() that stale callbacks do not touch the
hardware.  Because serial8250_em485_destroy() leaves stop_tx_timer armed
asynchronously, a UART_CAP_RPM driver that does not call
pm_runtime_irq_safe() (such as 8250_omap) can autosuspend after RS485 is
disabled.  When the detached timer fires, __pm_runtime_resume() hits
might_sleep_if() in hardirq context and calls omap8250_runtime_resume(),
which restores UART registers and takes guard(uart_port_lock_irq)(&up->port=
),
re-enabling interrupts inside hardirq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213030458.1236=
67-1-shanshanzhang711@gmail.com?part=3D1
