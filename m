Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316531;
	b=X22usfJeVB4zV++ZX+Wo4q7C2Sf8ujx+SiEi0n7nrj/YMmoLe0fR2iSAj6e1gUoNDaxF
	 xUJPw0GrcybTV/3LYIcYspBHYNnsg6GbtfP0Ug9EFehet69OOMImBjIzBP6EZSyF/H4wV
	 PvHlLeWRk8W2vhhXf9txywdbf3x0hzxAwBhJ8b5ayeC0kC+i2tmQ5N45ODLnO3Tglgx7T
	 2abkc6YTEugLgpdhcHGEdYd/Itqiegryb9EBLjMc1Wchk1uLb0i2fROM5Rkf3LrN3SLdR
	 O6ZSyZSBR+4pWOl0coQ2EvdYoZvpnO8MZic3tVjjqAbumqZxvJjLg4BcLgNVsyP3PvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4tFBX/vqh0i4nXbhA7SQ6DGmkiTluTt73BoSje/TSog=;
	b=qYJszTBi3PwZwDdW8NiHm6FcJkUmtZq/6vifVqtWXrDfgypbXF7tjcDs9ZmEtbKfQwuH
	 Wwboyk89sjsLntos2HiSFWiWYOTYLyNUai7rREPoSRNt7NEah8LRiMLCxihZuqs+A+pVC
	 9WZiDOw49NNiyvuBUESFKriPPKE8jBqkRq+En8On6spKw23pAV7CdR40NMxmTHPC7VkHH
	 dmKkXI71H2/TQ9OiFTNHhAz1lvCLucJ+U3/TTva2c4+jHrZ9WafOrh4vsz9Ea3Ey0Tlmo
	 YIZRBQX2dCmwMCErkYpxLdmZZcapfdv9ACFo4HOgr+0qzXA9+6SCHVrE9QOEuE7wD3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqPzcTvE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB09A606A32C
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 06:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqPzcTvE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7339B1F01565;
	Tue, 15 Dec 2026 06:35:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316531;
	bh=4tFBX/vqh0i4nXbhA7SQ6DGmkiTluTt73BoSje/TSog=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aqPzcTvERYwvKpHo2+8NbrjqdgR6G5fPV3lwBnJlwq5jMCJCZjMQVWpcGjYFZjbxX
	 08vPMGcP2aGlZ/XTKDQaT/LJB6MHqNk8kbOXlBEGu9GTpvFd3hbo8rfGIgoLqc4s4x
	 m2jM0n5+c0Rd7FGKZ2bUrj7LamR4wInp5xgRD3oNcYGlB2534EmvspkHlfLYyBlwKc
	 q9AaAaV3sQ6TVqhvntwg7fLtDlRHcwjAxj06tZy2zvZDj6gstLtrI5QURAyUy5gkTZ
	 qOEZL+MGxGau+D8ywjByTXvllZce9JG05ndDmfz4yrISf/faniW/aNAVMDFfgiGAkU
	 Y6DOWZsgjc+Bg==
Message-ID: <sashiko-outbox-270064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] tty: set FMODE_NOWAIT on tty files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261214-nowait-tty-v3-4-cdb54db6d94f@kernel.dk>
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
 <20261214-nowait-tty-v3-4-cdb54db6d94f@kernel.dk>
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
Date: Tue, 15 Dec 2026 06:35:31 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] tty: redirected_tty_write() bypasses VT FMODE_NOWAIT opt-out
- [Medium] tty: n_tty_poll() mismatch with IOCB_NOWAIT causes 128-retry
  spins
- [Medium] vt: NULL pointer dereference in con_open() on in-kernel VT
  open
- [Medium] tty: global FMODE_NOWAIT exposes blocking hardware driver
  write/unthrottle
- [Medium] tty: FMODE_NOWAIT triggers wakeup storm via
  tty_write_unlock()
--

commit 327d20cf05842f06c002b7b0b66779c50a0ab0c7
Author: Jens Axboe <axboe@kernel.dk>

tty: set FMODE_NOWAIT on tty files

This commit sets FMODE_NOWAIT on tty and ptmx files so callers can use
RWF_NOWAIT and io_uring can attempt inline reads and writes without
polling first, while opting out VT consoles in con_open().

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
Can setting FMODE_NOWAIT here and in tty_open() cause a wakeup storm via
tty_write_unlock() when a blocking tty or pty buffer is full?

With FMODE_NOWAIT set, io_uring skips vfs_poll() and enters
iterate_tty_write() directly.  When n_tty_write() returns -EAGAIN on a
full buffer, iterate_tty_write() still exits through tty_write_unlock(),
which unconditionally calls wake_up_interruptible_poll(&tty->write_wait,
EPOLLOUT) even though zero bytes were written.

With two or more IORING_OP_WRITE requests on a full buffer,
io_poll_check_events() sees that EPOLLOUT, skips vfs_poll(), and
re-issues the waiting write.  They ping-pong for APOLL_MAX_RETRY (128)
rounds, repeating copy_from_iter(), before punting to io-wq.

A failed RWF_NOWAIT or io_uring write on a full buffer also delivers
spurious EPOLLOUT CQEs to concurrent IORING_OP_POLL_ADD waiters.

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
Does exposing FMODE_NOWAIT hit readiness mismatches between n_tty_poll()
and IOCB_NOWAIT in n_tty_read() and n_tty_write()?

On the read side, with VMIN > 1 and VTIME > 0 on a blocking tty,
input_available_p() reports EPOLLIN at one byte, while n_tty_read() under
IOCB_NOWAIT returns -EAGAIN until VMIN bytes arrive.

In io_uring this spins through APOLL_MAX_RETRY (128) retry rounds before
punting to io-wq, and poll() with preadv2(..., RWF_NOWAIT) busy-spins.

On the write side, n_tty_poll() reports EPOLLOUT when tty_write_room() > 0
and tty_chars_in_buffer() < WAKEUP_CHARS, while do_output_char() under
O_OPOST (ONLCR or XTABS) needs 2 to 8 bytes.  On small-buffer drivers like
hvc_console, this causes the same retry spin.

[Severity: Medium]
Should FMODE_NOWAIT be opt-in or also cleared by other TTY drivers that
sleep in write or unthrottle?

With FMODE_NOWAIT enabled globally, n_tty_write() and n_tty_read() can
reach sleeping hardware paths under IOCB_NOWAIT: sdio_uart_write() claims
the SDIO host, kobil_write() calls usb_kill_urb() and msleep(24), and
hvc_write() sleeps in hvc_flush().

The unthrottle path in n_tty_read() also blocks in mxuport_unthrottle()
(synchronous usb_control_msg()) and omap_8250_unthrottle() (runtime PM
resume).  As a result, RWF_NOWAIT or inline io_uring I/O on these TTYs
can sleep instead of returning -EOPNOTSUPP or punting to io-wq.

> diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
> index 6a6eb8b2a6dec..96c8809579d3b 100644
> --- a/drivers/tty/vt/vt.c
> +++ b/drivers/tty/vt/vt.c
> @@ -3893,6 +3893,9 @@ static int con_install(struct tty_driver *driver, s=
truct tty_struct *tty)
>  static int con_open(struct tty_struct *tty, struct file *filp)
>  {
>  	/* everything done in install */
> +
> +	/* a write takes the console lock, which can be held for a long time */
> +	filp->f_mode &=3D ~FMODE_NOWAIT;
>  	return 0;
>  }

[Severity: Medium]
Can con_open() be called with a NULL filp and trigger a NULL pointer
dereference?

In-kernel opens can pass a NULL struct file to tty->ops->open().  For
example, spk_ttyio_initialise_ldisc() opens a tty via
tty_kopen_exclusive() and calls tty->ops->open(tty, NULL), which reaches
con_open() when pointed at a VT device such as tty2.

Guarding this with if (filp) would avoid the oops.

[Severity: Medium]
Does redirected_tty_write() bypass this VT opt-out when /dev/console is
redirected to a VT via TIOCCONS?

When the primary /dev/console is a non-VT tty, tty_open() leaves
FMODE_NOWAIT set on it.  If /dev/console is then redirected to a VT file
with TIOCCONS, redirected_tty_write() calls kiocb_clone(&riocb, iocb, p)
and file_tty_write(&riocb, iter) without checking p->f_mode & FMODE_NOWAIT.

A pwritev2(..., RWF_NOWAIT) or inline io_uring write to /dev/console then
reaches do_con_write() and blocks on console_lock().  Returning
-EOPNOTSUPP in redirected_tty_write() when IOCB_NOWAIT is set and the
redirect target lacks FMODE_NOWAIT would preserve the exclusion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-nowait-tty=
-v3-0-cdb54db6d94f@kernel.dk?part=3D4
