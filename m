Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924797;
	b=iNQByMA7vJf3/oF7LwDoX74H6csfyIdqdrzcy6K/2eXY/hjeoofmdt0Rd+McGjBvwpVP
	 tXLU5yfbMH1L3WQde6EcSQY89CT4HU3jXbbYXAPG0i0LFqQvmGdXIv+Iwa/sTo43sLoGm
	 zBqvh2HcQek8N7Peh+wn9FKg8JqOkM4rdbRrhqFGvH57o8Icko0OQLBAx1kf7Ogdvf8hC
	 zz8K7prNgkYhtscg+gq3nOZJLlOVB4arjd2v7kLk9YXHHf9jN41sccyXEQEaDC4akzfCe
	 wcwz2OFvY7eP9EhmTddlQ5DLJLC6BoKPBNCDggwvOp4cGADIL6DUTXzwcQQUHVn2ixQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WHJ7NVR5p2aXazWa8GdqcbT0EanDS9lGqcobZemYS3o=;
	b=m3SeZa3AcvDWbhn1cFiVCg9dqRtwuv/+KgaGUQUnxZYs0ejr6M9HzW8E7LFQ+8ZvI4YD
	 Nl63CckBxN50C5vKzAC2uUQuWK2jrAIkEUm9TIILnwKulF+QyRW/y4k0X5ZrEJbthwdRA
	 xSZjwBmDQhpgKTfVqsM9NLY/LJN/Nh25VZH4Ol1VnlFnfEXRWA7G1dYWO0CK1eKQyi5rH
	 wH/S+6wTSI8t3YmDHJcuQ0MUwKYgalAotEIs2ZMxRGen/l/PCe33YrLVg7k5z6DpHydrf
	 gEMFNkdz/TmvPcZukFln3wugwDSzTOaD/Zwf2ReDS0tAxRIeHrogPWpFp70sU8uhVZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuAT0SGf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B971606A31A
	for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 07:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuAT0SGf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 023271F000D9;
	Tue, 22 Dec 2026 07:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797924797;
	bh=WHJ7NVR5p2aXazWa8GdqcbT0EanDS9lGqcobZemYS3o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WuAT0SGf/fEBgKWCPksgw9NZLtC8HEKneyj3E2ax+PsywtCgke4lhhP01vS0XtMyM
	 OzhnD39eQpmYu63DXg9s500KhbWshLVoWw5QYyVk3aPoB2bTKwbZrFNtEFdV9kpApk
	 LZcL4Z0NCQz73kUZUT3hdMVtv3yGgnobxGTwkH0mBl01T8ORwLjjYLj6zAUGAutUVr
	 /mJrui+pwFSyjSwIbkNdY5x6XOAc8MG8MaaAnXOG/paE4YECcXRMMBgPFcglCvfrP7
	 J80Ajzvnxpwjtzo/1rS2me1l3xcVS8sqTQ4Pt51Ef6Gcu1VEeFjW1q32K7RTtYZCF6
	 ZZHJtHzoLx91Q==
Message-ID: <sashiko-outbox-283929@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] serial: max310x: do not mark queued data as
 sending during a reconfigure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tapio Reijonen" <tapio.reijonen@vaisala.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-max310x-tx-fixes-v5-2-30a909335c9c@vaisala.com>
References: <20261222-max310x-tx-fixes-v5-0-30a909335c9c@vaisala.com>
 <20261222-max310x-tx-fixes-v5-2-30a909335c9c@vaisala.com>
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
Date: Tue, 22 Dec 2026 07:33:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: max310x: max310x_restart_tx() skips clearing drained
  TX_SEND
- [Medium] serial: max310x: queued rts_work races SW-to-HW RTS
  transition
--

commit 45e8fb53c92d06791499f684688d96c8cd1c5180
Author: Tapio Reijonen <tapio.reijonen@vaisala.com>

serial: max310x: do not mark queued data as sending during a reconfigure

This commit holds queued data in MAX310X_TX_WAIT_BEFORE_SEND instead of
MAX310X_TX_SEND during a hardware-to-software RS-485 handover, drops
abandoned wait states on a return to hardware RTS, and keeps a software
MAX310X_TX_SEND state active across reconfigures.

> diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
> index d62ec3c3b4d11..07f5473102270 100644
> --- a/drivers/tty/serial/max310x.c
> +++ b/drivers/tty/serial/max310x.c

[ ... ]

> @@ -1350,11 +1358,36 @@ static void max310x_restart_tx(struct max310x_one=
 *one, bool chip_tx_empty)
> =20
>  	lockdep_assert_held(&port->lock);
> =20
> +	/*
> +	 * Queued data was held for the software path and the chip times RTS
> +	 * now: nothing runs the wait state out.
> +	 */
> +	if (!READ_ONCE(one->sw_rts_during_tx) &&
> +	    READ_ONCE(one->tx_state) =3D=3D MAX310X_TX_WAIT_BEFORE_SEND &&
> +	    !hrtimer_active(&one->tx_delay_tmr))
> +		WRITE_ONCE(one->tx_state, MAX310X_TX_OFF);

[Severity: Medium]
Can a queued one->rts_work race with a software-to-hardware RS-485
transition and defeat this !hrtimer_active(&one->tx_delay_tmr) check?

max310x_rs_proc() only cancels one->rts_work when RS-485 is disabled
outright, and max310x_set_termios() and max310x_break_ctl() do not
cancel it.  Meanwhile, max310x_rts_work_proc() never checks
one->sw_rts_during_tx before writing MAX310X_LCR_RTS_BIT or starting
one->tx_delay_tmr:

CPU0 (reconfigure to HW RTS)      CPU1 (kworker: max310x_rts_work_proc)
max310x_set_rts_ctl_params()
  WRITE_ONCE(sw_rts_during_tx,
             false)
  ... regmap I/O ...
                                  max310x_rts_ctl(...)
                                  lock(&port->lock)
                                  tx_state =3D=3D WAIT_BEFORE_SEND
                                  hrtimer_start(&tx_delay_tmr, ...)
                                  unlock(&port->lock)
uart_port_lock_irqsave()
max310x_restart_tx()
  !hrtimer_active(&tx_delay_tmr)  <-- false, skips clearing tx_state

A queued rts_work from a prior max310x_start_tx() or the new
schedule_work(&one->rts_work) in max310x_restart_tx() can arm
tx_delay_tmr in that window, leaving a phantom software envelope alive
so a later switch back to software RTS asserts RTS on an idle line.

Even when max310x_restart_tx() clears tx_state first, the uncancelled
rts_work still calls max310x_rts_ctl() without checking
sw_rts_during_tx, which can set MAX310X_LCR_RTS_BIT on a hardware
auto-RTS port or overwrite the max310x_rts_ctl(port, 0) release in
max310x_break_ctl().

Cancelling rts_work on software-to-hardware transitions or checking
READ_ONCE(one->sw_rts_during_tx) in max310x_rts_work_proc() would close
this race.

>  	if (!port->x_char && (kfifo_is_empty(&port->state->port.xmit_fifo) ||
> -			      uart_tx_stopped(port)))
> +			      uart_tx_stopped(port))) {
> +		/*
> +		 * An adopted envelope lost its data to a flush or a stop,
> +		 * and nothing else ends it: let it run out.
> +		 */
> +		if (!READ_ONCE(one->sw_rts_during_tx))
> +			return;
> +		/* rs_work runs it out once the reconfigure is applied. */
> +		if (one->rs485_pending)
> +			return;
> +		if (READ_ONCE(one->tx_state) =3D=3D MAX310X_TX_WAIT_BEFORE_SEND)
> +			schedule_work(&one->rts_work);
> +		else if (READ_ONCE(one->tx_state) =3D=3D MAX310X_TX_SEND)
> +			schedule_work(&one->tx_work);
>  		return;
> +	}
> =20
> -	if (chip_tx_empty && READ_ONCE(one->tx_state) =3D=3D MAX310X_TX_SEND)
> +	/* The chip times RTS: a send state it has drained is over. */
> +	if (chip_tx_empty && !READ_ONCE(one->sw_rts_during_tx) &&
> +	    READ_ONCE(one->tx_state) =3D=3D MAX310X_TX_SEND)
>  		WRITE_ONCE(one->tx_state, MAX310X_TX_OFF);
>  	max310x_start_tx(port);
>  }

[Severity: Medium]
Can the early return on !READ_ONCE(one->sw_rts_during_tx) leave
one->tx_state stranded in MAX310X_TX_SEND after the chip FIFO has
drained?

Suppose the port is in MAX310X_TX_SEND under software RTS and the chip
FIFO drains, so max310x_delayed_stop_tx() reads
MAX310X_TXFIFOLVL_REG =3D=3D 0.  Before it acquires port->lock, a
TIOCSRS485 switching to hardware RTS sets one->rs485_pending and a
write queues bytes into xmit_fifo.  max310x_delayed_stop_tx() then sees
!kfifo_is_empty() and returns without arming tx_delay_tmr.

If tcflush() empties xmit_fifo (or flow control stops TX) before
max310x_rs_proc() runs, max310x_restart_tx(one, true) takes the early
return and skips clearing MAX310X_TX_SEND.  With no pending work,
timer, or TX-empty interrupt left, a later switch back to software RTS
sees tx_state !=3D MAX310X_TX_OFF, asserts RTS on an idle bus, and
pushes new data in MAX310X_TX_SEND without delay_rts_before_send.

Moving the drained MAX310X_TX_SEND cleanup above the empty/stopped
queue check would handle this alongside the MAX310X_TX_WAIT_BEFORE_SEND
reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-max310x-tx=
-fixes-v5-0-30a909335c9c@vaisala.com?part=3D2
