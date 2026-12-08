Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757452;
	b=mSHuW8lYz4+SiEyJxIvxyJ7H/IkhQCsx6602udzpZgCZYDAF25uaPW6taEUo2xNyQKFK
	 DgbVqD2KWpuYPei3AiwftaIABUNtmfPUqAREZRjcYh75R855MCFJLikxeuOVWmQ3xDhhA
	 bQQOU7x70xU49qhT5bzb/fM9jO1Wu+c9SvO4ND5H6e4fczshHrljl/+bLFQ/1362kupf4
	 YaSkSJkfpaqye3qI6iuZFj1ZaD+HyGzIzURm6p761VyUvlZPcdG9puEg5uO8RyAPPOIii
	 6g5XwU3ug/OCIy773leMDp6fCGcQrIxiobOvmqtABzF+O/Giw/Fdz/o6snc581I7kAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757452;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VRMkoMHTffdSWzn/HsWiMOkhROcDg35+K/QmoyWFUdk=;
	b=MGl54xSEGuZJyaOL5WS0HQAg2cK25CncGVpeeerW+pDLuVJAT4JeBvD5jBt8E9TBcGqK
	 V/Y390bDBQcduC7gLmHt4un9szhieQb7alM0lIxaIlBt989T9bX7OUVhX/4U0sTgx/fNv
	 p8LN5eb1lZPkLcZxRtLYOsbF7pOTOsLBMfVqms/te+7jPnsbv9CxNycUSjXramrwYLSpZ
	 rDOHhc6e02K3h+rzMZoe6FPS577NPGLOhkiG3np/sqZ+3wetkRq+9d2UkIvC750BTBArW
	 PG+ZT8nk96e+gJZ6u2mP57y2dvajZNQvQY6SWc4DLf+lYa2XKfrfD6fbQetOTE9pCDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkR9lo+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 868A5606A333;
	Tue,  8 Dec 2026 19:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkR9lo+0
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E594E1F00A06;
	Tue,  8 Dec 2026 19:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757452;
	bh=VRMkoMHTffdSWzn/HsWiMOkhROcDg35+K/QmoyWFUdk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CkR9lo+0gNwhwaeNz5iHqr7zCOFVm28QbXhNNKlTHdc0+jo1uNrqr7T9CTgDZ6vRA
	 JQKYmmN3gL3N/4dUC+H4cblGM1hkz72gUsU/AjTJoNYr/SKEeH79thBQMhCSJro1b8
	 szHMvKDjywVv6p+1qYPMRjJC7SwjsoTSX+83rkwt/qmtIrVW6bAsOf8ZkeR0v5ErPX
	 6Gr3+NqnuJt+0NyUCBAiIQARAteHdmvE4puMbY31CUkuLuDPAlhISt9W15e6opd5Gr
	 KwXAkv6M5venJ0m7v7JhnT++W7hFntBdtfpxAuJXUt3f1SKRnDht1wY1ZTLKvnjYmI
	 nRfCnQgflun0A==
Date: Tue, 8 Dec 2026 20:17:21 +0100
From: Nicolas Schier <nsc@kernel.org>
To: Greg KH <greg@kroah.com>
Cc: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Sasha Levin <sashal@kernel.org>, Mark Brown <broonie@kernel.org>,
	ChunAn Wu <an.wu@canonical.com>,
	Nathan Chancellor <nathan@kernel.org>, linux-serial@vger.kernel.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: linux-next: build failure after merge of the tty tree
Message-ID: <axhXwbxl2zFsK0yj@levanger>
Mail-Followup-To: Nicolas Schier <nsc@kernel.org>, Greg KH <greg@kroah.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Sasha Levin <sashal@kernel.org>, Mark Brown <broonie@kernel.org>,
	ChunAn Wu <an.wu@canonical.com>,
	Nathan Chancellor <nathan@kernel.org>, linux-serial@vger.kernel.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
References: <axbnubwZEwq3UnyG@sirena.org.uk>
 <20261207205946.962696-1-sashal@kernel.org>
 <2026120839-debunk-ducktail-ce82@gregkh>
 <20261208144949.2562130-1-sashal@kernel.org>
 <axg1EsXcg5uv1Cud@monoceros>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="X8PPNBSG9Pvu2XW1"
Content-Disposition: inline
In-Reply-To: <axg1EsXcg5uv1Cud@monoceros>


--X8PPNBSG9Pvu2XW1
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 05:51:36PM +0100, Uwe Kleine-K=F6nig wrote:
> On Tue, Dec 08, 2026 at 09:49:49AM -0500, Sasha Levin wrote:
> > On Tue, Dec 08, 2026 at 09:40:19AM +0900, Greg KH wrote:
> > > So I shoudl apply this to the tty tree, right?  Let me go do that,
> > > thanks!
> >=20
> > Sorry, I should have said: it won't apply to tty, Uwe is right. The
> > list of device-id includes in scripts/mod only exists in the kbuild
> > tree. tty still has the mod_devicetable.h catch-all there and builds
> > fine by itself.
> >=20
> > It's only needed once the two trees meet, so it has to be a fixup in
> > Mark's merge, and a note to Linus in whichever of the two pull requests
> > goes in second.
>=20
> Alternatively if one of the two commits is considered stable (or can be
> made stable) that one can be merged into the other tree to reduce the
> burden on Linus and the one creating the PR description because then git
> gets it right by its usual magic.

Thanks for the suggestion!


Greg, I pushed tag

  kbuild-mod-devicetable-deprecation-cont-7.5

to

  git://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git

which could be merged into your tree and then Sasha's fix can be
applied.


Otherwise, if you can provide something stable from the tty tree, I can
happily pre-merge this into kbuild for v7.5 instead.  I think that would
be even cleaner than using the kbuild tag mentioned above, as we should
get better bisecting compatibility.


--=20
Nicolas

--X8PPNBSG9Pvu2XW1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEh0E3p4c3JKeBvsLGB1IKcBYmEmkFAmsYV8AACgkQB1IKcBYm
Eml3qRAArwwNr1lan762/bXtqLSB2AzHpu+xZamdbtyZM095lNj5h6cA1McqCgtP
RRbGMUYMhOp2hY5/hyN1a0nIIvwM9c+AfB2DU7FjnykDg6OLluUzH6VoD6in2oED
aXX2mR80utPJwHpTVUVaEDfbtvRHqOeTgFlhUdoF6nEsEiOjU5iPzcMSdbjpLk6t
OkBc+Ry+Z/1Rlt/2SDWfeaP55gIR1zxLt9Py7+5/Zp+vuZtrCH4KSE7672unEgXo
wPl58jJWsH2I1tXTmhG+1Fgqzh9VXY4fJLtQaS4uWVpdQkMKnmTwD1KVLEVDs6zq
FxJEItlJnuABFey3qjxbxS5/draxuT8PEAzxwcL4ENvmLa8LOOzzI0Cna3AB1SFL
CBLQYdqmFlvqTdGedH4x6E1ypBZp4WZldhnz0NiDFyBl+GsKBoSefPrwf62bxyol
gJ8h3HgmnjRgA2/vOGn6xrcQ9TBuL+JfrUSYernUlhQuomsIOWEd9NbQu7wMe7HR
AKmANLVhqLaZYH8fbOXAnTkQIOmYaHxLsX78lNEZ+SPuQ89MZ8yapOB6dXlCo08L
inS0K9GKfUpTO/AbOvFqVqnsyKzA9Q4KYNKFOQH7C2HCetwiDbED7r72wD9ycVxY
hTxMkEqNofOPwn9Y57PiZiBRHiyfnPe6Eo2kaKmkYJ8PajH3Dbw=
=XPkc
-----END PGP SIGNATURE-----

--X8PPNBSG9Pvu2XW1--
