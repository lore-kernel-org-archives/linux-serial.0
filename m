Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406500;
	b=CQYPjtWyymu1C4lK87kCoznZfedJkTZkkQa3J2ZpNiZvxYGp2jeMj4A6gpc2+U3hXELb
	 dE0qKNk/trIhb63smC2rYuMRGoyFppoX6U/rClp34hmK0tEBHMaf/vdnyTRfSsnHQcaeN
	 jf2SMnun0QUC+D8kDdMgiRPJraS3TIFJLfXVIlIhFzatQenKrEeMvI/R02e9r2LY1n02B
	 pswC4bUFbA/R1dbkQmJBEB9K12CMKYPIWuQ4XjTR+UwuKyI2SGPJeio3oqoLySqOTJdCB
	 ZTskwIoBAEwE7D1FYPUTVgPS/U33JAsxxmYjkQZJYdqbvG5/Gb1y0io3u26rW/+Hw4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/R/f+fqZ8SqWme+/mabyTuXulJHUEj0ibwudIQTmi0Y=;
	b=HfboGRlUGKKYDlt4GDexNBbRtoLGADqU4Eoe9YJLkEt5qKj4L2z5K6sXEPx30u3EjGs0
	 DKdLcb6XakmWY6SK7EWNabtE81fIrjhpjMIsQ1iOdztFXdmLha8wsShS1a7FZyYuN/p7q
	 rjkb2nopyxt4p8jDwrutbxgjtzPYG7XG/j1alvcODttsNS47TeuJ6Pce/TgWomG7aAAn1
	 LixrsGJFSSjjnva42IaT1Cvsgv/MIVL1VHNIqsfhI7PP0D1ABuLnpHt7w8QBYCmxZAXAQ
	 NDkt98deG0zg7BIOl0+P7xdzrEDyLboMmEP6ek1jibJWFcrQh5OsLbfh9T0tzYmbMRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRgKd1Mz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991D6606A31D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 07:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRgKd1Mz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60D6C1F00936;
	Wed, 16 Dec 2026 07:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797406500;
	bh=/R/f+fqZ8SqWme+/mabyTuXulJHUEj0ibwudIQTmi0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bRgKd1MzZqWRoeM/pYexrdnBhbCY3/L+c6dWgYt+dkINN4lWSqW+snwUq0jwfK0sg
	 ghk7XSrwXUAzXE8FRgCXip0usxPjdMWtEQ82ERhu0bFHEFSFuptmOiMPGuQfwYd422
	 +l0l+4Xp7WC4aBKTzUPrRtPqQpTpT/AEQo6W5l7ZyLSAcOu4ywd/Jmc3rp4VoS1I2H
	 XRCykCeHaLKlcH/AT6Zd2q4T8dreSx4AHp8Rq3itjrrvI500zNdeW/b6cak0d0vIWI
	 uIHz7cu2joHZ9o5blyW9wsnEUAweTSO3NYE+B+Se0SYwbR+aLPWqqOF35MYoWl/ipj
	 4B5VRdhfA4ghA==
Message-ID: <sashiko-outbox-272387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] serial: max310x: do not mark queued data as
 sending during a reconfigure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tapio Reijonen" <tapio.reijonen@vaisala.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261216-max310x-tx-fixes-v3-5-a4fd07b5a38c@vaisala.com>
References: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
 <20261216-max310x-tx-fixes-v3-5-a4fd07b5a38c@vaisala.com>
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
Date: Wed, 16 Dec 2026 07:34:59 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] serial: max310x: max310x_break_ctl() can strand
  TX_WAIT_BEFORE_SEND
- [Medium] serial: max310x: adopted TX_WAIT_BEFORE_SEND stranded on HW
  RTS switch
- [Medium] serial: max310x: TOCTOU race in max310x_adopt_hw_tx() can
  drop RTS mid-TX
- [Low] serial: max310x: unlocked queued check in max310x_adopt_hw_tx()
--

commit 7af1cfc1b98864ef20a1a6a54851e7e73fbb2865
Author: Tapio Reijonen <tapio.reijonen@vaisala.com>

serial: max310x: do not mark queued data as sending during a reconfigure

This commit changes max310x_adopt_hw_tx() to enter
MAX310X_TX_WAIT_BEFORE_SEND instead of MAX310X_TX_SEND when data is only
queued in xmit_fifo and not yet in the chip FIFO, and skips adoption when
TX is stopped.  It also updates max310x_restart_tx() to schedule rts_work
or tx_work when an adopted software-RTS envelope has no remaining data to
send.

> diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
> index d62ec3c3b4d11..81a364e36957b 100644
> --- a/drivers/tty/serial/max310x.c
> +++ b/drivers/tty/serial/max310x.c
> @@ -1197,18 +1197,23 @@ static void max310x_set_mctrl(struct uart_port *p=
ort, unsigned int mctrl)

[ ... ]

>  static bool max310x_adopt_hw_tx(struct max310x_one *one)
>  {
>  	struct uart_port *port =3D &one->port;
> +	bool chip_busy =3D max310x_port_read(port, MAX310X_TXFIFOLVL_REG);
> +	bool queued =3D !kfifo_is_empty(&port->state->port.xmit_fifo) &&
> +		      !uart_tx_stopped(port);
> =20
> -	if (!max310x_port_read(port, MAX310X_TXFIFOLVL_REG) &&
> -	    kfifo_is_empty(&port->state->port.xmit_fifo))
> +	if (!chip_busy && !queued)
>  		return false;

[Severity: Medium]
Can max310x_adopt_hw_tx() return false while max310x_handle_tx() is
pushing bytes into the chip TX FIFO?

max310x_handle_tx() runs on tx_work without port->mutex and writes the
chip FIFO before advancing xmit_fifo, without re-checking
uart_tx_stopped() inside its loop.  Reading MAX310X_TXFIFOLVL_REG before
checking xmit_fifo and uart_tx_stopped() creates a TOCTOU window:

CPU0 (reconfigure)                CPU1 (tx_work)
max310x_set_rts_ctl_params()      max310x_handle_tx()
  max310x_adopt_hw_tx()             checks xmit_fifo / uart_tx_stopped
    read TXFIFOLVL_REG -> 0         peeks bytes into one->tx_buf
                                    max310x_batch_write() -> chip FIFO
                                    uart_xmit_advance() -> kfifo empty
    queued -> false, return false
  max310x_rts_ctl(..., false)     <-- drops RTS mid-TX
  disable MODE1.TRNSCVCTRL

The same outcome happens if a flow-control stop sets uart_tx_stopped()
after max310x_handle_tx() passes its initial check.  In either case,
max310x_set_rts_ctl_params() deasserts RTS and disables auto-RTS while
the bytes are still shifting out, truncating the RS-485 frame.

>  	scoped_guard(spinlock_irqsave, &port->lock) {
>  		if (one->tx_teardown)
>  			return false;
>  		if (READ_ONCE(one->tx_state) !=3D MAX310X_TX_OFF)
>  			return true;
> -		WRITE_ONCE(one->tx_state, MAX310X_TX_SEND);
> +		WRITE_ONCE(one->tx_state, chip_busy ?
> +			   MAX310X_TX_SEND : MAX310X_TX_WAIT_BEFORE_SEND);
>  		one->cancel_tx_delay_tmr =3D false;
>  	}

[Severity: Low]
Should queued be evaluated under port->lock instead of before the
scoped_guard()?

Reading xmit_fifo and uart_tx_stopped(port) unlocked is a data race with
concurrent updates under port->lock.  If uart_flush_buffer() or a TX
stop runs before port->lock is taken, max310x_adopt_hw_tx() still adopts
into MAX310X_TX_WAIT_BEFORE_SEND and asserts RTS for an empty envelope.

[Severity: Medium]
Can max310x_break_ctl() strand tx_state in MAX310X_TX_WAIT_BEFORE_SEND
with RTS stuck asserted?

max310x_adopt_hw_tx() now enters MAX310X_TX_WAIT_BEFORE_SEND without
scheduling rts_work or arming tx_delay_tmr, relying on the caller to
invoke max310x_restart_tx().  Unlike max310x_set_termios() and
max310x_rs_proc(), max310x_break_ctl() calls max310x_set_rts_ctl_params()
when ending a break without calling max310x_restart_tx().

If bytes are queued in xmit_fifo via uart_put_char() during a break on an
idle software-timed RS-485 port, max310x_set_rts_ctl_params() adopts them
into MAX310X_TX_WAIT_BEFORE_SEND, asserts RTS, and calls
max310x_delayed_stop_tx(), which returns early outside MAX310X_TX_SEND.

If the queue is flushed or TX is stopped before start_tx() runs, nothing
unwinds the state and RTS stays asserted on the half-duplex bus until a
later start_tx() or port close.

[ ... ]

> @@ -1351,8 +1357,19 @@ static void max310x_restart_tx(struct max310x_one =
*one, bool chip_tx_empty)
>  	lockdep_assert_held(&port->lock);
> =20
>  	if (!port->x_char && (kfifo_is_empty(&port->state->port.xmit_fifo) ||
> -			      uart_tx_stopped(port)))
> +			      uart_tx_stopped(port))) {
> +		/*
> +		 * An adopted envelope lost its data to a flush or a stop,
> +		 * and nothing else ends it: let it run out.
> +		 */
> +		if (!READ_ONCE(one->sw_rts_during_tx))
> +			return;
> +		if (READ_ONCE(one->tx_state) =3D=3D MAX310X_TX_WAIT_BEFORE_SEND)
> +			schedule_work(&one->rts_work);
> +		else if (READ_ONCE(one->tx_state) =3D=3D MAX310X_TX_SEND)
> +			schedule_work(&one->tx_work);
>  		return;
> +	}
> =20
>  	if (chip_tx_empty && READ_ONCE(one->tx_state) =3D=3D MAX310X_TX_SEND)
>  		WRITE_ONCE(one->tx_state, MAX310X_TX_OFF);

[Severity: Medium]
Can switching back to hardware auto-RTS strand an adopted
MAX310X_TX_WAIT_BEFORE_SEND state here?

Suppose a TIOCSRS485 selecting software RTS sets rs485_pending and a
write() queues data (max310x_start_tx() returns early).  If
max310x_set_termios() runs before rs_work, it adopts the queued data
into MAX310X_TX_WAIT_BEFORE_SEND while rs485_pending still blocks TX.

If a second TIOCSRS485 switches back to hardware auto-RTS before rs_work
runs, max310x_rs_proc() clears sw_rts_during_tx and calls
max310x_restart_tx().  With sw_rts_during_tx false, neither branch nor
max310x_delayed_stop_tx() clears MAX310X_TX_WAIT_BEFORE_SEND.

tx_state then stays stranded in MAX310X_TX_WAIT_BEFORE_SEND with no
worker or timer running; a later switch back to software RTS sees
tx_state !=3D MAX310X_TX_OFF and spuriously asserts RTS on an idle bus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-max310x-tx=
-fixes-v3-0-a4fd07b5a38c@vaisala.com?part=3D5
