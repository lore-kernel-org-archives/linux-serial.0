Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267192;
	b=5i9owldTMC0Sr9ZFhjGKmx0EmcAr/JJzGCeNn64hJ+XxRlxsLKU36k0iBvHedunOsnyl
	 Ny2LqHBsh4aTW2g+IVRGaywbZ5heZqNvmDoc6rIGCzuLOpz4EP77ediI3YFBglyMaoeJp
	 6J1jnSLlglcSdYToeIfTL78HEBtgN7cGuUhX8kwHA7BLOtjK3G6ASrsCZrwouR8KGwfV+
	 MyKdEDpAVTdL38suUrmm1KxYgTqK39U93XMV67fVwxR4wttNBC9FYZ2C9lYJ8Q/qgOQNU
	 RPfV8Rx/DF9NmsDKOQvHCYAaYzecrvEwUYw9VDzE9xlrpbTjwWoE/al3GFxhRiQmbIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LM8hcG21rwnCuLEwtXrEr3dO970zuQKl7rWf0jKgsZo=;
	b=WrxCddaK63ZvIxZTdBhkSBNhppLkihU1nsKzP5UBlH214X0KojX7+4Sf9IwtGY7v7Qa4
	 DJQfjtGUll267vgTuplFmJHz6aN4v+GSHi08S/FgYYHyyWzQciJcUljwFsDurzdxj5nkD
	 a9hpvcg9EvBb72ViApMsxCWMJergiJJfxxbrw6bAzllbATDI3fCXHr4VwJLBZozVZW47B
	 ec10GwcNDCNjCs6Rt3lBBhXUyPqHiG2MV85LUpuonANQvVULae37uDqAHpMAtYOAYZP5x
	 P3GVbD06RH1rPKbOB9oL1EN/K6mTeirwp9qbgUx/C+bX1+vGiHifr5/pAIfcHvs3tiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9AhBPyk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F80606A329;
	Mon, 14 Dec 2026 16:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9AhBPyk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 160541F01569;
	Mon, 14 Dec 2026 16:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267192;
	bh=LM8hcG21rwnCuLEwtXrEr3dO970zuQKl7rWf0jKgsZo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P9AhBPykRyQFWYTsZ/+9AFR15iT5dA8OlNgEHW+p9s9Eu7jtZ/3oOP5v+87Tj36je
	 MeQyeTYQLpWf6cMj8Y9GxeV/uYGs+mX/GHGPVtMTjDd5H3/G8/jt47rFbRdnMqjAe5
	 a3VKnH5MJsMAsIagPx5WspLeuQ0Skc4aI2++klCw6lOlZBCLQyGC7z7Xj+kT8jXPsf
	 7BQkoAB3siv9hfWy1DE5eAveLSZL47gmb6ooLa3IqNCp3wp1B9IgkvIk/ltN72WPUj
	 uTWFYBKtvvTvArd7z9hIWBrVXmz3hLWZPdl1G9dMgsa3ObDfOu4a4IGTotN+6/vATS
	 lSgOMeNg2dM1A==
Message-ID: <sashiko-outbox-269060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] tty: tty_port: fix console hangup with blocked open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Johan Hovold" <johan@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <20261214163841.2828495-3-johan@kernel.org>
References: <20261214163841.2828495-1-johan@kernel.org>
 <20261214163841.2828495-3-johan@kernel.org>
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
Date: Mon, 14 Dec 2026 16:53:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tty: tty_port_hangup_console() fails to wake port->open_wait
- [Low] tty: hangup_console callbacks return void expressions from void
  functions
--

commit 924cd07593927b1ab83f178dfc2d0523f328746e
Author: Johan Hovold <johan@kernel.org>

tty: tty_port: fix console hangup with blocked open

This commit adds a hangup_console() tty operation and a
tty_port_hangup_console() helper to reset port->count to the number of
open consoles during a console hangup instead of calling close() in a
loop.  It wires the new callback up in amiserial, serial_core, and
usb-serial.

> diff --git a/drivers/tty/amiserial.c b/drivers/tty/amiserial.c
> index 60f6060b893dc..c6d8fed1ec77d 100644
> --- a/drivers/tty/amiserial.c
> +++ b/drivers/tty/amiserial.c
> @@ -1331,6 +1331,13 @@ static void rs_hangup(struct tty_struct *tty)
>  	wake_up_interruptible(&info->tport.open_wait);
>  }
> =20
> +static void rs_hangup_console(struct tty_struct *tty, int num_consoles)
> +{
> +	struct serial_state *info =3D tty->driver_data;
> +
> +	return tty_port_hangup_console(&info->tport, num_consoles);
> +}

[Severity: Low]
Should this drop the return keyword?  Returning a void expression from a
void function triggers sparse warnings ("return expression in void
function") and relies on a GNU C extension.

The same pattern appears in uart_hangup_console() in
drivers/tty/serial/serial_core.c and serial_hangup_console() in
drivers/usb/serial/usb-serial.c.

[ ... ]

> diff --git a/drivers/tty/tty_port.c b/drivers/tty/tty_port.c
> index 61d5f201cacf3..dc2a83a8320fe 100644
> --- a/drivers/tty/tty_port.c
> +++ b/drivers/tty/tty_port.c
> @@ -410,6 +410,22 @@ void tty_port_hangup(struct tty_port *port)
>  }
>  EXPORT_SYMBOL(tty_port_hangup);
> =20
> +/**
> + * tty_port_hangup_console - hangup helper for consoles
> + * @port: tty port
> + * @num_consoles: number of open consoles
> + *
> + * Drop all tty references but for the open consoles.
> + *
> + * Caller holds tty lock.
> + */
> +void tty_port_hangup_console(struct tty_port *port, int num_consoles)
> +{
> +	guard(spinlock_irq)(&port->lock);
> +	port->count =3D num_consoles;
> +}
> +EXPORT_SYMBOL(tty_port_hangup_console);

[Severity: Medium]
Should tty_port_hangup_console() also wake port->open_wait?

When /dev/console is open and a non-console opener sleeps in
tty_port_block_til_ready(), __tty_hangup() marks that file as hung up
and calls hangup_console().  Previously, the close() fallback ran
tty_port_close_end(), which woke port->open_wait.

Without a wakeup here, blocked non-console openers stay asleep across a
hangup or device removal, since serial_core_remove_one_port() and
usb_serial_disconnect() only wake delta_msr_wait.  This pins
port->blocked_open and tty->count until a signal or console close.

Calling wake_up_interruptible(&port->open_wait) after releasing
port->lock lets blocked openers observe tty_hung_up_p(filp) and unwind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214163841.2828=
495-1-johan@kernel.org?part=3D2
