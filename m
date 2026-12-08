Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756197;
	b=y9b22c/tg1rrsG+z2zSENqiNDzSCr0bT31OTaFsNt4Yy8OOKnj9NYKCoAiVN+Li3mlPa
	 8HfhlWevrPuwN//KpQbNHT7f8wpROlItPA95Drr27cVPPGK8zgYc9nv7Brm0GQZPHEdvg
	 2z8xS537JVe3w1pjvNlutOu8SwB90BRLbr+zFqQa53xvsAzyLPkvdMmGOnPCYWidwU0rU
	 JHNIimYB6goF9VNaeP+Zp1bw5Hd/8TjtCbNZwp1n5dASIxpCsH4nIURZRD+Tz1kUQd4R4
	 ihb06nnswNNY6jnhqCi2KUsa45ubPo05VoQcyxCcXxqGjBYjmq0GJcnms0EFEKch6/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fto7trfuExIO/szm+NL9gG0kznvbb9i38oocI1sWIOk=;
	b=4rur4NJm8bswXjUF5PDktXIRMI+F0iejAGKzFQuwWp7XBLlFqGeVTOJnCB4nmdTrlFa1
	 X3df9OSLngyUjL2je9IgAxl6EWswx5Sk/Z9+pyVRTBePpS96JzYAc/TCoHPyGYYl9dAEC
	 TENIX2JuwzxMLTh6zmRHzLLjSaVOmNfpWF6Q9xxq6Fd42QFboOToxVIxo5H0YbNjANlj7
	 CmKshMXFAYeKUoAWvTkjgWKL8YFywjDpK3+kGwRgf1MO2FAnx7APDnZ1GTIee2Unf6DLF
	 Yj61j3WeyddZK4l7rSxPQJbXQ/Moye0ga8vsua/cDrIZEwyeZbm+gR8choAJexCJQSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIwz6NA3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7677606A31D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 18:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIwz6NA3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 404941F00A07;
	Tue,  8 Dec 2026 18:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756197;
	bh=Fto7trfuExIO/szm+NL9gG0kznvbb9i38oocI1sWIOk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WIwz6NA3s4AYWW4bc9tCQcl3NwMtHMVUKHEaeuIU+3+u7YSV2m+nQrhudQiDGzhfi
	 4ccoOs19eQvGs/D7huGxuVGBlWT0iaXGEvrS5opJfuSEk9qbp0IGnpOErAVkjBpIc7
	 hrqEhPLDyTfuz//MVWRHrOFSG1tNFIFMT7OjzcGO6zMueljxFDunrHyWg7GfUAMDGf
	 geClawKx4f8P2Gl0MipC+5utY+q9vfkAddiw9N/ONhBsVwB6XqYJVqtCBVXZcUwev+
	 CLPfjGVJdGWE0HnIxifFPvf+mMLITf17gAtRi/RKOC8UIICVWwxjc0ChuSKfGyBw9/
	 /7ilgcOEywk9A==
Message-ID: <sashiko-outbox-257278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] serial: 8250: implement contiguous framed transmit
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-3-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
 <20261208-submit-serial-framed-tx-v1-v1-3-07c7754dbdee@gmail.com>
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
Date: Tue, 08 Dec 2026 18:56:36 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] serial: 8250: uart_framed_begin() triggers spurious
  __stop_tx_rs485()
- [High] serial: 8250: THRI and backup timer tear down em485 RTS during
  framed TX
- [High] serial: core: TIOCSERWRITEMSG transmits frames without checking
  FMODE_WRITE
- [High] serial: 8250: serial8250_prepare_frame() leaves THRI enabled on
  em485 ports
- [Medium] serial: 8250: PORT_16C950 TX left disabled in
  serial8250_write_frame()
- [Medium] serial: 8250: TOCTOU NULL deref of up->em485 in
  prepare/finish_frame()
- [Medium] serial: 8250: zombie __dma_tx_complete() re-enables THRI
  mid-frame
- [Medium] serial: 8250: framed_tx_max not cleared on port unregister
  recycle
- [Medium] serial: 8250: lsr =3D=3D 0xff check on serial_lsr_in() misfires
  in write_frame()
- [Medium] serial: 8250: serial8250_prepare_frame() asserts RS-485 TX on
  rejected calls
- [Medium] serial: 8250: em485 TX direction stays stuck after framed
  wait_empty timeout
- [Medium] serial: 8250: uncleared THRI and UART_BUG_THRE break RS-485
  framed TX
--

commit dd32bda865b903ec6ce9d56305b454815ca8e13f
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: implement contiguous framed transmit

This commit adds write_frame(), prepare_frame(), and finish_frame()
operations to the 8250 driver to transmit complete short frames into an
empty TX FIFO, along with software-emulated RS-485 direction handling.

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index b9ce229483895..69acfceea5d26 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c
> @@ -753,6 +753,7 @@ static int __serial8250_register_8250_port(struct uar=
t_8250_port *uart,
>  	uart->port.irqflags     =3D up->port.irqflags;
>  	uart->port.uartclk      =3D up->port.uartclk;
>  	uart->port.fifosize     =3D up->port.fifosize;
> +	uart->port.framed_tx_max =3D up->port.framed_tx_max;
>  	uart->port.regshift     =3D up->port.regshift;
>  	uart->port.iotype       =3D up->port.iotype;
>  	uart->port.flags        =3D up->port.flags | UPF_BOOT_AUTOCONF;

[Severity: Medium]
Can uart->port.framed_tx_max leak into a recycled ISA port slot after
unregistration?

When a front-end driver unregisters via serial8250_unregister_port() on a
system with serial8250_isa_devs present, the static serial8250_ports[] slot
is reinitialized via serial8250_init_port() and re-added as an ISA fallback
port, but neither path clears port->framed_tx_max.  Because
uart_framed_supported() gates TIOCGSERMSGCAPS and TIOCSERWRITEMSG on a
non-zero framed_tx_max, an ISA port later configured on that slot inherits
the removed driver's frame limit and enables framed transmit without opting
in.

Clearing port->framed_tx_max =3D 0 in serial8250_init_port() would prevent
the stale value from surviving slot reuse.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 462441237a90b..0f7b0637d4b9a 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c
> @@ -1908,6 +1908,93 @@ static int serial8250_tx_threshold_handle_irq(stru=
ct uart_port *port)
>  	return serial8250_handle_irq(port, iir);
>  }
> =20
> +static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
> +				  size_t len, ktime_t *start)
> +{
> +	struct uart_8250_port *up =3D up_to_u8250p(port);
> +	u16 lsr;
> +	size_t i;
> +
> +	lockdep_assert_held_once(&port->lock);
> +
> +	if (!(up->capabilities & UART_CAP_FIFO) ||
> +	    !(up->fcr & UART_FCR_ENABLE_FIFO) ||
> +	    (up->capabilities & (UART_CAP_HFIFO | UART_CAP_MINI |
> +				 UART_CAP_RPM)) ||
> +	    (up->bugs & UART_BUG_TXRACE) ||
> +	    (up->lcr & UART_LCR_SBC))
> +		return -EOPNOTSUPP;

[Severity: Medium]
Is the PORT_16C950 transmitter left disabled when serial8250_write_frame()
loads the FIFO?

Before calling write_frame(), uart_framed_begin() unconditionally calls
serial8250_stop_tx(), which sets UART_ACR_TXDIS in UART_ACR on PORT_16C950
ports.  Ordinary TX clears UART_ACR_TXDIS in __start_tx(), which framed
transmit bypasses.  Because PORT_16C950 passes all capability and FCR checks
here, bytes written to UART_TX never shift out, uart_framed_wait_empty()
times out, and port->framed_tx_active stays stuck true until the port is
closed and reopened.

Rejecting PORT_16C950 (or up->acr & UART_ACR_TXDIS) with -EOPNOTSUPP, or
clearing UART_ACR_TXDIS before writing UART_TX, would avoid wedging TX.

> +	if (!len || len > port->framed_tx_max || len > up->tx_loadsz)
> +		return -EMSGSIZE;
> +	/* A configured TX DMA channel is safe only after its transfer drains. =
*/
> +	if (serial8250_tx_dma_running(up) || port->x_char)
> +		return -EBUSY;

[Severity: Medium]
Can a late __dma_tx_complete() callback re-enable THRI mid-frame after
serial8250_tx_dma_flush()?

serial8250_tx_dma_flush() calls dmaengine_terminate_async() and immediately
clears dma->tx_running without waiting for an already-queued completion
callback:

CPU0                              CPU1
tcflush(TCOFLUSH)
  serial8250_tx_dma_flush()
    dmaengine_terminate_async()
    dma->tx_running =3D 0
TIOCSERWRITEMSG
  uart_framed_begin()
    framed_tx_active =3D true
  serial8250_prepare_frame()
    up->rs485_start_tx()
  serial8250_write_frame()
    serial8250_clear_THRI()
                                  __dma_tx_complete()
                                    serial8250_tx_dma() -> 0
                                    serial8250_set_THRI()  <-- mid-frame

The resulting TX interrupt runs serial8250_handle_irq_locked() ->
__stop_tx() -> __stop_tx_rs485() on em485 ports, which prematurely drops
RS-485 RTS or arms stop_tx_timer, causing serial8250_finish_frame() to hit
WARN_ON_ONCE(em485->active_timer), return -EBUSY, and wedge TX until close
and reopen.

> +	/* Keep deferred normal output from using a TX interrupt mid-frame. */
> +	serial8250_clear_THRI(up);

[Severity: Medium]
Can serial8250_backup_timeout() on a UART_BUG_THRE port tear down em485 RTS
and desynchronize hardware UART_IER from up->ier?

serial8250_write_frame() does not reject UART_BUG_THRE ports, and
serial8250_prepare_frame() leaves up->ier & UART_IER_THRI set when an
earlier __stop_tx() returned early while a byte was still draining.  If
serial8250_backup_timeout() fires during delay_rts_before_send with a byte
queued in xmit_fifo (such as n_tty echo), it synthesizes UART_IIR_THRI,
calls serial8250_tx_chars() -> serial8250_stop_tx() -> __stop_tx_rs485(),
and then writes back the stale ier saved before the call:

drivers/tty/serial/8250/8250_core.c:serial8250_backup_timeout() {
    ...
	if (!(iir & UART_IIR_NO_INT))
		serial8250_tx_chars(up);

	if (up->port.irq)
		serial_out(up, UART_IER, ier);
}

That drops RTS or arms stop_tx_timer mid-frame and leaves hardware
UART_IER_THRI set while up->ier has it cleared, making the later
serial8250_clear_THRI() here a no-op.

> +	lsr =3D serial_lsr_in(up);
> +	if (lsr =3D=3D 0xff && !(port->flags & UPF_BUGGY_UART))
> +		return -EIO;
> +	if (!uart_lsr_tx_empty(lsr))
> +		return -EBUSY;

[Severity: Medium]
Does comparing serial_lsr_in() against 0xff both miss disconnected 16/32-bit
MMIO ports and falsely fail healthy active ports?

On UPIO_MEM32 ports (including DesignWare 8250), a disconnected bus reads
0xffffffff, which serial_lsr_in() truncates to u16 0xffff rather than 0xff;
likewise, a saved DW_UART_LSR_ADDR_RCVD bit (0x100) turns a raw 0xff read
into 0x1ff.  Both bypass the -EIO check and satisfy uart_lsr_tx_empty().

Conversely, serial_lsr_in() ORs sticky up->lsr_saved_flags (0x1e) with the
live LSR, so an active UART with TX empty (0x60) and an unread error byte in
the RX FIFO (0x81) legitimately produces 0xff and fails with a spurious
-EIO.  A genuine all-ones read also pollutes up->lsr_saved_flags with all
LSR_SAVE_FLAGS bits before returning -EIO.

[ ... ]

> +static int serial8250_prepare_frame(struct uart_port *port)
> +{
> +	struct uart_8250_port *up =3D up_to_u8250p(port);
> +	struct uart_8250_em485 *em485;
> +
> +	if (!(port->rs485.flags & SER_RS485_ENABLED) || !up->em485)
> +		return 0;

[Severity: Medium]
Should serial8250_prepare_frame() check the same capability, FCR, bug, and
break (UART_LCR_SBC) preconditions as serial8250_write_frame() before
asserting RS-485 TX direction?

uart_framed_send() calls prepare_frame() and sleeps for
delay_rts_before_send before calling write_frame().  When a request is going
to be rejected with -EOPNOTSUPP (for example while a break is active via
TIOCSBRK), prepare_frame() still asserts RTS on the shared RS-485 bus for
delay_rts_before_send, and error cleanup in serial8250_finish_frame() then
calls serial8250_clear_and_reinit_fifos(), discarding queued RX FIFO bytes.

> +	guard(uart_port_lock_irqsave)(port);
> +	em485 =3D up->em485;
> +	if (em485->active_timer =3D=3D &em485->stop_tx_timer)
> +		return -EAGAIN;

[Severity: Medium]
Can concurrent port unregistration cause a NULL pointer dereference of
up->em485 in serial8250_prepare_frame() and serial8250_finish_frame()?

Both functions check !up->em485 before acquiring port->lock, then reload
up->em485 under port->lock and immediately dereference em485->active_timer.
serial8250_unregister_port() destroys uart->em485 under port->lock before
uart_remove_one_port() synchronizes on state->port.mutex:

CPU0                              CPU1
serial8250_prepare_frame()
  if (... || !up->em485) // false
                                  serial8250_unregister_port()
                                    lock(&uart->port.lock)
                                    serial8250_em485_destroy()
                                      uart->em485 =3D NULL
                                    unlock(&uart->port.lock)
  guard(uart_port_lock_irqsave)
  em485 =3D up->em485      // NULL
  em485->active_timer             <-- NULL pointer dereference

Checking port->rs485.flags and !up->em485 after acquiring port->lock closes
both the NULL pointer dereference and the unlocked read race.

[Severity: High]
Does uart_framed_begin() calling serial8250_stop_tx() trigger a spurious
__stop_tx_rs485() on every framed transmit on an idle em485 port?

After uart_framed_wait_empty() observes TEMT, uart_framed_begin()
unconditionally calls serial8250_stop_tx() -> __stop_tx().  When up->em485
is present and LSR shows THRE and TEMT, __stop_tx() calls __stop_tx_rs485()
without checking whether em485->tx_stopped is already true.

When delay_rts_after_send is non-zero, this arms stop_tx_timer on an
already-idle port and stalls serial8250_prepare_frame() with -EAGAIN for an
extra delay_rts_after_send before frame 0.  When SER_RS485_RX_DURING_TX is
not set, the resulting rs485_stop_tx() call also runs
serial8250_clear_and_reinit_fifos(), silently flushing unread incoming RX
bytes from the idle half-duplex port before framed TX starts.

> +	if (em485->active_timer || !up->rs485_start_tx || !up->rs485_stop_tx)
> +		return -EBUSY;
> +
> +	/* Settle an already empty ordinary transmission before taking over. */
> +	if (!em485->tx_stopped) {
> +		up->rs485_stop_tx(up, true);
> +		em485->tx_stopped =3D true;
> +	}
> +
> +	em485->tx_stopped =3D false;
> +	up->rs485_start_tx(up, true);

[Severity: High]
Can an unmasked UART_IER_THRI interrupt or UART_BUG_THRE backup timer tear
down em485 RTS right after serial8250_prepare_frame() asserts it?

When an ordinary transmission is still shifting out during
uart_framed_begin(), __stop_tx() returns early without clearing
UART_IER_THRI.  Here, serial8250_prepare_frame() settles !em485->tx_stopped
and calls up->rs485_start_tx(up, true) without calling
serial8250_clear_THRI(up), leaving UART_IER_THRI enabled across the unlocked
delay_rts_before_send sleep.

Any pending THRI, RX, or MSR interrupt entering
serial8250_handle_irq_locked() (or serial8250_backup_timeout() on a
UART_BUG_THRE port even after THRI is cleared) then calls
serial8250_tx_chars() -> serial8250_stop_tx() -> __stop_tx_rs485() because
uart_tx_stopped() is true while framed_tx_active is set.  That either
deasserts RTS before write_frame() transmits or arms stop_tx_timer, which
flushes the TX FIFO mid-frame or trips WARN_ON_ONCE(em485->active_timer) in
serial8250_finish_frame() and wedges TX until close and reopen.

[Severity: High]
Does releasing port->lock here with UART_IER_THRI still enabled allow a
concurrent echo or xchar transmission to corrupt RS-485 direction control?

Because n_tty echo and uart_send_xchar() do not take tty_write_lock or
port.mutex, ordinary output can start between uart_framed_wait_empty() and
uart_framed_begin(), causing __stop_tx() to return early while THRE is clear
with UART_IER_THRI left set:

CPU0                              CPU1
uart_framed_begin()
  framed_tx_active =3D true
  __stop_tx() // THRE clear, returns
uart_framed_wait_empty() // TEMT
serial8250_prepare_frame()
  up->rs485_start_tx() // RTS on
  unlock(&port->lock)
  sleep(before_ns)
                                  serial8250_handle_irq_locked()
                                    (LSR_THRE && IER_THRI)
                                    serial8250_tx_chars()
                                      __stop_tx_rs485()  <-- drops RTS

With delay_rts_after_send =3D=3D 0, RTS is deasserted right before
serial8250_write_frame() writes the frame (which never checks
em485->tx_stopped).  With delay_rts_after_send > 0, stop_tx_timer is armed
mid-frame, either clearing the TX FIFO mid-transmission or causing
serial8250_finish_frame() to fail with -EBUSY and leave framed_tx_active
stuck true until close and reopen.  Calling serial8250_clear_THRI(up) inside
serial8250_prepare_frame() would prevent this window.

[Severity: Medium]
Does em485 TX direction stay stuck asserted across close and reopen if
uart_framed_wait_empty() times out?

When uart_framed_wait_empty() times out after serial8250_prepare_frame()
sets em485->tx_stopped =3D false and calls up->rs485_start_tx(),
uart_framed_send() intentionally skips finish_frame() and relies on closing
and reopening the port to recover.  However, neither
serial8250_do_shutdown(), serial8250_do_startup(), nor
serial8250_do_set_termios() resets em485->tx_stopped or calls
up->rs485_stop_tx(), and serial8250_set_mctrl() returns early whenever
SER_RS485_ENABLED is set.

Because framed TX cleared THRI and never armed stop_tx_timer, RTS remains
asserted in transmit mode while the port is closed and after reopen,
jamming the shared half-duplex RS-485 bus until another TX completes.

[ ... ]

> @@ -3174,6 +3261,9 @@ static const char *serial8250_type(struct uart_port=
 *port)
> =20
>  static const struct uart_ops serial8250_pops =3D {
>  	.tx_empty	=3D serial8250_tx_empty,
> +	.write_frame	=3D serial8250_write_frame,
> +	.prepare_frame	=3D serial8250_prepare_frame,
> +	.finish_frame	=3D serial8250_finish_frame,
>  	.set_mctrl	=3D serial8250_set_mctrl,

[Severity: High]
Can a process holding only an O_RDONLY file descriptor transmit arbitrary
frames on a serial port via TIOCSERWRITEMSG?

Wiring up write_frame() enables TIOCSERWRITEMSG on opted-in 8250 ports, but
tty_ioctl() forwards TIOCSERWRITEMSG to tty->ops->ioctl() without checking
file->f_mode & FMODE_WRITE, and uart_ioctl() in
drivers/tty/serial/serial_core.c has no struct file parameter before calling
uart_write_framed_message().  A local user or sandboxed process with a
read-only TTY descriptor can bypass VFS write permission checks, transmit
arbitrary data onto the wire, and hold tty_write_lock and state->port.mutex
for up to 60 seconds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-submit-ser=
ial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com?part=3D3
