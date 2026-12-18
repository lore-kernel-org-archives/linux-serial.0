Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619063;
	b=O5AuHOe8KkHoS+Kl8bnxSEO29ZkFNtTHqH2MfTRgGVSriXxcHb0opN8TS//ca/NOuf9P
	 yrpcittxpq8WEYdUbG/4A8lBSp/ggsceX++kRf9cXxG1LXtAsbef307sSgzoHINz1nGLV
	 iImpBeyyOvdsHYpJIjLEiwuv7X+c6nngeob9R1ZuQZ8c/7RtjKq1J8UuhFEzHndXRb+il
	 KXLL/6czzeZG1CqQlX2M9YXgbQaEYxiuSxurMJZH0A4M5V1D0vXA2vNyEXNIPdyRvSbht
	 fDg7jt60D0H3Nv1lqq8he6bGnhvcNRrd6h9p2Qedf0af47fX60BylSvgw0sXGKnc00g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619063;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cfvoLkfZz1Vfo0wByvwRWQA81z3/aypqm80DRnY/yWc=;
	b=YCmJdeDYsBpDi4wRkOEQQX540JIsB2gEw0gkjfZ64Z9KvizX8a6AvZ0HgnWBiQzUGkD3
	 bu3e21rEzuc6esOMLFB4j5xzsndrqyi05F2v5ZrN/0tUSLQsQlkVTbeRMkzgaYFXdizhh
	 YyTG0f6QPof5vQijh/zhjydid1uU0sY2uRT1eRdTdQPsGFsO7reCsQ0f4tB2cs7Re+85b
	 hstTWP8EwZX7FID1KgjsUEnchfyk5Uj6hgPXEYSWuPdr+THzLkEBXcJFaE6H1pWI3LHfa
	 QgEQvmprc5quW1nYXBVDWjcEzygDnUtgg/p/Urojs6XBrAFShfDidcdpTrgUTwO/p3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0mVQjLS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E40606A33A;
	Fri, 18 Dec 2026 18:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0mVQjLS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B8B21F000DE;
	Fri, 18 Dec 2026 18:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619062;
	bh=cfvoLkfZz1Vfo0wByvwRWQA81z3/aypqm80DRnY/yWc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I0mVQjLSkPFZWJSGymr71UH0OZnislwKrQiyGfllnACWuyypWkIwG509oM01Tu+Jw
	 2R2TwEMxla61uBGpWbBpjfPvg0x8FSth/wdLc6PttOvtVx5oRA3eFfBzPXsO6F7Dcu
	 j3gBxL3xT1pUFqa7BW82j5vNwUobM9Znht4Xj6Akx8Xq06Dh9TK0MshCmtoQjwv28H
	 L4qArH8nK+zAFmkuqEIZmq/hUGiG7go0Uqjn5rbzwu0SXPLvGoqK1rruGvHV0OABWJ
	 WvWi75UvQJYw6vEnDIy30DLj9iNbAmj6gUoG9inGX/hFIP9Z1djvhj8qxXG3M+NWg5
	 ey3Tl/VwheJgg==
Date: Fri, 18 Dec 2026 18:37:38 +0000
From: Conor Dooley <conor@kernel.org>
To: Biju Das <biju.das.au@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
 support
Message-ID: <20261218-affected-starship-628d02a90455@spud>
References: <20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com>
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
	protocol="application/pgp-signature"; boundary="kZpo0nWEZl/8EaLl"
Content-Disposition: inline
In-Reply-To: <20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com>

--kZpo0nWEZl/8EaLl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--kZpo0nWEZl/8EaLl
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV9cgAKCRB4tDGHoIJi
0topAP9L99AeXALXXOKOFR9MPxzJFMu0sWwL6TUE6bC0sJ3OugD/TkZ7eCIKS7KH
GMlQ+hnybbN+yW8cc3wWuJtcANX8aAA=
=aOoJ
-----END PGP SIGNATURE-----

--kZpo0nWEZl/8EaLl--
