Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219973;
	b=KU+k6i8Udtq+2eiDKzLaLzzAsO0e6NliZcC9VcG99nCuGobQ9a+a+B/gUMO5BH/g6ceq
	 o4FULrRl1P3vN9NWfHO/pTkiSh7pqooByqubJvMHWHD6O3Lbun166Z8thxIyRgAr5LxfL
	 vzudfkVjKDUmIEt1Ais9cVvK1ZZ/jk4IZ8DPCfJ2fsVQtlrfCDaV+7ARSxNqZ8xukRMp3
	 h10owFJk7SdyGIOv0N5uJo01e4X/racGC1NsqUoU/N6YW3oeBLXCexOP4gPZeua4zFazb
	 W6Cihe9/HxC0JicF0FGmM/nNz3qQu1PpUmP9Ekf1ksgcxti12wTbKyQg6bCwh451rwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VvYIsGwUjlVZU+lcIZ3UTXDYnBekgya2C37OVC8r1Ww=;
	b=qA/mZyc8oMJ2NlqL6Ve18q+gRsrwnbMkTYh+iyRuXUOdX3nBC+P8A4aAUAfdJL1Axt/g
	 +pn7dVJIO6zL6Bpj8RPddsw815g9mSogzbHEam8HfQpB7gP0ISwmOfFy6wsh/jh5PoW3N
	 +rqmCpUbMKMCajSbGoz3+BnhSfD2kDNMnLH2A4W9dGGqQDMAuD2sOiEITCBgjw/1jd1WH
	 fsruG4wbsq96xu+49jmGql0bTQkDRwpybu/JfDb8dRvJ7//Odlf0YGERdrrRa3neGzvbL
	 2sqxT5++WOkJ6STwVSWSlVc+OkE5JN3/mM/Siyl8hiXPULHrt7lS64pc/JJUWKkwUwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHI4POnP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483F1606A31D
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 03:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHI4POnP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4ACB1F00936;
	Mon, 14 Dec 2026 03:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219972;
	bh=VvYIsGwUjlVZU+lcIZ3UTXDYnBekgya2C37OVC8r1Ww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BHI4POnPVoBWBCsr1a+8rlE9AoepxCQdhBBifCETLNFsE2tPSLhEzFU/ZyXHT2T2B
	 Glid4bnGU0htaTGbFQ9rsUEdnntwtrdJCa4arULHQmSUNQdl1mPhLKrop/lcG43jYI
	 MqgzYphTajayiDkOVvmqfM9A+G8oE5JlSQBUnD1zGR1bpTCf6AgvBTNPdzJrZ15Z9u
	 o3CuJMwgte5+fSlnReF5E/QE77CXX5aYBfvDfqkhxpEJZZtvHmy65VJBFJD9dqqk37
	 lTyfE+K+lz20cWqcobna6QPIF7UQ6wOVVbhg3j6ZiDH/FgTgGQ7Tne+3Biz8gtCIRH
	 SlhWbk06MXtow==
Message-ID: <sashiko-outbox-267748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] serial: 8250: release the transmit PM reference on
 shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261213-submit-serial-8250-tx-pm-shutdown-v1-v4-1-5047034d69be@gmail.com>
References: <20261213-submit-serial-8250-tx-pm-shutdown-v1-v4-1-5047034d69be@gmail.com>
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
Date: Mon, 14 Dec 2026 03:46:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] serial: 8250: tx_shutdown skips clearing THRI, risking THRE IRQ
  storm
--

commit 6966812b8e2b32731d2f8f44197b219e8443a6bc
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: release the transmit PM reference on shutdown

This commit adds a tx_shutdown flag to block new TX activity, drain
software RS-485 timers, and release any leftover TX runtime PM reference
during port shutdown.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 462441237a90b..70baecab9aa12 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> @@ -1686,6 +1689,9 @@ void serial8250_tx_chars(struct uart_8250_port *up)
>  	struct tty_port *tport =3D &port->state->port;
>  	int count;
> =20
> +	if (up->tx_shutdown)
> +		return;
> +
>  	if (port->x_char) {
>  		uart_xchar_out(port, UART_TX);
>  		return;

[Severity: High]
Can returning early here without clearing UART_IER_THRI trigger an
infinite THRE interrupt storm during shutdown?

On uart_hangup(), serial core calls serial8250_shutdown() without
stopping TX, so UART_IER_THRI can remain enabled after
serial8250_shutdown() sets up->tx_shutdown =3D true and drops port->lock.
IRQs are then enabled across hrtimer_cancel() and runtime PM resume:

uart_hangup()
  serial8250_shutdown()
    up->tx_shutdown =3D true
    unlock(&port->lock)
    serial8250_do_shutdown()
      serial8250_rpm_get()          (UART_IER_THRI still set)
      <hardirq>
        serial8250_handle_irq()
          serial8250_tx_chars()
            if (up->tx_shutdown)
              return;               <-- THRI stays enabled
        return IRQ_HANDLED          <-- re-enters forever

On level-triggered THRE UARTs (such as OMAP or BCM2835) where reading
UART_IIR does not clear a pending THRE interrupt, the handler returns
IRQ_HANDLED with the line still asserted, locking up the CPU before
shutdown can mask UART_IER.

omap_8250_dma_handle_irq() has the same problem when it skips the
UART_LSR_THRE && up->dma->tx_err branch on up->tx_shutdown without
clearing UART_IER_THRI.  Calling __stop_tx(up) here and clearing tx_err
and UART_IER_THRI in omap_8250_dma_handle_irq() would quiet the IRQ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-submit-ser=
ial-8250-tx-pm-shutdown-v1-v4-1-5047034d69be@gmail.com?part=3D1
