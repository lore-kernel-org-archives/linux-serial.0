Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709810;
	b=iBBW+YlXJFOKueo9LRjH/FQSGUgVUcNk+/NNflkZvN3I2Ue0wCpuUHzbMLnoOLgt6yoS
	 dV/zlLz8141c0iol0TeaNQU8e+eynKdkGRuG/EDeOwg/9SHgsuClUJXqfTqL7QZlI6f8W
	 curPBk0mzSfpxRGzBvI73iGkmAEIkLOO6KHGFrJxBYwrkHx7bwRaa5yV2nlV3LqvRldHy
	 AyQPy+VX/7KmlWDFdi3m/z7aWiLewaBleHERyWT7YkfYM55JVKOBm+r+d+GZcpFFAh1RQ
	 XRZ+4WiiJLNwsnzua7w1GxOd+OILkpAtvaz/mHMR+j0iwkHJTqOJXAbKvNXlw2Scx0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vchkfKXLO8FCb5fDVig/pa9PXUkIUyPVwB+ohhvVIS4=;
	b=rXEL9OSDZ7QnkJVPHEu1C1KDjEw4dy2Fb2/c3mMdQbuw2Tbx1NBQefwm9JX9ZynO0nMj
	 PJaNnqbQhTYbH12Rnh9zv1whsuZiWX9u72X4Obr8ZSQNMy64s7hBPnVveAQ9jBWq916KY
	 LUDT29iu+OcI3YZ6gdyWs6z4gqNjMzAYuO06bFgn5CxPY+2Mbb3LHJ5lhubcyDRsjuRcf
	 10p6HMfkuoN//so5g0unn4mqDFPpIRYnN7xYHfQNVX9dbKltu9xh/2p7PacNZkTAdIIEP
	 ELXf7txQiXX+ey3MpyJZ39NhgnG5a79HrPJ1/N5+T/+qVjH6TkPFTUXmfP0zeXdrelQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ipvn/O/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A17606A333
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 06:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ipvn/O/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534C21F00A06;
	Tue,  8 Dec 2026 06:03:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709810;
	bh=vchkfKXLO8FCb5fDVig/pa9PXUkIUyPVwB+ohhvVIS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ipvn/O/UE34q64hM6nF2R56jIn+6h+CxuA3SjKYkMO8xrKZgr6oZ14V/LSjoyQQ3+
	 DWHm/nO2qeLcfGwQCTKUaobRvvmeRyOWiND/kOUlPuE28V2slmsi7QXPvt9RIxdZ9j
	 x0mvvGEidaI3jba7p7ZxurflBZdwolVKRQybuUVgrSmwcDBGS3STLiz9Z42A/a9IYz
	 zC2z6veS03n0qFYyUrB1Z9pXnfja+I75WgJvYRe1YIXv7e+g1iyvn3rZUkxhLcytyN
	 d+FGGqtzkOolz6rhKvgh10QxSh3mTxo5yk4hV2q3ZL8mzF6Cr3Yzq1lDkjSq6Y/bp9
	 nTRxGEKBGu2BQ==
Message-ID: <sashiko-outbox-255842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] tty: set FMODE_NOWAIT on tty files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261207-nowait-tty-v1-4-ecbf614149f9@kernel.dk>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-4-ecbf614149f9@kernel.dk>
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
Date: Tue, 08 Dec 2026 06:03:29 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] tty: FMODE_NOWAIT breaks VMIN > 1, VTIME =3D=3D 0 reads via
  io_uring
- [Medium] tty: n_tty_read() skip_flush TOCTOU with TTY_OTHER_CLOSED
  loses pty data
- [Medium] tty: n_tty_read() termios_rwsem drop causes stalls on
  concurrent flush
- [Medium] tty: n_tty_read() returns 0 without flush when timeout=3D0 and
  IOCB_NOWAIT
- [Medium] tty: missing read_wait wakeup and poll lock check for
  atomic_read_lock
- [Medium] tty: n_tty_poll() flush defeats n_tty_read() IOCB_NOWAIT
  skip_flush
- [Low] tty: commit message inaccurately claims io_uring punted all tty
  I/O to io-wq
--

commit 9f06bc19a62d6a737c52f37c396e0acda56cdc37
Author: Jens Axboe <axboe@kernel.dk>

tty: set FMODE_NOWAIT on tty files

This commit sets FMODE_NOWAIT on tty and pty files in tty_open() and
ptmx_open() so callers can use RWF_NOWAIT and io_uring can issue inline
non-blocking reads and writes.

> With the read and write paths honoring IOCB_NOWAIT, allow callers to
> use it. This lets RWF_NOWAIT through, and io_uring can attempt tty
> reads and writes inline and rely on poll for retries, rather than
> punting every one of them to io-wq.

[Severity: Low]
Is the commit message accurate in saying io_uring previously punted every
tty read and write to io-wq?

tty_fops, console_fops, and ptmx_fops already set .poll =3D tty_poll, so
io_file_supports_nowait() fell back to vfs_poll() and attempted ready
requests inline, while io_queue_async() armed async poll via
io_arm_poll_handler() on -EAGAIN rather than punting every request to
io-wq.  Setting FMODE_NOWAIT skips that upfront vfs_poll() check, allows
RWF_NOWAIT, and permits multishot poll arming without O_NONBLOCK.

> diff --git a/drivers/tty/pty.c b/drivers/tty/pty.c
> index 9a37008c4e91d..97224474c2e7e 100644
> --- a/drivers/tty/pty.c
> +++ b/drivers/tty/pty.c
> @@ -770,6 +770,7 @@ static int ptmx_open(struct inode *inode, struct file=
 *filp)
>  	int index;
> =20
>  	nonseekable_open(inode, filp);
> +	filp->f_mode |=3D FMODE_NOWAIT;
> =20
>  	/* We refuse fsnotify events on ptmx, since it's a shared resource */
>  	file_set_fsnotify_mode(filp, FMODE_NONOTIFY);

[Severity: Medium]
Can enabling FMODE_NOWAIT here expose a TOCTOU race in n_tty_read() that
drops unread final output from a closing pty peer?

With IOCB_NOWAIT set, n_tty_read() sets skip_flush and skips
tty_buffer_flush_work(tty->port) while TTY_OTHER_CLOSED is clear.  It then
re-checks TTY_OTHER_CLOSED before calling n_tty_wait_for_input(), which
checks TTY_OTHER_CLOSED again without synchronization against pty_close():

CPU0                                CPU1
n_tty_read()                        pty_write() -> queues port->buf.work
  skip_flush =3D true
  test_bit(TTY_OTHER_CLOSED) =3D=3D 0
                                    pty_close()
                                      set_bit(TTY_OTHER_CLOSED, ...)
  n_tty_wait_for_input()
    test_bit(TTY_OTHER_CLOSED) =3D=3D 1
    return -EIO                     <-- returns -EIO without flushing

If pty_close() sets TTY_OTHER_CLOSED in that window, n_tty_read() exits
with -EIO and never flushes pending flip-buffer data.  Retrying the loop
when skip_flush is true and n_tty_wait_for_input() returns -EIO would
close the window.

> diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
> index 76ecc1a441770..fe57b63485599 100644
> --- a/drivers/tty/tty_io.c
> +++ b/drivers/tty/tty_io.c
> @@ -2047,6 +2047,7 @@ static int tty_open(struct inode *inode, struct fil=
e *filp)
>  	unsigned saved_flags =3D filp->f_flags;
> =20
>  	nonseekable_open(inode, filp);
> +	filp->f_mode |=3D FMODE_NOWAIT;
> =20
>  retry_open:
>  	retval =3D tty_alloc_file(filp);

[Severity: Medium]
Does setting FMODE_NOWAIT regress blocking io_uring reads on non-canonical
ttys and ptys configured with VMIN > 1 and VTIME =3D=3D 0?

Previously, io_file_supports_nowait() called n_tty_poll() ->
input_available_p(tty, 1), which required MIN_CHAR(tty) bytes before
reporting EPOLLIN.  With FMODE_NOWAIT set, __io_read() skips vfs_poll()
and calls n_tty_read() directly with IOCB_NOWAIT.

Inside n_tty_read(), input_available_p(tty, 0) checks for only 1 byte, so
copy_from_read_buf() consumes 1..VMIN-1 bytes into kbuf, then
n_tty_wait_for_input() returns -EAGAIN under IOCB_NOWAIT, and n_tty_read()
completes with a short read below VMIN.  Even when 0 bytes are buffered
initially, the first arriving byte wakes tty->read_wait with EPOLLIN and
reissues n_tty_read() with IOCB_NOWAIT, producing the same short read.

[Severity: Medium]
Can n_tty_read() return a spurious 0 without flushing flip-buffer work on
non-canonical VMIN =3D=3D 0, VTIME =3D=3D 0 reads under IOCB_NOWAIT?

In that mode, n_tty_read() sets timeout =3D 0.  With FMODE_NOWAIT bypassing
n_tty_poll(), when input_available_p(tty, 0) is false because peer data is
still queued in port->buf.work, n_tty_read() sets skip_flush =3D true and
skips tty_buffer_flush_work(tty->port).  n_tty_wait_for_input() then hits
the zero-timeout check before the non-blocking check:

drivers/tty/n_tty.c:n_tty_wait_for_input() {
    ...
	if (!*timeout)
		return 0;
	if (tty_io_nonblock(tty, iocb))
		return -EAGAIN;
    ...
}

Instead of flushing or returning -EAGAIN to arm poll, n_tty_read() returns
0 while peer data sits in the flip buffer, which also causes
io_read_mshot() to treat it as EOF and terminate IORING_OP_READ_MULTISHOT
without IORING_CQE_F_MORE.

[Severity: Medium]
Does n_tty_poll() still block in tty_buffer_flush_work() under
ctx->uring_lock when n_tty_read() skips the flush for IOCB_NOWAIT?

When flip-buffer work is pending after a peer write, __io_read() calls
n_tty_read() with IOCB_NOWAIT, skips tty_buffer_flush_work(tty->port), and
returns -EAGAIN.  io_queue_async() immediately calls io_arm_poll_handler()
-> n_tty_poll() while still holding ctx->uring_lock; n_tty_poll() registers
on both read_wait and write_wait (allocating double_poll), then calls
tty_buffer_flush_work(tty->port) synchronously and returns EPOLLIN.

That defeats the non-blocking skip_flush optimization from commit "tty:
honor IOCB_NOWAIT like O_NONBLOCK on read and write" and adds an extra
-EAGAIN bounce, double_poll allocation, waitqueue churn, and a second
n_tty_read() pass compared to calling vfs_poll() once upfront.

[Severity: Medium]
Can concurrent readers on a blocking tty or pty hang an
IORING_OP_READ_MULTISHOT request when n_tty_read() contends on
ldata->atomic_read_lock?

With FMODE_NOWAIT set, IOCB_NOWAIT causes n_tty_read() to fail
mutex_trylock(&ldata->atomic_read_lock) with -EAGAIN even on blocking fds.
Unlike the write path, n_tty_poll() does not check whether
atomic_read_lock is held before reporting EPOLLIN, and n_tty_read() does
not wake tty->read_wait after mutex_unlock(&ldata->atomic_read_lock):

CPU0 (Reader 1)                     CPU1 (Reader 2, multishot)
n_tty_read()
  mutex_lock(&atomic_read_lock)
  ...                               io_poll_check_events()
                                      io_read_mshot() -> n_tty_read()
                                        mutex_trylock() fails -> -EAGAIN
                                      returns IOU_POLL_NO_ACTION
  /* unread data remains */         /* parked on tty->read_wait */
  mutex_unlock(&atomic_read_lock)   <-- no wakeup; hangs until new input

For single-shot IORING_OP_READ, n_tty_poll() keeps returning EPOLLIN while
atomic_read_lock is held, spinning through up to APOLL_MAX_RETRY (128)
poll and task_work retries before falling back to io-wq.

[Severity: Medium]
Can dropping tty->termios_rwsem around intermediate copy_to_iter() calls in
n_tty_read() (from commit "tty: turn the line discipline read op into a
read_iter") cause a blocking read larger than 64 bytes to stall after a
concurrent TCIFLUSH?

When a read exceeds 64 bytes, n_tty_read() drops termios_rwsem to call
copy_to_iter(), advancing copied to 64, and then re-acquires it:

CPU0                                CPU1
n_tty_read()
  up_read(&tty->termios_rwsem)
  copy_to_iter(...) /* copied=3D64 */
                                    ioctl(TCFLSH, TCIFLUSH)
                                      n_tty_flush_buffer()
                                        /* empties ldata->read_buf */
  down_read(&tty->termios_rwsem)
  !input_available_p(tty, 0)
  n_tty_wait_for_input()            <-- stalls despite copied >=3D minimum

Because the loop does not break when copied already satisfies minimum, the
read blocks for new input and splices post-flush data onto the pre-flush
prefix.  A concurrent tcsetattr() switching from non-canonical VMIN > 64
to canonical mode in the same window also leaves minimum stale, preventing
the loop from breaking at canonical EOL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nowait-tty=
-v1-0-ecbf614149f9@kernel.dk?part=3D4
