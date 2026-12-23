Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999531;
	b=aSspjcLViXf3uLJjslD5qXtEgoLMUD5v4NkJ+NKLnqtOKyorBVncfH43MFMW7R8vI/VN
	 FoFguoAO2hkgjiGVukId5Q7hZLdm9KU6CEIhZlAWOZrsRN5WSpGUzLzcRPAKP7auKAv35
	 nANv0ekqClkSW08ofvl8crE0N6EU1PcCw8lAflfF1dUwnR0Euwu1j/GsqBFZaZxlH4r9d
	 5FHeAiyrnkb8UrbKjfj7Aio3DPGkHH+7quEjy1uxNiDUqAZucCHL+GnhmLmkB/SOT0tQN
	 mh7Bpym3vuR9C2Q91NAhZUentxK8ccbq5Svrdekv+vvi7+ZdbiXAPSsySdNsv+ZVGDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=caqJrbna2e7QkZSXyrXhdlzKzRxy9hjisghG3TeVPzI=;
	b=sw0RkgqGCk50Z4yqFphe7cXB2x6weSb5kt9WMtefB+Agwlwixy7E2M1Ltt4zCz0z9VWo
	 YnhIQTNjVDZ+teznHsl17awzziO8TsvK3WQ9BDWmM2L+kfFuWHtNHSzof5YUUzAL5fP95
	 kauma9dXGGuw3aAI0vRAo8ldRM5LWG1WuYWB6jTXNFeoZx8S3V1djLA1fxSV6xdfZ5u3r
	 t9YaxP5v5Xtrv/F8kNZs4YM7wy6lN5+poP1pgnr7NLm3fPth4iAffqz7dIrHxTg3jlSJx
	 +VjMWV7A74fzEC/eNtzSIm7ON9qjT7MrCvf3MrAzj+RwChShPwBSxnzQ+9fVytw1FAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S25YfFWw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F21E606A33B
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 04:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S25YfFWw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 685C11F000E7;
	Wed, 23 Dec 2026 04:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999531;
	bh=caqJrbna2e7QkZSXyrXhdlzKzRxy9hjisghG3TeVPzI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S25YfFWw/dCX+7VEo975IeJqmFNVBqpFy6hyyUz8/GxEIe0cDXRXP5nAKVZ/VI21x
	 2/2ztq9lOFvA6YifluwtDr8hnCGhRldtB6H8tJjCawOYBXQgXl+0Ontw3teDSNWcYa
	 9ku6E8uIVo01HRZxWVXVEvtVNJSm2FkMBCTotJ92YxIM4ezuvN6J3CuvaCe3zNpe/9
	 kQqIC2J3XHy9iSNVYmuiwaSPlEChsXcdYgGynWAlAcNXcwXFT1OtEb9Tdb4361ojQm
	 DJjN0ltDl3SNvlv6lq35KotABnkMUWeB+w/6sNX4wQI+0hbM2x022oby4RRmWpFL2i
	 s5cjZme8V8uYg==
Message-ID: <sashiko-outbox-285471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 21/26] serial: 8250_dw: defer divisor and LCR writes
 across DMA recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-21-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-21-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:18:51 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] serial: 8250_dw: silent TX byte drop with stuck DLAB on
  non-DMA ports
- [Medium] serial: 8250_dw: dw8250_wait_rx_idle() skips BUSY poll on
  non-DMA ports
- [Medium] serial: 8250_dw: dw8250_shutdown() clears dlab_stuck with
  DLAB still set
- [Medium] serial: 8250_dw: clearing dlab_stuck leaves hardware UART_IER
  masked
- [Medium] serial: 8250_dw: unlocked flag clears in dw8250_shutdown()
  race console
- [Medium] serial: 8250_dw: unreset restore_delay latch and 100ms
  deferred divisor stall
- [Medium] serial: 8250_dw: 50us polling burst under port.mutex in
  dw8250_wait_rx_idle()
- [Low] serial: 8250_dw: Fixes trailer cites refactoring commit
  cdcea058e510
--

commit c0a4fe278f406bca2dc9860113389e3395cf49fa
Author: James Hilliard <james.hilliard1@gmail.com>

> serial: 8250_dw: defer divisor and LCR writes across DMA recovery
>
> On DesignWare UARTs, writing LCR or the divisor latch while USR_BUSY
> is set is ignored, and clearing the FIFO to recover LCR while RX or TX
> DMA owns it corrupts transfers. Spinning on BUSY under port.lock under
> continuous RX can also stall atomic callbacks indefinitely.
>
> Defer failed divisor and LCR updates and replay them from DMA
> completion hooks and a freezable delayed worker once both directions
> permit safe register access. Keep THR and IER writes blocked while
> DLAB remains stuck (clearing dlab_stuck in dw8250_idle_exit() once
> LCR_DLAB reads back clear), serialize MCR updates with loopback
> isolation, sample BUSY once in atomic context and drop port.lock under
> the tty mutex in dw8250_restore_work() to wait for RX idle.
>
> Allow dw8250_restore_work() to finish a pending divisor while TX DMA
> is paused even when termios_pending is also set, preserving
> termios_pending so completion replays it once TX resumes. Cancel
> queued retries once both writes succeed and on shutdown, and add
> dw8250_finish_rx_dma() for device-flow-controlled RX.
>
> Fixes: cdcea058e510 ("serial: 8250_dw: Avoid serial_outx code duplicate w=
ith new dw8250_check_lcr()")
> Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> Cc: "Ilpo J=C3=A4rvinen" <ilpo.jarvinen@linux.intel.com>
> Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

[Severity: Low]
Does the Fixes trailer point to the right commit?

Commit cdcea058e510 ("serial: 8250_dw: Avoid serial_outx code duplicate with
new dw8250_check_lcr()") was a pure code-reuse refactoring with no function=
al
change.  The dw8250_idle_enter()/dw8250_idle_exit() sequence,
dw8250_set_divisor(), and the DMA/BUSY handling being fixed here were
introduced by a7b9ce39fbe4 ("serial: 8250_dw: Ensure BUSY is deasserted").

Should this instead be:

  Fixes: a7b9ce39fbe4 ("serial: 8250_dw: Ensure BUSY is deasserted")

> diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/=
8250_dw.c
> index 3ea67e2e3b25e..1ea4b36f693b2 100644
> --- a/drivers/tty/serial/8250/8250_dw.c
> +++ b/drivers/tty/serial/8250/8250_dw.c

[ ... ]

> @@ -212,38 +245,250 @@ static int dw8250_idle_enter(struct uart_port *p)

[ ... ]

> +	/* The first attempt can fail after the setter has paused TX. */
> +	if (d->data.dma.divisor_pending || d->dlab_stuck ||
> +	    serial8250_rx_dma_recovering(up) ||
> +	    (dw8250_dma_active(up) &&
> +	     (up->dma->setting_termios || serial8250_tx_dma_stopping(up->dma)))=
) {
> +		d->quot =3D quot;
> +		d->quot_frac =3D quot_frac;
> +		d->data.dma.divisor_pending =3D true;
> +		serial8250_clear_THRI(up);
> +		/* A paused descriptor or stuck DLAB need not generate another callbac=
k. */
> +		if ((d->data.dma.setting_termios || d->dlab_stuck) &&
> +		    !IS_ERR_OR_NULL(READ_ONCE(d->data.uport)) && !up->tx_shutdown)
> +			queue_delayed_work(system_freezable_wq, &d->restore_work,
> +					   msecs_to_jiffies(100));
> +	}

[Severity: Medium]
Can this silently drop TX bytes on non-DMA ports when DLAB is stuck?

When up->dma is NULL (such as on consoles, sunxi, or platforms without DMA
channels), serial8250_start_tx() and serial8250_tx_chars() do not see
d->data.dma.divisor_pending because both guard it with up->dma.  If userspa=
ce
writes data before restore_work runs, serial8250_tx_chars() (for example via
UART_BUG_TXEN or serial8250_backup_timeout()) can dequeue bytes from xmit_f=
ifo
and write them to UART_TX, where dw8250_can_skip_reg_write() silently disca=
rds
each write while d->dlab_stuck and UART_LCR_DLAB are set.

[ ... ]

> +static bool dw8250_wait_rx_idle(struct uart_8250_port *up, bool worker)
>  {
>  	struct uart_port *p =3D &up->port;
>  	struct dw8250_data *d =3D to_dw8250_data(p->private_data);
> +	unsigned int usr_reg =3D d->pdata ? d->pdata->usr_reg : DW_UART_USR;
> +	u32 usr;
> +
> +	if (d->uart_16550_compatible)
> +		return true;
> +
> +	if (worker && dw8250_dma_active(up) && up->dma->setting_termios) {

[Severity: Medium]
Does gating the poll on dw8250_dma_active(up) break stuck-DLAB recovery on
non-DMA ports?

dw8250_restore(up, true) enables UART_MCR_LOOP in dw8250_idle_enter(p, true)
and relies on dw8250_wait_rx_idle() to wait out the in-flight RX frame.  On
non-DMA ports, dw8250_dma_active(up) is false, so dw8250_wait_rx_idle()
immediately samples DW_UART_USR_BUSY and exits loopback without waiting.
Under continuous RX, every retry fails and leaves UART_LCR_DLAB stuck and
hardware UART_IER masked at 0 until RX stops or the port shuts down.

> +		/* frame_time is the new setting. Allow 12 old bits at 50 baud. */
> +		unsigned int us =3D max(250000U, DIV_ROUND_UP(p->frame_time, NSEC_PER_=
USEC));
> +
> +		lockdep_assert_held(&p->state->port.mutex);
> +		d->waiting_rx =3D true;
> +		uart_port_unlock_irq(p);
> +		read_poll_timeout(serial_port_in, usr, !(usr & DW_UART_USR_BUSY),
> +				  50, us, false, p, usr_reg);

[Severity: Medium]
Can this 50us poll over a 250ms+ timeout generate a burst of timer wakeups
while holding port.mutex?

read_poll_timeout() with sleep_us =3D 50 runs usleep_range(13, 50) on each
iteration, producing 5,000 to 19,000 hrtimer wakeups over 250ms when
DW_UART_USR_BUSY stays asserted at low baud.  Because dw8250_restore_work()
holds up->port.state->port.mutex and dma->setting_termios across this wait,
concurrent open, close, hangup, and termios operations on the port are also
stalled for the full window.  Scaling the sleep interval with frame_time
would avoid the wakeup storm.

[ ... ]

> +static void dw8250_queue_restore(struct dw8250_data *d)
> +{
> +	unsigned long delay =3D d->restore_delay ?: msecs_to_jiffies(100);
> +
> +	if (IS_ERR_OR_NULL(READ_ONCE(d->data.uport)))
> +		return;
> +	if (queue_delayed_work(system_freezable_wq, &d->restore_work, delay))
> +		d->restore_delay =3D min(delay * 2, 2UL * HZ);
> +}

[Severity: Medium]
Can restore_delay stay latched at up to 2 seconds after a synchronous
dw8250_set_divisor() clears divisor_pending?

When a later synchronous dw8250_set_divisor() succeeds, it clears
divisor_pending without cancelling d->restore_work or resetting
d->restore_delay.  When the leftover work runs, dw8250_restore() returns
early before reaching d->restore_delay =3D 0, so the next deferred update
starts with the stale backed-off delay.

Separately, the hardcoded 100ms initial delay here and in
dw8250_set_divisor() stalls paused TX DMA for at least 100ms even at high
baud rates where a single frame takes microseconds.

[ ... ]

> @@ -265,16 +510,24 @@ static void dw8250_check_lcr(struct uart_port *p, u=
nsigned int offset, u32 value
>  	lcr =3D serial_port_in(p, UART_LCR);
> =20
>  	/* Make sure LCR write wasn't ignored */
> -	if ((value & ~UART_LCR_SPAR) =3D=3D (lcr & ~UART_LCR_SPAR))
> +	if ((value & ~UART_LCR_SPAR) =3D=3D (lcr & ~UART_LCR_SPAR)) {
> +		if (d->dlab_stuck && !d->in_idle && !(lcr & UART_LCR_DLAB))
> +			d->dlab_stuck =3D false;
>  		return;
> +	}

[Severity: Medium]
Does clearing d->dlab_stuck here leave hardware UART_IER masked at 0?

When dw8250_write_divisor() sets d->dlab_stuck, dw8250_idle_exit() skips
restoring hardware UART_IER from up->ier.  In serial8250_do_set_termios(),
serial8250_set_fcr() immediately writes UART_LCR with no subsequent UART_IER
write; if BUSY has cleared by then, dw8250_check_lcr() clears d->dlab_stuck
and returns without writing up->ier back to hardware.  The same happens in
dw8250_can_skip_reg_write() on a UART_TX write once DLAB reads clear.

Hardware UART_IER then stays 0 until restore_work completes an idle cycle (=
or
indefinitely if TX is stalled behind CTS flow control while UART_IER_MSI is
masked), starving RX and modem-status interrupts.

[ ... ]

> @@ -694,7 +975,13 @@ static void dw8250_shutdown(struct uart_port *port)
>  {
>  	struct dw8250_data *d =3D to_dw8250_data(port->private_data);
> =20
> +	/* tx_shutdown prevents the DMA callbacks from queuing another replay. =
*/
> +	cancel_delayed_work_sync(&d->restore_work);
> +	d->restore_delay =3D 0;
>  	serial8250_do_shutdown(port);
> +	d->data.dma.divisor_pending =3D false;
> +	d->lcr_pending =3D false;

[Severity: Medium]
Can these unlocked clears race with concurrent kernel console writes?

lcr_pending and dlab_stuck share the same unsigned int bitfield word in
struct dw8250_data, and all other accesses to them and divisor_pending are
serialized by port->lock.  On a console-attached port, closing the TTY runs
dw8250_shutdown() under only tty_port.mutex while console output runs under
port->lock:

CPU0                              CPU1
dw8250_shutdown()
  /* holds only port.mutex */
                                  univ8250_console_write_thread()
                                    lock(&port->lock)
                                    serial8250_console_write()
                                      dw8250_can_skip_reg_write()
                                        d->dlab_stuck =3D false;
  d->lcr_pending =3D false;         <-- data race on shared bitfield word
  d->dlab_stuck =3D false;

A concurrent serial8250_console_restore() also updates divisor_pending and
dlab_stuck under port->lock.  Wrapping these clears in
scoped_guard(uart_port_lock_irqsave, port) would synchronize them.

> +	d->dlab_stuck =3D false;

[Severity: Medium]
Can this clear d->dlab_stuck while hardware UART_LCR_DLAB is still set?

If shutdown runs while d->dlab_stuck is true, cancel_delayed_work_sync()
prevents restore_work from clearing DLAB, and serial8250_do_shutdown() only
clears UART_LCR_SBC via read-modify-write, leaving UART_LCR_DLAB asserted in
hardware.  Clearing d->dlab_stuck without first clearing hardware DLAB lets
subsequent console output write characters into UART_DLL and clear UART_DLM,
and lets serial8250_THRE_test() on the next open overwrite UART_DLM before
serial8250_initialize() clears DLAB.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D21
