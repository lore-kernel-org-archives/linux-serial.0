Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761225;
	b=ngZqsyloVWEjYI8kJACRVNnA3EU6ldxLa9vqKmxqjky+Lc+PG7NlCUw2UOIzX2Wu/3Ku
	 hEjVVpuU/NLCli8hHkNh20bFGJszgXWf20CCY/jLzN++HDaIOpnygBgwT+0FQgkf0T5ZX
	 z/HDMCJf9Rf7zjoEgjqQk7WG2b4oRKCKegwXpK/kfrpnarHJ2sY6Qerjrmfwyb3CbJF8O
	 9VIPGAUXh/N1uMypowTg/T18K/Stw+M6iX/fkYCSZNklDjMTGsw7LaZbNg8yLtCcOrw0A
	 DBimf5WR5aXr3es2zxLCdd/zvkXOIJZawKAe21hwdMxD8okkqdwLFA3JzVXYi0jyx5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761225;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4SBIQ9FZuATTI9RVwYbs3Fyx6s202RhcwxchP74rsm8=;
	b=VULs2MiNoV1SBO7nqbdJDGS7THZPVC58CJoPOcR9OFgtx3TgfRABoQHXB/z6H3LOWgN4
	 hbTzEJTqc86bDilQKlP3PS2MC7KCRHaYIlsTAuQD/z4hjEVILYSztbJNiPWEZRIqd6J7V
	 HJ6Y9Mj7cFSswvHqeyaLQt5SRB6PwL9dDkmHLb47Anrkb5QSw/oYqBR2JbX2pQr0wr+Q8
	 AAuPvrQTnpYD0WwZhVft2N9W3/4BLcPG3ID6VXJ9TquOgsj9MaqGSloXMuQGKlwiBy8rp
	 duLI2W+C/Xp9qEcc5ZUEDFHyrAqU6VwxpPFE+jXf7pCnkxcmxMww0NeaQmOAfRVm8WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDoQ9PC8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47F3606A31D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 20:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDoQ9PC8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23AED1F0092B;
	Tue,  8 Dec 2026 20:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761225;
	bh=4SBIQ9FZuATTI9RVwYbs3Fyx6s202RhcwxchP74rsm8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cDoQ9PC8jeu9wVdftW82fd/mLp4/z6HhkaqB+8nhEijrCOquXJYXwVt+rygRwVv8N
	 2rbKNWHyvuHBBkfThem0lGtXi40uQfbHej2SV9HPrwoibtcGXTAGLV3BBT2qXCxVdX
	 tMuIxfJDq6zfidzR7GCcaYyi1CxQ5REdeFgWCaUWN+d75aJKZ9B/a2jC5WqiH/nWFl
	 kF+ixwVqtZsGlFP+9wb2FelqbC03IelTEHwQsoFGbMQpudT30Wm7FWvYNoSGMuHvdq
	 DwAtFOJNQEALSR5HpVmk5evkmNNxosUPVbJ7sL+NX+MQLqmZ/Vf0S26A2yYiivFrKd
	 1t4puIQZ2SKbA==
Message-ID: <sashiko-outbox-257407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] serial: core: submit framed messages with io_uring
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-7-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
 <20261208-submit-serial-framed-tx-v1-v1-7-07c7754dbdee@gmail.com>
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
Date: Tue, 08 Dec 2026 20:20:24 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] serial: uart_uring_cmd() omits FMODE_WRITE check on
  TIOCSERWRITEMSG
- [Medium] serial: uart_uring_cmd() omits upfront tty_io_error() check
- [Medium] serial: uart_uring_cmd() punts slow TTY writes to bounded
  io-wq pool
- [Medium] serial: uart_uring_cmd() skips resetting progress fields on
  TOSTOP error
--

commit 69a212b7df1f756bd840988dcb43390215520d3e
Author: James Hilliard <james.hilliard1@gmail.com>

serial: core: submit framed messages with io_uring

This commit adds uart_uring_cmd() to uart_ops so TIOCSERWRITEMSG framed
transmits can be submitted via IORING_OP_URING_CMD, applying TOSTOP job
control on the nonblocking pass before punting execution to an io-wq worker.

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index 3098a70855e7d..1662da3032f11 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> @@ -1628,6 +1631,39 @@ static int uart_write_framed_message(struct tty_st=
ruct *tty,
>  	return ret;
>  }
> =20
> +#ifdef CONFIG_IO_URING
> +static int uart_uring_cmd(struct tty_struct *tty, struct io_uring_cmd *c=
md,
> +			  unsigned int issue_flags)
> +{
> +	const struct io_uring_sqe *sqe =3D cmd->sqe;
> +	int ret;
> +
> +	if (cmd->cmd_op !=3D TIOCSERWRITEMSG)
> +		return -EOPNOTSUPP;

[Severity: High]
Should uart_uring_cmd() verify that cmd->file was opened with FMODE_WRITE?

Neither io_uring_cmd() nor tty_uring_cmd() checks FMODE_WRITE before calling
into the driver. Without a !(cmd->file->f_mode & FMODE_WRITE) check returni=
ng
-EBADF, a process holding an O_RDONLY descriptor to a serial TTY can transm=
it
framed data over the UART even though write() and IORING_OP_WRITE reject it.

> +	if (READ_ONCE(sqe->ioprio) || READ_ONCE(sqe->__pad1) ||
> +	    READ_ONCE(sqe->len) || READ_ONCE(sqe->uring_cmd_flags) ||
> +	    READ_ONCE(sqe->buf_index) || READ_ONCE(sqe->file_index) ||
> +	    READ_ONCE(sqe->addr3) || READ_ONCE(sqe->__pad2[0]))
> +		return -EINVAL;

[Severity: Medium]
Is an upfront tty_io_error(tty) check missing here before running job contr=
ol
or punting to io-wq?

Both uart_ioctl() and file_tty_write() return -EIO immediately when
TTY_IO_ERROR is set. Without that check, a background process group with
TOSTOP set gets SIGTTOU and -EINTR instead of -EIO, while other callers punt
to io-wq and copy payload data before uart_framed_run() notices the error.

> +	/*
> +	 * Apply job control on the nonblocking issue, which normally runs in
> +	 * the submitting task, then run the message from an io-wq worker.
> +	 * Cancellation interrupts a running worker as a signal would.
> +	 */
> +	if (issue_flags & IO_URING_F_NONBLOCK) {
> +		ret =3D L_TOSTOP(tty) ? tty_check_change(tty) : 0;
> +		if (ret)
> +			return ret =3D=3D -ERESTARTSYS ? -EINTR : ret;

[Severity: Medium]
Can this early return leave stale completed_transfers and completed_bytes in
the userspace struct serial_ioc_message?

In the ioctl path, uart_write_framed_message() validates the header and wri=
tes
zeroed progress fields back even when tty_check_change() fails. Because -EI=
NTR
is also returned on mid-message interruption, a caller reusing the struct s=
ees
stale non-zero counts and cannot tell that zero frames were sent.

> +		return -EAGAIN;
> +	}
> +
> +	ret =3D uart_write_framed_message(tty,
> +					u64_to_user_ptr(READ_ONCE(sqe->addr)));
> +	return ret =3D=3D -ERESTARTSYS ? -EINTR : ret;

[Severity: Medium]
Does unconditionally returning -EAGAIN here punt long-blocking serial writes
onto the task's bounded io-wq worker pool?

IORING_OP_URING_CMD lacks unbound_nonreg_file in io_issue_defs, so
io_prep_async_work() schedules character-device commands onto IO_WQ_ACCT_BO=
UND
without per-inode hashing.

Bounded concurrency is capped at min(ctx->sq_entries, 4 * num_online_cpus()=
),
so a few pipelined messages sleeping up to 60s each can pin every bounded
worker and starve regular file and block I/O in the same task.

Without IO_WQ_WORK_UNBOUND, io-wq teardown in io_worker_handle_work() also
cannot cancel queued requests via IO_WQ_WORK_CANCEL and still enters
uart_write_framed_message() for each one.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-submit-ser=
ial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com?part=3D7
