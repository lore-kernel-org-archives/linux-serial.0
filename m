Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656018;
	b=rHNnqmG90OWfthZlalSaz3Di6n7K2crSa/RBjgVwk1qYQtWzziBPUlyNhOa2nc/elQeZ
	 rUgwtUzkd7kz5vrVjs+ABPc+PVdrCNbxGhYfzBGXI4jKzxVXVZFPS6bcHkjNb5aeH3MRL
	 sI/xYlJXLdvE2a4uvA/SExv2PzrMpPLydlJiAiidRce9XErWeuXBPYHN7nGeXUIz5+3GQ
	 wFDsOlOKmW7DP21xfaaKYTiKU8wkCL5KMYcKpoYUQWXgtFj7o5MNtxt5b2BdUjDJp4Q9Q
	 xPa4uk8szefXtIGK9SBjkxLoBoSzlDDot5yYFq63DcB+PdFh0OamAooCTAfMkcEukqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=92TDk5xkDfcfx/trQT60uJM2fydsYgA3sXO0DiQi9UI=;
	b=K7esFXt6ushpPgCOlC0y6ncbEhuxDT5l5pJ46jhCX8yR2EXEqZrHaHAsg+/3h/2Tvzpd
	 p3wIQ/JhHqtxHO/MCxPbG9caynBGuZIyPErZeV473vDvmRUEWbqzdPqbrmzHzx2VwuCh3
	 4R3sm9CNL+uZS52P1d+rMsjaOT4xrkJFhyF6uxCRgEZ3AVth0A4tR9QLowtSR0uJRTo7S
	 XjubrxaW3sO9j1eDRIVbuIFBzVs0UOTjyzKo3kaOIbI/TtM7Uvr/XLSkjqYAdjbbH4g2R
	 lqnb846+fM4yKpfNIIaMSycJdk1iU7azyztF/m8v/4ykZX8zNUjiOxWeCIDAEVVDfUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ex/pQWsF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0621F606A32D;
	Sat, 19 Dec 2026 04:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ex/pQWsF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92CA31F000D9;
	Sat, 19 Dec 2026 04:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656017;
	bh=92TDk5xkDfcfx/trQT60uJM2fydsYgA3sXO0DiQi9UI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ex/pQWsFZ6gpekHBxLbNznGdoy4JED/nk6cznWmwVKUWRau9XAFXdKSd65haHGIkM
	 eyxq63JFJLVCqo0iPEpVdmbbdFWgNZ1RtAmj5tgYtz6UZSW/kx4W/OX9nn3A6/vH62
	 jnDJN5Q8+CYrrWF94e5hcGu5AFqnu7HhBviP1KC3FE9treLel5f33etSHkPzJjGhbb
	 H3Z01FUGwGco9xigiv2rP9MTEpZX7m0jauKOrFrFESgpT1I1cuef40PsjkdDhRsa9o
	 U2sxbF6R6ucxtKR1H4D6/q6DxZ0jZfkONrHZbGUmgZovwo2EwsX10Xl6gWAb9LU4IU
	 MY1ur1/oOdmkw==
Message-ID: <sashiko-outbox-279019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 03/15] serial: 8250: prevent DMA callbacks from
 restarting a closing port
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-3-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
 <20261218-submit-serial-8250-dma-cancel-v1-v18-3-02f62c3f636f@gmail.com>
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
Date: Sat, 19 Dec 2026 04:53:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: 8250: unmarked tty->closing writes race with
  serial8250_keep_rx()
--

commit b3ece773ba710071eb7ffe3110ade9f15001db57
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: prevent DMA callbacks from restarting a closing port

This commit adds a shutting_down flag to struct uart_8250_dma and checks it
under the port lock in DMA callbacks and submission paths so callbacks do n=
ot
restart a closing port.  It also flushes pending RX DMA on suspend or
reconfiguration while discarding it on close or hangup.

> diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/825=
0.h
> index 26de0a64ba784..ab38aa540f8a8 100644
> --- a/drivers/tty/serial/8250/8250.h
> +++ b/drivers/tty/serial/8250/8250.h

[ ... ]

> @@ -54,8 +56,22 @@ struct uart_8250_dma {
>  	unsigned char		tx_running;
>  	unsigned char		tx_err;
>  	unsigned char		rx_running;
> +	/* Protected by the UART port lock. */
> +	bool			shutting_down;
>  };
> =20
> +/* Suspend and live port reconfiguration retain the receiving tty. */
> +static inline bool serial8250_keep_rx(struct uart_port *port)
> +{
> +	struct tty_struct *tty =3D tty_port_tty_get(&port->state->port);
> +	bool keep =3D tty && !READ_ONCE(tty->closing) &&
> +		    !test_bit(TTY_HUPPING, &tty->flags) &&
> +		    !test_bit(TTY_HUPPED, &tty->flags);
> +
> +	tty_kref_put(tty);
> +	return keep;
> +}

[Severity: Low]
Can READ_ONCE(tty->closing) race with unmarked writes to tty->closing under
KCSAN?

When serial8250_keep_rx() is reached from uart_set_info() (via TIOCSSERIAL),
the caller holds port->mutex but not tty_lock(tty).  Concurrently, paths
holding tty_lock(tty) without port->mutex perform plain stores to
tty->closing, such as n_tty_open() (via TIOCSETD) or tty_port_close_start()
and tty_port_close_end():

CPU0                              CPU1
uart_set_info()                   tty_set_ldisc()
  mutex_lock(&port->mutex)          tty_lock(tty)
  ...                               n_tty_open()
  serial8250_do_shutdown()            tty->closing =3D 0;
    serial8250_keep_rx()
      READ_ONCE(tty->closing)  <-- data race

Pairing READ_ONCE(tty->closing) with WRITE_ONCE() on the concurrent writers
would avoid the KCSAN data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-submit-ser=
ial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com?part=3D3
