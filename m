Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405827;
	b=4UosiBFlj3jzndPHuKaCVFc4TlevyL4vdbPkcQFTMlKS4C7wX5SrmfqO7z1b3+RPR86g
	 BdYcS5mz86j3CPlCbel8yYeomy3UCIpi1Tn5OgQGI35wawdbF89c8hQSsmb0qfC8jSBZD
	 dpPKC4r/5aUzwtXcys1tZeszj//8+vBJyjvrhEBHBKI90YOJ/6Uc1ZH2WE+VD0p0T+X/t
	 qRpxAN3ou10/h7fkcVXBgw/8sArVAUiLSmNPjthewJw64jZWA8kiYVy1Hc84GYkcag0iK
	 gCNFlcU8bb5I7MZHto6aObTu42MqoWEIwRY2yoBAxw3NfEP6k6o5u9XCkGMU0VH6oGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP;
	bh=9Y6UC75FK1/Co7PCTyuDHMa6epa4dWZWycYlZvyCqaM=;
	b=lg/MZ1xamI7MpzCUozPAenOjST1wfUwcJflAhlFczWDx3HAloy0Jj0fCxirKSA0hRxh5
	 W1Ls5bztmU4purNc+it7NhmA/ig3JSwsFztJLQQXkLBBkegK6sJkmGN7iZxPQM/GD019U
	 qU5ytDxTN7xJ8LUkOm8Pu51M9Z5JbuWwHralnmHBhSuv/qbYyiyY9YY5CXkJDc9C7jmZj
	 LYmUIQcKXhTqMlKIoIpgH1BdvaQ/NHFRR74PsVedo4IYihQXNh08UvJ0I71xcSOD7SamD
	 zm2NqZ9ajxchPGyuyN1q33dYvJbswXUpyLCrZ0q5KA8J2LlMVov9Xd1fvRMUurACusQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=CB60JmOT;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786F5606A32C
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 17:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 786F5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=CB60JmOT
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id 26CAE240028
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 18:37:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796405824;
	bh=9Y6UC75FK1/Co7PCTyuDHMa6epa4dWZWycYlZvyCqaM=;
	h=Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP:From;
	b=CB60JmOTP5Awr7OKzOP4hrnS5rxfow/xSw3Xu92TYNjJU6rYc/LRAbcUoA7qPT/1u
	 XPw9VTULGKjsuos6KXmMm6h6FQfzMt5HyvytNG4ugrRteuN7mdA7x1yCIZlegzyOui
	 EyPOCJ5utPMshVXFTc7t8KdTll7ZSywNg/p6AIORrTsKlotkzphZj3c5sJ5hYiiWKb
	 vFP3giAYWWzAdsZYIDMeIrXFeH3HxWI93ZuAYsppw8hndJnWa4wDmyFxrg36UcABGI
	 SCxwv6vtm7HBPzGdepX8cel45IsS5OxUz16f1stmI5tXVWcSrmuaGHVgW8daodfcnc
	 FCjs0rpGAP5Ag==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgzFp0CKDz6v2j;
	Fri,  4 Dec 2026 18:37:01 +0100 (CET)
Message-ID: <b0685fb828a3a6f1649645304469e5125d3625a8.camel@posteo.de>
Subject: Re: [PATCH RESEND v6 4/4] rust: serdev: Simplify callbacks
From: Markus Probst <markus.probst@posteo.de>
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
Date: Fri, 04 Dec 2026 17:37:02 +0000
In-Reply-To: <sashiko-outbox-250283@kernel.org>
References: 
	<20261204-rust_serdev_probe_refactor-v6-0-0e12b6e6853b@posteo.de>
	 <20261204-rust_serdev_probe_refactor-v6-4-0e12b6e6853b@posteo.de>
	 <sashiko-outbox-250283@kernel.org>
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
 keydata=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
 jfGillcaQOqFZ3WwVqyzG1BUfTow==
Content-Type: multipart/signed; micalg="pgp-sha256";
	protocol="application/pgp-signature"; boundary="=-oOC22xLxjX2BGpaUnA6J"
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


--=-oOC22xLxjX2BGpaUnA6J
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2026-12-04 at 17:13 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] rust: serdev: missing safety comments on PrivateData drop order
>   and OpenGuard
> - [Low] rust: serdev: unnecessary unsafe blocks in
>   PrivateData::driver_data()
> --
>=20
> commit 291367d86a907a67ebd9525dcf9dbb55c3c6c67c
> Author: Markus Probst <markus.probst@posteo.de>
>=20
> rust: serdev: Simplify callbacks
>=20
> This commit initializes the driver's private data directly on PrivateData
> via pin-init and introduces OpenGuard to close the serdev device on drop.
>=20
> > diff --git a/rust/kernel/serdev.rs b/rust/kernel/serdev.rs
> > index 559d142ce5573..3f9165e167764 100644
> > --- a/rust/kernel/serdev.rs
> > +++ b/rust/kernel/serdev.rs
>=20
> [ ... ]
>=20
> > @@ -92,24 +88,36 @@ unsafe fn unregister(sdrv: &Opaque<Self::DriverType=
>) {
> >      }
> >  }
> > =20
> > +struct OpenGuard<'bound> {
> > +    sdev: &'bound Device<device::Bound>,
> > +}
> > +
> > +impl Drop for OpenGuard<'_> {
> > +    fn drop(&mut self) {
> > +        // SAFETY:
> > +        // - `self.sdev.as_raw()` is guaranteed to be a pointer to a v=
alid
> > +        //   `struct serdev_device`.
> > +        // - The existence of self proves that the device is open.
> > +        unsafe { bindings::serdev_device_close(self.sdev.as_raw()) };
> > +    }
> > +}
> > +
> >  #[doc(hidden)]
> > -#[pin_data(PinnedDrop)]
> > +#[pin_data]
> >  pub struct PrivateData<'bound, T: Driver> {
> > -    sdev: &'bound Device<device::Bound>,
> >      #[pin]
> > -    driver: UnsafeCell<MaybeUninit<T::Data<'bound>>>,
> > -    open: UnsafeCell<bool>,
> > +    driver: T::Data<'bound>,
> > +    open: OpenGuard<'bound>,
> >  }
>=20
> [Severity: Low]
> Should PrivateData document that driver must be declared before open for
> drop-order safety?
>=20
> Adapter::probe_callback() initializes open before driver in try_pin_init!=
(),
> the reverse of PrivateData's field order.  Reordering the fields to match
> would close the device before T::Data drops, causing a NULL pointer
> dereference of serport->tty if T::Data's Drop calls Device<Bound> methods=
.
>=20
> Also, OpenGuard::drop() relies on the device being open whenever an OpenG=
uard
> exists, so OpenGuard could use an # Invariants doc section and a matching
> INVARIANT comment where it is constructed in probe_callback().
>=20
> > =20
> > -#[pinned_drop]
> > -impl<T: Driver> PinnedDrop for PrivateData<'_, T> {
> > -    fn drop(self: Pin<&mut Self>) {
> > -        // SAFETY: We have exclusive access to `self.open`.
> > -        if unsafe { *self.open.get() } {
> > -            // SAFETY: `self.sdev.as_raw()` is guaranteed to be a poin=
ter to a valid
> > -            // `struct serdev_device`.
> > -            unsafe { bindings::serdev_device_close(self.sdev.as_raw())=
 };
> > -        }
> > +impl<'bound, T: Driver> PrivateData<'bound, T> {
> > +    #[inline]
> > +    fn driver_data(self: Pin<&Self>) -> Pin<&T::Data<'bound>> {
> > +        // SAFETY: We treat the result as pinned.
> > +        let inner =3D unsafe { Pin::into_inner_unchecked(self) };
> > +
> > +        // SAFETY: `self.driver` is pinned.
> > +        unsafe { Pin::new_unchecked(&inner.driver) }
> >      }
> >  }
True positive.

>=20
> [Severity: Low]
> Can driver_data() avoid both unsafe blocks by using pin-init's generated
> with_project_ref() projection?
>=20
> Because PrivateData is #[pin_data] with #[pin] on driver,
> self.with_project_ref(|this| this.driver) projects Pin<&Self> to
> Pin<&T::Data<'bound>> safely without Pin::into_inner_unchecked() or
> Pin::new_unchecked().

True positive.

--=-oOC22xLxjX2BGpaUnA6J
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEgnQYxPSsWOdyMMRzNHYf+OetQ9IFAmsS+j0bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEDR2H/jnrUPSvowP/0zlYjpC5HqOqQB2dTuE
Ly0f3tVMYIDZUOh+LhUdl4Eic0Lp++zKu+ibQUN59umUIsJOx0Gdl0/koQ2BglVw
5RWtlGr8wugT/nuRbNM93/+TzzHcSeixhy8Wfx7b1ZICs/zgfrFOF4mwAjaBoR6+
0zY8LnrFmzO6iV/6u/yqhVoVmGiMvtGdpJPd/ycHDGnZRkGnbA8T/m5fbkPjRxnB
fqeV5BmKqUZD7Et3/Ax4vq3THkRA1Bf72PWxR58tCJkZHd8hTaLVrWV1Ep18vto+
fDvPJCp22hF9fV2J8+BoDhxD3QruuzvdNofiIJulIOU3IFARdO7qA65ZIvobFxE/
/LaF0v4ivMsjhnJkyYs1Pj9Euj3vxuNE6HABqpusQz8wCDUpY6Zj7MKh44STGLHc
4L9fN2JlJux3O+vpeMsZJCGrbF+m8bGSAcsw7diZLWgvn5TFdMjgorDig22XmUxv
pxI30MkOERDAj6Pa1t8evGwmBwgpKJ4RIhj4Veu7incGROgcaSfDxSeVqNZHyg/Y
sd+4Zlpyahw6/ubNB4mB2w6m7wxbGLpLGF6Ug+50xEqec8DqfJoluR2IiKOTE7DI
iYqpsAKy/Ef2ZGVJds02wZhLFzFdpuEfj47cM3VvFSznZ29WUPwqyetNHEPF+2zL
fBazZZsFxBaOrV6luISYp0Le
=ZkSx
-----END PGP SIGNATURE-----

--=-oOC22xLxjX2BGpaUnA6J--
