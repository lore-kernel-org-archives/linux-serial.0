Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501212;
	b=jnioPj2j32KvUxy4h/4wPOGp6WweU5W0aY3uDGpr+o7un+bCBmft1mHDyFBC4oWQKnD0
	 1EdWUa7iTo57c06WZrWf551W9GDrLqYIrv6Sqspn5WCi8mfRHpjTT4j+1dl79A4rC/LCJ
	 vrLDyRH0d+FTeV55O9ujmfPeldIQ8o9JCq44l3aGrOYWRE5Jf/B+C7JXmRe20qVMYHkOW
	 ocZ27BdIBy4Kq00pxoWuW0U+Vhhls2awmw3LDMG8it8wGLsZpHWNTU3ckhqd8+J2D82jC
	 qhR5Qa7/ipHgpqB4ReLhonSfW1n3HvdL3nFQJc97iJD4ZIochLIznlUZg2R9oTepniA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501212;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JRmn/BMPkjeYSE4f74JRdvWE7GVOzf2eCKcGiBRFt9k=;
	b=r1UqyO0tOlkozwEFii7fnde2UTqOVE6lt9qdzsoC4i7D0ssogTpLA8936dDXAB6hvHJA
	 DEFNEkMrrdLkEnavW7uEpqYwwsTAblGUFK+5wE0necbzOiAMR1ODWjzKpJIWUNRYcZMoB
	 ZffWYdxV21XYdrG7IdQyD2ijrPxYFShdv+ilPDzgTCNk/feoy/hqUzKUg3toDBqy4L3TD
	 qjlxAUCl27ZukP/Iv+KqtinZNDAx2V8Id/thGKr3pVR1hFIeiIUgxDJCIDC0QTVLwY3uN
	 f79Q9MTuSKebp+XunZcgi2/GjkmagD9yocUdAzVTjspp5yZtrj54pY17+ZHdc9CNglQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XpEY0yA7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5A3606A31D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XpEY0yA7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031471F00936;
	Thu, 17 Dec 2026 09:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501212;
	bh=JRmn/BMPkjeYSE4f74JRdvWE7GVOzf2eCKcGiBRFt9k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XpEY0yA7mDOVt8twR+2M2urTT9ckXS+3LiaJHIiz6lgKTJL7nk4NBOCZ1Zh0qKYmy
	 7uK0vPCpta5Xhm54TtzXMfPxJJ6ucDmhFQlz9irCySHBBZ4R5xUJZ0ShIQ7cHhNj9e
	 825UzJMYH/vTiMIQeaIzOGmgRxAf0wnx9ETGCvgES7trqoA8l8DUROM7aTI8Vz05+Z
	 vzOjTfeUuxfc+amHhmfjlHnOKjXVC42vrbJeIywRzmcgg01zrGCFKDlj1aiOVEEPjA
	 /Vsa32JONUuC44RrjIFLchf2X2dLtYlgzhZ8L2ZJr2pUjU031rhiZ9vpwodL62QMBl
	 n7jBSllfW4ytA==
Message-ID: <sashiko-outbox-274937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/5] serial: max310x: do not mark queued data as
 sending during a reconfigure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tapio Reijonen" <tapio.reijonen@vaisala.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261217-max310x-tx-fixes-v4-5-5b2d46970586@vaisala.com>
References: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
 <20261217-max310x-tx-fixes-v4-5-5b2d46970586@vaisala.com>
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
Date: Thu, 17 Dec 2026 09:53:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: max310x: max310x_restart_tx() unwind bypasses
  rs485_pending
- [Medium] serial: max310x: queued rts_work races SW-to-HW RTS switch
--

commit c5a29026ec46690c8eec1146d7022b343a760ebf
Author: Tapio Reijonen <tapio.reijonen@vaisala.com>

serial: max310x: do not mark queued data as sending during a reconfigure

This commit changes max310x_adopt_hw_tx() to hold queued-only data in
MAX310X_TX_WAIT_BEFORE_SEND instead of MAX310X_TX_SEND, and updates
max310x_restart_tx() to drop that wait state on a return to hardware RTS
and to unwind adopted envelopes when the transmit queue becomes empty or
stopped.  It also flushes tx_work before adoption and calls
max310x_restart_tx() at the end of a break.

> diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
> index d62ec3c3b4d11..9e8ffbad82566 100644
> --- a/drivers/tty/serial/max310x.c
> +++ b/drivers/tty/serial/max310x.c

[ ... ]

> @@ -1350,18 +1363,42 @@ static void max310x_restart_tx(struct max310x_one=
 *one, bool chip_tx_empty)
> =20
>  	lockdep_assert_held(&port->lock);
> =20
> +	/*
> +	 * Queued data was held for the software path and the chip times RTS
> +	 * now: nothing runs the wait state out.
> +	 */
> +	if (!READ_ONCE(one->sw_rts_during_tx) &&
> +	    READ_ONCE(one->tx_state) =3D=3D MAX310X_TX_WAIT_BEFORE_SEND &&
> +	    !hrtimer_active(&one->tx_delay_tmr))
> +		WRITE_ONCE(one->tx_state, MAX310X_TX_OFF);

[Severity: Medium]
Can a queued rts_work race with a switch from software to hardware RTS
and arm tx_delay_tmr before this check runs?

max310x_set_rts_ctl_params() clears sw_rts_during_tx and enables
hardware auto-RTS without cancelling rts_work, and
max310x_rts_work_proc() never checks sw_rts_during_tx before writing
LCR.RTS or starting tx_delay_tmr:

CPU0 (reconfigure)                CPU1 (kworker)
max310x_set_rts_ctl_params()
  sw_rts_during_tx =3D false
  enable auto-RTS
                                  max310x_rts_work_proc()
                                    max310x_rts_ctl(...)
                                    lock(&port->lock)
                                    hrtimer_start(&one->tx_delay_tmr)
                                    unlock(&port->lock)
lock(&port->lock)
max310x_restart_tx()
  hrtimer_active() =3D=3D true  <-- leaves tx_state in WAIT_BEFORE_SEND

With the timer active, this check skips resetting tx_state, leaving a
phantom software envelope alive that can assert RTS on an idle line on
the next switch back to software RTS.  Even if max310x_restart_tx()
clears tx_state first, a queued rts_work running afterwards still writes
MAX310X_LCR_RTS_BIT on the hardware auto-RTS port, overwriting the
max310x_rts_ctl(port, 0) in max310x_break_ctl() or asserting LCR.RTS on
an active-low port.

Checking sw_rts_during_tx in max310x_rts_work_proc() or cancelling
rts_work on a switch to hardware RTS would close both windows.

>  	if (!port->x_char && (kfifo_is_empty(&port->state->port.xmit_fifo) ||
> -			      uart_tx_stopped(port)))
> +			      uart_tx_stopped(port))) {
> +		/*
> +		 * An adopted envelope lost its data to a flush or a stop,
> +		 * and nothing else ends it: let it run out.
> +		 */
> +		if (!READ_ONCE(one->sw_rts_during_tx))
> +			return;
> +		if (READ_ONCE(one->tx_state) =3D=3D MAX310X_TX_WAIT_BEFORE_SEND)
> +			schedule_work(&one->rts_work);
> +		else if (READ_ONCE(one->tx_state) =3D=3D MAX310X_TX_SEND)
> +			schedule_work(&one->tx_work);
>  		return;
> +	}

[Severity: Medium]
Should this unwind path check one->rs485_pending before scheduling
rts_work or tx_work?

On TIOCSRS485, max310x_rs485_config() sets one->rs485_pending and queues
rs_work.  Before max310x_rs_proc() acquires port->mutex,
max310x_set_termios() or max310x_break_ctl(port, 0) can run
max310x_set_rts_ctl_params() and adopt queued data while rs485_pending
is still set:

CPU0                              CPU1
max310x_rs485_config()
  one->rs485_pending =3D true
  schedule_work(&one->rs_work)
...
max310x_set_termios()
  max310x_set_rts_ctl_params()
    adopts queued TX
                                  uart_flush_buffer()
                                    kfifo_reset(&xmit_fifo)
  max310x_restart_tx()
    schedule_work(&one->rts_work) <-- bypasses rs485_pending

Because max310x_handle_tx() does not check rs485_pending, the queued
rts_work or tx_work can transmit subsequent writes before
max310x_rs_proc() updates MAX310X_MODE2_ECHOSUPR_BIT.  An armed
tx_delay_tmr can also defeat the !hrtimer_active() check above if
another reconfigure switches back to hardware RTS before rs_work runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-max310x-tx=
-fixes-v4-0-5b2d46970586@vaisala.com?part=3D5
