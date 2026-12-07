Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670218;
	b=dSholQVc0puZI0WPc3wF3IbdTEZiOO9oR8BatuWp3xIXFPVe+t1j0kzvA9eSGrF7XuHt
	 EtbiySKEdg0xzH3BglB2ygwpAaAb+vUbb9YZMZfshcDNQ5Wk8xWon3etGnVwvSTk0t5v2
	 L++qv/mhcAPRaY0JfOChuZjtnffdBs42NDdERzxjZUTlkSwslJnurYC6uD4EXDOu2Shl/
	 92fyiRm+xcGLe3GWcI1gN2BBJSOAqbcwyqaKyfF+s1N4jrRGo0U+btsMdgVNYzggBdWLo
	 QBRXB+aEj+HYRLMjoLlqxzjzQPJ1wSH0WyVlNASDBNDdl76zaHusbDe8rOWTGgBFDnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670218;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=77tZ7kTNvWg6yPRpDVBCdp63xOTKm9TheKCLZY6AN/M=;
	b=UAQUG8fysDVDIM20JlbpLFtTzrSkAWu/tEu+WH5sB0Bt5bBbCeZRvo1sZQ6VEsMxXVgJ
	 RdNTt1eSfKuzJ3tGnWz5MjBNUA9jf1JzZg9QsD93If1wEnBii78E+oeLE3S3f2EzOnCXa
	 IflehseQkVIjLFMbD9TSk1RN5Wa4qKlDiRCVJh7wt73cc1qK3J+YPMqYsaaMYQJnJc4yY
	 jc4eZGCXbv22VGiUOdWnGszPCDFC4l6MftNEzWhseNOBaULB/4wsXoJ/xZKIkUnPB1TcP
	 /k8dG4wVfo/ueBTohSqoyc+DhQjIQT2lWoixV+vdnRtJmb7NqZGvemIZaTEh7gyV2/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/sUAlg8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9EE606A31D;
	Mon,  7 Dec 2026 19:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/sUAlg8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 148DD1F00936;
	Mon,  7 Dec 2026 19:03:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670218;
	bh=77tZ7kTNvWg6yPRpDVBCdp63xOTKm9TheKCLZY6AN/M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a/sUAlg8+iprU46dxdXL9pbIwTzZFtIJ0YhkVlUNwcBzYALcU9JwC71Cz418CrMk1
	 DuEKvv37f6DPMJOERQXM/7mBrioCeuxRJk/jcYr1Im1KDj2FUZI8u+nP7dOwMxJz/v
	 2wBtP0FQfiZBshoHIrhZ1+9A0nKTX8UTXGJjizpKCwBB1Au42OiWRSem/tsZTUFxTR
	 df/XggogCb9+nO7pVBISSljtSnbkZBGnLPiZjDXV68oCuLwl4vBw2xDZ2xzRYRnbH/
	 kZx1eDmd5MkBoEIncSwI4g628s/k+TzG5kcVIQOpMmdTkUWUG/ecLFHibwFUzx8L4h
	 uYYY80TDrE1kw==
Date: Mon, 7 Dec 2026 19:03:32 +0000
From: Conor Dooley <conor@kernel.org>
To: Biju Das <biju.das.au@gmail.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH 3/8] dt-bindings: clock: renesas,cpg-mssr: Document
 RZ/T2N support
Message-ID: <20261207-grip-gown-f1465dfaf883@spud>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-3-16d01baa330a@bp.renesas.com>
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
	protocol="application/pgp-signature"; boundary="OG96Usx4qW+2Alhk"
Content-Disposition: inline
In-Reply-To: <20261207-t2n_bringup-v1-3-16d01baa330a@bp.renesas.com>

--OG96Usx4qW+2Alhk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 06:31:58PM +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> Document RZ/T2N (a.k.a. r9a07g076) cpg-mssr (Clock Pulse Generator)
> binding.
>=20
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
>  .../bindings/clock/renesas,cpg-mssr.yaml           | 30 ++++++++++++++++=
+++++-
>  .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 24 +++++++++++++++++
>  2 files changed, 53 insertions(+), 1 deletion(-)
>=20
> diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yam=
l b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> index 655154534c0f..1db1d1c70229 100644
> --- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> +++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> @@ -52,6 +52,7 @@ properties:
>        - renesas,r8a779f0-cpg-mssr # R-Car S4-8
>        - renesas,r8a779g0-cpg-mssr # R-Car V4H
>        - renesas,r8a779h0-cpg-mssr # R-Car V4M
> +      - renesas,r9a07g076-cpg-mssr # RZ/T2N
>        - renesas,r9a09g077-cpg-mssr # RZ/T2H
>        - renesas,r9a09g087-cpg-mssr # RZ/N2H
> =20
> @@ -75,6 +76,7 @@ properties:
>          - extal     # All
>          - extalr    # Most R-Car Gen3 and RZ/G2
>          - usb_extal # Most R-Car Gen2 and RZ/G1
> +        - sciextclk # RZ/T2N
> =20
>    '#clock-cells':
>      description: |
> @@ -108,6 +110,21 @@ required:
>    - '#power-domain-cells'
> =20
>  allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: renesas,r9a07g076-cpg-mssr
> +    then:
> +      properties:
> +        reg:
> +          minItems: 2
> +        clocks:
> +          minItems: 2
> +        clock-names:
> +          items:
> +            - const: extal
> +            - const: sciextclk
>    - if:
>        properties:
>          compatible:
> @@ -119,10 +136,21 @@ allOf:
>        properties:
>          reg:
>            minItems: 2
> +        clocks:
> +          maxItems: 1

I think you should call this one out in the commit message at the very
least. Otherwise,
Acked-by: Conor Dooley <conor.dooley@microchip.com>

Thanks,
Conor.

pw-bot: changes-requested

>          clock-names:
>            items:
>              - const: extal
> -    else:
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              enum:
> +                - renesas,r9a07g076-cpg-mssr
> +                - renesas,r9a09g077-cpg-mssr
> +                - renesas,r9a09g087-cpg-mssr
> +    then:
>        properties:
>          reg:
>            maxItems: 1
> diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/inc=
lude/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
> new file mode 100644
> index 000000000000..d554106dec23
> --- /dev/null
> +++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
> @@ -0,0 +1,24 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> + *
> + * Copyright (C) 2026 Renesas Electronics Corp.
> + */
> +
> +#ifndef __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__
> +#define __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__
> +
> +#include <dt-bindings/clock/renesas-cpg-mssr.h>
> +
> +/* R9A07G076 CPG Core Clocks */
> +#define R9A07G076_CLK_CA55C0		0
> +#define R9A07G076_CLK_CA55C1		1
> +#define R9A07G076_CLK_CA55S		2
> +#define R9A07G076_CLK_CR52_CPU0		3
> +#define R9A07G076_CLK_CR52_CPU1		4
> +#define R9A07G076_CLK_CKIO		5
> +#define R9A07G076_CLK_PCLKAH		6
> +#define R9A07G076_CLK_PCLKAM		7
> +#define R9A07G076_CLK_PCLKAL		8
> +#define R9A07G076_CLK_PCLKH		9
> +#define R9A07G076_CLK_PCLKM		10
> +
> +#endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__ */
>=20
> --=20
> 2.43.0
>=20
>=20

--OG96Usx4qW+2Alhk
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcDBAAKCRB4tDGHoIJi
0p+eAQCsNpKt0goZNxTtSVir3phEbPRNLDlde3AU9BskoJ5d8AEA3FX8hKeKq52p
Oznqinj2T63ZgU8Wyhy1F92EBzujngY=
=yede
-----END PGP SIGNATURE-----

--OG96Usx4qW+2Alhk--
