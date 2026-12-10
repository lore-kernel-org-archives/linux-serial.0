Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891873;
	b=Je+uKkOYJz41GR88af7cIx7RIpthvLVLCvYvGRxEp4himibAOoRUjpRzl5cYM6NfI83l
	 0pwc4L6ZGKqzcZZVKZhQrXlHN6p2SsSj3zy5Vb0WzT/dkPJEfb1qNe0Xc+S2mmLpxqqSL
	 jPfzA5xFMJokW2BDE+AJgdFXv6Y+1hTA4/trtH0/HzTn7JJDWO0RLYIzBY1EfPSl6iS6a
	 BoPpLKpGwmFAc1tEakSSRQzU3lg4xy5dQvjTfwrVbO/oWLXo/D94a+NOxR/NyuXJ4Kxlw
	 cVGOeQnEcl0nUB9IMeX2dFv1PRqCFNvWCmm46AdiOsGlLhso0whRXefCgl2oxI4tB4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891873;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Lw7noInlgZb8hYo/qv8zaxCeHQBBX18t8X51voosoks=;
	b=0+9JmGxgEyAVIg1Eo3ioY/bEGidbbRvWT8ICVKVdcq/znde0o/oTOF8uBi6SwuscxKMg
	 7HTqTTxTa+N5NX1XIquRskV01QZYUA+I/hEDcRWpX6POlTDIraBbAfAV1gztNAX77idst
	 oWT1dZapZiP1wYEhul8G994LAjdZRXowlkhgrsPpC7g62wizrI1dEAiEIWhZuPG/fLHOV
	 rGIYX8NXnWmPPYDVf9HQ1Z3IwbqgyBRclZ3whOgNwYYwKUdo8Kj/BlQy+jiPMQHOMMiaW
	 mkFF86RD1olLHbVJaSwN9erXca2Ui+OCmZvkQMl0FbzwquL2GVF3lizGD3ybeKn3UtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSJI2M0s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11994606A323
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 08:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSJI2M0s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976381F00A1E;
	Thu, 10 Dec 2026 08:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891872;
	bh=Lw7noInlgZb8hYo/qv8zaxCeHQBBX18t8X51voosoks=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DSJI2M0sLEfp1i8BIRLXW/M7gj/FlisceVeyvRQF7+pvBajYpAUr1CT4m2/giQ1yp
	 JUK47PiNtolptG5RcRJ4K7+TvlEOh/HHFeEfFzSJgTMpoRFr3qC0lcEkjsdyUQ9K9F
	 dx7qwEqhFgOUs5sSvQmwFDxlmsCC/PaajSuv7uj7WVyJXy5rqFLk49mGnB9Td3/aLy
	 fvlkujBOgjXQZvXliaMeGQXjPamcJ+w173mopbDun+/M2RJxTsJRlv6Ew/ZjrijkdH
	 fHwSNXq+k2Jhl8WkNehljWRXcK43NbBcqGEgNeAg2FRtYDlNnzyv+XIwERgYDbFq4u
	 0NEBcEVWSBHMg==
Message-ID: <sashiko-outbox-260546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/11] tty: amiserial: do not start up a hung up port
 in set_serial_info()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SmlyaSBTbGFieSAoU1VTRSk=?= <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <b285de77b4f3652d6a4ae51beeb9f0592c0cd66d.1796890694.git.jirislaby@kernel.org>
References: <cover.1796890694.git.jirislaby@kernel.org>
 <b285de77b4f3652d6a4ae51beeb9f0592c0cd66d.1796890694.git.jirislaby@kernel.org>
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
Date: Thu, 10 Dec 2026 08:37:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tty: amiserial: set_serial_info() mutates state before
  returning -EIO
--

commit 35c12417c1ed58ea6d22cf9f2fef974ec0a4d9f6
Author: Jiri Slaby (SUSE) <jirislaby@kernel.org>

tty: amiserial: do not start up a hung up port in set_serial_info()

This commit prevents set_serial_info() from calling rs_startup() when
port->tty is NULL, returning -EIO instead so a hung up or closed port is
not restarted.

> diff --git a/drivers/tty/amiserial.c b/drivers/tty/amiserial.c
> index 60f6060b893dc..6bcdf2e508cfd 100644
> --- a/drivers/tty/amiserial.c
> +++ b/drivers/tty/amiserial.c
> @@ -974,8 +974,12 @@ static int set_serial_info(struct tty_struct *tty, s=
truct serial_struct *ss)
>  				dev_warn_ratelimited(tty->dev, "use of SPD flags is deprecated\n");
>  			change_speed(tty, state, NULL);
>  		}
> -	} else
> +	} else if (!port->tty) {
> +		/* closed or hung up meanwhile? */
> +		retval =3D -EIO;
> +	} else {
>  		retval =3D rs_startup(tty, state);
> +	}
>  	tty_unlock(tty);
>  	return retval;
>  }

[Severity: Medium]
Does placing the !port->tty check at check_and_exit allow a failed
TIOCSSERIAL ioctl to modify persistent port state?

Before reaching check_and_exit, set_serial_info() already overwrites
port->flags and state->custom_divisor (plus baud_base, close_delay, and
closing_wait for CAP_SYS_ADMIN).  When hangup races with TIOCSSERIAL,
those changes persist in serial_state for future opens despite -EIO.

Checking !port->tty right after tty_lock(tty), as uart_set_info() does,
would reject the hung-up port before any fields are modified.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796890694.gi=
t.jirislaby@kernel.org?part=3D1
