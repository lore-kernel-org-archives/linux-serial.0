Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893066;
	b=Twy1Hj0oaFP6r6WFwcbV1f+IAzeAokG4Q2Dqex73uuHjgPnUmz6TEHk+xeNnZMq82Rhg
	 4CfqbBDLUNM/Cf7dcHbNvB0jzQd2uov8qz0aMppbkZVw7gXdgNw5GzHj8uSIIb6nazJJF
	 FffzPujMg2Oa49PEDtZsmZ5JHQ0NlSOfP1kHHlNl++82EWijTAvMHECT4DZT1OXwFdxor
	 3nAMI+o7U9V3H1mKtI9X5pzymqD26gDgoqdKnrF5mg09/J4kOHPqmmqQs3hBUYIGbhXUW
	 15Zz1k+jfGoBQKA7SwEL6sPb2A8VpbzqefbeXY5fGmgrb1H1CXpKhZpdSZJ+P9gkaRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4KESig4jZMrpRueULZ27dhTuNR0CIZiiGONHcKx0Gq8=;
	b=3auXTVq/wvTrYDzM45njQeVesAvb7/eCBxmGHWfXzzyPVZQHLKkLz8ZFlusiERqPZzYM
	 GbX+Vf8IgVyqUM8pbmnlomjaBGNy3JtmQuCVRpYe86NxltNIX91XGayO1uoNuoPw20rYz
	 MXKvIpSdnohaJKr7C04FKkklkKgBRyZjfP/PqTgGg+8PXpmN5B5d5gnmUXEsmmdPgm96W
	 eE7j8inPfeQyW/rVoeyc9vtwUSb3UQ5zJo05vWmjZU9MH8Rd+tK4cFJ8gKW1ElawA6k4n
	 kL0XxDsHf15b2ed9rF6dB+E3Tdpm5sL7HKa2C/yU3NC7Zu/azZg7ReBiGxNtlZFjvJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bt7y8alB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E428B606A331
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 08:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bt7y8alB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC4E81F00A07;
	Thu, 10 Dec 2026 08:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893065;
	bh=4KESig4jZMrpRueULZ27dhTuNR0CIZiiGONHcKx0Gq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bt7y8alBmX0Fe/y/VVZF88KJU5mc1PqSUCasxXzTDh+CjsFELd1C5tGoxEumdG29W
	 LFH2bwEsnpt4p+SIHEt6N5TY35GyUH+n2FnVjIJDk+1KjfKkG3gLotva98faFrK4gU
	 Is+iKBq/ottc7hx0OeDA/vMVORB+JRGQWRtAbuZhQUx71yIAqY8X1doMJLaaF8joah
	 Ll1tZPSSMr3sdQ6KLPaY0mVhZR/BUzx5EWE28/oyV1zvfLzDvPtsy3Bpwpr8XNUVyZ
	 alDzEGOzxRJtVZygmkfUfLc+UHoPbqcUvMEFtLvdvJjbd6fcYNSX5JnwQbI2dloWl7
	 c+FBGDrC7PuCw==
Message-ID: <sashiko-outbox-260593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/6] tty: set FMODE_NOWAIT on tty files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261209-nowait-tty-v2-4-7a3d24c4a141@kernel.dk>
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
 <20261209-nowait-tty-v2-4-7a3d24c4a141@kernel.dk>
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
Date: Thu, 10 Dec 2026 08:57:45 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] tty: missing smp_mb() before waitqueue_active() in
  n_tty_read()
- [Medium] tty: n_tty_read() unlock wakeup misses pktstatus and
  TTY_OTHER_CLOSED
- [Medium] tty: FMODE_NOWAIT triggers 128-round wakeup storm via
  tty_write_unlock()
- [Medium] tty: n_tty_poll() reports EPOLLIN while atomic_read_lock is
  held
- [Medium] tty: tty_open() sets FMODE_NOWAIT on VT ttys that sleep on
  console_lock()
--

commit 515f479c60e1eb69f72deeb53e6e1427b85c4d94
Author: Jens Axboe <axboe@kernel.dk>

tty: set FMODE_NOWAIT on tty files

This commit sets FMODE_NOWAIT in ptmx_open() and tty_open() so callers
can use RWF_NOWAIT and io_uring can attempt inline reads and writes
without polling first.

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
Can exposing IOCB_NOWAIT on PTYs strand a concurrent reader on
tty->read_wait when a peer close or TIOCPKT status event arrives while
another reader drains the last buffered data?

When n_tty_read() unlocks ldata->atomic_read_lock, it only wakes
tty->read_wait if input_available_p(tty, 1) is true, and passes only
EPOLLIN | EPOLLRDNORM:

drivers/tty/n_tty.c:n_tty_read() {
    ...
	mutex_unlock(&ldata->atomic_read_lock);

	if (waitqueue_active(&tty->read_wait) && input_available_p(tty, 1))
		wake_up_interruptible_poll(&tty->read_wait,
					   EPOLLIN | EPOLLRDNORM);
    ...
}

If pty_close() sets TTY_OTHER_CLOSED while reader 1 drains read_buf,
reader 2 can miss the one-time wakeup:

CPU0 (reader 1)                   CPU1 (reader 2 / peer)
n_tty_read()
  mutex_lock(&atomic_read_lock)
  drains last bytes from read_buf
                                  pty_close()
                                    set_bit(TTY_OTHER_CLOSED, ...)
                                    wake_up_interruptible(&read_wait)
                                  n_tty_read(IOCB_NOWAIT)
                                    mutex_trylock() -> -EAGAIN
                                    sleeps on tty->read_wait
  mutex_unlock(&atomic_read_lock)
  input_available_p() =3D=3D 0        <-- no wakeup, reader 2 hangs

The same happens in TIOCPKT mode when reader 1 breaks out of its loop
without consuming pktstatus because it already copied data, leaving
input_available_p() false.  Waking only with EPOLLIN | EPOLLRDNORM also
omits EPOLLPRI and EPOLLHUP for waiters filtering on those events.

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
Does n_tty_read() need wq_has_sleeper() after
mutex_unlock(&ldata->atomic_read_lock) to avoid a lost wakeup on
weakly-ordered architectures?

Setting FMODE_NOWAIT exposes blocking tty and pty files to concurrent
IOCB_NOWAIT readers (such as io_uring IORING_OP_READ_MULTISHOT or
epoll(EPOLLET) with preadv2(RWF_NOWAIT)) contending on atomic_read_lock.
On the uncontended fast path, mutex_unlock() calls
atomic_long_try_cmpxchg_release() in __mutex_unlock_fast(), which only
provides release ordering, so waitqueue_active(&tty->read_wait) can
reorder ahead of the unlock store:

CPU0 (reader 1, input remains)    CPU1 (reader 2)
n_tty_read()
  waitqueue_active() -> false
                                  n_tty_poll()
                                    adds to tty->read_wait
                                  n_tty_read(IOCB_NOWAIT)
                                    mutex_trylock() -> -EAGAIN
                                    sleeps on tty->read_wait
  mutex_unlock(&atomic_read_lock)
  skips wake_up_interruptible_poll()  <-- lost wakeup

Reader 2 can hang indefinitely even though unread data remains in
read_buf and atomic_read_lock is free.  Using
wq_has_sleeper(&tty->read_wait) inserts the required smp_mb() before
waitqueue_active().

[Severity: Medium]
Will setting FMODE_NOWAIT cause pipelined io_uring writes to a full tty
or pty buffer to ping-pong through 128 retry rounds before falling back
to io-wq?

With FMODE_NOWAIT set, io_uring skips its pre-issue vfs_poll() check and
enters iterate_tty_write() directly even when the buffer is full.
iterate_tty_write() copies up to a chunk (2 KB, or 64 KB with
TTY_NO_WRITE_SPLIT) via copy_from_iter(), gets -EAGAIN from
n_tty_write(), and still exits through tty_write_unlock().

tty_write_unlock() unconditionally calls
wake_up_interruptible_poll(&tty->write_wait, EPOLLOUT).  When two or
more IORING_OP_WRITE requests are in flight on a full buffer, each
failed attempt wakes the armed peer with EPOLLOUT, so
io_poll_check_events() skips vfs_poll() and immediately re-issues
io_write().

The requests ping-pong until APOLL_MAX_RETRY (128) is exhausted,
repeating copy_from_iter() and lock contention on every round and
emitting spurious EPOLLOUT wakeups to concurrent pollers before punting
to io-wq.  Suppressing the wakeup in tty_write_unlock() when the buffer
is still full would avoid the storm.

[Severity: Medium]
Can n_tty_poll() cause a busy-spin now that blocking ttys accept
RWF_NOWAIT and inline io_uring reads, since it reports EPOLLIN while
ldata->atomic_read_lock is held?

n_tty_poll() checks !tty_is_writelocked(tty) before setting EPOLLOUT,
but sets EPOLLIN | EPOLLRDNORM whenever input_available_p(tty, 1) is
true without checking mutex_is_locked(&ldata->atomic_read_lock).
Meanwhile, n_tty_read() holds atomic_read_lock across copy_to_iter() for
reads larger than 64 bytes and returns -EAGAIN under IOCB_NOWAIT if
mutex_trylock() fails.

A userspace poll()/epoll() loop using preadv2(RWF_NOWAIT) will busy-spin
at 100% CPU while another reader holds atomic_read_lock and unread data
remains.  A single-shot io_uring IORING_OP_READ repeats the
n_tty_read(-EAGAIN) -> n_tty_poll(EPOLLIN) cycle 127 times, allocating
and freeing apoll->double_poll on every retry until APOLL_MAX_RETRY is
exhausted and it punts to io-wq.

[Severity: Medium]
Should tty_open() avoid setting FMODE_NOWAIT on VT and VT-backed console
devices (/dev/ttyN, /dev/tty0, /dev/console) whose write path sleeps on
console_lock()?

Both tty_fops and console_fops use tty_open(), and con_open() does not
clear FMODE_NOWAIT.  Unlike drivers whose write() callback cannot sleep,
con_write() acquires the global console_lock() semaphore in both
do_con_write() and con_flush_chars().

With FMODE_NOWAIT set, pwritev2(RWF_NOWAIT) and inline io_uring writes
to a VT can block on a contended console_sem and synchronously flush
pending legacy printk records in console_unlock() instead of returning
-EOPNOTSUPP or -EAGAIN.  Clearing FMODE_NOWAIT in con_open() would keep
VT writes out of the non-blocking path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-tty=
-v2-0-7a3d24c4a141@kernel.dk?part=3D4
