Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998261;
	b=3Japsjcsie8arA55ImB8lyHDS8+cic0sCoXslxB3FEd4P6df+EPiP+AaEjKHteAj3nI5
	 qpQskPR0Dc1jRAZr8JpjoPwRbHHN9faRm0/iQ0K6Uw+2agDMXALrDat8hnkjotSEKDo83
	 YcQZjaaU4uyTEF2d7C23qr9VF/YGzbi5/Rh3DVmz2CvSFDQjS4GYmo7S7fG47huCOQfM5
	 Cx5uhZs4zP7eo6dNQFYmFwb/q8ki0fyVJMWjKXg+N2Be6RPqxm8bN+U81ZEUEbx99Oi1U
	 +BsF6mIObWVRgLucl1Sc8PpH7vtZ6D9X+Yx7V0uMz7lYe5oC1F8UXedMWx8y7FN1+Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DfW085JScxymQv76MrZAEuMNn2145DQUFOTSSSD3MLs=;
	b=GNf6Jy4XQVSo/Whl76ZI0HlLaRkwuNBtkHcmosbA8MYApAerNFuAK0j2fR8hsiiv3sFX
	 t9dGMhXkU1RoZ0JpTkDZBYUgjGmcKBKW7Wr90g81njVuGl9/BNC0h8c3gkukCjEq97dpq
	 Ec+KEtmEpfUaKOGYDh4ppR2p1mTd+G2AuhMUCvY0luMefTCj5oPdXXGiixvk4kX3BFkOV
	 knvXNn23qRYCtYK1QRmKxrCDkMC5iYsuZxymlusuFO0j25NnClnhdJnwDifbmYx/JjDa1
	 0bef4YoV4qbMT+pUL166E+iaB/qtRromG2iVqUm5bFuSTSFW0couwvBJ6FAorMHzAaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvnrnzOb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C89606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvnrnzOb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696911F000D9;
	Wed, 23 Dec 2026 03:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998261;
	bh=DfW085JScxymQv76MrZAEuMNn2145DQUFOTSSSD3MLs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WvnrnzObLGjza1LusS2sdO7TxaQEXOc69SFgV8wT9uCi6EnPwLkHd2Rj/SngRGTSl
	 8AGD9Ho9FdMKYAD8gsER/KFrRF2HyGE0rMIMEfnzVio2ZTQ68384Z/VAWdiy90+iNT
	 4HROyjjc6n0ne1Lf3A+Mz4xNm+MvA38TYjB7Gp40q8kKL+Kz4089I9T3LbCSdygsGc
	 ZQ6/7StaRXXmkex7gXveYp0LFkUoY4IQLCfuNYj5t3VRwuUZSnTGK4b2pwCa0klhBr
	 KKdGSzCSCH/jAVvHTS0QhCVp5Ea6iala8OAI7Y/b3zK6rifny7kBDx07CvyT0mvP9a
	 1LRqqd5YqAY7Q==
Message-ID: <sashiko-outbox-285428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 04/26] serial: 8250: exclude console setup during
 port replacement and startup
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-4-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-4-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 03:57:41 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] serial: 8250: early console teardown replays log and loses
  console on error
- [Medium] serial: 8250: univ8250_console_blocked() drops console_retry
  on pm_off/suspend
- [Medium] serial: 8250: serial8250_reset_slot() leaves stale cur_iotype
  and NULL ops
- [Medium] serial: 8250: univ8250_console_match() skips console_retry
  during reconfig
- [Medium] serial: core: console_store() powers on suspended ports
  without checking state
- [Medium] serial: core: uart_shutdown_if_idle() leaves suspended port
  resumable on detach
- [Medium] serial: core: uart_change_pm() clears console_pm_off before
  startup/proc/poll
- [Medium] serial: core: unconditional global console_list_lock() in PM
  and 8250 startup
- [Medium] serial: core: uart_close() takes port->mutex and
  console_list_lock() twice
- [Medium] serial: TOCTOU race on co->index in uart_console_registered()
--

commit 722288231a105f26b851fb380d2466acabbccb8a
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: exclude console setup during port replacement and startup

This commit serializes 8250 port slot management and console selection
under console_list_lock(), blocks automatic console attachment while a port
is being replaced, reconfigured, used as a TTY, or powered off, and tracks
deferred console retries.

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index cb99e542c3d7a..0e477049ce3fd 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c

[ ... ]

> @@ -428,10 +474,31 @@ static void univ8250_console_device_unlock(struct c=
onsole *co, unsigned long fla
>  	__uart_port_unlock_irqrestore(up, flags);
>  }
> =20
> +/* Both setup paths run under console_list_lock(). */
> +static bool univ8250_console_blocked(struct uart_8250_port *up)
> +{
> +	if (up->port.console_gate =3D=3D UART_CONSOLE_REPLACING ||
> +	    up->port.console_gate =3D=3D UART_CONSOLE_UNCONFIGURED ||
> +	    up->port.console_pm_off || READ_ONCE(up->port.suspended))
> +		return true;
> +	if (up->port.console_gate =3D=3D UART_CONSOLE_RECONFIGURING ||
> +	    up->console_suspending ||
> +	    (up->console_tty_busy && !up->port.console_attach_explicit)) {
> +		if (!up->port.console_attach_explicit)
> +			up->port.console_retry =3D true;
> +		return true;
> +	}
> +	up->port.console_retry =3D false;
> +	return false;
> +}

[Severity: Medium]
Can returning early on console_pm_off or suspended drop console_retry?

During serial8250_suspend_port(), uart_suspend_port() sets suspended and
powers the port off (setting console_pm_off) before console_suspending is
cleared.  A sibling register_console() running then, or while the port is
suspended, hits the first check and leaves console_retry false, so
serial8250_resume_port() -> serial8250_retry_idle_console() never retries
attaching the console.

The same drop occurs during TIOCSSERIAL or TIOCSERCONFIG on a powered-off
PORT_UNKNOWN port, where console_pm_off stays true while console_gate is
UART_CONSOLE_RECONFIGURING.  Checking the retry conditions before returning
on console_pm_off or suspended would preserve the retry.

[ ... ]

> @@ -507,7 +582,8 @@ static int univ8250_console_match(struct console *co,=
 char *name, int idx,
>  	for (i =3D 0; i < nr_uarts; i++) {
>  		struct uart_port *port =3D &serial8250_ports[i].port;
> =20
> -		if (port->iotype !=3D iotype)
> +		/* Replacement updates the address outside console_list_lock(). */
> +		if (port->console_gate !=3D UART_CONSOLE_READY || port->iotype !=3D io=
type)
>  			continue;

[Severity: Medium]
Does skipping any slot whose console_gate is not UART_CONSOLE_READY drop
console_retry for address-matched consoles during reconfiguration?

For a console=3Duart8250,... command line, a sibling register_console()
running while the target slot is in UART_CONSOLE_RECONFIGURING skips the
slot here before univ8250_console_blocked() can set console_retry, and
returns -ENODEV without falling back to univ8250_console_setup().  When
TIOCSSERIAL or TIOCSERCONFIG finishes, uart_restore_console_gate() sees
console_retry false and leaves the console unattached.

> @@ -515,10 +591,21 @@ static int univ8250_console_match(struct console *c=
o, char *name, int idx,
>  			continue;
>  		if (iotype =3D=3D UPIO_PORT && port->iobase !=3D addr)
>  			continue;
> +		if (univ8250_console_blocked(&serial8250_ports[i]))
> +			return -EBUSY;
> +
> +		struct console *old_cons =3D port->cons;
> +		int old_index =3D co->index;
> +		int ret;
> =20
>  		co->index =3D i;
>  		uart_port_set_cons(port, co);
> -		return serial8250_console_setup(port, options, true);
> +		ret =3D serial8250_console_setup(port, options, true);
> +		if (ret) {
> +			uart_port_set_cons(port, old_cons);
> +			co->index =3D old_index;
> +		}
> +		return ret;
>  	}

[Severity: Medium]
Can speculative co->index updates here and in univ8250_console_setup() race
with the new uart_console_registered() callers?

uart_console_registered() evaluates uart_console(port) (an unlocked read of
port->cons->index =3D=3D port->line) before taking console_list_lock() in
console_is_registered().  With two matching console command-line entries
sharing univ8250_console:

CPU0                              CPU1
console_store(port0, "0")         register_console(&univ8250_console)
  uart_console_registered(port0)    console_list_lock()
                                    univ8250_console_match()
                                      co->index =3D 0
    uart_console(port0) =3D=3D true
    console_is_registered()
      console_list_lock() (waits)
                                      serial8250_console_setup(port0) fails
                                      co->index =3D -1
                                    next entry binds co->index =3D 1 (port1)
                                    console_list_unlock()
      console_is_registered() =3D=3D true
  unregister_console(uport->cons)  <-- unregisters port1's console

The same TOCTOU can cause uart_suspend_port() or uart_resume_port() to act
on a sibling's console, and causes a data race on co->index.  Acquiring
console_list_lock() before checking uart_console() inside
uart_console_registered() (when port->cons is non-NULL) avoids both.

[ ... ]

> @@ -747,15 +855,69 @@ static void serial_8250_overrun_backoff_work(struct=
 work_struct *work)
>  	serial_out(up, UART_IER, up->ier);
>  }
> =20
> +static void serial8250_reset_slot(struct uart_8250_port *uart)
> +{

[ ... ]

> +	uart->port.serial_in =3D NULL;
> +	uart->port.serial_out =3D NULL;
> +	uart->port.handle_irq =3D NULL;
> +	uart->dl_read =3D NULL;
> +	uart->dl_write =3D NULL;

[Severity: Medium]
Does serial8250_reset_slot() leave uart->cur_iotype stale after clearing
the I/O callbacks to NULL?

If serial8250_register_8250_port() fails during boot (for example from
serial8250_pnp_init()), its error path sets port.iotype =3D UPIO_PORT and
port.dev =3D NULL and calls serial8250_reset_slot() while cur_iotype is sti=
ll
UPIO_PORT.  serial8250_register_ports() then publishes the slot with
uart_add_one_port() without calling serial8250_init_port() or
serial8250_set_defaults().

When userspace later configures that port as UPIO_PORT via TIOCSSERIAL or
TIOCSERCONFIG, serial8250_config_port() and serial8250_do_startup() skip
set_io_from_upio() because port->iotype =3D=3D up->cur_iotype, leading to a
NULL pointer dereference on the first register access.  Resetting
uart->cur_iotype =3D UPIO_UNKNOWN in serial8250_reset_slot() prevents this.

[ ... ]

> @@ -921,19 +1088,49 @@ struct uart_8250_port *serial8250_register_8250_po=
rt(const struct uart_8250_port

[ ... ]

> +	if (!uart->port.dev) {
> +		bool console;
> +
> +		serial8250_console_list_lock();
> +		serial8250_block_console(uart);
> +		console =3D IS_ENABLED(CONFIG_SERIAL_8250_CONSOLE) &&
> +			uart_console_registered_locked(&uart->port);
> +		serial8250_console_list_unlock();
> +		if (console)
> +			unregister_console(uart->port.cons);
> +	}
> +
>  	ret =3D __serial8250_register_8250_port(uart, up);
>  	if (ret < 0) {
> +		/* A sibling's console setup must not select a failed probe. */
> +		serial8250_console_list_lock();
> +		serial8250_block_console(uart);
> +		uart->port.iotype =3D UPIO_PORT;
> +		uart->port.iobase =3D 0;
> +		uart->port.membase =3D NULL;
> +		uart->port.mapbase =3D 0;
> +		uart->port.mapsize =3D 0;
> +		uart->port.regshift =3D 0;
> +		uart->port.irq =3D 0;
> +		uart->port.irqflags =3D 0;
> +		uart->port.type =3D PORT_UNKNOWN;
>  		uart->port.dev =3D NULL;
> -		uart->gpios =3D NULL;
> +		serial8250_reset_slot(uart);
> +		serial8250_console_list_unlock();
>  		return ERR_PTR(ret);
>  	}

[Severity: High]
Can unregistering the early console before __serial8250_register_8250_port()
replay the boot log on normal boots and permanently lose the console on
probe failure or deferral?

In serial8250_init(), serial8250_pnp_init() probes PNP 8250 devices via
serial8250_register_8250_port() before serial8250_register_ports() assigns
port.dev to early console slots.  When booting with console=3DttyS0 and no
earlycon, CON_PRINTBUFFER remains set across unregister_console(), so
re-registering the console in uart_configure_port() replays the entire boot
log from syslog_seq.

Worse, if __serial8250_register_8250_port() fails or returns -EPROBE_DEFER
(for example from uart_get_rs485_mode() or mctrl_gpio_init()), the live
early console has already been unregistered, and the error path wipes the
slot address and leaves console_gate set to UART_CONSOLE_REPLACING,
permanently destroying the working boot console.

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index 5b7895a5bb57c..b0a6c31321036 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> @@ -1763,7 +1817,17 @@ static void uart_close(struct tty_struct *tty, str=
uct file *filp)
> =20
>  	pr_debug("uart_close(%d) called\n", tty->index);
> =20
> +	scoped_guard(mutex, &state->port.mutex) {
> +		struct uart_port *uport =3D uart_port_check(state);
> +
> +		if (uport)
> +			state->port.console =3D uart_console_registered(uport);
> +	}
> +
>  	tty_port_close(tty->port, tty, filp);
> +
> +	scoped_guard(mutex, &state->port.mutex)
> +		uart_shutdown_if_idle(state, tty);
>  }

[Severity: Medium]
Is it necessary for uart_close() to take state->port.mutex and the global
console_list_lock() twice on every close() of a console TTY?

Previously, non-final closes (port->count > 0) and closes of hung-up
descriptors returned immediately from tty_port_close_start() under
port->lock without taking port->mutex or console_list_lock().  Now every
close() on a console TTY pays two port->mutex acquisitions and two global
console_list_lock() acquisitions (via uart_console_registered() here and at
the top of uart_shutdown_if_idle() before checking port->count), exposing
close() and process exit to stalls whenever unregister_console_locked()
holds console_list_lock() across __pr_flush() and synchronize_srcu().

> @@ -1793,7 +1857,38 @@ static void uart_tty_port_shutdown(struct tty_port=
 *port)

[ ... ]

> +	if (tty_port_initialized(port)) {
> +		tty_port_set_initialized(port, false);
> +		if (tty && C_HUPCL(tty))
> +			uart_port_dtr_rts(uport, false);
> +		if (tty)
> +			set_bit(TTY_IO_ERROR, &tty->flags);
> +		uart_tty_port_shutdown(port);
> +	} else if (uport->type !=3D PORT_UNKNOWN) {
> +		uart_change_pm(state, UART_PM_STATE_OFF);
> +	}
>  }

[Severity: Medium]
Does uart_shutdown_if_idle() leak port->xmit_buf and leave a suspended port
resumable when the console is detached while suspended?

After a console TTY has been opened and closed, tty_port_initialized(port)
stays true and port->xmit_buf stays allocated.  If the port is then
suspended (for example via PCMCIA per-device suspend while userspace is
running), uart_suspend_port() sets tty_port_suspended(port, true) and
clears tty_port_initialized(port, false).

Detaching the console via console_store(0) then takes the else-if branch
here without clearing tty_port_suspended(port) or freeing port->xmit_buf.
On uart_resume_port(), the unopened non-console port is powered on, started
up with active IRQs (and console_tty_busy set on 8250), and marked
initialized.

[ ... ]

> @@ -2364,13 +2471,53 @@ static void uart_change_pm(struct uart_state *sta=
te,
>  {
>  	struct uart_port *port =3D uart_port_check(state);
> =20
> -	if (state->pm_state !=3D pm_state) {
> -		if (port && port->ops->pm)
> -			port->ops->pm(port, pm_state, state->pm_state);
> -		state->pm_state =3D pm_state;
> +	if (state->pm_state =3D=3D pm_state)
> +		return;
> +
> +	if (port && pm_state !=3D UART_PM_STATE_ON) {
> +		console_list_lock();
> +		if (!READ_ONCE(port->suspended) &&
> +		    uart_console_registered_locked(port)) {
> +			console_list_unlock();
> +			return;
> +		}
> +		port->console_pm_off =3D true;
> +		console_list_unlock();
> +	}

[Severity: Medium]
Can taking the global console_list_lock() unconditionally in uart_change_pm=
()
(and in serial8250_console_tty_busy()) cause system-wide contention on
non-console ports?

uart_change_pm() acquires console_list_lock() on every PM transition across
all serial drivers, even when port->cons is NULL or the driver never reads
console_pm_off.  In uart_proc_show() -> uart_line_info(), reading
/proc/tty/driver/* performs two global console_list_lock() acquisitions per
configured port, stalling unrelated non-console UART opens, closes, and
/proc reads behind unregister_console_locked(), which holds console_mutex
across up to 1000 ms __pr_flush() and synchronize_srcu().

> +	__uart_change_pm(state, pm_state);
> +
> +	if (port && pm_state =3D=3D UART_PM_STATE_ON) {
> +		console_list_lock();
> +		port->console_pm_off =3D false;
> +		console_list_unlock();
>  	}
>  }

[Severity: Medium]
Does clearing console_pm_off unconditionally here open a race window where
a sibling can attach the console mid-startup or during transient PM-on
reads?

In uart_port_startup(), uart_change_pm(state, UART_PM_STATE_ON) clears
console_pm_off and sleeps in uart_alloc_xmit_buf() before ops->startup()
calls serial8250_console_tty_busy(up, true):

CPU0                              CPU1
uart_port_startup()
  uart_change_pm(ON)
    console_pm_off =3D false
  uart_alloc_xmit_buf() (sleeps)
                                  sibling register_console()
                                    univ8250_console_blocked() =3D=3D false
                                    attaches console  <-- mid-startup
  serial8250_startup()
    console_tty_busy =3D true

That leaves state->port.console stale as false even if startup fails.  The
same gap occurs in uart_line_info() and uart_poll_init(), which transiently
call uart_change_pm(state, UART_PM_STATE_ON) on an idle non-console port,
allowing a sibling to attach the console and preventing the restoring
uart_change_pm() from powering the port back off.

[ ... ]

> @@ -3112,12 +3273,35 @@ static ssize_t console_store(struct device *dev,
>  		ret =3D unregister_console(uport->cons);
>  		if (ret < 0)
>  			return ret;
> +		port->console =3D false;
> +		uart_shutdown_if_idle(state, NULL);
>  	} else if (!oldconsole && newconsole) {
>  		if (!uart_console(uport))
>  			return -ENOENT;
> +		if (uport->type =3D=3D PORT_UNKNOWN)
> +			return -ENODEV;
> =20
>  		uport->console_reinit =3D 1;
> -		register_console(uport->cons);
> +		scoped_guard(mutex, &uart_console_register_mutex) {
> +			if (!console_is_registered(uport->cons)) {
> +				enum uart_pm_state old_pm =3D state->pm_state;
> +
> +				uart_change_pm(state, UART_PM_STATE_ON);
> +				console_list_lock();
> +				uport->console_attach_explicit =3D true;
> +				console_list_unlock();
> +				register_console(uport->cons);
> +				console_list_lock();
> +				uport->console_attach_explicit =3D false;
> +				console_list_unlock();
> +				if (!uart_console_registered(uport) &&
> +				    old_pm =3D=3D UART_PM_STATE_OFF)
> +					uart_change_pm(state, UART_PM_STATE_OFF);
> +			}
> +		}
> +		if (!uart_console_registered(uport))
> +			return -EBUSY;
> +		port->console =3D true;
>  	}

[Severity: Medium]
Should console_store() check READ_ONCE(uport->suspended) before powering on
the port and calling register_console()?

If the port is suspended while userspace is running (for example via PCMCIA
per-device suspend), writing 1 to the console sysfs attribute calls
uart_change_pm(state, UART_PM_STATE_ON) on suspended hardware before
univ8250_console_blocked() rejects the attach, and on non-8250 drivers it
attaches the console and leaves the suspended port powered on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D4
