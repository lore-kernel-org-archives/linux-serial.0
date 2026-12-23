Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998095;
	b=Kr3+3vmjtfjt2d4chsgJMIAPyXy4sbYTJZ56/XC+3JljaEFGHSOkw0bt/dgYdqx14YZn
	 nj2YkW4SOhktZdJLanPz6yQy7AbdGNrqbnA3fc2R9q0eFfA9+ANUg6xcK0q6el6j/pVfs
	 kAUOX3bs++PHdDi4ip/Ayj5r7G3coo2dVIvhgfRV9olM8+n0hivLSDqLc95DKas48Qv9K
	 m5G/WMGN3/Di/86xbdMJg9iWXusjimx109ve1ZOelPxwNzRM2DODZvtDZwOmXCD+LtEV5
	 8DwHoM0+Q5tfbK73DCHhI8mINKSLg3v0WsL16f1oML10bFsMzK/HPkbC154hqbhvt+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998095;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JAztOwJPawJC/tHqu9tGq40Nyx8051ekWDk3EvORtQc=;
	b=MazIo1lhYT/8EToZpCnMFJbb8Y9oKKXluwj27/wK8vsrCBxU/Dsrum9A4oLHxnW8ahO3
	 LS/9u/LmfDbLqny4K4MuczUTDJURjCxhqXmhuaGe9n5FeHk9JOV7o+iWie9GVy+C26sJY
	 /FMZWhC+gyQmzoGUZ/UMD5y4nEFYfzCBkKiIMbIoVx9YxmPkNAmPk2bpMMO/+4M9WqXtx
	 ZjBTI5WYf16PebiUL7qbBB4KuGKjYlBl1J6+VTcW8bNUtdlFbQT64sx/OnOGEmCe2X+9f
	 g6gObQmkITsgzwCdzkcAsCwZEiLQxTj9r5cQbLw/tJw8z41aJoiVue9RaEPTaSsvYpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYBXziLI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E736606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYBXziLI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16ABC1F000D9;
	Wed, 23 Dec 2026 03:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998095;
	bh=JAztOwJPawJC/tHqu9tGq40Nyx8051ekWDk3EvORtQc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZYBXziLImbJYGIB2xo6u5QTKEl7BtJAOFEtnGKdlk0DYFZFoXM3sLzz7zRlM+G/q5
	 QLoq5yxEoRJiiPivC6DkFF42XshJzVMMM0dYrZcgOo//YoXlJv/pjq4QZgdM0hngbK
	 vB4eDNNzxA1A7ZAhEgG7FfkY6Z+2/o0jKakgX4m6g/2gtUL8ekV6k/jgaBd3Tj1r/S
	 QrbpE9Jl8+8fhdYNAMPAo7y+AJmFFCdWU57lJwFEm3lM45DXLX5Z/abHZcWx1vqpvk
	 aZauIwj5s9gwtjMh3H4Kt/Y6myhJTYkLWAiHMFqr3FICpjF+6Cq09QZfB5AsFlSXwK
	 vC4El1X49I4aA==
Message-ID: <sashiko-outbox-285416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 10/26] serial: sb1250-duart: serialize CTS and
 console line updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-10-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-10-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 03:54:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] serial: sb1250-duart: non-reentrant console_tx and
  unsynchronized line writes
- [Medium] serial: sb1250-duart: sbd_stop_tx() halts TX during unlocked
  sbd_line_drain()
- [Low] serial: sb1250-duart: redundant port lock cycles in
  sbd_interrupt()
--

commit 94ea141b6a009cdcc45358e87825bfedce25d974
Author: James Hilliard <james.hilliard1@gmail.com>

serial: sb1250-duart: serialize CTS and console line updates

This commit serializes CTS handling, TX interrupt mask updates, and line
configuration under the port lock in the SB1250 DUART driver, deferring
termios line register updates to an active console writer when console
output is in progress.

> diff --git a/drivers/tty/serial/sb1250-duart.c b/drivers/tty/serial/sb125=
0-duart.c
> index b4e1b90e59608..bd1f0b29c3092 100644
> --- a/drivers/tty/serial/sb1250-duart.c
> +++ b/drivers/tty/serial/sb1250-duart.c

[ ... ]

> @@ -454,12 +474,31 @@ static irqreturn_t sbd_interrupt(int irq, void *dev=
_id)
> =20
>  		if (intstat & M_DUART_ISR_RX)
>  			sbd_receive_chars(sport);
> -		if (intstat & M_DUART_ISR_IN)
> -			sbd_status_handle(sport);
> -		if (intstat & M_DUART_ISR_TX)
> -			sbd_transmit_chars(sport);
> +		if (intstat & (M_DUART_ISR_IN | M_DUART_ISR_TX)) {
> +			guard(uart_port_lock)(uport);
> +
> +			/* Shutdown can mask a sampled CTS edge before we get the lock. */
> +			if ((intstat & M_DUART_ISR_IN) &&
> +			    (read_sbdshr(sport, R_DUART_IMRREG(uport->line % 2)) & M_DUART_IM=
R_IN))
> +				sbd_status_handle(sport);
> +			/* TX may have stopped since we sampled the IRQ mask. */
> +			if (intstat & M_DUART_ISR_TX) {
> +				while (tx_budget && sport->tx_irq &&
> +				       !sport->draining && !sport->console_tx &&
> +				       sbd_transmit_ready(sport)) {
> +					sbd_transmit_chars(sport);
> +					tx_budget--;
> +					/* RX and modem work take priority between bytes. */
> +					if (read_sbdshr(sport, R_DUART_ISRREG(uport->line % 2)) &
> +					    (M_DUART_ISR_RX | M_DUART_ISR_IN))
> +						break;
> +				}
> +			}
> +		}
> =20
>  		status =3D IRQ_HANDLED;
> +		if (!tx_budget && !(intstat & (M_DUART_ISR_RX | M_DUART_ISR_IN)))
> +			break;
>  	}

[Severity: Low]
Can this loop take uport->lock repeatedly with no work to do once
tx_budget reaches zero?

When RX interrupts keep the outer loop running after 16 TX bytes have
been sent, M_DUART_ISR_TX can remain set and re-enter the locked block
on every remaining iteration only to skip the while (tx_budget && ...)
loop.  Gating the M_DUART_ISR_TX check on tx_budget avoids these empty
hardirq lock cycles under full-duplex traffic.

[ ... ]

> @@ -632,8 +653,77 @@ static void sbd_set_termios(struct uart_port *uport,=
 struct ktermios *termios,
>  	write_sbdchn(sport, R_DUART_AUXCTL_X, aux | oldaux);
> =20
>  	write_sbdchn(sport, R_DUART_CMD, command);
> +	sport->active_cflag =3D cflag;
> +	sport->active_baud =3D baud;
> +}
> +
> +static void sbd_set_termios(struct uart_port *uport, struct ktermios *te=
rmios,
> +			    const struct ktermios *old_termios)
> +{
> +	struct sbd_port *sport =3D to_sport(uport);
> +	unsigned long flags;
> +	unsigned int read_mask =3D M_DUART_OVRUN_ERR;
> +	unsigned int ignore_mask =3D 0;
> +	unsigned int baud;
> +	bool wait_for_console =3D false;
> +
> +	baud =3D uart_get_baud_rate(uport, termios, old_termios, 1200, 5000000);
> +
> +	uart_port_lock_irqsave(uport, &flags);
> +	if (!sport->console_tx && !sport->tx_stopped && !sbd_transmit_empty(spo=
rt)) {
> +		sport->draining =3D true;
> +		sbd_update_tx_irq(sport);
> +		uart_port_unlock_irqrestore(uport, flags);
> +		sbd_line_drain(sport);
> +		uart_port_lock_irqsave(uport, &flags);
> +		sport->draining =3D false;
> +	}

[Severity: Medium]
Can sbd_stop_tx() disable the transmitter while sbd_set_termios() has
dropped uport->lock for sbd_line_drain()?

sbd_stop_tx() only skips writing M_DUART_TX_DIS when sport->console_tx
is set, not when sport->draining is set.  A CTS deassertion interrupt
during the drain can therefore halt TX with bytes still queued:

CPU0                            CPU1
sbd_set_termios()
  sport->draining =3D true
  uart_port_unlock_irqrestore()
  sbd_line_drain()
                                sbd_interrupt()
                                  ...
                                    sbd_stop_tx()
                                      write_sbdchn(..., M_DUART_TX_DIS)
    polls M_DUART_TX_EMT  <-- spins until ~20 ms timeout
  uart_port_lock_irqsave()
  sbd_apply_line()        <-- reprograms line with undrained TX bytes

With TX disabled, M_DUART_TX_EMT never asserts, so sbd_line_drain()
busy-waits for the full 10000-iteration timeout and sbd_apply_line()
reprograms the baud rate and framing while undrained bytes remain in
the TX FIFO.

[ ... ]

> @@ -837,24 +927,28 @@ static void sbd_console_write(struct console *co, c=
onst char *s,
>  	struct sbd_port *sport =3D &sbd_duarts[chip].sport[side];
>  	struct uart_port *uport =3D &sport->port;
>  	unsigned long flags;
> -	unsigned int mask;
> =20
>  	/* Disable transmit interrupts and enable the transmitter. */
>  	uart_port_lock_irqsave(uport, &flags);
> -	mask =3D read_sbdshr(sport, R_DUART_IMRREG((uport->line) % 2));
> -	write_sbdshr(sport, R_DUART_IMRREG((uport->line) % 2),
> -		     mask & ~M_DUART_IMR_TX);
> +	sport->console_tx =3D true;
> +	sbd_update_tx_irq(sport);
>  	write_sbdchn(sport, R_DUART_CMD, M_DUART_TX_EN);
>  	uart_port_unlock_irqrestore(uport, flags);
> =20
>  	uart_console_write(&sport->port, s, count, sbd_console_putchar);
> +	sbd_line_drain(sport);
> =20
>  	/* Restore transmit interrupts and the transmitter enable. */
>  	uart_port_lock_irqsave(uport, &flags);
> -	sbd_line_drain(sport);
> -	if (sport->tx_stopped)
> +	sport->console_tx =3D false;
> +	if (sport->pending_baud) {
> +		sbd_apply_line(sport, sport->pending_cflag, sport->pending_baud);
> +		/* Publish the register updates to the waiting settings caller. */
> +		smp_store_release(&sport->pending_baud, 0);
> +	} else if (sport->tx_stopped) {
>  		write_sbdchn(sport, R_DUART_CMD, M_DUART_TX_DIS);
> -	write_sbdshr(sport, R_DUART_IMRREG((uport->line) % 2), mask);
> +	}
> +	sbd_update_tx_irq(sport);
>  	uart_port_unlock_irqrestore(uport, flags);
>  }

[Severity: Medium]
Can a nested or concurrent panic/oops console write clear
sport->console_tx while an outer sbd_console_write() is still writing?

Because sport->console_tx is a boolean and uport->lock is dropped across
uart_console_write() and sbd_line_drain(), an inner console write resets
sport->console_tx on exit before the outer write finishes:

sbd_console_write()
  sport->console_tx =3D true
  uart_port_unlock_irqrestore()
  uart_console_write()
  <nested oops/panic console write>
    sbd_console_write()
      sport->console_tx =3D true
      ...
      sport->console_tx =3D false
      write_sbdchn(..., M_DUART_TX_DIS)  <-- halts outer console TX
  sbd_line_drain()                       <-- stalls with TX disabled

If a termios update is pending, the inner exit instead calls
sbd_apply_line() and reprograms mode and baud registers mid-output, or
re-enables TX interrupts via sbd_update_tx_irq().  Tracking active
console writers with a nesting counter instead of a bool would avoid
prematurely clearing console state.

Dropping uport->lock across uart_console_write() also leaves other
shared register writers racing with active console output: sbd_startup()
still modifies R_DUART_MODE_REG_1, sbd_set_mctrl() updates
R_DUART_MODE_REG_2 without checking sport->console_tx, and
sbd_break_ctl() writes break commands to R_DUART_CMD without holding
uport->lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D10
