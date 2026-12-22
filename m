Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924563;
	b=20d3Jzb+2OsHuH8fc/9yXJEK8mV375v/zcTsrUuwi92gygELoItbME9jqryrKPmElMmG
	 kvpEOywXR7HVLscikOU+01tlBE1yWJh3fsTm7dxToaGN9XqXXQvp02rbhMEyjeaIqmuIH
	 /49al3l9vO6JFetTo35JKs5dgzAGLuwWyhLijHm40WqZo0DPdbpRcID7r37tytVtZF8Qz
	 Q8zDTIz/cYW5GMD3UDty2Oaddm9JNBVgK8DIySKdzpcv0MiepskFEdParCWXqntmls2IR
	 dQ1WgL/sBlLorW/xXY2jFQF/I0VRc1fQ2aO1T7+MCfqcIxBu5IW6pj+/ynIUaxvXizg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3xxDQbP0mrKNZR94R3kROjGul3AxVoUqaPav4wX3fmc=;
	b=cgWMLn40EVe9Oa3N64twPz/bLMB/3Qj2nA6qsqRnBEMWSC3n0QvNvTu6rHRJi5blxATc
	 2hCK3h/hqDlFoiQPnSe7fsPDBHlK7CxmL8Aiu2SI+Uaclk1j2NaXZ+9r/E8gmE5SfpFuK
	 ZX0mE6NbPgUVUidMJuKC3Y9z/lAvIRsFPRgbia3i7ZUR38Ivf5OTOZMqT5h69ge7nbW5E
	 Jh+gUzGVtXHB3AegQZCpRYc5vLW9FddItozEqiUWsHgREPE3pf2xGB+IEYNrWr1SdMWi2
	 L9KYik1WFc6irI795vKbGe9lLENCE3KF2q3kj4OZ04ke7eIq7dpYWKmx+8309AS7r0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1gYWHnp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A82606A31A
	for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 07:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1gYWHnp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37ED1F000D9;
	Tue, 22 Dec 2026 07:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797924562;
	bh=3xxDQbP0mrKNZR94R3kROjGul3AxVoUqaPav4wX3fmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z1gYWHnp5clO8jE5XF2TEfi4CZtp+hkoGjuO5RcpmhTGpSAz/Apz2NFjHVXRbdMBa
	 88rrHq47UeSdkSdFVLLfZi1fc8mLfFixiH+YW8WF3qp9XTZEeKdhxKzN58Zkpj9Mvt
	 ZWr4iN5flJJvCKPx3qpq2GS4Vwq2AAWeM+CD4lf4w7bYvChGnTJvTxz8bQiwivZ+1K
	 zlISrglRjVWeewfbFJDOTwHw64yDxcjPQGT/86xxY+1ZhvbqyHo6stxdRKB7V/7igw
	 o2s1dhcGDaiAlVrAjGTyj2RGPgVrsuLcCCpaCtR1eQhpur87PEL3WmQO7rHDYINcO4
	 FG8h4+j7E9VAQ==
Message-ID: <sashiko-outbox-283927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] serial: max310x: hold TX data until the software
 RTS send phase
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tapio Reijonen" <tapio.reijonen@vaisala.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-max310x-tx-fixes-v5-1-30a909335c9c@vaisala.com>
References: <20261222-max310x-tx-fixes-v5-0-30a909335c9c@vaisala.com>
 <20261222-max310x-tx-fixes-v5-1-30a909335c9c@vaisala.com>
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
Date: Tue, 22 Dec 2026 07:29:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: max310x: TOCTOU race in max310x_handle_tx()
  send-phase guard
--

commit b2f98991a575bc82545d36700a8919eb4e63e2ca
Author: Tapio Reijonen <tapio.reijonen@vaisala.com>

serial: max310x: hold TX data until the software RTS send phase

This commit returns early from max310x_handle_tx() when software-timed
RS-485 RTS is active and tx_state is not MAX310X_TX_SEND, and adds a
max310x_restart_tx() helper called from max310x_set_termios() and
max310x_rs_proc() to restart queued transmissions after reconfiguring
the RTS path.

> diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
> index f9898e6f7d592..d62ec3c3b4d11 100644
> --- a/drivers/tty/serial/max310x.c
> +++ b/drivers/tty/serial/max310x.c
> @@ -927,6 +927,17 @@ static void max310x_handle_tx(struct uart_port *port)
>  	struct tty_port *tport =3D &port->state->port;
>  	bool pushed =3D false;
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
Can max310x_handle_tx() still write data while RTS is deasserted or in
its before-send delay because the send-phase check runs only once on
entry without holding port->lock?

max310x_handle_tx() runs in preemptible workqueue context and sleeps in
max310x_port_read() for MAX310X_TXFIFOLVL_REG before taking port->lock
to peek xmit_fifo.  The same window exists before reading port->x_char.

CPU0                                      CPU1 (tx_work)
max310x_set_termios()
  max310x_set_rts_ctl_params()
    tx_state =3D=3D MAX310X_TX_SEND
    max310x_rts_ctl() (sleeps)
                                          max310x_handle_tx()
                                            tx_state =3D=3D MAX310X_TX_SEND
                                            max310x_port_read(...)
                                              (sleeps; fifo flushed)
    max310x_delayed_stop_tx()
      tx_state =3D MAX310X_TX_WAIT_AFTER_SEND
  ...
  max310x_tmr_tx() -> MAX310X_TX_OFF
  rts_work deasserts RTS
  write() -> max310x_start_tx()
    tx_state =3D MAX310X_TX_WAIT_BEFORE_SEND
                                            kfifo_out_peek()
                                            max310x_batch_write()
                                              <-- sends with RTS down

The head of the new RS-485 frame is then shifted out through a disabled
transceiver, losing or corrupting the start of the transfer.
Re-checking sw_rts_during_tx and tx_state under port->lock when
consuming port->x_char and before kfifo_out_peek(), and returning
without calling max310x_delayed_stop_tx() when held, closes this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-max310x-tx=
-fixes-v5-0-30a909335c9c@vaisala.com?part=3D1
