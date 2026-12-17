Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532937;
	b=1VgWpkNQy5y84Ipp7q133Fxpd2+EtmSgKNBvHTbq/RLHsciueyoE5yc8AYf3FtfPqmtb
	 2uqrtPOByanuE/FIGM5bOSOaEc98Ysfnn2Rw4+i/GMaEhlS1p1hLogzEXt6ldf4CO08aB
	 tsVlvT5cXNZ3Q3WN43ykv3hcsTYDWQA2PlCKZmljx7V6keprGeCv67V52ybr5jB1YUZp6
	 wV/F0BBAcG1MFMH8VWoyV5bBoAeGE917e7xq4Kgw947WRIu5V0S+FqthjqR1B64htXhZM
	 2sygii0WsgrMNVn/QSYRN2cKWnubzUPAoNEFn02GG3hPS+4BUmYYXkztO1mR+w6sDww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532937;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hHLf3ed4x1BYegM6NG2Yd7rsFhqJjYEwYIICXwyOHbY=;
	b=aZJ75v+/fIBdrLRwVTnfoBN41UDFxR8a2B6Lc+tcCi5prYvDw4Cf2klEnnupYswfPCX/
	 B3rCBmbNvVuXDdRPIckj9my3omIX20EG2KP5ndKc2rUD47BHWoVHtAJHriVvmRu7aBpne
	 y3ZQZEVphglXNK4WPsP+Q3RQVim7mbpAmTOvJ+KMViGKwaHIjhErehf9zLcJK4ClUL7IS
	 rnIVRHxRspsvNDpkxzGL2R2WD2APW90dWBV5h5zIu5hPqwcPQCWvmkbYSdhLcJEpZZ0jN
	 FqmIhpHNLwUB/1ZEmANCBofM3GyIusW/vZlccqcz2Vpzu0hjkzR3Et6Jb1JgWJsE6cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhg0wQoc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2444F606A31D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhg0wQoc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E060C1F000D9;
	Thu, 17 Dec 2026 18:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532937;
	bh=hHLf3ed4x1BYegM6NG2Yd7rsFhqJjYEwYIICXwyOHbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hhg0wQocg0HnIS612H+KIZ3P/m4jrphkQE1jxLE40RW2u6t+sWSNB6gwxfNW9hrmI
	 9C7hmxoPX1TNRO9d1kJ/muY7Xk4rL9RGCTH2iedsQNbjZ7OC8f9CJ4xHJNJ2GPu33E
	 owqzgiW3vP6pcdCjKJSHJJi9/zta0yeSwNcCI6IolKiTVSU1Bqnbmifm5KWIS4zP5x
	 z8JMezCkloKwwKQZgsz/KertN5Cizb34T4eueDT8//cyTWkjV+H7zHvTR8WyDqPquY
	 cPsYOZabvwZZAIEbSEju9WlKnYGboU9Sbwm1xdehN6lgM6rXTjiZEN2CWRFxG6vOOo
	 tYf2H8Qgaruig==
Message-ID: <sashiko-outbox-275942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] serial: 8250: serialize live RS-485 changes with
 transmission
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261217-submit-serial-8250-fixes-v1-v3-3-a80192238cd4@gmail.com>
References: <20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com>
 <20261217-submit-serial-8250-fixes-v1-v3-3-a80192238cd4@gmail.com>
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
Date: Thu, 17 Dec 2026 18:42:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] serial: 8250: serial8250_em485_tx_busy() disagrees with
  serial8250_tx_empty()
- [Medium] serial: 8250: TX DMA flush slow path applied to all
  rs485_start_tx ports
- [Low] serial: core: failed RS-485 disable ioctl unconditionally resets
  GPIOs
--

commit b36272b671e31837c327bb9c74348f4a223e3281
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: serialize live RS-485 changes with transmission

This commit rejects live RS-485 configuration changes on 8250 ports while
transmission is active and defers RS-485 GPIO updates until after the driver
accepts the configuration.  It also widens the asynchronous TX DMA flush
synchronization path to all ports with rs485_start_tx.

> diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/825=
0.h
> index 97e25a2195410..d91b3a59221e2 100644
> --- a/drivers/tty/serial/8250/8250.h
> +++ b/drivers/tty/serial/8250/8250.h

[ ... ]

> @@ -483,6 +487,33 @@ static inline void serial8250_tx_dma_pause(struct ua=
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

[Severity: Medium]
Can serial8250_em485_tx_busy() cause TIOCSRS485 to return -EBUSY right after
tcdrain() succeeds?

tcdrain() relies on serial8250_tx_empty(), which only checks
!serial8250_tx_dma_running(up) and uart_lsr_tx_empty(serial_lsr_in(up)).  It
does not check em485->tx_stopped, em485->active_timer, or UART_IER_THRI.

When RS-485 is active with delay_rts_after_send > 0, LSR reports empty and
tcdrain() returns 0 while stop_tx_timer is still running.  An immediate
TIOCSRS485 then fails with -EBUSY in serial8250_em485_config() or
omap8250_rs485_config(), breaking write() -> tcdrain() -> TIOCSRS485.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index b007860205ebf..88426b5a91332 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> @@ -187,14 +188,16 @@ void serial8250_tx_dma_flush(struct uart_8250_port =
*p)
>  	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` =
is
>  	 * holding the uart port spinlock.
>  	 */
> -	if (p->em485 && !dma->shutting_down) {
> +	if (p->rs485_start_tx && !dma->shutting_down) {
>  		/* A paused channel cannot write THR while DLAB selects DLL. */
>  		paused =3D !dmaengine_pause(dma->txchan);
> =20
>  		/*
>  		 * Cancellation can suppress the callback that requests the
>  		 * final TX interrupt. Don't change direction or submit more
> -		 * data until DMA can no longer refill the FIFO.
> +		 * data until DMA can no longer refill the FIFO. TIOCSRS485
> +		 * can enable emulation after the flush even on a port
> +		 * without RS-485 GPIOs.
>  		 */
>  		ret =3D dmaengine_terminate_async(dma->txchan);
>  		if (ret) {

[Severity: Medium]
Does widening this condition from p->em485 to p->rs485_start_tx put every
non-RS-485 DMA flush on the workqueue synchronization slow path?

omap8250_probe() and dw8250_setup_port() populate rs485_start_tx at probe
time regardless of whether RS-485 is ever enabled.  Every active TX DMA
flush on those RS-232/serdev ports now pauses DMA under port->lock, sets
dma->tx_terminating, and schedules tx_flush_work for dmaengine_synchronize(=
).

Until that work completes, subsequent TX DMA submissions stall and
serial8250_tx_empty() reports busy.  On DMA engines without pause support,
serial8250_do_set_termios() also drops port->lock to wait on flush_work().

Synchronizing lazily in the TIOCSRS485 path would avoid this latency
regression on non-RS-485 ports.

[ ... ]

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index 0b588273f9471..f224c8d288c32 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> @@ -1518,27 +1528,69 @@ static int uart_set_rs485_config(struct tty_struc=
t *tty, struct uart_port *port,
>  	if (ret)
>  		return ret;
>  	uart_sanitize_serial_rs485(port, &rs485);
> -	uart_set_rs485_termination(port, &rs485);
> -	uart_set_rs485_rx_during_tx(port, &rs485);
> +
> +	/* A busy rejection cannot undo a GPIO transition during TX. */
> +	defer_gpios =3D port->quirks & UPQ_RS485_GPIO_AFTER_CONFIG;
> +	/*
> +	 * Atomic console output bypasses the TX-start fence. Preserve the
> +	 * previous GPIO ordering when a console GPIO can sleep.
> +	 */
> +	if (defer_gpios && uart_console(port) &&
> +	    ((port->rs485_term_gpio && gpiod_cansleep(port->rs485_term_gpio)) ||
> +	     (port->rs485_rx_during_tx_gpio &&
> +	      gpiod_cansleep(port->rs485_rx_during_tx_gpio))))
> +		defer_gpios =3D false;
> +	if (!defer_gpios)
> +		uart_set_rs485_gpios(port, &rs485);

[ ... ]

> -	if (ret) {
> +	if (ret && !defer_gpios) {
>  		/* restore old GPIO settings */
>  		gpiod_set_value_cansleep(port->rs485_term_gpio,
>  			!!(port->rs485.flags & SER_RS485_TERMINATE_BUS));
>  		gpiod_set_value_cansleep(port->rs485_rx_during_tx_gpio,
>  			!!(port->rs485.flags & SER_RS485_RX_DURING_TX));
> -		return ret;
>  	}

[Severity: Low]
Will a rejected TIOCSRS485 disable ioctl unexpectedly drive the RS-485 GPIOs
low when defer_gpios is false?

uart_set_rs485_gpios() skips the pins when SER_RS485_ENABLED is clear, and a
prior disable zeroes port->rs485.flags while leaving the pins at their old
levels.  On an 8250 console with sleeping GPIOs, defer_gpios is cleared and
a redundant disable during active TX fails with -EBUSY.

The error path then writes both GPIOs from port->rs485.flags (0), driving
untouched pins low mid-transmission.  Guarding the restore with
(rs485.flags & SER_RS485_ENABLED) would match uart_set_rs485_gpios().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-submit-ser=
ial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com?part=3D3
