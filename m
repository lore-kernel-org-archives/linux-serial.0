Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406359;
	b=vEu+018/pvZ69nZANOb5yIV0w6dUCCWiBXx7cVjjCTfvYtEWTB/8aWw8FgA1qltKTG8o
	 ccoG8Jv0583Dngff2xRThFxCTIYePLC269lvj9/CL21nbBVNrrl+uCY17uxyM5Snr3aaA
	 llDpj+/DbHH7nx0MW+5Dx4kLdIx7+pAvgAlJUXfdiagd6CCHsAn47D6ZilETTQrF0j7k2
	 SRdIdR7Tswa8Jrafvn7DCYGjgliTitQz7oVMt5HyrdHFtH/Ch4NLaVQlkDKWbEXmaL92Y
	 lNgZq0ytH5X2uX9KfnDuhr85iQvkXTfcMNrNVK0wIkypSqQhNVVX9aCRSGYYtepvGFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP;
	bh=3OpMKpPl24k+WGYfZKjS5r0TVddNvTFlYgCYfVTmeAE=;
	b=S/L9XqO3I0uQLTjydS/HeJT/uq9U99xY2Dh7vAqVGmstoKbu62MShM2kGLXtQ1udWucN
	 FAp3TWFez0MdNnGvyVHiitidSiInpfxceCarBJToaRjgHuvRIWp93/UmcCuC+yaU2uldX
	 nzVFLGkDht+irC8kDZ8y1yAX9AWvtOb+21GkBvBgz2XQoe+GM2k7uDD4Xj2lVC0MmNqgu
	 z4bU1DMxAlXWoBa18Qlyb1St8QIpzcs6PO+dRtdnhkzoRZr+76xmmpKFrgJUdwmQpwtsA
	 4h1QbDR7DmMKMUgthAM6jZUjCVaDcGzFajIgkU40jcrtCGpr6mDudydb8hNaKQFHXpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=K2kHSuUx;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4CF606A32C
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 17:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4CF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=K2kHSuUx
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id 7DA4F240027
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 18:45:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796406356;
	bh=3OpMKpPl24k+WGYfZKjS5r0TVddNvTFlYgCYfVTmeAE=;
	h=Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP:From;
	b=K2kHSuUxj52tMEfrLAUCnAntJJKkbwFr40gTZf/FrlHGxSDUL+LPdxCqlgiyurr7d
	 daHiJQwfHUBbmRZJFngGVQcsCT/M99NOx5urW7nWkMnsDPESzVkORd25mvJSCNE97o
	 Qz5D0lCCBm6aIBq0rzTmjxAA68j+xp7rMURLeDuq9GDgbZ0bO3BFSj0pTgX2NdGrcc
	 asH7IZnCHIFULLFeKC9/gbxEZBxjO63pO72+qbm/zfEPPva3I5IAxgRatJBJFSK1Xr
	 fKpeWberl6zrtHi6uQHn5R+jNgZS2QeojC46kTKvHPk+mOVuU4/6zaYz2uzzpgteYb
	 WyfGa/hXsUS4w==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgzS36pfGz6v0b;
	Fri,  4 Dec 2026 18:45:55 +0100 (CET)
Message-ID: <0148b0a1470ec0531ad5862922c955fdbc2b2043.camel@posteo.de>
Subject: Re: [PATCH RESEND v6 1/4] tty: serdev: Add mutex lock
From: Markus Probst <markus.probst@posteo.de>
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
Date: Fri, 04 Dec 2026 17:45:56 +0000
In-Reply-To: <sashiko-outbox-250302@kernel.org>
References: 
	<20261204-rust_serdev_probe_refactor-v6-0-0e12b6e6853b@posteo.de>
	 <20261204-rust_serdev_probe_refactor-v6-1-0e12b6e6853b@posteo.de>
	 <sashiko-outbox-250302@kernel.org>
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
 keydata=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
 jfGillcaQOqFZ3WwVqyzG1BUfTow==
Content-Type: multipart/signed; micalg="pgp-sha256";
	protocol="application/pgp-signature"; boundary="=-t9/OFTQmIQtYd0Oo0TUi"
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt


--=-t9/OFTQmIQtYd0Oo0TUi
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2026-12-04 at 17:22 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] tty: serdev: returning -EALREADY in ttyport_open() breaks
>   hci_mrvl probe
> - [Medium] tty: serdev: fallback close runs after serdev free and misses
>   driver unbind
> - [Medium] tty: serdev: serdev_tty_port_register() calls mutex_init()
>   after client_ops
> - [Low] tty: serdev: data race from __test_and_clear_bit() in
>   ttyport_close()
> - [Low] tty: serdev: dev_WARN() used instead of dev_warn() in
>   serdev_device_remove()
> --
>=20
> commit 7655d9d3e9b00ecf625ad8092540311e1db4b89e
> Author: Markus Probst <markus.probst@posteo.de>
>=20
> tty: serdev: Add mutex lock
>=20
> This commit adds mutexes to serdev-ttyport to serialize open, close, and
> receive paths, returns -EALREADY on duplicate open, makes close
> idempotent, and closes leaked devices in serdev_device_remove().
>=20
> > diff --git a/drivers/tty/serdev/core.c b/drivers/tty/serdev/core.c
> > index 7500efcdfc218..86d9cf8215edc 100644
> > --- a/drivers/tty/serdev/core.c
> > +++ b/drivers/tty/serdev/core.c
> > @@ -142,6 +142,13 @@ void serdev_device_remove(struct serdev_device *se=
rdev)
> >  	struct serdev_controller *ctrl =3D serdev->ctrl;
> > =20
> >  	device_unregister(&serdev->dev);
> > +
> > +	/* Warn if driver did not close the serial device. */
> > +	if (ctrl->ops->close && ctrl->ops->close(ctrl)) {
> > +		dev_WARN(&ctrl->dev, "Child driver did not close the serial device")=
;
>=20
> [Severity: Low]
> As reported by Greg Kroah-Hartman on v4 [1], should this use dev_warn()
> instead of dev_WARN()?  dev_WARN() expands to WARN(1, ...), which prints =
a
> backtrace and triggers panic_on_warn; dev_warn() (with a trailing newline=
)
> logs a normal warning.
>=20
> > +		pm_runtime_put(&ctrl->dev);
> > +	}
> > +
> >  	ctrl->serdev =3D NULL;
> >  }
A full recovery is not possible. Undefined behaviour likely has already
occured. `panic_on_warn` is a choice made by the user. A backtrace is
welcome to solve the bug if any.

>=20
> [Severity: Medium]
> Can this trigger a use-after-free on serdev when a child driver leaves th=
e
> port open?
Yes, absolutely. Thats why dev_WARN is used.

>=20
> For direct callers of serdev_device_remove() such as dell-uart-backlight,
> device_unregister(&serdev->dev) drops the last reference and frees serdev
> via serdev_device_release() before ctrl->ops->close(ctrl) clears
> SERPORT_ACTIVE and before ctrl->serdev is set to NULL:
>=20
> CPU0                              CPU1
> serdev_device_remove()
>   device_unregister(&serdev->dev)
>     device_del(&serdev->dev)
>     put_device(&serdev->dev)
>       kfree(serdev)
>                                   ttyport_receive_buf()
>                                     serdev_controller_receive_buf()
>                                       serdev->ops->receive_buf(...)
>                                       <-- use-after-free
>   ctrl->ops->close(ctrl)
>   ctrl->serdev =3D NULL
>=20
> Splitting device_unregister() into device_del(), the fallback close and
> ctrl->serdev =3D NULL, and finally put_device() keeps serdev alive until
> callbacks stop.
>=20
> Separately, driver unbind (such as sysfs unbind or rmmod) runs
> serdev_drv_remove() and device_unbind_cleanup() without calling
> serdev_device_remove(), so an unclosed port stays active and subsequent
> re-probes fail permanently with -EALREADY.  Handling the fallback on
> BUS_NOTIFY_UNBOUND_DRIVER would run after devres_release_all() on unbind
> as well.
>=20
> [ ... ]
>=20
> > diff --git a/drivers/tty/serdev/serdev-ttyport.c b/drivers/tty/serdev/s=
erdev-ttyport.c
> > index b6638f9f40d2d..17c18d4b0cb8f 100644
> > --- a/drivers/tty/serdev/serdev-ttyport.c
> > +++ b/drivers/tty/serdev/serdev-ttyport.c
>=20
> [ ... ]
>=20
> > @@ -99,14 +103,23 @@ static int ttyport_open(struct serdev_controller *=
ctrl)
> >  	struct ktermios ktermios;
> >  	int ret;
> > =20
> > +	mutex_lock(&serport->lock);
> > +
> > +	if (test_bit(SERPORT_ACTIVE, &serport->flags)) {
> > +		ret =3D -EALREADY;
> > +		goto err_flags_unlock;
> > +	}
>=20
> [Severity: High]
> Does returning -EALREADY here break probing of Marvell serdev Bluetooth
> devices in drivers/bluetooth/hci_mrvl.c?
>=20
> During mrvl_serdev_probe(), hci_uart_register_device_priv() calls
> serdev_device_open(hu->serdev) and then invokes mrvl_open(), which calls
> serdev_device_open(hu->serdev) a second time and fails probe on any error=
.
> hci_mrvl.c (including its duplicate close in mrvl_close()) would need to
> be updated before rejecting duplicate opens with -EALREADY.
>=20
> [ ... ]
Thats an issue with the marvell driver, not with this.

>=20
> > -static void ttyport_close(struct serdev_controller *ctrl)
> > +static bool ttyport_close(struct serdev_controller *ctrl)
> >  {
> >  	struct serport *serport =3D serdev_controller_get_drvdata(ctrl);
> > -	struct tty_struct *tty =3D serport->tty;
> > +	struct tty_struct *tty;
> > +
> > +	guard(mutex)(&serport->lock);
> > =20
> > -	clear_bit(SERPORT_ACTIVE, &serport->flags);
> > +	tty =3D serport->tty;
> > +
> > +	scoped_guard(mutex, &serport->receive_lock)
> > +		if (!__test_and_clear_bit(SERPORT_ACTIVE, &serport->flags))
> > +			return false;
>=20
> [Severity: Low]
> Does switching to non-atomic __test_and_clear_bit() introduce a data race
> on serport->flags?
>=20
> ttyport_close() clears SERPORT_ACTIVE before tty->ops->close() stops TX
> interrupts, while ttyport_write_wakeup() and ttyport_write_buf() read
> serport->flags with test_bit() without holding serport->lock or
> serport->receive_lock.  This triggers KCSAN data-race reports under
> CONFIG_KCSAN_STRICT=3Dy and performs a plain non-atomic write on
> architectures using generic non-atomic bitops.  Using test_and_clear_bit(=
)
> avoids the race and matches set_bit() in ttyport_open().
True positive.

>=20
> [ ... ]
>=20
> > @@ -290,6 +317,9 @@ struct device *serdev_tty_port_register(struct tty_=
port *port,
> >  	port->client_ops =3D &client_ops;
> >  	port->client_data =3D ctrl;
> > =20
> > +	mutex_init(&serport->lock);
> > +	mutex_init(&serport->receive_lock);
>=20
> [Severity: Medium]
> Can ttyport_receive_buf() lock serport->receive_lock before mutex_init()
> runs?
>=20
> UART drivers such as ip22zilog_probe() register their RX IRQ before
> uart_add_one_port(), and uart_configure_port() enables RX interrupts
> before serdev_tty_port_register() runs.  Incoming RX bytes schedule
> flush_to_ldisc(), which only holds buf->lock (not port->mutex) and enters
> ttyport_receive_buf() before SERPORT_ACTIVE is checked:
I expect no calls while the tty is not open. I will move it anyway.
>=20
> CPU0                              CPU1
> serdev_tty_port_register()
>   port->client_ops =3D &client_ops
>   port->client_data =3D ctrl
>                                   flush_to_ldisc()
>                                     ttyport_receive_buf()
>                                       mutex_lock(&serport->receive_lock)
>                                       <-- uninitialized mutex
>   mutex_init(&serport->lock)
>   mutex_init(&serport->receive_lock)
>=20
> Locking an uninitialized mutex or racing with mutex_init() triggers
> lockdep/debug-mutex warnings and can corrupt mutex state.  Initializing
> both mutexes (and setting port->client_data) before assigning
> port->client_ops avoids the race.
>=20
> [1] https://lore.kernel.org/r/2026101758-confidant-comprised-e1c0@gregkh

--=-t9/OFTQmIQtYd0Oo0TUi
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEgnQYxPSsWOdyMMRzNHYf+OetQ9IFAmsS/E4bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEDR2H/jnrUPS4bIQAJV8XosY6WFSadcf2VWD
n9zHiqcGXUctcwZlKZRj1+avZiJfk9jby+MmIwteomJBjhshgqKSUHQ840TIRUvH
icFnTl6PNKk/GXB/+W7jEAQralidpw8cPPtpG9U0rsXhTvbCfVr6tJVzf5tmuXiv
JnukNlp77BWwXKS+R1xE5jVK8nmvTbdsZuVk/PHf+E/3DtSRFhryNei6CIzIZZEe
OdKkvx3uGCyrBtrtaK+ugcBBvZc/OrOCIpH/+nMv4Qe3xGSDftMzv2vgw39nLlI0
ECYjkRlU19CNm5UaWBad3sGOQxV9mxTLuDqDfUu6Q0TP2JwfTek6zE0Yms9q6qnG
ZqzkmKbmEhdCPm6cAnYn+fzPjzyNGRcH73qHa2a9Y0q63BSLrKZrcYApvRpttV0/
mQvvaUvLfilepgVAxj9QFnll8109+4o/hbWVvgbcqDptJg6kQlqxD527jE5c13tR
p/PPc249jNzBsDrfmRFFhfj+8X8rmlxc53dF4pOIuT1t3SjYOxGfSuEl1jOF26y4
yHyLrBcP3EBmvvOVMILfsxqM3yKoP4HFIQsA8lq+t+f768wBlQKNqaDjgN/3637W
kZcsArRSi+bjEUTbLRHxNrlBsra/OCuufI/4wqzBdHlV6wPYOGhKMvN+R6JvDvvs
+xg01HSA23nDjpACMPJS5NuI
=59Xl
-----END PGP SIGNATURE-----

--=-t9/OFTQmIQtYd0Oo0TUi--
