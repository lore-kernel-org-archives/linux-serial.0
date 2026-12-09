Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811592;
	b=GU7xT/iRLn4MD7miGNG/nBHV1AS4azeJ76/pJ9ryQ2/tbF6Nt0edQTrjr9suCHxhAaiu
	 FDYE656s237aNMbGxiUjKd75vtc8y9mB5EjQG2wWfSCBVSZkG7WgjTiz+cYGRpx5CM8JZ
	 6rx9SYGqvpRjLaYMtS55cagrCVT2WVjgElu7+uEHi+MNNun8SLn8n8BWMdsyE4xigyTqd
	 TFK09jH7BJkV3Ku16+xV9mSc4gXs2zsJtpvdEgurQ3ANXWx75zKJgoAmnQHXTHQd2iUn/
	 5+qoWl3uY2molcQHiRcqskTLSiKPogA/adP0WxcjYkV7LHo2gu2/+YQxZptALVl4e6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811592;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=38fDuHCN22VVaS+sxLR2W24I//ADtwGXbXnklRd4pq8=;
	b=vJ0glKU9v+14XCYJMpY+ZsslYCCUt4Nz05Kw/IMAgolJ0BDh1S95XIT79eyAB6nBhFd/
	 B+2lr8q7bH4t5ivaU8EPZ/nwklVbVHu0uty8fvvlPJNjR0fBlyu7gBWc7xt0Pkt0Z87v5
	 zuqWMQELqCbxaLDCQGolPR1hoJDCwAyqWdF01zQIOL+EhI7i3IiEEH3cMWnI8FOwLEA7c
	 AxKiWZd5LjRHx5kq9o9Fa7EznOO6t9Y+hAjq3kre489j4fUXhRsBzDx2U7IYk4Un+Cvvt
	 0zAxBjaB5lZ/O+X+viw8MCcJMOpJIxrtkcYj75pUXNwh1FUUUKZKb6+jC65+KekLvjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvL2r3Rc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ABE606A32D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 10:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvL2r3Rc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261281F0092B;
	Wed,  9 Dec 2026 10:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811592;
	bh=38fDuHCN22VVaS+sxLR2W24I//ADtwGXbXnklRd4pq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KvL2r3RcksZFQjc8HsgHw2Q35Gk52oJjs/XrUunBz2QN/JwTAmqUAbedP6bLYwLNJ
	 hlJ4W1mm07E6Drw0jI9DYY+MnzHB7Wbu27kaZxo6tYCKMdPHv8Yt5R23YUIMXZ28eo
	 6XKuxnygqVIczxe5PJAvvbniA2sJiSV97g1IzK0huUV+ZiXYoGG2Fs72uVmu1uzfqN
	 0K5Y2GGSlFoKeEOg+7Cx4ZC+YG/q+SRPa5r3goR8CDZ3Ch1O5Pc/mqK4FlHN3yMbol
	 20Of7Z/1VHGAJF5bWaVoGIJAxo2ErwCmowXr+ufse4WUw/c2k7NHVrmvnpcN1bb+La
	 AwWyCTVx0g26A==
Message-ID: <sashiko-outbox-258493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/10] tty: amiserial: eliminate tty_lock()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SmlyaSBTbGFieSAoU1VTRSk=?= <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <14b512c97023671af84cbffdc8a417fa329b71d5.1796810085.git.jirislaby@kernel.org>
References: <cover.1796810085.git.jirislaby@kernel.org>
 <14b512c97023671af84cbffdc8a417fa329b71d5.1796810085.git.jirislaby@kernel.org>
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
Date: Wed, 09 Dec 2026 10:19:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tty: amiserial: narrow port->mutex in rs_close() races with
  set_serial_info()
--

commit 4d8318a4eae5fdd77053fea3d56eba04afcbdeea
Author: Jiri Slaby (SUSE) <jirislaby@kernel.org>

tty: amiserial: eliminate tty_lock()

This commit replaces tty_lock() in get_serial_info() and
set_serial_info() with tty_port::mutex, and takes tty_port::mutex around
rs_startup() in rs_open() and around rs_shutdown() in rs_close() and
rs_hangup().

> diff --git a/drivers/tty/amiserial.c b/drivers/tty/amiserial.c
> index 60f6060b893dc..a994d6a767af9 100644
> --- a/drivers/tty/amiserial.c
> +++ b/drivers/tty/amiserial.c

[ ... ]

> @@ -1250,7 +1244,8 @@ static void rs_close(struct tty_struct *tty, struct=
 file * filp)
>  		 */
>  		rs_wait_until_sent(tty, state->timeout);
>  	}
> -	rs_shutdown(tty, state);
> +	scoped_guard(mutex, &port->mutex)
> +		rs_shutdown(tty, state);
>  	rs_flush_buffer(tty);
> =20
>  	tty_ldisc_flush(tty);

[Severity: Medium]
Can narrowing the lock to only cover rs_shutdown() let set_serial_info()
race with the rest of rs_close() and trigger a NULL pointer dereference
on port->tty?

Previously set_serial_info() held tty_lock(tty), serializing it against
all of rs_close().  Now a thread stalled in copy_from_user() in
tty_tiocsserial() across a hangup, reopen, and close can enter
set_serial_info() while rs_close() is running:

CPU0                              CPU1
rs_close()
  scoped_guard(mutex, &port->mutex)
    rs_shutdown()
      tty_port_set_initialized(..., false)
  rs_flush_buffer()
  tty_ldisc_flush()  /* sleeps */
                                  set_serial_info()
                                    guard(mutex)(&port->mutex)
                                    !tty_port_initialized(port)
                                    rs_startup()
                                      request_irq(IRQ_AMIGA_VERTB, ...)
                                      tty_port_set_initialized(..., true)
  port->tty =3D NULL
  tty_port_close_end()
                                  <hardirq: ser_vbl_int()>
                                    check_modem_status()
                                      port->tty->hw_stopped <-- NULL deref

When CRTSCTS is set, the next vertical blank interrupt dereferences
port->tty->hw_stopped in hardirq context, and state->xmit.buf and
IRQ_AMIGA_VERTB are also leaked because the hung-up fd will not call
rs_shutdown().

Before rs_shutdown(), set_serial_info() can also run during
tty_port_close_start() and rs_wait_until_sent(), calling change_speed()
to re-enable UART_LSR_DR and reprogram amiga_custom.serper mid-drain
while racing on port->closing_wait and state->timeout.

Holding port->mutex across rs_close() through port->tty =3D NULL and
tty_port_close_end(), and rejecting inactive ports in set_serial_info(),
would close these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796810085.gi=
t.jirislaby@kernel.org?part=3D4
