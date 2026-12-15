Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323495;
	b=PSHSDYZlIW0T1NN8+x/MDJSFfhMqPpQnOaGkyqWzdFMo0yFnCuXGFfyZZ1GnzQX82iRN
	 Fe8m7muMjIVRrphmEZHB97At8YQJ7wbon1TF4WeTHnGHgSlJgHJYanMnDriq5PUeyNuGQ
	 HcvUiCf93dUUQT3V47s70jMYjV2m2iWdBsfMhroSUSeTjIMQ6whuYfNWp2pE+KWaqNu5s
	 J3QeKZSTasj6+GqM6yPaNtOA6KPvB7NFANKGxIF2FLsfuMHoCKucpXdicBRbthcl1XiKi
	 RvAWnJqKaBk//18frIaJ/hvCtm71sAkVlnER6ejZKT+f56Jov7y4g6BFA49OUGBGgVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323495;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WE7gE31pVUSRRJ6sXoWy5kKQNMjeutqDTOQSQ7DhwiE=;
	b=jN6c2hfxNX/e0HCOwPjPg+TJB2SrVYfPgOPFodarPTfuwJjMl0iHoFMWPhoGDquOGwQj
	 q+/3nYHgGdHlKaoq5OaXgXGTnBIjVLWdR1JmO/e5ofDEygrRREMz4wHbxwkOsm1MPOkES
	 qAGdNwFT0R37AZGDAYcZy5GRi2TyU6s/NKpjBpKEERCkKd5q4SXmYnbCyedgpcJwCslXl
	 Kv6B2l5BMcT60IuXtk5YoG+qEMnt9P5TcoVBs5n53wmwR6LU2ntk1Ql7H5Whs0f6mRErl
	 at4DuqkEeZaP/WbsI8V9sj3AE7KxChIJ/r6QQIs/QF3nv8h2gMkaAtQNnFLBy41pQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Egciu913;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D2B606A31D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Egciu913
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03EB91F00936;
	Tue, 15 Dec 2026 08:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323495;
	bh=WE7gE31pVUSRRJ6sXoWy5kKQNMjeutqDTOQSQ7DhwiE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Egciu913rJzKJaNvPW5omu5UPe8zdgZQuduqscZ11XhfGas01NUhWFtxLi1MNKGtw
	 HyWvinfMfwuiG5iqCCUVRMJQC9tIBkt0MFcMMSuJgGJR+GPIZGxmQokEVF6aEhIH41
	 yQ+Jdk8Fi0/oTFHinldjUyN7Mqdfxis+W4vSoFKTKfiuVkSQv78ZsncrC4ZShC4PCp
	 +ls3uX85jRDzqE+7Su/b915KHDaMxmtWO6nFh+o0yh/S/VRA8rZCECIoD0VPuk8EiL
	 JbD3KydUn3GK2Dz/XtEcOOX22iFK3P6NpyxG0wvE8KBTry/antr0KfU3FBijYQtRC9
	 oOglbk2QYiCOQ==
Message-ID: <sashiko-outbox-270213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/16] serial: 8250: serialize live RS-485 changes with
 transmission
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-15-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
 <20261215-submit-serial-8250-fixes-v1-v1-15-3bdc9adf25a1@gmail.com>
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
Date: Tue, 15 Dec 2026 08:31:34 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] serial: core: TOCTOU race with unregister_console() in
  uart_set_rs485_config()
- [Medium] serial: core: unprivileged TIOCSRS485 calls
  console_suspend()/console_resume()
- [Medium] serial: core: unconditional console_suspend() stall on
  TIOCSRS485 retries
- [Low] serial: 8250: serial8250_em485_tx_busy() omits UART_LSR_THRE
  check
--

commit 87ed7051f327270396c8cd81de8baf200eab6dac
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: serialize live RS-485 changes with transmission

This patch rejects live RS-485 configuration changes in the 8250 driver
while transmission is active, and defers RS-485 GPIO updates until after
rs485_config() succeeds while pausing any enabled console on the port.

> diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/825=
0.h
> index 59b37f7ec6f8b..09882bbc4cfac 100644
> --- a/drivers/tty/serial/8250/8250.h
> +++ b/drivers/tty/serial/8250/8250.h

[ ... ]

> @@ -479,6 +483,33 @@ static inline void serial8250_tx_dma_pause(struct ua=
rt_8250_port *p) { }
>  static inline void serial8250_tx_dma_resume(struct uart_8250_port *p) { }
>  #endif
> =20
> +static inline bool serial8250_em485_tx_busy(struct uart_8250_port *p)
> +{
> +	struct uart_port *port =3D &p->port;
> +	int pm_ref =3D -EINVAL;
> +	bool busy;
> +
> +	lockdep_assert_held_once(&port->lock);
> +
> +	if ((p->em485 && (!p->em485->tx_stopped || p->em485->active_timer)) ||
> +	    serial8250_tx_dma_running(p) || (p->ier & UART_IER_THRI))
> +		return true;
> +
> +	if (!port->state || !tty_port_initialized(&port->state->port) ||
> +	    READ_ONCE(port->suspended))
> +		return false;
> +	if (port->dev) {
> +		pm_ref =3D pm_runtime_get_if_active(port->dev);
> +		if (!pm_ref)
> +			return false;
> +	}
> +
> +	busy =3D !(serial_lsr_in(p) & UART_LSR_TEMT);
> +	if (pm_ref > 0)
> +		pm_runtime_put_autosuspend(port->dev);
> +	return busy;
> +}

[Severity: Low]
Should this check !uart_lsr_tx_empty(serial_lsr_in(p)) instead of only
UART_LSR_TEMT?

On non-UART_CAP_RPM ports before em485 is enabled, serial8250_tx_chars()
clears UART_IER_THRI while bytes remain in the hardware TX FIFO, making
this LSR read the only busy check.  On 8250 implementations where
UART_LSR_TEMT can read set while UART_LSR_THRE is clear, TIOCSRS485 could
toggle RTS or RS-485 GPIOs before the FIFO drains and corrupt trailing
bytes.  Sibling checks like serial8250_tx_empty() test both bits via
uart_lsr_tx_empty().

[ ... ]

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index 98c78e2c7e875..09e8678b351c3 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> @@ -1501,8 +1511,25 @@ static int uart_set_rs485_config(struct tty_struct=
 *tty, struct uart_port *port,
>  	if (ret)
>  		return ret;
>  	uart_sanitize_serial_rs485(port, &rs485);
> -	uart_set_rs485_termination(port, &rs485);
> -	uart_set_rs485_rx_during_tx(port, &rs485);
> +
> +	/* A busy rejection cannot undo a GPIO transition during TX. */
> +	defer_gpios =3D port->quirks & UPQ_RS485_GPIO_AFTER_CONFIG;
> +	if (!defer_gpios)
> +		uart_set_rs485_gpios(port, &rs485);
> +
> +	/*
> +	 * Console writes bypass start_tx(). Drain existing writers and
> +	 * hold new records until both pins match the accepted settings.
> +	 * The tty port mutex serializes console sysfs changes and suspend.
> +	 */
> +	if (defer_gpios && (rs485.flags & SER_RS485_ENABLED) && uart_console(po=
rt)) {
> +		console_list_lock();
> +		if (uart_console_registered_locked(port) && (port->cons->flags & CON_E=
NABLED))
> +			cons =3D port->cons;
> +		console_list_unlock();
> +		if (cons)
> +			console_suspend(cons);
> +	}

[Severity: Medium]
Can an unprivileged user suppress kernel console output by calling
TIOCSRS485 here?

uart_ioctl() dispatches TIOCSRS485 without a capability check, so any
local user with an open console tty can trigger console_suspend().  That
clears CON_ENABLED regardless of no_console_suspend, disabling both
normal and atomic panic printing while the ioctl and sleeping GPIO writes
run, and looping the ioctl repeatedly contends the global console_lock,
console_list_lock, and console_srcu.

[Severity: Medium]
Does suspending the console unconditionally before port->rs485_config()
turn -EBUSY retries and non-GPIO RS-485 updates into global stalls?

uart_ioctl() holds tty->termios_rwsem for writing and port->mutex across
this call.  Because console_suspend() runs before checking whether TX is
busy or whether SER_RS485_TERMINATE_BUS / SER_RS485_RX_DURING_TX actually
changed, every -EBUSY retry incurs two console_list_lock acquisitions,
two synchronize_srcu(&console_srcu) grace periods, and two __pr_flush()
waits, stalling TTY operations on the port and contending printk
globally.

[ ... ]

> @@ -1512,16 +1539,25 @@ static int uart_set_rs485_config(struct tty_struc=
t *tty, struct uart_port *port,
>  			/* Reset RTS and other mctrl lines when disabling RS485 */
>  			if (!(rs485.flags & SER_RS485_ENABLED))
>  				port->ops->set_mctrl(port, port->mctrl);
> +			else if (defer_gpios)
> +				port->rs485_configuring =3D true;
>  		}
>  	}
> -	if (ret) {
> +	if (ret && !defer_gpios) {
>  		/* restore old GPIO settings */
>  		gpiod_set_value_cansleep(port->rs485_term_gpio,
>  			!!(port->rs485.flags & SER_RS485_TERMINATE_BUS));
>  		gpiod_set_value_cansleep(port->rs485_rx_during_tx_gpio,
>  			!!(port->rs485.flags & SER_RS485_RX_DURING_TX));
> -		return ret;
>  	}
> +	if (!ret && defer_gpios && (rs485.flags & SER_RS485_ENABLED)) {
> +		uart_set_rs485_gpios(port, &rs485);
> +		uart_finish_rs485_config(port);
> +	}
> +	if (cons)
> +		console_resume(cons);

[Severity: Medium]
Can this console_resume() re-enable a console that was concurrently
unregistered by serial_core_remove_one_port()?

serial_core_remove_one_port() drops port->mutex before calling
tty_port_tty_vhangup() and unregister_console(uport->cons).  When the
port is open via /dev/console, __tty_hangup() skips hanging up the
console fd, so TIOCSRS485 can still acquire port->mutex and snapshot
port->cons while removal is in progress:

CPU0 (/dev/console TIOCSRS485)    CPU1 (port removal)
                                  serial_core_remove_one_port()
                                    unlock(&port->mutex)
                                    tty_port_tty_vhangup()
uart_ioctl()
  lock(&port->mutex)
  uart_set_rs485_config()
    cons =3D port->cons
    console_suspend(cons)
                                    unregister_console(uport->cons)
                                    lock(&port->mutex)  /* blocks */
    uart_set_rs485_gpios()
    console_resume(cons)  <-- re-sets CON_ENABLED after unregister

console_resume() sets CON_ENABLED unconditionally without checking
console_is_registered_locked().  That leaves CON_ENABLED set on the
unregistered static struct console, so a later register_console() treats
it as pre-enabled and bypasses match() and setup().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com?part=3D15
