Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671229;
	b=hgF6ysnR9Kp1a9CU33wBJXfnBzFZs5IFBF90J57J86cTIFt1WepKir3sw8p52dqGLupT
	 JS4b7bLPjwQTSVvjC52zhgXNIBWg73AmjCPgONHiELHrOkbilmcwRUwjW0Dsi63a8pUA6
	 bwvDxgYg73Kofv2i/nvh+RF9aBytjVUVi0+73qnzgYPTSpbSnOBV9iVxgHqXk7pw3Ve8H
	 D9lMcnZZGB+rFnDRbYDzzIO12mx6Lva4GBW6zX7MHnwGCf3smhDuVMuKh5R9yhThDVxI9
	 47GRNoAT9qQE/5jFDltYAyb4SXIpkG745Rfh5WbDGiR0a6pyaOpHuriT9wPHioFXG1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671229;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=99KlPs7sZytlWZsNJ0KxWNv+F9CQg5i8ht3eipCJVms=;
	b=TjRPs+Wmex20l+6oDQTD6bLtMJUwObQrD8NIcajOlFyzz5VEGZPTmbBolDveUHWnsWDQ
	 VNCjSgZfF0mpr7Oh4qadbiomvGTivoYBlEj2FElk27LRwKgmVQGLtQCuqCBQ/IizZQEd1
	 YTy6gVyXnusDo/dxqEDYa4CAtsgWNYjiZfjiHXRIl0jVI0Gll9z6RyMvDdgY2mKS16WAn
	 f0q4Un1/u6AbDHWPamcuqDQEpLW07Xu/Y1msLFxXDDHL5+P3+O/n0Db5aanA9Ufl6QpTI
	 TaAGJRQSy+FlabjmZCjJ2fnv44cilHpUnHAIE4jsKKAAFRktetLNBCZWdCBpsNlJy7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTke+fTM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6454606A339;
	Mon,  7 Dec 2026 19:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTke+fTM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 658801F0093B;
	Mon,  7 Dec 2026 19:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671229;
	bh=99KlPs7sZytlWZsNJ0KxWNv+F9CQg5i8ht3eipCJVms=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iTke+fTM+8+feVw0WfVxTPjoQMTIyn0S2NRpkOdiqEiwbnvJXeJ6DKINvGoeKWGKI
	 DFUzvOt2U6XZnsYqtOlN6Yieizf1X+tnuCkffxq4wk3UFb36kgs+UZswDyH+pRCwCx
	 bk+DrnMIewYJh6OL0D1kAZCzK4Zk5sEUKfxz3Qjah880rXuNV7+l+6ekb/Tzd9URlG
	 TNIZj2chq1Ul12CSJ6JOOQbhQFD6+SX+ioGyALE0sTsPnssbwh2XTdaY99brgGId6N
	 W+HYQkU0A/nswOPxPUiftlPhyignWM/aggvY6uVcCZC8JghhlGEVQ6dItvdP3T4pVy
	 YDQGDSlbhKm9A==
Date: Mon, 7 Dec 2026 19:20:23 +0000
From: Conor Dooley <conor@kernel.org>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH v2 1/5] dt-bindings: serial: lantiq,asc: Add Lightning
 Mountain
Message-ID: <20261207-surprise-tightly-18144f88c5c7@spud>
References: <cover.1796654085.git.daniel@makrotopia.org>
 <20a282c2b349b7fff8e224c24b01161d3025dacb.1796654085.git.daniel@makrotopia.org>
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
	protocol="application/pgp-signature"; boundary="z+C/F0FCgG2hOr6a"
Content-Disposition: inline
In-Reply-To: <20a282c2b349b7fff8e224c24b01161d3025dacb.1796654085.git.daniel@makrotopia.org>

--z+C/F0FCgG2hOr6a
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--z+C/F0FCgG2hOr6a
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcG9wAKCRB4tDGHoIJi
0i/IAP9rlP9kvkRn7MwDA8m22kIaOQuIl371rASPEXTPEUWZ7wEA7uPi6Ostw7xG
XdmMZSiK7oH5XxYc0IRCLTKWPOcAcAY=
=Xr6r
-----END PGP SIGNATURE-----

--z+C/F0FCgG2hOr6a--
