Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942229;
	b=wrnu0ZfjGOG9rzPLjewCmjjwI156zm+pqaFtetqO+gzH9D8klwunNQDIB4XEAoHvvaQx
	 LwVjw7NGjucRgx4INR2ejhhqhYHApmPXJ1ciLYViflyzWpWPjQ8pdc9wVCb7Bwn54QSHI
	 otNrB+FeJMXaAz4JKE+D6lJESYLhedlxnC5CzgkGWYF/NDYWmqOPiJ3i1rVd1CLarrjjv
	 BHT0yRel/du4r1y8lGE2JrcUmVPhBJ211+BGxf+tdBs/sfJJ0P5vOAAZ9pEPpUzBb0+Jy
	 FWk5swxub/iN8TdMUWTZ2WHnjyQ5TSvsMSkzshBpfa6nLret8kak4dVh375hujYjMBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qB9vcxd2y8xikp9onbdTz9mJu8Oe2MrtbRGG5x/SkOA=;
	b=y7BIbiclaX8VwEBw3oEJPjvuO9q3aDBJmGfHmVf9w6TTnimwNKgmUAEeevl1Ou2FpTmr
	 ncp8VSAo/oQbZdD4fpgwED7HdCvyHYiNJXeAAqtHlGtFiGIGnuv3CB26gLgUGULNzotxR
	 dYvCfdIkBHagPbva+viLQg7EpdpQTqrhR/I6lB/csyKint5A+dDnWwXUj10VWNCxUaS23
	 Rq6zahjKMZdTJsXpAfAii9YfcQ+msaC+tcs835rRKJ32zUtpqmMwCu4mYtYk+D8eR5RKq
	 26ZRcpJ2KVsICQr4E5j/ZLnWq+Qki/oyEZHdtbWosqFBbki3NH8inBWZ9sLfOGzGz4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+GGmWcI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8BE606A333
	for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 12:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+GGmWcI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B2CE1F000DA;
	Tue, 22 Dec 2026 12:23:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942228;
	bh=qB9vcxd2y8xikp9onbdTz9mJu8Oe2MrtbRGG5x/SkOA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Z+GGmWcIDfPLwCmu3Y1E+pbZ+fiXD1tfu0ZuG8zkxLEVxWfXPRzLkWJfLaEnosJCR
	 CtQgdEgkMtCt6nwPZBTQ8IE76P6n0dH3JpIv9GlYxKqb7Z5B5qvMfDI2D5+zb0ZMMe
	 uaQxgjaZ2bcJZYUoLdr1MvXoLcQxmE7pdsVXdqrEdv1zr5AgsZmQ/ql5QOZLxiSaBo
	 +rpUZRz0OaSJzKAIUtNcOGujgjXS89qJFucDmVebV96Wv4onYThZCZMQJ9nVSYZwxc
	 39JFUm7+h+PYUQYnLgp6i22WNH+pfnqF5WLEY/8hj6UTJaSMOaEzWumcSs0qKyXEZQ
	 KDm9Nq97Po2Lw==
Message-ID: <sashiko-outbox-284254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: 8250: Clear and disable FIFO before clearing
 interrupts to avoid PSLVERR on reading empty RX FIFO
Reply-To: sashiko-reviews@lists.linux.dev
To: yangyang.8776 <yangyang.8776@picoheart.com>, linux-serial@vger.kernel.org
In-Reply-To: <20261222120842.67051-1-yangyang.8776@picoheart.com>
References: <20261222120842.67051-1-yangyang.8776@picoheart.com>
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
Date: Tue, 22 Dec 2026 12:23:48 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] serial: 8250: unlocked serial8250_clear_fifos() races after
  enable_irq()
- [Medium] serial: 8250_dw: dw8250_idle_exit() FIFO re-enable root cause
  left unfixed
- [Low] serial: 8250: commit message describes removed
  dw8250_force_idle() path
- [Low] serial: 8250: Fixes trailer cites refactoring aa05931abcfb
--

commit 3c06e3ef246e12b9cace9e62deed2dc4a4fa05c2
Author: yangyang.8776 <yangyang.8776@picoheart.com>

> serial: 8250: Clear and disable FIFO before clearing interrupts to avoid =
PSLVERR on reading empty RX FIFO
>
> In serial8250_do_startup(), serial8250_initialize() writes LCR.
> For DW UART, when the UART is busy, LCR writes can be silently dropped.
> dw8250_check_lcr() retries the LCR write up to 1000 times until the UART
> becomes idle. This retry path calls dw8250_force_idle() ->
> serial8250_clear_and_reinit_fifos(), which programs FCR to 0x81 and
> enables the UART FIFO early.

[Severity: Low]
Does this paragraph still match the current 8250_dw code?  Commit
a7b9ce39fbe4 ("serial: 8250_dw: Ensure BUSY is deasserted") removed
dw8250_force_idle() and the 1000-iteration retry loop.  dw8250_check_lcr()
now calls dw8250_idle_enter() and dw8250_idle_exit(), and
dw8250_idle_exit() writes up->fcr to UART_FCR.

> The second serial8250_clear_interrupts() call within
> serial8250_do_startup() then unconditionally reads RBR.
> On DW UART with PSLVERR_RESP_EN=3D1, reading RBR while RX FIFO is empty
> (LSR.DR =3D 0) triggers PSLVERR. This causes a RISC-V badaddr exception
> and kernel panic.
>
> Fix it by calling serial8250_clear_fifos() before clearing interrupts,
> which disables the FIFO so empty RBR read will not trigger PSLVERR.
>
> Fixes: aa05931abcfb ("serial: 8250: extract serial8250_clear_interrupts()=
")
> Signed-off-by: yangyang.8776 <yangyang.8776@picoheart.com>

[Severity: Low]
Commit aa05931abcfb ("serial: 8250: extract serial8250_clear_interrupts()")
only extracted the existing register reads into a helper without changing
behavior.  Should this cite the commit that introduced the DW LCR-retry
FIFO re-enable instead?

  Fixes: c49436b657d0 ("serial: 8250_dw: Improve unwritable LCR workaround")

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 5647ea54d5855..0bb55512275bb 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c
> @@ -2369,10 +2369,14 @@ int serial8250_do_startup(struct uart_port *port)
>  	serial8250_initialize(port);
> =20
>  	/*
> +	 * Clear and disable FIFO before clearing interrupt registers.
> +	 * This guarantees subsequent UART_RX reads happen with FIFO disabled,
> +	 * preventing invalid read side-effects such as PSLVERR.
>  	 * Clear the interrupt registers again for luck, and clear the
>  	 * saved flags to avoid getting false values from polling
>  	 * routines or the previous session.
>  	 */
> +	serial8250_clear_fifos(up);
>  	serial8250_clear_interrupts(port);
>  	up->lsr_saved_flags =3D 0;
>  	up->msr_saved_flags =3D 0;

[Severity: Medium]
Can calling serial8250_clear_fifos() here race with active IRQs, timers,
and console output?

At this point setup_irq() and setup_timer() have already run, and
serial8250_initialize() has dropped port->lock and called enable_irq().
On a DW UART with PSLVERR_RESP_EN=3D1, an IRQ or polling timer can
re-enable the FIFO before serial8250_clear_interrupts() reads UART_RX:

CPU0                                CPU1
serial8250_do_startup()
  serial8250_initialize()
    ... unlocks port, enable_irq()
  serial8250_clear_fifos()
                                    <hardirq>
                                    serial8250_handle_irq_locked()
                                      serial8250_clear_and_reinit_fifos()
                                        serial_out(up, UART_FCR, up->fcr)
  serial8250_clear_interrupts()
    serial_port_in(port, UART_RX)  <-- PSLVERR on empty RX FIFO

An RX timeout IRQ in dw8250_handle_irq() can also hit an empty UART_RX
read in the window between enable_irq() and serial8250_clear_fifos().

On FIFO-capable 8250 consoles, this unlocked UART_FCR_CLEAR_XMIT can also
flush the TX FIFO during a concurrent serial8250_console_write().

On 8250_em, each of the three UART_FCR writes triggers
serial8250_em_reg_update(), performing an unlocked software reset and
UART_IER read-modify-write.

Running the FIFO and interrupt clear inside serial8250_initialize() under
disable_irq() and uart_port_lock_irqsave(port) (or fixing
dw8250_idle_exit() directly) avoids these races.

[Severity: Medium]
Should this be fixed in dw8250_idle_exit() instead of adding a workaround
in generic serial8250_do_startup()?

serial8250_do_startup() disables hardware FIFOs early until set_termios()
runs, while up->fcr still holds the FIFO-enabled value.  When a busy DW
UART hits dw8250_check_lcr() during serial8250_initialize(),
dw8250_idle_exit() unconditionally writes up->fcr to UART_FCR.

Leaving dw8250_idle_exit() unfixed means serial8250_iir_txen_test() and
enable_irq() still run with the FIFO unexpectedly enabled on busy DW
UARTs, while all non-DW 8250 drivers pay for an extra FIFO clear on
startup (three software resets on 8250_em).

Preserving the hardware FIFO-enabled state across dw8250_idle_enter() and
dw8250_idle_exit() in 8250_dw.c would fix the root cause without adding
side effects to other 8250 controllers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222120842.6705=
1-1-yangyang.8776@picoheart.com?part=3D1
