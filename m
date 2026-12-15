Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322787;
	b=li+5f9EfibK48fFThtS22L7cD9ZvO4oyN3xkuP2UlCUWzTcw6osxnuWAb3G5OeuLA25j
	 U/sEtU5g7sHQ68UoXgNAxbo6nusUXyKloX/yz+DE3MYMN3FdrS9j5lOHmRAm2FrT+WQbf
	 jKUE0cZADCR9F5F7pfNOw/ouQZ2QBZCOh741n8u47zoZ/PXuhKFas0PwJz9q7Z6DV/TWL
	 Qb3N5ea/bJRvKz6bB91Uj1GbCHN3QljNewc6A2wHc0Vi0TYbsiBMBquWiPwkaLcpXX/uk
	 nnHRMkPs50BkfRylevrtaH86makQAFi+LweTMM9XawRsgO+FRFSAZNJxl+8pSvKdCdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wd/wPWvrADhqTULcofQgHeuq5UzEgDdKp+KDjGIkyyI=;
	b=meKPIhj62p4pA7JMy4XpwiN6YJK0OG+OPOVabaFYUeH97JQn+9JIsLTtLGvL3iGEYM+7
	 wJEbIVbJhdrlq67r1TDaNCP+PMJcVT8xSaVyuHPu3WuulDv552BdoXaZPmBQOE6jAy0e6
	 idtT+EofWBeuUcnmPezK04TGxhZ3i4pOniZxp733oF5Tntz3munGdHJkF1MYTihOlb1dD
	 NMPcd/B0Yvjs/DRUK1oJM4J7n2Yodmg0bOTbmKvsXjms3THaG1g3MSu+dGGipB9Aa8DE7
	 hB1LbE/qKwoTfuJ4YthtBoj7FVVwxgLxYGBaEoisDYzM1zUE2bB7qsoEgWUf4Uzi+OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLFZiKKm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3A5606A31D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLFZiKKm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B4F01F00936;
	Tue, 15 Dec 2026 08:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797322787;
	bh=wd/wPWvrADhqTULcofQgHeuq5UzEgDdKp+KDjGIkyyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oLFZiKKmvwpOQM6fClpN/aqanWbj3++yWpZr51x1dKN/xGnPYCj6iom2Uh7vHshls
	 j1io8Elr1IBFAHBwxgfzKY+jiLs8HV9oUewR3zAjJ/qnOK1UTp8/LoTUcNmPuZ2iA5
	 3vsht3su46Unp0rUhX6SrCGhTVIZvua+zS+j//TWe4hbN8+XmwoHHRjVJ1yH/wNJ4C
	 PmlvAwWI8pkVbllFybw2IFFDlY+oZBV3elXNiuqURdGdnaNmbq90lz6wuxMaKYbl/Z
	 EEYNr0VUwQ92YCdzHl3tOQdiOmXnM15g0PJ0Nr/n2ae2VdNo3FDRR7/ZzOGwzhfnz1
	 aPgfEo6kNSmgQ==
Message-ID: <sashiko-outbox-270183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/16] serial: 8250_dw: preserve BUSY-safe fractional
 divisor programming
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-3-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
 <20261215-submit-serial-8250-fixes-v1-v1-3-3bdc9adf25a1@gmail.com>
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
Date: Tue, 15 Dec 2026 08:19:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] serial: 8250_dw: BUSY race and false DLAB check in
  dw8250_try_set_divisor()
- [Medium] serial: 8250_dw: active DMA aliases UART_DLL during
  dw8250_try_set_divisor()
- [Medium] serial: 8250_dw: DLAB left stuck set on -EBUSY after
  dw8250_try_set_divisor()
--

commit 5729c1952b58c6df43adb279c45a3fceb577fe14
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_dw: preserve BUSY-safe fractional divisor programming

This commit adds a fast path for DesignWare UARTs with fractional divisors
that tries setting DLAB without forcing the UART idle, falling back to the
loopback idle sequence if DLAB does not latch.  It also saves and restores
the live IER value inside dw8250_idle_enter() so atomic console restore can
run under console ownership.

> diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/=
8250_dw.c
> index a5e893e459593..b4ed52965bd38 100644
> --- a/drivers/tty/serial/8250/8250_dw.c
> +++ b/drivers/tty/serial/8250/8250_dw.c

[ ... ]

> @@ -187,40 +199,61 @@ static int dw8250_idle_enter(struct uart_port *p)
>  	return 0;
>  }
> =20
> -static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
> -			       unsigned int quot, unsigned int quot_frac)
> +static bool dw8250_set_dlab(struct uart_port *p)
>  {
>  	struct uart_8250_port *up =3D up_to_u8250p(p);
> -	int ret;
> -
> -	ret =3D dw8250_idle_enter(p);
> -	if (ret < 0)
> -		return;
> =20
>  	serial_port_out(p, UART_LCR, up->lcr | UART_LCR_DLAB);
> -	if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB))
> -		goto idle_failed;
> +	return serial_port_in(p, UART_LCR) & UART_LCR_DLAB;
> +}
> =20
> +static void dw8250_write_divisor(struct uart_port *p, unsigned int quot,=
 unsigned int quot_frac)
> +{
> +	struct uart_8250_port *up =3D up_to_u8250p(p);
> +
> +	dw8250_set_divisor_dlf(p, quot_frac);
>  	serial_dl_write(up, quot);
> -	serial_port_out(p, UART_LCR, up->lcr);
> +}

[ ... ]

> +static void dw8250_try_set_divisor(struct uart_port *p, unsigned int bau=
d,
> +				   unsigned int quot, unsigned int quot_frac)
> +{
> +	struct dw8250_data *d =3D to_dw8250_data(p->private_data);
> +	bool latched;
> +
> +	/* Retry the whole update in loopback if the UART rejects DLAB. */
> +	d->skip_lcr_retry =3D 1;
> +	latched =3D dw8250_set_dlab(p);
> +	d->skip_lcr_retry =3D 0;
> +
> +	/* On success the caller restores LCR, as for the dwlib setter. */
> +	if (latched)
> +		dw8250_write_divisor(p, quot, quot_frac);
> +	else
> +		dw8250_set_divisor(p, baud, quot, quot_frac);
> +}

[Severity: Medium]
Can dw8250_try_set_divisor() silently drop or tear a divisor update if
DW_UART_USR_BUSY asserts after dw8250_set_dlab() succeeds?

Outside loopback, incoming RX traffic can assert BUSY between setting
UART_LCR_DLAB and serial_dl_write() writing UART_DLL and UART_DLM.  Because
dw8250_write_divisor() does not verify the divisor registers, a dropped or
torn write leaves the wrong baud rate without falling back to loopback.

Separately, dw8250_set_dlab() only checks that UART_LCR_DLAB reads back
set.  If DLAB was already latched on entry while BUSY is asserted, it still
returns true and writes the divisor against a busy UART.

[ ... ]

> @@ -229,9 +262,6 @@ static void dw8250_check_lcr(struct uart_port *p, uns=
igned int offset, u32 value
>  	if ((value & ~UART_LCR_SPAR) =3D=3D (lcr & ~UART_LCR_SPAR))
>  		return;
> =20
> -	if (d->in_idle)
> -		goto write_err;
> -
>  	ret =3D dw8250_idle_enter(p);
>  	if (ret < 0)
>  		goto write_err;

[Severity: Medium]
What happens if dw8250_idle_enter() returns -EBUSY when restoring LCR after
dw8250_try_set_divisor()?

Because dw8250_try_set_divisor() leaves UART_LCR_DLAB set outside loopback
for the caller to clear, incoming RX can assert BUSY before that write and
trigger dw8250_check_lcr().  If BUSY persists across all four FIFO-clear
retries, dw8250_check_lcr() jumps to write_err with DLAB still set.

Later UART_TX and UART_IER writes, such as in serial8250_console_write(),
then overwrite UART_DLL and UART_DLM instead of transmitting or restoring
interrupts.

[ ... ]

> @@ -768,6 +797,13 @@ static int dw8250_probe(struct platform_device *pdev)
>  	if (!data->skip_autocfg)
>  		dw8250_setup_port(p);
> =20
> +	/*
> +	 * Try DLAB first on ports where dwlib installed a fractional
> +	 * setter. Forcing idle on every write would discard pending RX.
> +	 * Integer-only ports retain their unconditional idle sequence.
> +	 */
> +	p->set_divisor =3D p->set_divisor ? dw8250_try_set_divisor : dw8250_set=
_divisor;
> +
>  	/* If we have a valid fifosize, try hooking up DMA */
>  	if (p->fifosize) {
>  		data->data.dma.rxconf.src_maxburst =3D p->fifosize / 4;

[Severity: Medium]
Can active DMA corrupt UART_DLL or the RX stream while
dw8250_try_set_divisor() has UART_LCR_DLAB set?

serial8250_request_dma() points both RX and TX DMA at register offset 0
(UART_RX / UART_TX), which aliases UART_DLL whenever DLAB is set.  Holding
port->lock does not pause external DMA, and skipping dw8250_idle_enter() on
the fast path leaves RX DMA unflushed and TX DMA running.

If a termios change sets DLAB while DMA is active, RX DMA reads UART_DLL
bytes into the TTY stream and TX DMA overwrites UART_DLL with TX payload.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com?part=3D3
