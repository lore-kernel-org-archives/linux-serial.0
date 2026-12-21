Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829355;
	b=BM6bT9thEEuTbRqy8CoterVoLnl54pYDaCqpW06ozwDsLYRepqrtf4dTvNAX9LxmR5YE
	 fIqLUFs78f4HumdJgP4y+eSdU1/zCdxPQKvGvvkleZMQlQ+NR1qwDBJUsQxh9v5buW3BU
	 hJGra1AqfehH8+NwHlwFzvtBbCCA2GB5igOTaLPP3AqhZ+q5OPU2fQ+sBdIvecW3qvT6T
	 Sn5RjleHUpIsw/zfFeAGXATKI94lnGd7rqxxocCyzNZvDK/hNEl3DWbmZu1lmie3K+pmC
	 7jLxZLcnWD1iyFdIhTIDmbygM7oy7Q5XhLnpOJEiTN0p2LbcGAwwYUDQ0/ZD8rNaK8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C2X0DWHLturLO5xA0LSsh5KseF+21EesthSyWnpsAcg=;
	b=zz34fuzZWy4twArEz8CbpLyE3w9l+8BNxSWoM0i278SyB0SLPrnL/tPDFKuNG1xPByDh
	 ayhITAe8LzSodsGdVWh1orrS8DVyxF+r9MjvuxxPiORUnwfuQ2zkDur7CIj5KQgyeCT2r
	 koWr+1OQR3elb3NJO0lJCu5vn61funmGzVSVZxtirr5NnRo1jwU7j6JcGLTwOFv33PWKU
	 2eOWywZUWiHPtOlENOKyUWH2ujfso64ZGdF9lKKsrc0ulacXCY5JfWN5A7rnya82695ut
	 P+SE6C0wKDuGQYyss6NN1UhRAPyaP0tKcCnj3daU0VvtOpGpPoaM3rwcrNCldxKr9CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUTOEgWz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8FB606A31A
	for <linux-serial@vger.kernel.org>; Mon, 21 Dec 2026 05:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUTOEgWz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D71671F000D9;
	Mon, 21 Dec 2026 05:02:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797829355;
	bh=C2X0DWHLturLO5xA0LSsh5KseF+21EesthSyWnpsAcg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NUTOEgWzqG7vyC1nsFUTMxtvbLzo7dkUCvpfLv0UI8x7k7qmv1ckgKQSRnsQjbq3Y
	 AdKZgEv6CGCPbw18QycfA3xB+h/hpPdpdP8fU1dhPVPCg4XldAvGc8YirAjhNKkFSz
	 +Cw8/afztOr+ciITzPNd+4+68cjEACgOfAinROVmD9zrGsNXZImfpya6+/lS0z9S9C
	 xVsUFx6c4SyGFAs72VEqRT+v5NUOzcz/idi2aK0iopJUfPq4U+0A3+qqnSfxObd/kr
	 4TQ26mynxE3laGk0FkGZX2K3Gpz5dxdWtp0rNLcqABuJkfLnV9LXqUd9AzgeRyakMq
	 ZDKhAAI2PGiLQ==
Message-ID: <sashiko-outbox-280946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: pty: Handle flip buffer allocation failures
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhuangzhuang Wang" <2509741240@qq.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261221-ptyfix-v1-1-ee768ff319d1@qq.com>
References: <20261221-ptyfix-v1-1-ee768ff319d1@qq.com>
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
Date: Mon, 21 Dec 2026 05:02:34 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] tty: pty: negative -ENOMEM from pty_write() causes OOB reads in
  SLIP/SLCAN
- [High] tty: pty: TOCTOU race in pty_write() post-hoc
  tty_buffer_space_avail() check
- [Medium] tty: n_tty: unchecked ops->write() return in do_output_char()
  XTABS path
- [Medium] tty: pty: partial flip-buffer write on OOM silently drops
  bytes in n_tty
- [Medium] tty: n_tty: -1 no-room sentinel collides with -EPERM driver
  write errors
- [Medium] tty: n_tty: do_output_char() mutates column state before
  write error check
--

commit bff836e12116e2bda796399daa5ed358beeae4b8
Author: Zhuangzhuang Wang <2509741240@qq.com>

tty: pty: Handle flip buffer allocation failures

This commit makes pty_write() return -ENOMEM when nothing is queued despite
available flip buffer space, and updates do_output_char(), process_output(),
and n_tty_write() to propagate negative driver errors on the OPOST
single-character output path.

> diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
> index e6a0f5b40d0a5..350c6cab4fdea 100644
> --- a/drivers/tty/n_tty.c
> +++ b/drivers/tty/n_tty.c

[ ... ]

> @@ -415,7 +415,9 @@ static int do_output_char(u8 c, struct tty_struct *tt=
y, int space)
>  			if (space < 2)
>  				return -1;
>  			ldata->canon_column =3D ldata->column =3D 0;
> -			tty->ops->write(tty, "\r\n", 2);
> +			res =3D tty->ops->write(tty, "\r\n", 2);
> +			if (res < 0)
> +				return res;
>  			return 2;
>  		}
>  		ldata->canon_column =3D ldata->column;

[Severity: Medium]
Can a partial write on flip buffer allocation failure still silently drop
the trailing '\n' here?

When the peer's tail flip buffer has 1 byte remaining and
tty_buffer_alloc() fails, __tty_buffer_request_room() returns left (1)
instead of 0.  pty_write() then sees a non-zero count and returns 1 rather
than -ENOMEM, so do_output_char() treats res =3D=3D 1 as full success and
returns 2, delivering only '\r' and dropping '\n'.  The same partial-write
drop happens for XTABS expansion when fewer than spaces bytes remain.

> @@ -456,7 +458,9 @@ static int do_output_char(u8 c, struct tty_struct *tt=
y, int space)
>  		break;
>  	}
> =20
> -	tty_put_char(tty, c);
> +	res =3D tty_put_char(tty, c);
> +	if (res < 0)
> +		return res;
>  	return 1;
>  }

[Severity: Medium]
Was the third driver write in do_output_char() missed in the XTABS tab
expansion path?

In the case '\t' branch when O_TABDLY(tty) =3D=3D XTABS, do_output_char()
still ignores the return value of tty->ops->write(tty, "        ", spaces)
and unconditionally returns spaces.  Because process_output_block() always
stops before '\t', tabs with OPOST and XTABS enabled are still silently
dropped when pty_write() returns -ENOMEM.

[Severity: Medium]
Does do_output_char() leave ldata->column and ldata->canon_column updated
when tty->ops->write() or tty_put_char() fails?

Both fields are modified before the driver write is attempted and are not
restored on error.  When pty_write() returns -ENOMEM, __process_echoes()
leaves the character queued and retries it on the next flush, applying the
column update a second time; the same happens when n_tty_write() retries
on -EAGAIN, desynchronizing subsequent tab expansion and ONOCR handling.

[ ... ]

> @@ -2374,8 +2381,14 @@ static ssize_t n_tty_write(struct tty_struct *tty,=
 struct file *file,
>  				nr -=3D num;
>  				if (nr =3D=3D 0)
>  					break;
> -				if (process_output(*b, tty) < 0)
> -					break;
> +				res =3D process_output(*b, tty);
> +				if (res < 0) {
> +					/* no room: wait and retry the character */
> +					if (res =3D=3D -1 || res =3D=3D -EAGAIN)
> +						break;
> +					retval =3D res;
> +					goto break_out;
> +				}
>  				b++; nr--;
>  			}
>  			if (tty->ops->flush_chars)

[Severity: Medium]
Does overloading -1 as the "no room" sentinel collide with -EPERM from a
tty driver?

Because -EPERM is -1, a driver returning -EPERM from .write() (for example
cdc-acm's acm_tty_write() -> usb_hcd_submit_urb() when an URB is poisoned)
is misclassified here as retryable "no room", so blocking writes sleep in
wait_woken() and non-blocking writes get -EAGAIN instead of -EPERM.
Returning -EAGAIN or -ENOSPC for no room in do_output_char() would avoid
the collision.

In addition, the if (res =3D=3D -1) branch in process_output() is redundant=
 with
return min(res, 0), and do_output_char()'s kernel-doc still states that it
only returns the byte count or -1.

> diff --git a/drivers/tty/pty.c b/drivers/tty/pty.c
> index 9a37008c4e91d..5981596a29e29 100644
> --- a/drivers/tty/pty.c
> +++ b/drivers/tty/pty.c
> @@ -113,7 +113,17 @@ static ssize_t pty_write(struct tty_struct *tty, con=
st u8 *buf, size_t c)
>  	if (tty->flow.stopped || !c)
>  		return 0;
> =20
> -	return tty_insert_flip_string_and_push_buffer(to->port, buf, c);
> +	c =3D tty_insert_flip_string_and_push_buffer(to->port, buf, c);
> +	/*
> +	 * Nothing was queued even though the flip buffer has room left: the
> +	 * allocation of a new buffer failed.  A full buffer is drained later
> +	 * and that wakes the writer, but nothing retries a failed allocation,
> +	 * so report it instead of leaving the writer blocked forever.
> +	 */
> +	if (!c && tty_buffer_space_avail(to->port))
> +		return -ENOMEM;
> +
> +	return c;
>  }

[Severity: High]
Can this post-hoc tty_buffer_space_avail() check race with flush_to_ldisc()
and return a spurious -ENOMEM under normal PTY backpressure?

Because flush_to_ldisc() drains buffers under to->port->buf.lock without
taking to->port->lock, mem_used can drop below the 8192-byte PTY mem_limit
between tty_buffer_alloc() hitting the limit and tty_buffer_space_avail()
reading mem_used:

CPU0                              CPU1
pty_write()
  tty_insert_flip_string_and_push_buffer()
    spin_lock(&to->port->lock)
    tty_buffer_alloc()
      mem_used > mem_limit (8192)
      return NULL  (queue full)
    spin_unlock(&to->port->lock)
    tty_buffer_queue_work()
                                  flush_to_ldisc()
                                    mutex_lock(&to->port->buf.lock)
                                    tty_buffer_free()
                                      atomic_sub(..., &mem_used)
  tty_buffer_space_avail()
    mem_used < mem_limit -> > 0
  return -ENOMEM  <-- spurious OOM

In the !O_OPOST path of n_tty_write() (used by all PTY masters and raw
slaves), that spurious -ENOMEM is returned directly to userspace write() on
a healthy system instead of waiting or returning -EAGAIN.

Separately, tty_buffer_alloc() checks mem_used > mem_limit while
tty_buffer_space_avail() returns 0 at mem_used =3D=3D mem_limit, so a real
allocation failure at exact mem_used =3D=3D 8192 still returns 0.  Propagat=
ing
the allocation error directly from tty_buffer_alloc() and
tty_insert_flip_string_and_push_buffer() would avoid both problems.

[Severity: High]
Can returning negative -ENOMEM from pty_write() cause out-of-bounds heap
reads in line disciplines that assume pty_write() never returns a negative
value?

Previously pty_write() only returned non-negative byte counts, and both
N_SLIP and N_SLCAN perform unchecked pointer and length arithmetic on the
return value of tty->ops->write():

drivers/net/slip/slip.c:sl_encaps() {
	...
	actual =3D sl->tty->ops->write(sl->tty, sl->xbuff, count);
	...
	sl->xleft =3D count - actual;
	sl->xhead =3D sl->xbuff + actual;
}

When pty_write() returns -ENOMEM (-12), sl->xhead underflows 12 bytes
before the kmalloc'd sl->xbuff and sl->xleft increases by 12, causing
slip_transmit() to read out-of-bounds slab memory into the peer PTY (and
walk further backwards on repeated errors).  The same unchecked arithmetic
exists in slip_transmit() and in slcan_encaps(), slcan_transmit(), and
slcan_transmit_cmd() in drivers/net/can/slcan/slcan-core.c, where
underflowing sl->xbuff reads preceding struct slcan fields and kernel
pointers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-ptyfix-v1-=
1-ee768ff319d1@qq.com?part=3D1
