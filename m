Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225596;
	b=gXPgLjPFScBqzd+aHYiNkfBkWGlPxWIdTOtG3q56fXxbUEm/+XIxXJAQlWNgo4usOzLh
	 yzjo6DKAUThV2T9l0OwULQV77TGpp33UFq8+/YkTDEeKPgmWTKwcHl0gjRWmf0HnQOMvt
	 mpmxlerVS/OPDeKz6XxeBFAn7ebtHslzofEoaAecgzpSlyDEjyQQJBcIeBrevLCWQ/D1x
	 hSYs+1d0S+IEL58jo3lxxTFNuMEleq/zVtxj4Q+bVo7L4A3yggO8Aa9yeWywRLiqK8u28
	 VpjL64PnXNcqZQ3a2hphQ59N0d532WXxLF1IzJvWvth38oyKbcf1XKitUfmbkZu7rBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225596;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3udQHVBTXQKarO1kJVVXQY33CYCY+ATxeLwiWdb5NpA=;
	b=la6NHZ2lWyYFiL5Kv5bER9/Ik/kUobjjxki/JrzpSOuJsOM+T5v4ukgEKhbJ9/lXEO2g
	 mfKwHByBSctbR5OGBJ1KVfFaiZrVkXrz8WEE/gtLLT0q9qA8337sXpq/M0nw5BKewclaA
	 kb+PduLYtyWoCmb74XS2id8OPRPO2xztfOSKINlED2pZlTKK38pELTELHIXpS0HgXpjBS
	 AkyTIRlqM6KPgaXfkZQOBkMFdxqW0q+R9wSx2Jm7vnBfZi8RqpQMdUkOsIY/3ss/xklwA
	 9X1VZlBphuC3Jy03DG0JKWupOQfH9MUpGR233D7IZ3HnGYl5LAB/0Q4zoVMhV32uyDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gb4R3dYy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B361E606A31D;
	Mon, 14 Dec 2026 05:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gb4R3dYy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DFFD1F01563;
	Mon, 14 Dec 2026 05:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797225596;
	bh=3udQHVBTXQKarO1kJVVXQY33CYCY+ATxeLwiWdb5NpA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gb4R3dYyqwZhUIyR8ztqkiCUatf/MUrW/IxyF4YipwqpIPcIR4o9qd3yuAviT9Ukg
	 Pba/q3Zgmc8RwDuP9eiZ/OGdV6NN0KH1K3b164NQspMj0ZNWPbkxVj8uo69b3I8kvn
	 L+/65Mu3Ie1XnK7jURhaPXhfLUxJuoheXiAlAG35fzZjbyQzszygTQzhdTWS6tm/Jz
	 ihNPlPzZv2IL26jjPU2wkP27Y6KCPY9QhstT+8cEXZwIsCAFVh6bMcobAJmvAH2GXs
	 aMdpBQkNpbozJMpr6plRYdUAcPVVNGzMSGVk3ppecZ8Qw0Y7UFXcl1NfuIa+QKa4aH
	 hG3d1CdnqpBqg==
Message-ID: <sashiko-outbox-267837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 07/10] tty: serial: Add Cortina UART driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-b4-cs75xx-v11-7-982af5114756@gmail.com>
References: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
 <20261214-b4-cs75xx-v11-7-982af5114756@gmail.com>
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
Date: Mon, 14 Dec 2026 05:19:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: cortina: TX empty IRQ left enabled when TX is stopped
- [Medium] serial: cortina: single-digit min baud overflows frame_time
  and stalls console
--

commit c46a2dd8816ed8dd9fd718126a7ebcb8d7e94887
Author: Fil Dunsky <filipp.dunsky@gmail.com>

tty: serial: Add Cortina UART driver

This commit adds a serial driver with console and earlycon support for
the on-chip UART found in Cortina CS75xx SoCs.

> diff --git a/drivers/tty/serial/cortina-uart.c b/drivers/tty/serial/corti=
na-uart.c
> new file mode 100644
> index 0000000000000..5df74d997eef1
> --- /dev/null
> +++ b/drivers/tty/serial/cortina-uart.c

[ ... ]

> +static void cortina_uart_tx_chars(struct uart_port *port)
> +{
> +	u8 ch;
> +
> +	/* A priority byte still needs the IRQ if the FIFO is full. */
> +	if (port->x_char && (readl(port->membase + CORTINA_UART_INFO) &
> +			     CORTINA_UART_INFO_TX_FULL))
> +		return;
> +
> +	uart_port_tx(port, ch,
> +		     !(readl(port->membase + CORTINA_UART_INFO) &
> +		       CORTINA_UART_INFO_TX_FULL),
> +		     writel(ch, port->membase + CORTINA_UART_TXDAT));
> +}
> +
> +static void cortina_uart_start_tx(struct uart_port *port)
> +{
> +	/*
> +	 * The TX empty interrupt only fires when the FIFO drains, so prime
> +	 * the FIFO here. Drop a stale TX empty event first: it would fire
> +	 * at once while the FIFO is being filled.
> +	 */
> +	writel(CORTINA_UART_IRQ_TX_EMPTY, port->membase + CORTINA_UART_INT);
> +	cortina_uart_ie_update(port, 0, CORTINA_UART_IRQ_TX_EMPTY);
> +	cortina_uart_tx_chars(port);
> +}

[Severity: Medium]
Can cortina_uart_tx_chars() leave CORTINA_UART_IRQ_TX_EMPTY enabled while
transmission is stopped?

When TX is stopped with bytes still queued in xmit_fifo, uart_send_xchar()
sets port->x_char and calls cortina_uart_start_tx() since cortina_uart_ops
has no .send_xchar callback.  cortina_uart_start_tx() enables
CORTINA_UART_IRQ_TX_EMPTY and calls cortina_uart_tx_chars().

Inside __uart_port_tx(), port->x_char is sent and the loop exits on
uart_tx_stopped(port), but ops->stop_tx() is only called when xmit_fifo is
empty.  CORTINA_UART_IRQ_TX_EMPTY therefore stays enabled, firing spurious
TX empty interrupts once x_char drains or after console writes.

Calling cortina_uart_stop_tx(port) after uart_port_tx() when
!port->x_char && uart_tx_stopped(port) would keep the interrupt disabled.

[ ... ]

> +static void cortina_uart_set_termios(struct uart_port *port,
> +				     struct ktermios *termios,
> +				     const struct ktermios *old)
> +{
> +	unsigned int baud, div;
> +	u32 cfg;
> +
> +	/* No hardware flow control or mark/space parity support */
> +	termios->c_cflag &=3D ~(CRTSCTS | CMSPAR);
> +
> +	baud =3D uart_get_baud_rate(port, termios, old,
> +				  DIV_ROUND_UP(port->uartclk, CORTINA_UART_DIV_MAX),
> +				  port->uartclk / CORTINA_UART_DIV_MIN);
> +	div =3D DIV_ROUND_CLOSEST(port->uartclk, baud);
> +	baud =3D DIV_ROUND_CLOSEST(port->uartclk, div);

[Severity: Medium]
Does passing DIV_ROUND_UP(port->uartclk, CORTINA_UART_DIV_MAX) as the
minimum baud rate allow single-digit speeds that stall the console and
overflow port->frame_time?

With a 24-bit divider, TCSETS2 with BOTHER can select baud rates down to
9 bps at 150 MHz (or 1-3 bps on slower clocks).  On an active console,
cortina_uart_console_write() polls with port->lock held and IRQs disabled,
stalling the CPU for over a minute per line and triggering softlockups.

On clocks of 50.33 MHz or lower (33.55 MHz for 8N1), baud <=3D 3 also
overflows the 32-bit port->frame_time in uart_update_timeout(), truncating
polling timeouts in cortina_uart_putchar() and cortina_uart_console_write()
and dropping console characters.

Clamping the lower bound passed to uart_get_baud_rate(), for example
max(50U, DIV_ROUND_UP(port->uartclk, CORTINA_UART_DIV_MAX)), avoids both
the frame_time overflow and multi-second console stalls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-cs75xx-=
v11-0-982af5114756@gmail.com?part=3D7
