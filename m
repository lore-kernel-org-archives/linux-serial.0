Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847091;
	b=pl5B8mEdHBHhf/JxbWjscLbaceW4xUR41a+SQdXmWxOWeKgdt1UtOsUcODAPbs39JdQ6
	 lWqKz1yq4L3espg630VE01y6xnEGJ3xQo1K39fdnndlE6vPe4H0pyvtleB5SPvt3k0kxL
	 nW77oJ/e6v4gQuwEUC5Is2gA+ckHhXZiHjaOqU0MrfIXgYOjVahMXduSrj9IVBaRhFi0P
	 TAsSRVSkJYuRvjkbrbbZ3Xsm5wsYY7dyax2OEEX0z++mZQjhQqdiIurDKxDyOvHerGbOx
	 +qXgDQedv1LQ9Y4u3xqp9JtdG0uYUbmHRbz/4goNiZP7V2TfdqDn3U2P7JI24jAqnsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y4fo2DhfXaH7g1zD/G2LnULGpOjPUq5qL5QfM/mTBV0=;
	b=bxDxRpGbz2kpFv/dIvNWp5VMqCcCMfpK1IWgSLhD3OOMkkMr51+N+tpZvbTXEHjd0J4m
	 Xb5QETG+/wnLTApfo1qlu/f00rJcYDZcC6Vvm1yOei7V/fXQZywNISkjstykpHbzkFpnB
	 TWSx9sgGKrsTCwATkCQjckmolmjONYUK/jyOvv6MyhW2fU+XqA19lIRRLXdD88C1GolAd
	 jGYZmAJOasnAJ3D9SbWJ0XfWMCHWP7tdHZkR+iPIL+887FIoJYzbil2uZ2MzhSf6btCW0
	 ClTmY4z+6uLDCaFZj5cYC+NSuT+FI6MbJDHpHCmfrdIEVryxIxFIQKTGEXeU/VQOMqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZxznGDE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A785D606A31A;
	Wed,  9 Dec 2026 20:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZxznGDE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06B601F00936;
	Wed,  9 Dec 2026 20:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847091;
	bh=Y4fo2DhfXaH7g1zD/G2LnULGpOjPUq5qL5QfM/mTBV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dZxznGDEid/FrKHLw5HZKgiOMnpbCStjCx1oNzjWce1tbZKF2VuUJywR0yo9RFdiP
	 OEeTc670859RjE+jqXQxzsZnGzhbPuK2uRjD40pyVq+D7mWde6YUdZJmaf4SSaVB6t
	 7nsh1zNdzxVa0PeO2lXn+tieSvasWhInWl+K7ECZVoGaxK935uzjLvCCc6SgFBVJA/
	 DtiG4Wl3jbVTphY4CSczbXQmInC0WaaXxr6qZll4t2Yz9YcEUTXW2I3myZkuYRJ7E/
	 r8rzNrGkbfOHgofqPJ3Ykro9aISKsCalQ9ZheFJoSn4e9Xi2D3Ip90ygDgCHZnuFdn
	 B0wq1JU2qUVSw==
Message-ID: <sashiko-outbox-259591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 07/10] tty: serial: Add Cortina UART driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-cs75xx-platform-v10-7-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
 <20261209-cs75xx-platform-v10-7-157c730d7a41@gmail.com>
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
Date: Wed, 09 Dec 2026 20:11:30 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] tty: serial: cortina-uart: missing UPF_FIXED_PORT and
  verify_port() checks
- [Medium] tty: serial: cortina_uart_start_tx() can strand pending
  port->x_char
- [Medium] tty: serial: cortina_uart_remove() calls
  uart_remove_one_port() unlocked
- [Medium] tty: serial: cortina: missing poll_init and RX disabled on
  shutdown
- [Low] tty: serial: cortina-uart.o placed out of alphabetical order in
  Makefile
--

commit bdd67d6ab828204152e970984a1ad5c52409b8d7
Author: Fil Dunsky <filipp.dunsky@gmail.com>

tty: serial: Add Cortina UART driver

This commit adds a serial driver for the Cortina Systems CS75xx UART
with console and earlycon support, registering up to four ttyCS ports.

> diff --git a/drivers/tty/serial/Makefile b/drivers/tty/serial/Makefile
> index d63b126f40caf..9a354ad8fdf76 100644
> --- a/drivers/tty/serial/Makefile
> +++ b/drivers/tty/serial/Makefile
> @@ -36,6 +36,7 @@ obj-$(CONFIG_SERIAL_BCM63XX)		+=3D bcm63xx_uart.o
>  obj-$(CONFIG_SERIAL_CLPS711X)		+=3D clps711x.o
>  obj-$(CONFIG_SERIAL_CPM)		+=3D cpm_uart.o
>  obj-$(CONFIG_SERIAL_CONEXANT_DIGICOLOR)	+=3D digicolor-usart.o
> +obj-$(CONFIG_SERIAL_CORTINA)		+=3D cortina-uart.o
>  obj-$(CONFIG_SERIAL_DZ)			+=3D dz.o

[Severity: Low]
Should cortina-uart.o go between clps711x.o and cpm_uart.o?  This
Makefile is sorted alphabetically by object filename (commit 3b609120821c
("tty/serial: Sort drivers in makefile")).

> diff --git a/drivers/tty/serial/cortina-uart.c b/drivers/tty/serial/corti=
na-uart.c
> new file mode 100644
> index 0000000000000..17666e3b61d85
> --- /dev/null
> +++ b/drivers/tty/serial/cortina-uart.c

[ ... ]

> +static void cortina_uart_tx_chars(struct uart_port *port)
> +{
> +	u8 ch;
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
Can this strand a pending port->x_char when the TX FIFO is full?

Because cortina_uart_ops does not set .send_xchar, uart_send_xchar()
stores the byte in port->x_char and calls cortina_uart_start_tx().  If
the previous write filled the TX FIFO and emptied xmit_fifo, tx_ready in
uart_port_tx() is false, so the loop does not send port->x_char.
__uart_port_tx() then sees pending =3D=3D 0 without checking port->x_char
and calls cortina_uart_stop_tx(), masking CORTINA_UART_IRQ_TX_EMPTY.

The queued XON/XOFF byte is then left unsent until an unrelated
start_tx(), breaking software flow control.  Skipping the priming
cortina_uart_tx_chars() call while CORTINA_UART_INFO_TX_FULL is set
leaves the TX empty interrupt armed to send it once the FIFO drains.

[ ... ]

> +static const struct uart_ops cortina_uart_ops =3D {
> +	.tx_empty	=3D cortina_uart_tx_empty,
> +	.set_mctrl	=3D cortina_uart_set_mctrl,
> +	.get_mctrl	=3D cortina_uart_get_mctrl,
> +	.stop_tx	=3D cortina_uart_stop_tx,
> +	.start_tx	=3D cortina_uart_start_tx,
> +	.stop_rx	=3D cortina_uart_stop_rx,
> +	.startup	=3D cortina_uart_startup,
> +	.shutdown	=3D cortina_uart_shutdown,
> +	.set_termios	=3D cortina_uart_set_termios,
> +	.type		=3D cortina_uart_type,
> +	.config_port	=3D cortina_uart_config_port,
> +	.verify_port	=3D cortina_uart_verify_port,
> +#ifdef CONFIG_CONSOLE_POLL
> +	.poll_get_char	=3D cortina_uart_poll_get_char,
> +	.poll_put_char	=3D cortina_uart_poll_put_char,
> +#endif
> +};

[Severity: Medium]
Does polled console input work for kgdboc without .poll_init and with
cortina_uart_shutdown() clearing CORTINA_UART_CFG_RX_EN?

cortina_uart_probe() never enables CORTINA_UART_CFG_EN,
CORTINA_UART_CFG_RX_EN, or CORTINA_UART_CFG_TX_EN.  When kgdboc attaches
without baud options (such as kgdboc=3DttyCS1), uart_poll_init() skips
uart_set_options() and performs no hardware setup when .poll_init is
NULL.

Even on a configured console port, cortina_uart_shutdown() clears
CORTINA_UART_CFG_RX_EN whenever the tty is closed.  In both cases
cortina_uart_poll_get_char() returns NO_POLL_CHAR indefinitely and the
debugger cannot receive input.  Adding a .poll_init callback and keeping
RX enabled (or re-enabling it for polling) would avoid this.

[ ... ]

> +	port->dev =3D dev;
> +	port->mapbase =3D res->start;
> +	port->mapsize =3D resource_size(res);
> +	port->iotype =3D UPIO_MEM32;
> +	port->ops =3D &cortina_uart_ops;
> +	port->fifosize =3D CORTINA_UART_FIFO_SIZE;
> +	port->flags =3D UPF_BOOT_AUTOCONF;

[Severity: Medium]
Can TIOCSSERIAL corrupt port->uartclk, port->fifosize, and fixed port
resources here?

Because UPF_FIXED_PORT is not set and cortina_uart_verify_port() only
validates serinfo->type and serinfo->irq, uart_set_info() allows
TIOCSSERIAL to overwrite port->uartclk =3D new_info->baud_base * 16,
port->fifosize, and fixed MMIO metadata.  For example, baud_base =3D
0x10000001 wraps port->uartclk to 16; a later tcsetattr() then passes
min =3D 1 and max =3D 1 to uart_get_baud_rate(), which hits WARN_ON(1) and
returns 0, causing a divide-by-zero in DIV_ROUND_CLOSEST() in
cortina_uart_set_termios().

An arbitrary xmit_fifo_size can also wrap port->fifosize + 1 or inflate
the atomic poll timeout in cortina_uart_console_write().  Setting
UPF_FIXED_PORT in cortina_uart_probe() and rejecting modified baud_base,
xmit_fifo_size, and fixed resource fields in cortina_uart_verify_port()
closes these paths.

[ ... ]

> +static void cortina_uart_remove(struct platform_device *pdev)
> +{
> +	struct cortina_uart_port *up =3D platform_get_drvdata(pdev);
> +
> +	uart_remove_one_port(&cortina_uart_driver, &up->port);
> +
> +	guard(mutex)(&cortina_uart_ports_lock);
> +	cortina_uart_ports[up->port.line] =3D NULL;
> +}

[Severity: Medium]
Can calling uart_remove_one_port() before taking cortina_uart_ports_lock
cause a use-after-free in cortina_uart_console_write()?

Because platform device probe and remove on sibling UARTs are not
serialized, unbinding the console port (uart0) can race with probing a
sibling port (uart1):

CPU0 (unbind uart0)               CPU1 (probe uart1 / printk)
cortina_uart_remove()
  uart_remove_one_port()
    unregister_console(...)
                                  cortina_uart_probe()
                                    lock(&cortina_uart_ports_lock)
                                    uart_add_one_port()
                                      register_console(...)
                                        cortina_uart_console_setup()
                                          /* uses stale up0 */
                                    unlock(&cortina_uart_ports_lock)
                                  printk()
                                    cortina_uart_console_write()
                                      up =3D cortina_uart_ports[0]
  lock(&cortina_uart_ports_lock)
  cortina_uart_ports[0] =3D NULL
  unlock(&cortina_uart_ports_lock)
  devres_release_all()
    /* frees up0, unmaps MMIO */
                                      uart_port_lock_irqsave(&up->port)
                                        <-- use-after-free

Even without a concurrent printk, cortina_uart_console remains
registered for index 0, so a later probe into slot 0 exposes an
uninitialized port->lock before uart_add_one_port() initializes it.
Acquiring guard(mutex)(&cortina_uart_ports_lock) before
uart_remove_one_port() matches cortina_uart_probe() and prevents this
race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-cs75xx-pla=
tform-v10-0-157c730d7a41@gmail.com?part=3D7
