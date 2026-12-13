Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158931;
	b=do2oGFjW1DB7CICbc4Xt+A9rrsKgcBr300eGLYMzdj+yPTATpNM15FrJqFKOCr/wh/sY
	 Nr9BIQl4owOZquyb3+UYmAhK4+/XE1/WjHCtCFo8ZTteUNKKeb7aZCqiuD6tIOa69RPHf
	 bCuzwxs1ONOHmrRXHe/1R7qg4ux5TGnn5AOBxBWOoh8KM0qLexqHjv2Pnne7yPC43EuLQ
	 W2SjrQk1CdQEcWYwoZCoy2mKgd6d6/6NN0U5094Gtx96sBpktB3MgKSUDIBQR73C6X50e
	 qlP/Ugqpp45x99/DmslSv6zTFczr4buXkaruzM3m4tu6siUka0xK2fSTWntGcu3Qh9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158931;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A2jRzbGlwHKvuJx0MeTKVD8BAgY5st8jG5J6LoOWnTA=;
	b=AmyTk39c5G8T7AlDdYpZryXoMzcJx+VAjIV4f+Y0PXspj5ItNQhJPpH8tkmZij3HMNgr
	 WAPemTimjs+TUF+ieuLiFsAp4Jx8O60IMcFiQwHr34GyV1G+oM5tbW8JVKojaVm02FagA
	 aR9NPP/UQnOCT0UoKfjCLSjTm8aoglOEkZvcFtyQXESmc7EAOJ4jP+afAX9xfGKE+JpQL
	 yMc4GshzA8y5qh6IROQwEw7NHNQeH0/J+Bz8lwKrmgIB/zULKFGojiR1L6smwk9UJuOWy
	 yyY/Eb7SJfYtf0hzB3OCfVpSRcRLdZsD0BUVFkEJBvZ2cxbz5UcxXhK2TVjXuE1K0tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLJXaxAl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3756606A32C;
	Sun, 13 Dec 2026 10:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLJXaxAl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F77C1F00936;
	Sun, 13 Dec 2026 10:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158931;
	bh=A2jRzbGlwHKvuJx0MeTKVD8BAgY5st8jG5J6LoOWnTA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nLJXaxAl9v5qTv7APEtNBAPSy61mT7buSIbFiuWI26XD0y7fUWhcUaVtSAyIwp46H
	 qcWuz7vzze8ws1fsG+ZwM63VQCCtDi3MjI1HS921QjowxLXojdtn8hEh0C1V1MaVxg
	 BpghjyuGcAwxmydt6zxX6E0eeq9Fpf5Omj8KkJfJY+H28tU47lnHeWT80tKHvDAo6q
	 CXSX5xL3izXMVSgcqH9TFzO+eVSN/07aDMPCtLo99JMYJxsaWiFPdAfn7neQQvIXJJ
	 eOgZAqO4MVKCnDxR/0TpEU1dryJFwkvoEFNRZAj8wFoUOfaDGMULoAbY/Cc17TwaO9
	 4yJBaihsarGDQ==
Message-ID: <sashiko-outbox-266645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] serial: 8250: Fix RS485 stop-delay runtime PM and
 cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-serial@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261213102746.202567-1-shanshanzhang711@gmail.com>
References: <20261213022423.117892-1-shanshanzhang711@gmail.com>
 <20261213030458.123667-1-shanshanzhang711@gmail.com>
 <20261213102746.202567-1-shanshanzhang711@gmail.com>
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
Date: Sun, 13 Dec 2026 10:48:51 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] serial: 8250: __stop_tx_rs485() leaks em485->rpm_refs on timer
  re-arm
- [Medium] serial: 8250: missing em485 destroy/flush on slot reuse
  during register
- [Medium] serial: 8250: serial8250_em485_init() returns spurious -EBUSY
  on zombie
- [Low] serial: 8250: serial8250_em485_destroy() queues on deprecated
  system_wq
--

commit b61cb5a0589647d685b73f71e8228b15f3f88cca
Author: ShanShanZhang <shanshanzhang711@gmail.com>

serial: 8250: Fix RS485 stop-delay runtime PM and cleanup

This commit replaces the synchronous runtime PM get in the RS485 stop-delay
hrtimer callback with a noresume reference taken while arming the timer, and
defers hrtimer cancellation and freeing in serial8250_em485_destroy() to a
work item when a callback is already running.

Link: https://lore.kernel.org/all/20261213022423.117892-1-shanshanzhang711@=
gmail.com/
Link: https://lore.kernel.org/all/20261213030458.123667-1-shanshanzhang711@=
gmail.com/

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index 42319843cb5b0..9931f235c4ec8 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c

[ ... ]

> @@ -947,12 +949,12 @@ void serial8250_unregister_port(struct uart_8250_po=
rt *uart)
>  {
>  	guard(mutex)(&serial_mutex);
> =20
> -	if (uart->em485) {
> -		guard(uart_port_lock_irqsave)(&uart->port);
> +	scoped_guard(uart_port_lock_irqsave, &uart->port)
>  		serial8250_em485_destroy(uart);
> -	}
> =20
>  	uart_remove_one_port(&serial8250_reg, &uart->port);
> +	serial8250_em485_destroy_flush(uart);
> +
>  	if (serial8250_isa_devs) {
>  		uart->port.flags &=3D ~UPF_BOOT_AUTOCONF;
>  		uart->port.type =3D PORT_UNKNOWN;

[Severity: Medium]
Does __serial8250_register_8250_port() also need to destroy and flush em485
when reusing an existing slot?

When serial8250_find_match_or_unused() matches a populated slot,
__serial8250_register_8250_port() calls uart_remove_one_port() directly,
bypassing serial8250_unregister_port().  If em485_destroy_work is still in
flight, it reads p->port.dev without serial_mutex while registration
overwrites or clears uart->port.dev:

CPU0                                  kworker
serial8250_register_8250_port()
  __serial8250_register_8250_port()
    uart_remove_one_port()
    uart->port.dev =3D up->port.dev
    ... (registration fails)
  uart->port.dev =3D NULL
                                      serial8250_em485_destroy_work()
                                        serial8250_em485_put_rpm_refs()
                                          pm_runtime_put_autosuspend(NULL)
                                            <-- NULL pointer dereference

Even when registration succeeds, pm_runtime_put_autosuspend() can run again=
st
the new device (leaking a reference on the old device and underflowing the
new one), or a pending em485_zombie can cause uart_rs485_config() to fail
with -EBUSY and wipe port->rs485.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 36b2b0a2c05cd..a6dc989fee93f 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> @@ -571,6 +573,10 @@ static int serial8250_em485_init(struct uart_8250_po=
rt *p)
>  	/* Port locked to synchronize UART_IER access against the console. */
>  	lockdep_assert_held_once(&p->port.lock);
> =20
> +	/* A previous instance is still being released by destroy_work. */
> +	if (READ_ONCE(p->em485_zombie))
> +		return -EBUSY;
> +
>  	if (p->em485)
>  		goto deassert_rts;

[Severity: Medium]
Can returning -EBUSY when p->em485_zombie is set regress back-to-back
TIOCSRS485 ioctls?

If userspace disables RS485 while an em485 hrtimer callback is running,
serial8250_em485_destroy() queues em485_destroy_work and returns 0.  A
subsequent TIOCSRS485 to re-enable RS485 before that work finishes now fails
with -EBUSY, which was not possible when teardown was synchronous.

On 8250_omap, omap8250_rs485_config() also clears UART_OMAP_MDR3_DIR_EN and
overwrites port->rs485_config before calling serial8250_em485_config(),
leaving the port partially mutated when -EBUSY is returned.

Embedding a work_struct or list_head in struct uart_8250_em485 would avoid
the single-zombie limit and eliminate the -EBUSY failure.

[ ... ]

> +	WRITE_ONCE(p->em485_zombie, em485);
>  	p->em485 =3D NULL;
> +	queue_work(system_wq, &p->em485_destroy_work);
>  }
>  EXPORT_SYMBOL_GPL(serial8250_em485_destroy);

[Severity: Low]
Should this use system_dfl_wq instead of the deprecated system_wq?

system_wq is marked __WQ_DEPRECATED and causes __queue_work() to emit a
pr_warn_once() warning the first time deferred RS485 cleanup runs.

[ ... ]

> @@ -1388,9 +1461,31 @@ static void __stop_tx_rs485(struct uart_8250_port =
*p, u64 stop_delay)
>  	 * AND flush RX FIFO if required.
>  	 */
>  	if (stop_delay > 0) {
> +		/*
> +		 * The hardware is active here because normal TX or stop_tx holds
> +		 * the device.  serial8250_rpm_put_tx() may drop the TX reference
> +		 * before the stop delay expires, so add a noresume reference that
> +		 * is consumed by the callback.  This also keeps a stale callback
> +		 * from having to synchronously resume the device in hardirq.
> +		 */
> +		if (p->capabilities & UART_CAP_RPM) {
> +			pm_runtime_get_noresume(p->port.dev);
> +			em485->rpm_refs++;
> +		}
> +
>  		em485->active_timer =3D &em485->stop_tx_timer;
>  		hrtimer_start(&em485->stop_tx_timer, ns_to_ktime(stop_delay), HRTIMER_=
MODE_REL);
>  	} else {
> +		/*
> +		 * A previous stop-delay pin is no longer needed if its timer was
> +		 * not running.  If try_to_cancel() reports that the callback is
> +		 * already running, leave the pin for that callback.
> +		 */
> +		if (em485->rpm_refs &&
> +		    (em485->active_timer !=3D &em485->stop_tx_timer ||
> +		     hrtimer_try_to_cancel(&em485->stop_tx_timer) >=3D 0))
> +			serial8250_em485_put_rpm_refs(p, em485);
> +
>  		p->rs485_stop_tx(p, true);
>  		em485->active_timer =3D NULL;
>  		em485->tx_stopped =3D true;

[Severity: High]
Does __stop_tx_rs485() leak em485->rpm_refs when stop_tx_timer is already
pending?

Each call takes a new pm_runtime_get_noresume() reference and increments
em485->rpm_refs, but hrtimer_start() only re-arms the single timer.
serial8250_em485_handle_stop_tx() then consumes just one reference and clea=
rs
active_timer, leaving extra references stranded and blocking autosuspend.

On an idle UART_CAP_RPM port with delay_rts_after_send > 0, an unprivileged
user with tty access can repeat TCXONC TCOOFF/TCOON ioctls to grow
em485->rpm_refs unboundedly, since serial8250_start_tx() returns early on an
empty xmit_fifo without cancelling the timer.

When a later write or RS485 disable calls serial8250_em485_put_rpm_refs(),
its while (refs--) loop runs under uart_port_lock_irqsave(), causing a CPU
hard lockup and, past INT_MAX, a dev->power.usage_count overflow.

Also, in the stop_delay =3D=3D 0 branch, checking
em485->active_timer !=3D &em485->stop_tx_timer short-circuits if
start_tx_rs485() already cleared active_timer, dropping rpm_refs early even
when the callback is still running.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213102746.2025=
67-1-shanshanzhang711@gmail.com?part=3D1
