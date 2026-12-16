Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406430;
	b=kIBrjMIroM4l+v6IWXLWZcvSqMBFjjBhrK2Oy5n5K1T8FATMTvhwtXg+UmRJ9oLnnywE
	 IJasUTi7UPFnIhaoBadjdDpQh46DGRv+SZJ4FpN1PsCkTtemsKkHTqYRUvzAQ0n0F2hNL
	 BIaKLYEnLVMjBoOTUY3lu4zgq0WbQYjwZpez9zTn2AGxD981x49YNPOcJI0ECURnQnP7a
	 kiLIGtEbx6nxhKfRSTHFSHLpZQb3e4KcuGLK5N1VwC9OyAOf0q5Hnoh7IsmpLkDIanWj0
	 iUqrWh6LQfmirFiq0Uu1ymfNsYajhJ4ejDZ4ZTG4y9LU7FhG7HCCcgaoMMsyShLuQcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406430;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WGbKG38FsiLh4cLKC4W2s1PNLfy97rDr5j2Ow/gfL1M=;
	b=UWqTHEqKDddcp4qk7tkt2a9ZmlKA8uCaz+vXZcX+56tzlkfy9rZS/UlhWIB9qqFhoCWI
	 t8Jukw/I6LYJ+Z4ZBrffToG+RHde+8s2s5wVM44oQxf+cBzFgGtEDXia+/Tx9jgw1+D8k
	 wBT2yepsNgt4OHcb3vaxIouTU47PrtWXYR3qHg3qg3W6we7hRtc5yxnIFXUBdRCFY/bYO
	 wnusqiPQ1O+oxlG0J2hAIsDcxchVAddoRHSgGsdorAvqDIlECJwPYEbqQu+Vw3gVzcqkE
	 ru6ocPm82AVEFMeHHW0oKRHovmhRUwrshTNMQt3yFNgU53F34mcFBaBXFZIl5L3BO9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lj7TqKXs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C52E606A31D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 07:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lj7TqKXs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67471F00936;
	Wed, 16 Dec 2026 07:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797406429;
	bh=WGbKG38FsiLh4cLKC4W2s1PNLfy97rDr5j2Ow/gfL1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lj7TqKXs7oJnWlTQClDxgm9m25mBZ63Q/PzMZ0CSVOnxcHujmjNdUmYw+fbPDGG7Q
	 Ry6BtfQSOXzvx20iQNLCUtc8A/Cln8+orw84R92+0LzihNNU8uBGg1f470MPB25YBd
	 i2E8tfxWoPRcXRd5Q6dbSivxaqh8/aTmwaV5bE7XrLKRBgbC43OwitWl6SHXmDS5mS
	 Aw6WEjP21kNc38dIxZeTsvgYVgnAvoRwSU+BVbfDSBFmi45zmK6LVxHSyKo1MO0vB0
	 CGWfdaNq7aimuGCUlcUjx22BGU67mWspy+ZItOy4CWCr1TsSuQXXHYwNITH0zJ6KiZ
	 jSNXQ6/3IfmyQ==
Message-ID: <sashiko-outbox-272382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] serial: max310x: hold TX data until the software
 RTS send phase
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tapio Reijonen" <tapio.reijonen@vaisala.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261216-max310x-tx-fixes-v3-3-a4fd07b5a38c@vaisala.com>
References: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
 <20261216-max310x-tx-fixes-v3-3-a4fd07b5a38c@vaisala.com>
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
Date: Wed, 16 Dec 2026 07:33:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: max310x: max310x_restart_tx() strands or exposes
  MAX310X_TX_OFF
- [Medium] serial: max310x: TOCTOU race in max310x_handle_tx()
  send-phase guard
--

commit a7309e7213a2d91015626aa2ac7d3584c83faf69
Author: Tapio Reijonen <tapio.reijonen@vaisala.com>

serial: max310x: hold TX data until the software RTS send phase

This commit guards max310x_handle_tx() so it returns early when software
RTS is active outside MAX310X_TX_SEND, and extracts max310x_restart_tx()
to restart queued transmissions at the end of both max310x_set_termios()
and max310x_rs_proc().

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
Can max310x_handle_tx() still push data to the chip during a before-send
setup delay because this check runs once without holding port->lock or
port->mutex?

Neither max310x_set_termios() nor max310x_rs_proc() flushes tx_work before
reconfiguring RTS or calling max310x_restart_tx(), and max310x_handle_tx()
sleeps on the SPI/I2C read of MAX310X_TXFIFOLVL_REG before peeking the
xmit_fifo and calling max310x_batch_write():

CPU0 (tx_work)                    CPU1 (tcsetattr)
max310x_handle_tx()
  entry guard passes
  max310x_port_read(TXFIFOLVL)
    (sleeps on SPI/I2C)
                                  max310x_set_termios()
                                    max310x_set_rts_ctl_params()
                                    chip_tx_empty =3D true
                                    max310x_restart_tx(one, true)
                                      tx_state =3D MAX310X_TX_WAIT_BEFORE_S=
END
  kfifo_out_peek()
  max310x_batch_write()           <-- pushes data during setup delay

Without re-checking the state or serializing against tx_work, the write
reaches the wire before the before-send delay expires (or after RTS has
dropped if max310x_set_rts_ctl_params() arms the after-send hold), clipping
the start of the frame.

[ ... ]

> @@ -1316,6 +1327,28 @@ static void max310x_set_rts_ctl_params(struct max3=
10x_one *one)
>  			    MAX310X_IRDA_RTSINVERT_BIT, irda);
>  }
> =20
> +/*
> + * A reconfigure is applied: restart a transmission that it left queued,=
 on
> + * the path that is now configured. A send state without chip data has
> + * nothing in flight: restart it as a fresh envelope so the before-send =
delay
> + * is honoured. start_tx() can drop and retake the lock through the uart=
_port
> + * API - callers must take it with uart_port_lock*(), not a spinlock gua=
rd.
> + */
> +static void max310x_restart_tx(struct max310x_one *one, bool chip_tx_emp=
ty)
> +{
> +	struct uart_port *port =3D &one->port;
> +
> +	lockdep_assert_held(&port->lock);
> +
> +	if (!port->x_char && (kfifo_is_empty(&port->state->port.xmit_fifo) ||
> +			      uart_tx_stopped(port)))
> +		return;
> +
> +	if (chip_tx_empty && READ_ONCE(one->tx_state) =3D=3D MAX310X_TX_SEND)
> +		WRITE_ONCE(one->tx_state, MAX310X_TX_OFF);
> +	max310x_start_tx(port);
> +}

[Severity: Medium]
Does clearing one->tx_state to MAX310X_TX_OFF here strand the state machine
or expose a transient idle state to rts_work?

When max310x_set_termios() calls max310x_restart_tx() while a prior
TIOCSRS485 still has one->rs485_pending set, max310x_start_tx() returns
early and leaves one->tx_state at MAX310X_TX_OFF.  A running rts_work or
max310x_rs_proc() can then drop RTS while the last byte is shifting out.

Even when rs485_pending is clear, writing MAX310X_TX_OFF before
max310x_start_tx() moves to MAX310X_TX_WAIT_BEFORE_SEND opens a window
where a lockless max310x_rts_work_proc() reader can see MAX310X_TX_OFF and
deassert RTS mid-envelope.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-max310x-tx=
-fixes-v3-0-a4fd07b5a38c@vaisala.com?part=3D3
