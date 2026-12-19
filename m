Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656519;
	b=r3KHxJg3I9EfuQljwG2WoXRE3mr5a0RtTVC70DA64vxw1mHs00tkddsYxOeFnRBb1/kT
	 XCX9i8P0pIQaPiqRSh8OfXd2jPZU0Cx6Fd0j3aAAO4sbluHzGjLLgwpK1jCNXtYYl/d0G
	 BFiaqUng0mO7K3kibetNo37CqrqWPVXUfxe8XI2aHHkjJK1l9aKKSNnQSXgQk/O4PBCqo
	 JIdy+ddbHFWKt3Hte1iTlV/VLC3znknet2YyvtNoh4XEb/UZqJvuxm5dYC9waiQau0UIJ
	 R8Fz19aq8tVmY9p0BDQoW77k/UCOLktjmwBh30JrnQFgqYfM4lmeSiCkdx3v9Q71h9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z1vhHdlJ9T8AtHARGnuyv3r7jaJZKkqOQM3QGq1PGu8=;
	b=Dy/7rArmuQMXq6OwMzOTGlTGkxP05rI47H/qwRMgoi0oS91v4rmWIw4XMNLYyvdV4h5g
	 48//2FRNNaUlQYE5vH3dBWkBUQG0nkwi85TJCZb/JQdYft85D0UlFxC3vdaf5QlSjNPm2
	 8G+g20vzcXjZk2BHlqxhIKhYW2W97BfZQxEYgs1F9G1cBe0O+sOW4mxr+Im9k6R1QvZd1
	 NRHeETwNZH3qluNcyr5iOTnZxXrDRHTXxeA+2KgqWsa9cnZwTNnV23cAKnUdcIlOCT9OM
	 Fp2cmNkJDtxYVmz8rwEWNj75vR10+d6RySJUe9MBK1kQ8KbtLhDSF92VwpqQcUmLg1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oy32xKyO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E76E606A32D;
	Sat, 19 Dec 2026 05:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oy32xKyO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47ED1F000D9;
	Sat, 19 Dec 2026 05:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656519;
	bh=z1vhHdlJ9T8AtHARGnuyv3r7jaJZKkqOQM3QGq1PGu8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oy32xKyOUkDBUZyaKBTM4Ya7JrgZPR4itTiLW5jNuhntB+2Tddab6O/9wHoDgtooM
	 E8o+/gGEpBvvcntc4j6tLP/G+H84uL1Ok3mUonsVNRlJwxlju2oZHxwN01x0CBjmuy
	 bggjtO+Tyto6rr+aIgbQBgKmenR3AiGjTvtg/yar62v9iXaFlWptE4GQMaTkksb5OS
	 /ljUdOvycZVN21kcCHofqgcc/nnEFHfAVU5eZN6tEdJu+AhMXN/q5LfFeMa8HUmzEW
	 1agkWv9qzFkzaUHsCuUuuGA7Hj4sr8Y2I6CxyNhRMGJbV+GEZ1XseMyY2eR7MSsPDV
	 lPO75IvguIz4A==
Message-ID: <sashiko-outbox-279026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 11/15] serial: core: restart pending output when the
 port becomes ready
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-11-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
 <20261218-submit-serial-8250-dma-cancel-v1-v18-11-02f62c3f636f@gmail.com>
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
Date: Sat, 19 Dec 2026 05:01:58 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] serial: core: TX stall on CTS rise while port device is
  force-suspended
- [Medium] serial: core: stale x_char written in uart_send_xchar()
  during final close
- [Low] serial: core: missing Fixes trailer for runtime PM resume race
- [Low] serial: core: uart_finish_rs485_config() leaves
  port_dev->tx_restart stale
--

commit 033d9841110fa7b53f50dbf59cc4482b5afbffcc
Author: James Hilliard <james.hilliard1@gmail.com>

> serial: core: restart pending output when the port becomes ready
>
> A CTS change can restart TX while the driver is still starting or
> after shutdown has begun. Conversely, if CTS rises after the runtime
> resume callback has checked for work but before the PM core reports
> the device active, the request can be left pending until another
> event starts TX.
>
> Publish port readiness and restart pending output under the port
> lock. Remember a CTS restart across runtime resume even when the
> driver owns the only outstanding data. Mark the port ready for TX
> at the callback's locked check and clear that indication when the
> device suspends. Check readiness again in the PM callbacks.
>
> Allow writes into a retained FIFO during suspend, but wait for
> startup before notifying writers or sending data. Check the wakeup
> threshold on restart and after generic and OMAP TX DMA completion.
> Assert the port-lock requirement at uart_write_wakeup(). Report no
> room if the port reference is no longer available.
>
> Restart a queued XON or XOFF even during a software stop. Discard
> stale priority characters on failed activation and final close,
> and clear TTY_IO_ERROR on a successful in-place restart so the
> port accepts new flow-control characters.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

[Severity: Low]
This fixes a pre-existing runtime PM resume race in serial core.  Should
this include:

  Fixes: 84a9582fd203 ("serial: core: Start managing serial controllers to =
enable runtime PM")

[ ... ]

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index a2f9e27ea4ac3..c665ef07ba655 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> @@ -750,10 +807,14 @@ static void uart_send_xchar(struct tty_struct *tty,=
 u8 ch)
>  		port->ops->send_xchar(port, ch);
>  	else {
>  		guard(uart_port_lock_irqsave)(port);
> -		port->x_char =3D ch;
> -		/* It goes out even if the transmission is stopped */
> -		if (ch && !(port->flags & UPF_DEAD))
> -			uart_port_start_tx(port);
> +		/* A failed restart must not leave a character for the next open. */
> +		if (!tty_io_error(tty) && !test_bit(TTY_HUPPING, &tty->flags) &&
> +		    !test_bit(TTY_HUPPED, &tty->flags)) {
> +			port->x_char =3D ch;
> +			/* It goes out even if the transmission is stopped */
> +			if (ch && !(port->flags & UPF_DEAD))
> +				uart_port_start_tx(port);
> +		}
>  	}
>  	uart_port_deref(port);
>  }

[Severity: Medium]
Can uart_send_xchar() still leave a stale port->x_char across final close?

During final close, uart_tty_port_shutdown() clears state->xmit_ready and
zeroes uport->x_char via uart_free_xmit_buf() without setting TTY_IO_ERROR.
tty_port_close() only sets TTY_IO_ERROR after tty_port_shutdown() returns,
and skips it entirely on console ports while flush_to_ldisc can still run:

CPU0                              kworker (flush_to_ldisc)
tty_port_close()
  uart_tty_port_shutdown()
    state->xmit_ready =3D false;
    uart_free_xmit_buf()
      uport->x_char =3D 0;
                                  n_tty_check_throttle()
                                    ...
                                      uart_send_xchar(tty, STOP_CHAR)
                                        port->x_char =3D ch;  <-- stale x_c=
har
                                        uart_port_start_tx() (no-op)
  if (!port->console)
    set_bit(TTY_IO_ERROR, ...)

On the next open, uart_startup() calls uart_restart_tx(), which sees the
non-zero port->x_char and transmits a spurious XOFF to the remote peer.
Checking uart_xmit_writable(state) here instead of TTY_IO_ERROR would close
this window.

[ ... ]

> @@ -3681,7 +3746,7 @@ void uart_handle_cts_change(struct uart_port *uport=
, bool active)
>  		if (uport->hw_stopped) {
>  			if (active) {
>  				uport->hw_stopped =3D false;
> -				uport->ops->start_tx(uport);
> +				uart_restart_tx(uport->state, true);
>  				uart_write_wakeup(uport);
>  			}
>  		} else {

[Severity: Medium]
Does a CTS rise during system resume stall TX indefinitely while
port_dev->dev is still force-suspended?

serial_port_pm uses pm_runtime_force_suspend() and
pm_runtime_force_resume().  Because child port_dev->dev suspends before
parent port->dev and resumes after it, pm_runtime_force_suspend() leaves
port_dev->dev in RPM_SUSPENDED with disable_depth > 0 and
needs_force_resume false (serial_port_runtime_suspend() sees
!pm_runtime_enabled(dev) and returns 0 with tx_pm_ready cleared).

On resume, parent port->dev runs uart_resume_port() first, enabling CTS
interrupts and setting state->xmit_ready =3D true while port_dev->dev is
still force-suspended.  If CTS rises in that window with software-assisted
CTS flow control, uart_handle_cts_change() clears uport->hw_stopped and
calls uart_restart_tx() -> uart_port_start_tx().

There, pm_runtime_get(&port_dev->dev) returns -EACCES because
disable_depth > 0 and runtime_status =3D=3D RPM_SUSPENDED, so
uart_port_start_tx() aborts before calling ops->start_tx().  When
pm_runtime_force_resume(&port_dev->dev) runs next, !needs_force_resume and
pm_runtime_status_suspended(dev) skip serial_port_runtime_resume(), leaving
uport->hw_stopped false and queued output stalled until another write or
CTS toggle.

> diff --git a/drivers/tty/serial/serial_port.c b/drivers/tty/serial/serial=
_port.c
> index 7dd0dad3deaed..f5d93d3f99177 100644
> --- a/drivers/tty/serial/serial_port.c
> +++ b/drivers/tty/serial/serial_port.c
> @@ -26,8 +26,10 @@ static int __serial_port_busy(struct uart_port *port)
>  	/* The GPIO update retries TX once the pins are safe. */
>  	if (port->rs485_configuring)
>  		return 0;
> +	if (!uart_xmit_can_start(port))
> +		return 0;
>  	return port->x_char || (!uart_tx_stopped(port) &&
> -		!kfifo_is_empty(&port->state->port.xmit_fifo));
> +		(port->port_dev->tx_restart || !kfifo_is_empty(&port->state->port.xmit=
_fifo)));
>  }

[Severity: Low]
Could uart_finish_rs485_config() leave port_dev->tx_restart stale after
serial_port_runtime_resume() defers a CTS restart?

If CTS rises while port_dev is runtime-suspended and uart_set_rs485_gpios()
is sleeping with port->rs485_configuring set, uart_restart_tx() sets
port_dev->tx_restart =3D true and queues an async resume.  If
serial_port_runtime_resume() runs before uart_finish_rs485_config(),
__serial_port_busy() returns 0 due to port->rs485_configuring, leaving
tx_restart set.

When uart_finish_rs485_config() clears port->rs485_configuring, it only
checks port->x_char and xmit_fifo without clearing port_dev->tx_restart.
The next serial_port_runtime_suspend() then sees __serial_port_busy() true,
calls ops->start_tx() on an idle port, and spuriously returns -EBUSY,
delaying autosuspend by an extra cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-submit-ser=
ial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com?part=3D11
