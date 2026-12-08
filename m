Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754588;
	b=qtjwwIjYcIQQlhQIFh8dFL1463B+zfLIlM+oNHQ8lgHDhzkzJfMW1i8+RfljtI/+w+db
	 HOlBSuKVTm7/Gu1djqdWLPekhIrfGOeaMXB4QZ38h1mk6YWx/wUJ7LcFx6aCbBrqOby5f
	 TtWVFJYRgbhsjj6K0lT9JXCiAk7YFZXQlJ/aQH/w7EKctGRWRSa6DVr++dGNAFPcKcDSL
	 lM81mmPHFXn+qldiwplXu+FTATfsbxZg55tXkySbzmR3O/n9XGfYvR/yD2yEuieBotoI9
	 ukJP2HbGuBLfLmYEwXdXtGRLCpfKjx75+FYZO23I0dq2adn4YdoyrrfZ2hy8/KHr90Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UsEGv8JGnU3YZOJ74lGiVD5L02PMpGUcdxJretmTkOw=;
	b=knTpP6hi5+wd9o3RkB4q8rWQgBalg4BQDa0H1uDsG07gr1Om5m4YBdpKgDNSL+GIHLJP
	 ajHrDGgxKyG1OFY+0pMEn3mQ8K7EMLqYr0MES96twxKjXKoObU1FYGdKPZm44SmnCjED2
	 5oT0RDuUO8J03Y4El/SjmQGaHPzAjBYUbNxSCFFa2ePeu5tLtrVP7ey/6zM/yEsDuQsI7
	 u4xoQGDmNqTa/6k75IDC2YwhcMrOZfh1fpv9tgaHoehopK16UsEvr7QgUl84RF0SRNU6j
	 td+aDyWBU+7MjNrYZAGqI/FEtSpjef1AyErdt8lIKN1Z239/QyOsT6HvC8v4igsRIMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOSZj4vr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4442B606A31D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 18:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOSZj4vr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4EFD1F0092B;
	Tue,  8 Dec 2026 18:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754587;
	bh=UsEGv8JGnU3YZOJ74lGiVD5L02PMpGUcdxJretmTkOw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BOSZj4vrxLq9C+clOfU8pvGj90QXZppT2F3ZAlUdDr/5RznLOjEQ7edtGaXfJr3g6
	 CwtfoSnqdr/BG6JzapewiElSWmLs+X1kUfbo9Q5t1O+evb51jAstpCDEk6MP2SeXmR
	 KmenejcRA7hSCj5YmMNbZ1GcythNnGgUmBs8W8cynk0Zc3fqY1sG9xAuRLnf7UsANb
	 ZjlVwrR4quvqGt6Lr78KK4sorxnvV3EfCphZaPh+jfoEbpLrxhA+3J6rOMURCvN+hK
	 GC1YsKreKqsbYh0908O/pNoKwHPiSq1BL3o3OFPRP89XvQZ32hncrKmq2jKEVEn45s
	 9EAsSBERYkUAw==
Message-ID: <sashiko-outbox-257253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] serial: core: add atomic framed transmit execution
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-2-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
 <20261208-submit-serial-framed-tx-v1-v1-2-07c7754dbdee@gmail.com>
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
Date: Tue, 08 Dec 2026 18:29:47 +0000

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] serial: core: up to 62s TASK_UNINTERRUPTIBLE waits in
  uart_framed_send()
- [High] serial: core: TIOCSERWRITEMSG missing FMODE_WRITE check on
  O_RDONLY fd
- [Medium] serial: core: false -ETIMEDOUT after final transfer in
  uart_framed_send()
- [Medium] serial: core: RS-485 pre-send delay ignores deadline in
  uart_framed_send()
- [Medium] serial: core: fixed 1s TEMT slack in uart_framed_send()
  wedges long frames
- [Medium] serial: core: holding TTY and port locks across 60s framed
  transmit waits
- [Medium] serial: core: order-4 kmalloc via memdup_array_user() in
  framed TX
- [Medium] serial: core: framed_tx_active lockout bypassed on resume and
  CTS changes
- [Medium] serial: core: recovery close() stalls when framed_tx_active
  is stuck true
- [Medium] serial: core: uart_framed_wait_empty() polls xmit_fifo with
  high-rate hrtimers
- [Medium] serial: core: uart_framed_send() busy-spins up to tens of ms
  without resched
- [Medium] serial: double-counted wire_ns in uart_framed_send() deadline
  check
- [Low] serial: core: uart_framed_send() restarts ioctl after
  finish_frame() failure
- [Low] serial: core: uart_get_framed_caps() mishandles detached or
  hung-up ports
--

commit 45f6a3429d769d0dc4bf47f39bb47de417f8dc04
Author: James Hilliard <james.hilliard1@gmail.com>

serial: core: add atomic framed transmit execution

This commit implements the TIOCGSERMSGCAPS and TIOCSERWRITEMSG ioctls in
serial core to execute an atomic sequence of UART frames separated by
post-TEMT guard and start-to-boundary intervals.  It also adds optional
write_frame(), prepare_frame(), and finish_frame() uart_ops callbacks and
exports tty_write_lock() and tty_write_unlock().

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index 98c78e2c7e875..3098a70855e7d 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> @@ -1057,6 +1078,556 @@ static int uart_set_info_user(struct tty_struct *=
tty, struct serial_struct *ss)

[ ... ]

> +static int uart_framed_copy_transfers(struct uart_framed_message *messag=
e)
> +{
> +	unsigned int count =3D message->header.transfer_count;
> +	struct serial_ioc_transfer *transfers;
> +	size_t total =3D 0;
> +	unsigned int i;
> +	u8 *buf;
> +
> +	transfers =3D memdup_array_user(u64_to_user_ptr(message->header.transfe=
rs),
> +				      count, sizeof(*transfers));

[Severity: Medium]
Can memdup_array_user() trigger order-4 allocation failures here?

With UART_MSG_MAX_TRANSFERS set to 1024 and sizeof(*transfers) at 48 bytes,
this requests up to 48 KiB of physically contiguous memory while holding
tty->ldisc_sem and tty->atomic_write_lock, exceeding PAGE_ALLOC_COSTLY_ORDER
on 4 KiB page systems and risking -ENOMEM or direct reclaim stalls under
fragmentation.

Since message->transfers is only read by the CPU, switching to
vmemdup_array_user() and kvfree() in uart_framed_message_free() would match
message->tx_buf.

[ ... ]

> +static int uart_framed_sleep_until(ktime_t expires, bool interruptible)
> +{
> +	for (;;) {
> +		s64 remaining_ns =3D ktime_to_ns(ktime_sub(expires, ktime_get()));
> +
> +		if (remaining_ns <=3D 0)
> +			return 0;
> +		if (interruptible && signal_pending(current))
> +			return -ERESTARTSYS;
> +
> +		if (remaining_ns <=3D UART_MSG_BUSY_WAIT_NS) {
> +			ndelay(remaining_ns);
> +			continue;
> +		}

[Severity: Medium]
Can a multi-frame message on a fast UART busy-spin for tens of milliseconds
without yielding?

At 1 Mbps or faster (frame_time <=3D 10 us), uart_framed_wait_empty() sets
poll_ns <=3D UART_MSG_BUSY_WAIT_NS during its 50 us fast-poll window, so sh=
ort
1-byte transfers with guard_ns <=3D 10 us stay inside this ndelay() path for
the wire wait, TEMT polling, and guard interval.  Because uart_framed_send()
loops up to 1024 transfers with no cond_resched(), a single ioctl can spin
uninterrupted for 20 to 70 ms on CONFIG_PREEMPT_NONE or
CONFIG_PREEMPT_VOLUNTARY kernels, delaying RCU grace periods and scheduling.

[ ... ]

> +static int uart_framed_software_empty(struct uart_port *uport)
> +{
> +	guard(uart_port_lock_irqsave)(uport);
> +
> +	if (uart_tx_stopped(uport))
> +		return -EBUSY;
> +	if (!uport->x_char && kfifo_is_empty(&uport->state->port.xmit_fifo))
> +		return 1;
> +
> +	uport->ops->start_tx(uport);
> +	return 0;
> +}
> +
> +static int uart_framed_wait_empty(struct uart_port *uport, ktime_t deadl=
ine,
> +				  bool include_software, bool interruptible)
> +{
> +	ktime_t fast_poll_end =3D ktime_add_ns(ktime_get(),
> +					    UART_MSG_FAST_POLL_NS);
> +
> +	for (;;) {
> +		int software_empty =3D 1;
> +		s64 remaining_ns;
> +		u64 min_poll_ns;
> +		u64 poll_ns;
> +		ktime_t now;
> +
> +		if (include_software)
> +			software_empty =3D uart_framed_software_empty(uport);
> +		if (software_empty < 0)
> +			return software_empty;
> +		if (software_empty &&
> +		    (uport->ops->tx_empty(uport) & TIOCSER_TEMT))
> +			return 0;
> +
> +		now =3D ktime_get();
> +		remaining_ns =3D ktime_to_ns(ktime_sub(deadline, now));
> +		if (remaining_ns <=3D 0)
> +			return -ETIMEDOUT;
> +
> +		min_poll_ns =3D !include_software &&
> +			      ktime_before(now, fast_poll_end) ? 1 :
> +			      UART_MSG_FAST_POLL_NS;
> +		poll_ns =3D clamp_t(u64, uport->frame_time,
> +				  min_poll_ns, UART_MSG_MAX_POLL_NS);
> +		if (uart_framed_sleep_until(ktime_add_ns(now,
> +							 min_t(u64, poll_ns,
> +							       remaining_ns)),
> +					    interruptible))
> +			return -ERESTARTSYS;
> +	}
> +}

[Severity: Medium]
Why does draining xmit_fifo poll at single-character intervals with
zero-slack hrtimers?

When TIOCSERWRITEMSG runs after ordinary writes, uart_framed_wait_empty()
ignores the queued byte count and wakes every 50 us to 1 ms via
schedule_hrtimeout().  Draining a full 4 KiB xmit_fifo at 115200 baud
triggers roughly 4096 hrtimer interrupts, IRQ-disabling uport->lock
acquisitions contending with the UART ISR, and redundant ops->start_tx()
calls.  Waiting on tty->write_wait or scaling the sleep by kfifo_len() would
avoid the polling storm.

[ ... ]

> +static void uart_framed_end(struct uart_port *uport, bool safe_boundary)
> +{
> +	guard(uart_port_lock_irqsave)(uport);
> +
> +	/*
> +	 * Keep the port exclusively owned if the transmitter failed to reach a
> +	 * physical boundary. Closing and reopening the port performs recovery;
> +	 * allowing normal output here could append it to an incomplete frame.
> +	 */
> +	if (!safe_boundary)
> +		return;

[Severity: Medium]
Is the framed_tx_active lockout bypassed on suspend/resume and CTS changes?

When a failed boundary leaves framed_tx_active set until close and reopen,
uart_resume_port() calls ops->startup() directly (skipping
uart_port_startup()) and unconditionally invokes ops->start_tx() without
checking framed_tx_active.  Similarly, uart_handle_cts_change() and
uart_change_line_settings() call ops->start_tx() or ops->stop_tx() without
checking framed_tx_active.

On 8250 DMA ports, serial8250_start_tx() takes a runtime PM reference and
asserts RS-485 RTS before serial8250_tx_dma() bails out on
uart_tx_stopped(), leaking the runtime PM reference and leaving RTS
asserted.

[Severity: Medium]
Will closing the port to recover from a stuck framed_tx_active stall for
closing_wait?

While framed_tx_active stays true, normal writes and N_TTY echo still queue
bytes into state->port.xmit_fifo that can never drain.  When the last fd is
closed, tty_port_close_start() only flushes for tty->flow.tco_stopped and
then calls tty_wait_until_sent(tty, port->closing_wait) while holding
tty_lock(tty), hanging for 30 seconds by default (or indefinitely if
closing_wait is 0).

[ ... ]

> +	for (i =3D 0; i < message->header.transfer_count; i++) {
> +		const struct serial_ioc_transfer *transfer =3D
> +			&message->transfers[i];
> +		const u8 *buf =3D message->tx_buf +
> +				message->header.completed_bytes;
> +		u64 wire_ns =3D (u64)uport->frame_time * transfer->len;
> +		u64 frame_ns =3D wire_ns + max3(transfer->guard_ns, after_ns,
> +					      transfer->min_interval_ns);

[Severity: Medium]
Does frame_ns double-count wire_ns against min_interval_ns?

When write_frame() populates *start at submission time (such as PIO ports),
min_interval_ns is measured from start rather than after TEMT, so the actual
transfer duration is max(wire_ns + max(guard_ns, after_ns),
min_interval_ns).  Adding wire_ns on top of min_interval_ns and using
frame_ns as a hard pre-send deadline check rejects valid explicit-timeout
requests with -ETIMEDOUT or aborts multi-frame messages mid-sequence even
when plenty of time remains before deadline.

[ ... ]

> +		ret =3D uart_framed_prepare_frame(uport, deadline);
> +		if (ret)
> +			break;
> +
> +		ret =3D uart_framed_sleep_until(ktime_add_ns(ktime_get(),
> +							   before_ns), true);
> +		if (!ret && ktime_after(ktime_add_ns(ktime_get(), frame_ns),
> +					deadline))
> +			ret =3D -ETIMEDOUT;

[Severity: Medium]
Should before_ns + frame_ns be checked against deadline before calling
uart_framed_prepare_frame()?

As written, when less than before_ns + frame_ns remains before deadline,
this asserts RS-485 TX direction control and sleeps the full
delay_rts_before_send (up to 100 ms) past deadline before returning
-ETIMEDOUT without sending any bytes, spuriously keying the half-duplex bus.

[ ... ]

> +		if (ret) {
> +			if (uart_framed_finish_frame(uport))
> +				*safe_boundary =3D false;
> +			break;
> +		}

[Severity: Low]
If a signal interrupts the before_ns sleep on transfer 0 and
uart_framed_finish_frame() fails, does this return -ERESTARTSYS on a wedged
port?

The finish_frame() error is discarded while *safe_boundary becomes false,
and the post-loop check only converts -ERESTARTSYS to -EINTR when
completed_transfers is non-zero.  With SA_RESTART, the kernel restarts
TIOCSERWRITEMSG onto the now-locked-out port and fails with -EBUSY instead
of reporting the finish_frame() failure.

> +
> +		/* A started frame always reaches its safe boundary before return. */
> +		estimate =3D ktime_add_ns(start ?: ktime_get(), wire_ns);
> +		uart_framed_sleep_until(estimate, false);
> +		ret =3D uart_framed_wait_empty(uport,
> +					     ktime_add_ns(estimate,
> +							  UART_MSG_SLACK_NS),
> +					     false, false);
> +		if (ret) {
> +			*safe_boundary =3D false;
> +			break;
> +		}

[Severity: Medium]
Is a fixed 1-second UART_MSG_SLACK_NS too tight for long frames with normal
baud-rate tolerance?

A long transfer near UART_MSG_MAX_TIMEOUT_NS (for example 256 bytes at B50,
or a 4 KiB DMA frame at B1200) takes 34 to 51 seconds on the wire, where a
normal 2-3.5% slower clock divisor adds over 1 second beyond the nominal
estimate.  Timing out here sets *safe_boundary =3D false, skips finish_fram=
e()
(leaving RS-485 RTS asserted), and wedges normal TX until reopen even when
the caller's deadline has not expired.

[Severity: High]
Can a single slow frame put the caller into TASK_UNINTERRUPTIBLE for up to
62 seconds while holding TTY and port locks?

Once write_frame() succeeds, uart_framed_sleep_until() and
uart_framed_wait_empty() sleep uninterruptibly for wire_ns plus slack,
after_ns, and guard_ns while holding tty->ldisc_sem, tty->atomic_write_lock,
tty->termios_rwsem, and state->port.mutex.  An unprivileged user with port
access can configure a low baud rate such as B50 and trigger a non-killable
wait that exceeds the 20-second task freezer timeout (failing system
suspend), stalls port hot-unplug on global port_mutex, and can trigger
hung-task warnings.

[ ... ]

> +		message->header.completed_transfers++;
> +		message->header.completed_bytes +=3D transfer->len;
> +		if (ktime_after(boundary, deadline))
> +			return -ETIMEDOUT;
> +	}
> +
> +	if (i =3D=3D message->header.transfer_count)
> +		return message->total_bytes;

[Severity: Medium]
Should this deadline check be skipped on the final transfer?

When normal baud tolerance or TEMT polling jitter pushes the last frame's
boundary past deadline by even 1 ns, this returns -ETIMEDOUT even though all
transfers, bytes, finish_frame() calls, and post-frame guard intervals have
finished, which can mislead callers into retrying a completed message.
Guarding the check with i + 1 < message->header.transfer_count avoids the
false timeout.

[ ... ]

> +	scoped_guard(mutex, &state->port.mutex) {
> +		uport =3D uart_port_check(state);
> +		if (!uport || !uart_framed_supported(uport))
> +			return -EOPNOTSUPP;

[Severity: Low]
Should !uport return -EIO here and also re-check tty_io_error(tty) under
state->port.mutex?

Conflating !uport with !uart_framed_supported(uport) reports -EOPNOTSUPP on
a detached port, and checking tty_io_error(tty) only unlocked in
uart_ioctl() lets a concurrent hangup return 0 instead of -EIO, unlike
uart_framed_run() and the main uart_ioctl() path.

[ ... ]

> +static int uart_framed_run(struct tty_struct *tty,
> +			   struct uart_framed_message *message)
> +{
> +	struct uart_state *state =3D tty->driver_data;
> +	struct uart_port *uport;
> +	int ret;
> +
> +	ACQUIRE(rwsem_read_intr, termios)(&tty->termios_rwsem);
> +	if (ACQUIRE_ERR(rwsem_read_intr, &termios))
> +		return -ERESTARTSYS;
> +	ACQUIRE(mutex_intr, port_lock)(&state->port.mutex);
> +	if (ACQUIRE_ERR(mutex_intr, &port_lock))
> +		return -ERESTARTSYS;

[ ... ]

> +static int uart_framed_write(struct tty_struct *tty,
> +			     struct uart_framed_message *message)
> +{
> +	struct tty_ldisc *ld;
> +	int ret;
> +
> +	ld =3D tty_ldisc_ref_wait(tty);
> +	if (!ld)
> +		return -EIO;
> +	if (ld->ops->num !=3D N_TTY) {
> +		tty_ldisc_deref(ld);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	ret =3D tty_write_lock(tty, false);

[Severity: Medium]
Is it safe to hold tty->ldisc_sem, tty->atomic_write_lock,
tty->termios_rwsem, and state->port.mutex continuously across up to 60
seconds of framed transmit waits?

While tty->termios_rwsem is held for read, any concurrent writer (such as
TIOCINQ or TCSETS) queues behind it and causes rwsem writer-fairness to
stall n_tty_receive_buf_common() and n_tty_read(), dropping incoming RX
bytes.  Holding port->mutex and ldisc_sem for that long also stalls
uart_hangup() on system_wq and blocks serial_core_unregister_port() while it
holds global port_mutex across all serial ports.

[ ... ]

> @@ -1598,6 +2169,10 @@ uart_ioctl(struct tty_struct *tty, unsigned int cm=
d, unsigned long arg)
> =20
>  	if (tty_io_error(tty))
>  		return -EIO;
> +	if (cmd =3D=3D TIOCGSERMSGCAPS)
> +		return uart_get_framed_caps(state, uarg);
> +	if (cmd =3D=3D TIOCSERWRITEMSG)
> +		return uart_write_framed_message(tty, uarg);

[Severity: High]
Does TIOCSERWRITEMSG allow an O_RDONLY file descriptor to transmit on the
wire?

vfs_ioctl() does not enforce FMODE_WRITE from ioctl direction bits, and
tty_ioctl() forwards TIOCSERWRITEMSG to tty->ops->ioctl() without checking
file->f_mode & FMODE_WRITE or passing struct file * down to uart_ioctl().
An unprivileged process with only a read-only fd can therefore transmit up
to 1 MiB of arbitrary data and hold the port's write and termios locks for
up to 60 seconds.

In addition, uart_framed_write() acquires tty->ldisc_sem and
tty->atomic_write_lock and faults user memory in
uart_framed_copy_transfers() before uart_framed_preflight() checks
uart_framed_supported() or console status, so an O_RDONLY holder can also
stall writers on non-framed ports or readable consoles via a slow FUSE or
userfaultfd mapping.  Checking !(file->f_mode & FMODE_WRITE) in tty_ioctl()
(as tioccons() does, returning -EBADF) would close this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-submit-ser=
ial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com?part=3D2
