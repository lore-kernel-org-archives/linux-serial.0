Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501075;
	b=wNP+/K+iEs+F6aWSQGYRVeyacLDoRyqmosbHS4SU47RthwxCdAkxyibEqyj2X0dztqKh
	 YGxhbvi5sRsaLOtkYkqhYYT64tFyzxJGoFQtRHYXHtSFxD4eyrN31+hFJW+0XAL5qywLK
	 eDFKCJwI6uln60VUmtKud2uh8tEr4IgxkDHKJMFOycDnThRNzzZ+8EZkHwVDaAoQ0x/SH
	 W4zufqKBpZODFQ7+EOBxsPsWoS5G5NCPWpTfmOEsin5qErDzm8e+iB0Kd1cIsCPnizmUz
	 SnRxLRre6UdzZvhmu75IQcCJq6WJ7NBHexzinTuiG+gCE95xR3b+a7b9HXfIDwidkAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KeZ+NoPZ/TXCHpSmVC03DALjSohSI6FRXjw+NrwrZ1E=;
	b=nwlOf/mRZ+F47VcsKabFc/uR8dL1iqaX6tDI3Wxqnoz+3DokCnDMJ5f/ADTP0aCoI/3U
	 cDAA9zB6RgUmsZmjeXbQ1GSkYv149fQP8/kc8iqe7s075tGjXiwP//T3Z+xZO0rcB15PD
	 irNNbGC5QjWAwJdDnNa2xtZcHZPn2M6MvLC3o4vG/zfSNRNH7sTlGcowhOTE5pjIuK7RH
	 PG9kL4yCPpoeL0CXNFmhulim0dtRfp+OQBk8kKQVXV70UWiHd6OxpFpLkgwhArlndwkby
	 MiENkcBlnPMKGlgPc55uDqIkEC3xMpVEhPZV7kkEdDqxBfQXnUWCcRIc4QvRifxPm1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gV8dcSog;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC5B606A31D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gV8dcSog
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719711F00936;
	Thu, 17 Dec 2026 09:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501074;
	bh=KeZ+NoPZ/TXCHpSmVC03DALjSohSI6FRXjw+NrwrZ1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gV8dcSog/JUgVcl49ATiqlBjo5ANOI4FylMl0YHr9xDAh2qrfsxPLM+AYRQ+3ZFlP
	 JPA3QP1ZHtftRnGkJxEvxazxI5YLcRltT6vV302MbakbmT28AFG+hsn/JOon52XWX9
	 iqt/oMYXHtNRnjwfUST25NofbHwWyxkfO33DYEy68IGCazCLPWLYeYAHOryU9VwURj
	 jHM7bs94OOsaIzNih/ary4/iHyNlr43VsVm9MYuCBAgoUozSjxyEQxII8/G4yGKbA0
	 d7w/LrbrZGA99hf0BbACYBLXYAFG32x+v4gle9P/B8dvCTlBugir2UsEeOQga9p/vv
	 pVxzdDmtGblyQ==
Message-ID: <sashiko-outbox-274930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/5] serial: max310x: hold TX data until the software
 RTS send phase
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tapio Reijonen" <tapio.reijonen@vaisala.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261217-max310x-tx-fixes-v4-3-5b2d46970586@vaisala.com>
References: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
 <20261217-max310x-tx-fixes-v4-3-5b2d46970586@vaisala.com>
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
Date: Thu, 17 Dec 2026 09:51:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: max310x: TOCTOU race in max310x_handle_tx()
  send-phase guard
- [Medium] serial: max310x: unlocked TXFIFOLVL read races
  max310x_handle_tx()
--

commit 482c28a52707e742aae83b2b8243fe6092a3e860
Author: Tapio Reijonen <tapio.reijonen@vaisala.com>

serial: max310x: hold TX data until the software RTS send phase

This patch returns early from max310x_handle_tx() when a software-timed
RS-485 envelope is not in MAX310X_TX_SEND, and restarts queued TX at the
end of max310x_set_termios() via a shared max310x_restart_tx() helper.

> diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
> index 171f88797ebf8..41fe3c5211273 100644
> --- a/drivers/tty/serial/max310x.c
> +++ b/drivers/tty/serial/max310x.c
> @@ -926,6 +926,17 @@ static void max310x_handle_tx(struct uart_port *port)
>  	struct max310x_one *one =3D to_max310x_port(port);
>  	struct tty_port *tport =3D &port->state->port;
> =20
> +	/*
> +	 * Outside the send phase of a software envelope RTS is down, still
> +	 * in its setup delay, or about to drop: a late TX-empty interrupt
> +	 * must not push an XON/XOFF character or data out now. start_tx()
> +	 * opens an envelope and max310x_tmr_tx() reschedules us at
> +	 * MAX310X_TX_SEND.
> +	 */
> +	if (READ_ONCE(one->sw_rts_during_tx) &&
> +	    READ_ONCE(one->tx_state) !=3D MAX310X_TX_SEND)
> +		return;
> +
>  	if (unlikely(port->x_char)) {
>  		max310x_port_write(port, MAX310X_THR_REG, port->x_char);
>  		port->icount.tx++;

[Severity: Medium]
Can max310x_handle_tx() still push data to the chip while RTS is in its
before-send setup delay or deasserted?

The check on sw_rts_during_tx and tx_state runs once at function entry
without port->lock, while max310x_handle_tx() sleeps on SPI/I2C transfers
before writing port->x_char or peeking xmit_fifo under port->lock:

CPU0 (set_termios)                CPU1 (tx_work)
                                  max310x_handle_tx()
                                    tx_state =3D=3D MAX310X_TX_SEND
                                    max310x_port_read(TXFIFOLVL) (sleeps)
chip_tx_empty =3D true
uart_port_lock_irqsave()
max310x_restart_tx(one, true)
  tx_state =3D MAX310X_TX_OFF
  max310x_start_tx()
    tx_state =3D WAIT_BEFORE_SEND
uart_port_unlock_irqrestore()
                                    uart_port_lock_irqsave()
                                    kfifo_out_peek()
                                    uart_port_unlock_irqrestore()
                                    max310x_batch_write()  <-- sent early

Because max310x_handle_tx() does not re-check sw_rts_during_tx and
tx_state under port->lock, the batch goes out during the setup delay.
A similar window against max310x_set_rts_ctl_params() ->
max310x_delayed_stop_tx() can let a preempted tx_work send port->x_char
or FIFO data after RTS has already dropped.

Re-checking sw_rts_during_tx and tx_state under port->lock atomically
with consuming port->x_char and with kfifo_out_peek() on each iteration
would close these windows.

[ ... ]

> @@ -1484,10 +1520,19 @@ static void max310x_set_termios(struct uart_port =
*port,
>  	 * taking over an in-flight transfer arms the after-send hold from
>  	 * the character time.
>  	 */
> -	to_max310x_port(port)->baud =3D baud;
> -	to_max310x_port(port)->char_time_us =3D
> -		DIV_ROUND_UP(USEC_PER_SEC * frame_bits, baud);
> -	max310x_set_rts_ctl_params(to_max310x_port(port));
> +	one->baud =3D baud;
> +	one->char_time_us =3D DIV_ROUND_UP(USEC_PER_SEC * frame_bits, baud);
> +	max310x_set_rts_ctl_params(one);
> +
> +	/*
> +	 * A tx_work that ran while the RTS path was switched above has
> +	 * returned without sending, and nothing else pushes the data it left.
> +	 */
> +	chip_tx_empty =3D !max310x_port_read(port, MAX310X_TXFIFOLVL_REG);
> +
> +	uart_port_lock_irqsave(port, &flags);
> +	max310x_restart_tx(one, chip_tx_empty);
> +	uart_port_unlock_irqrestore(port, flags);
>  }

[Severity: Medium]
Can this unlocked MAX310X_TXFIFOLVL_REG read race with max310x_handle_tx()
and rewind tx_state while the chip is already transmitting?

In max310x_handle_tx(), kfifo_out_peek() intentionally leaves the bytes
in xmit_fifo until max310x_batch_write() returns:

CPU0 (set_termios)                CPU1 (tx_work)
                                  max310x_handle_tx()
                                    kfifo_out_peek() (stays in fifo)
chip_tx_empty =3D true
                                    max310x_batch_write() (loads TX FIFO)
uart_port_lock_irqsave()
max310x_restart_tx(one, true)
  tx_state =3D MAX310X_TX_OFF
  max310x_start_tx()
    tx_state =3D WAIT_BEFORE_SEND   <-- rewound while FIFO is transmitting
uart_port_unlock_irqrestore()
                                    uart_xmit_advance() (fifo now empty)

When the chip finishes that batch and raises MAX310X_IRQ_TXEMPTY_BIT,
max310x_handle_tx() returns early because tx_state is
MAX310X_TX_WAIT_BEFORE_SEND.  RTS stays asserted for a spurious
delay_rts_before_send period, colliding with peer replies on the bus.

max310x_rs_proc() performs the same unlocked MAX310X_TXFIFOLVL_REG read
before calling max310x_restart_tx().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-max310x-tx=
-fixes-v4-0-5b2d46970586@vaisala.com?part=3D3
