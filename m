Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037824;
	b=vFPz2rRc0l9PitI0uqTUQU04iP5vEUl45j6LPaouNFhVEEQm6NDI2CrarqhENdrL8vAn
	 aYtGm7jYDQMPleaENy98TPG55bdmrXSGXgpM0rjhZ//cDi3U/R0I+MQ7bgDDZjTTh6qGc
	 isuZcOXcBck2OO1McvXhJrp+SsKblHbDK7hnWKp7YhMb+kT8B1b3/CLN+wu80vs6RDqah
	 Lz6hLIMtlz4miNHuPxrh6Syef+BwjDOm9e6MrZ5jl2qwEDhNwTBe3tjMrrm1YMFa6PIoG
	 fUmgB7o1jp+ZycrkWWf9kv2fiRDyuevaQ/rzkrDX0tG0GG4kzCArmDxoyIaOYDtx6kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DgQ+o/OY6vXEXrgGE6NzbiluBvrpFH41byzYEaE+3aU=;
	b=HPku8SSxD1dvg2puffICITpzW8bBnEJ2aBaJbGblwnrqtzFYubNYo/tNrRERnW/uwkwW
	 clAZzP+mZFSf5UfBOxJp/O4CJYHsOFyWUzSVUZd7dSEhDAUMcMjz/pgGuEZEvA1e26ont
	 qeR6Ef9MVU2igxUhLoONUQfpPpejUCFsJe9aWgmz1m6ntwZVwhEBTl9JhupW0fd7bL62/
	 e0IPztbTqoFqfNr15kawkpMKfqBh64aVSxCR7aIDMjcBw3KDxLip3jgZR5V0oRGQ09aST
	 aMH6XzaFgcepiFCZYPupOfDjDvGd7qpAEy73PLPjo65uPAFP+rXIF+Tr0WlZhdBEgKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGpETy40;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02065606A325
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 01:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGpETy40
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75D571F00936;
	Sat, 12 Dec 2026 01:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797037823;
	bh=DgQ+o/OY6vXEXrgGE6NzbiluBvrpFH41byzYEaE+3aU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lGpETy406p/HMamq49HJgFUosCiz6gnJU+sMo0hFxas2GWbqbCJf9oEv0P85ItZ/X
	 /NQ8etPJNKCzGHFxFhd+t3pIWuEjzi+y6TbLVvBF8aR1qQgveEcr2l7XkHUZcuQbqs
	 CndxTf2x3Ytg9TGaxzrvmXqwCXVTkvyfUR4nEJPGO7y+BJo908HWK9fFZlbtj2+VSj
	 MAtF5BFPmYsvJiYK5fd8oevS4/ej7xTnyMykVezU0IykjMUdsaNzHPGaViX4rslYdC
	 y40YrZ8S+CS6ct/3UNEUVW7+EebTefAB1hMmyz3EGYbMR1ngP1frdm7uXZncRvlgbJ
	 QLW5cZJStqPFw==
Message-ID: <sashiko-outbox-264856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev>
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
Date: Sat, 12 Dec 2026 01:10:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] serial: 8250: serial_lsr_in() in serial8250_timeout() breaks
  fsl8250 errata
- [Medium] serial: 8250: unconditional port lock on idle ticks in
  serial8250_timeout()
- [Low] serial: 8250: serial8250_handle_thre() exported without
  SERIAL_8250 namespace
--

commit 7e4354e1d61fc836c75419578a68de16a5553e76
Author: Joseph Telaak <joseph@telaak.dev>

serial: 8250: Check THRE in the LSR on polled ports

This commit moves the THRE transmit handling out of
serial8250_handle_irq_locked() into serial8250_handle_thre() and calls
it from serial8250_timeout() with the LSR whenever THRI is enabled, so
polled ports whose UART does not report THRE in the IIR still refill the
transmitter.

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index f79306d2f5581..3bae3cce55f7c 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c
> @@ -210,9 +210,17 @@ static void serial_unlink_irq_chain(struct uart_8250=
_port *up)
>  static void serial8250_timeout(struct timer_list *t)
>  {
>  	struct uart_8250_port *up =3D timer_container_of(up, t, timer);
> +	struct uart_port *port =3D &up->port;
> +
> +	port->handle_irq(port);
> +
> +	/* Polled ports skip serial8250_THRE_test(): check THRE in the LSR */
> +	scoped_guard(uart_port_lock_irqsave, port) {

[Severity: Medium]
Should this lock acquisition be skipped on idle poll ticks when
UART_IER_THRI is clear?

Previously, an idle tick saw UART_IIR_NO_INT in serial8250_handle_irq()
and returned without disabling IRQs, taking port->lock, or acquiring
nbcon ownership.

On SMP systems where a polled 8250 port is also a CON_NBCON console,
uart_port_lock_irqsave() in timer softirq context will now busy-spin
with local IRQs disabled against concurrent printk output for an entire
console line, only to find UART_IER_THRI clear and unlock.

Guarding scoped_guard() with a lockless pre-check such as
data_race(READ_ONCE(up->ier)) & UART_IER_THRI, while keeping the locked
re-check inside, would avoid idle-tick locking without risking lost
transmit kickoffs since the timer always re-arms.

> +		if (up->ier & UART_IER_THRI)
> +			serial8250_handle_thre(up, serial_lsr_in(up));
> +	}

[Severity: Medium]
Can calling serial_lsr_in() here break the MPC8313E General17 break
errata workaround in fsl8250_handle_irq()?

Polled fsl,ns16550 and fsl,16550-FIFO64 ports can run with
fsl8250_handle_irq(), which uses up->lsr_saved_flags & UART_LSR_BI as a
break-already-handled marker and intentionally skips reading UART_LSR:

drivers/tty/serial/8250/8250_fsl.c:fsl8250_handle_irq() {
    ...
	if (unlikely((iir & UART_IIR_ID) =3D=3D UART_IIR_RLSI &&
		     (up->lsr_saved_flags & UART_LSR_BI))) {
		up->lsr_saved_flags &=3D ~UART_LSR_BI;
		serial_port_in(port, UART_RX);
		uart_port_unlock_irqrestore(&up->port, flags);
		return 1;
	}
    ...
}

When UART_IER_THRI is set, serial_lsr_in() reads UART_LSR anyway and
saves UART_LSR_BI into up->lsr_saved_flags.  That defeats the errata
workaround and can cause the next fsl8250_handle_irq() call to silently
discard a break (including SysRq) or subsequent RX bytes.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 462441237a90b..1bd7ecf6aa4e2 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c
> @@ -1743,6 +1743,19 @@ void serial8250_tx_chars(struct uart_8250_port *up)
>  }
>  EXPORT_SYMBOL_GPL(serial8250_tx_chars);
> =20
> +/* Refill the transmitter if @lsr has THRE and THRI is enabled; port loc=
ked */
> +void serial8250_handle_thre(struct uart_8250_port *up, u16 lsr)
> +{
> +	if (!(lsr & UART_LSR_THRE) || !(up->ier & UART_IER_THRI))
> +		return;
> +
> +	if (!up->dma || up->dma->tx_err)
> +		serial8250_tx_chars(up);
> +	else if (!up->dma->tx_running)
> +		__stop_tx(up);
> +}
> +EXPORT_SYMBOL_GPL(serial8250_handle_thre);

[Severity: Low]
Should serial8250_handle_thre() be exported in the SERIAL_8250 namespace
with EXPORT_SYMBOL_NS_GPL(serial8250_handle_thre, "SERIAL_8250")?

Since 8324a54f604d ("serial: 8250: Add serial8250_handle_irq_locked()"),
new private helpers declared in 8250.h and exported from 8250_port.c use
the SERIAL_8250 namespace.  8250_core.c is the only cross-module caller
and can add MODULE_IMPORT_NS("SERIAL_8250").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-serial-825=
0-polled-thre-v1-1-4ec23e18149f@telaak.dev?part=3D1
