Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999521;
	b=kzaXd2Fb1QK1R46VwunIxGunQK1FYoDlBK2FHn6vXaYlS5q8LUxpw4W0551E15Y8vktb
	 Y2h9AX3tHmSXXpYSnxdprI77efa7DXR3xkXxv0iby9pnWXZA+uO6XkzmbUIYyQbmhD5eU
	 TdV5UsU/kigsxrHs7Z6jBcefgCCGOQxDCMnSSlgONwW748ajWrCutkokkwvA7BVgmcTx6
	 n0XZF05K56iyZaf3Aims2w6M4a3wJK4jLTPSNKbDCRyTLWWTE7hP794RNXswqnoFb2a94
	 5BF+/NMq2TKvjgUc7hxHkdDjLxejPX+mTMACZh9B8aGXpWylcu+23yP7ISaDKz6EFAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999521;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qaG15b8Ci1funo+eDcLMLpQc9ZEIdhLvqXmXiINrVlI=;
	b=Kil+WuZ6TzZGjxgy0BCGGfzXg99n4ET2uRcFKn5xpPsKLo1q7Gx97GkrEYLqJMWGJbHT
	 lbm+8HV62FKF7fwxWQhnrlCJvBr9WbnwhXraCzlwrX0GY+WAY8eAvsb8DBk7xagdD8urV
	 KaoGUWiTzT1/z5wJo+sdTk+krN5A+x/L8eoUevjiZ0rUwvIZNwKyKWC4gNUQvVmg0Ojeu
	 n7tqLZ30E6oTxmtz4IN3ujMR+V8XV1zeapBvkYSqW0ZYeUpudEXtJyg93Gvaxt1e++jgS
	 tSZctppErqhCNlsn7PqDq4bE+N5FjVkUlOAO8CbXmLydkhffWs4A2T2MrYtuZyfK8vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdfND2YA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16923606A336
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 04:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdfND2YA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3CBD1F000DA;
	Wed, 23 Dec 2026 04:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999520;
	bh=qaG15b8Ci1funo+eDcLMLpQc9ZEIdhLvqXmXiINrVlI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OdfND2YAoc5WQE0J+I4GAiPWSKdcPsAO9f+UQnT7xCDTaQbZHNUXerl8Rl8fpMGeA
	 /gga3sfeMSxWi++jQ4VMns2XH+5AIujM8k97dFnKMnNTh9cD46rrzt+pxYCF68uL7S
	 DUXfFEVpbTuhgxUfPQTXH9E70j9f92Sxk/Y/tiS7Psuog4eUHF4+3icuXiPvH2nvU9
	 PRw/3EgAKD20mG8p5UayRb801/OfvdC2CF2lctLfmd2EenvEcZNR/dH93nmNKnU+ow
	 U1ltkAO3UUopEZWkSFRPS2mga0LsRZZZ2+rvGSER0TJCE9lOKuRA8fimmYLgNi4mIq
	 Ha2ndhfinVsdw==
Message-ID: <sashiko-outbox-285470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 26/26] serial: 8250: defer DMA cleanup if a channel
 fails to stop
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-26-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-26-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:18:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: 8250: race restoring up->dma in serial8250_startup()
- [Low] serial: 8250: data race in univ8250_console_blocked() before
  console_gate check
--

commit 8df49b76b2f823b55375c4ecab23b545ad69ff1d
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: defer DMA cleanup if a channel fails to stop

This commit defers DMA channel and buffer cleanup to a workqueue when
dmaengine_terminate_sync() fails, using an XArray-indexed context to keep
late callbacks from touching a reused port.  While deferred cleanup is
pending, the port is kept unavailable across startup, reconfiguration,
console setup, and suspend.

Link: https://lore.kernel.org/r/20261029222734.3086943-2-rrangel@chromium.o=
rg/

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index 5cf90b0e67b48..be3aa22b87185 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c
> @@ -481,12 +481,14 @@ static void univ8250_console_device_unlock(struct c=
onsole *co, unsigned long fla
>  /* Both setup paths run under console_list_lock(). */
>  static bool univ8250_console_blocked(struct uart_8250_port *up)
>  {
> +	bool dma_busy =3D READ_ONCE(up->dma_pending) || serial8250_dma_busy(&up=
->port);
> +
>  	if (up->port.console_gate =3D=3D UART_CONSOLE_REPLACING ||
>  	    up->port.console_gate =3D=3D UART_CONSOLE_UNCONFIGURED ||
>  	    up->port.console_pm_off || READ_ONCE(up->port.suspended))
>  		return true;
>  	if (up->port.console_gate =3D=3D UART_CONSOLE_RECONFIGURING ||
> -	    up->console_suspending ||
> +	    up->console_suspending || dma_busy ||
>  	    (up->console_tty_busy && !up->port.console_attach_explicit)) {
>  		if (!up->port.console_attach_explicit)
>  			up->port.console_retry =3D true;

[Severity: Low]
Can evaluating serial8250_dma_busy(&up->port) before checking
up->port.console_gate cause a data race on the port address fields?

univ8250_console_setup() calls univ8250_console_blocked() holding only
console_list_lock(), and serial8250_dma_busy() unconditionally performs
plain reads of port->iotype, port->mapbase, and port->iobase (plus
port->mapsize, port->type, port->regshift, and port->dev when
serial8250_dma_pending is non-empty).  Meanwhile,
__serial8250_register_8250_port() drops console_list_lock() after setting
UART_CONSOLE_REPLACING and writes those fields directly:

CPU0                                CPU1
__serial8250_register_8250_port()
  console_list_lock()
  serial8250_block_console(uart)
  console_list_unlock()
  uart->port.iobase =3D ...
                                    univ8250_console_setup()
                                      univ8250_console_blocked(up)
                                        serial8250_dma_busy(&up->port)
                                          port->iobase  <-- data race

The return value is unaffected because non-READY console_gate states return
true anyway, but this will trigger KCSAN splats.  Checking
READ_ONCE(up->dma_pending) || serial8250_dma_busy(&up->port) inline after
the console_gate checks avoids reading those fields while they are being
modified.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 51cfcd9aed142..1b84f490c5df0 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> @@ -2665,6 +2675,15 @@ static int serial8250_startup(struct uart_port *po=
rt)
>  	struct uart_8250_port *up =3D up_to_u8250p(port);
>  	int ret;
> =20
> +	/* Even PIO must not race an old transfer on this UART. */
> +	if (serial8250_dma_busy(port))
> +		return -EBUSY;
> +
> +	/* Let a variant's startup hook prepare DMA again after a PIO open. */
> +	if (up->dma_retry) {
> +		up->dma =3D up->dma_retry;
> +		up->dma_retry =3D NULL;
> +	}
>  	/* A shared console may be registered by a sibling during startup. */
>  	serial8250_console_tty_busy(up, true);
>  	if (port->startup)

[Severity: Medium]
Can restoring up->dma before serial8250_console_tty_busy(up, true) race
with a concurrent serial8250_console_setup()?

If an earlier open failed DMA allocation with -ENOMEM, up->dma is NULL and
up->dma_retry is set when the port closes and clears console_tty_busy.  On
reopen, serial8250_startup() holds only state->port.mutex and writes
up->dma without port->lock before excluding console setup, while
univ8250_console_setup() runs under console_list_lock() and reads up->dma
outside port->lock:

CPU0                                CPU1
                                    univ8250_console_setup()
                                      univ8250_console_blocked(up)
                                      serial8250_console_setup()
                                        if (up->dma) ...
serial8250_startup()
  up->dma =3D up->dma_retry
                                        uart_set_options()
                                        if (!ret && up->dma)  <-- data race
  serial8250_console_tty_busy(...)

If up->dma flips from NULL to non-NULL mid-way through
serial8250_console_setup(), slow-baud console setup can skip
UART_FCR_TRIGGER_1, or the trailing check can see a stale
up->dma->termios_rejected and spuriously fail console setup with -EBUSY.
Restoring up->dma after serial8250_console_tty_busy(up, true), under
port->lock and only when !uart_console(port), would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D26
