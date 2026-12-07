Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671155;
	b=Ube9kYK8XLzvQOI8oV5JDxuYsAlYBCXRsdZeKzYSdrg05bdl3aRrLcF+HJfrFvxUJ9Yn
	 V8vDCrv8SB50Z5Oj2Ukbelpti2zUvNIGSVZKYqcgbkDmbhr5EPme9dEW5IP3gKD2jH37I
	 kFJM0D12zp1GQLdV2fReNGK+SgU+6S2rGQTRRGY2NANq4O6DlTmYpI93XMr+Tt/VjZTrf
	 XYKsHbPMKW6Ebgi21i2XYRZVNu8VshpRg6FYIFJx49UN3HRDhM4V62RLKyHdxIdYgK3vl
	 LbLkowkdKdTWqTZZ6AKcGpdDXY37D/3U3V/qIaTOogSDdjSESJ47ggcSsmfjzyWqT/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671155;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fkPJORkRbyEZa0XH9SiUDmyWCINQvBsF9CCx7itVRQc=;
	b=4l+WM/JktV7+ZcEzWtTV77gjDAxHOmZwdIuwY7h7r/wNXSSiwtbRM3gM3VRD+m3Swm2W
	 k5TWQzgwcOZvEdccmEVZswEPJoCmrivRXwXVpnJZ2SlO3BLqz1y0tTRLVmBfxlsyuP6So
	 yhvI6pY/c3GSCMOH24ahKtJzcwZrJaROKZo49+REeZhuLTponMrMoFeciYzRgOrr0s5JA
	 F4Hp+3OyMy0JeQUUm9aWQKiQXB00lDWFfBszvOVdpxdlFTgLstV+Bfw87AUxNAzdPHwBC
	 Ta32l1iy+94ZPks3EBUcAPinYB75u9tVB0moOZ1pHssfTXW0mzml5VynOUSaB+5FroA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScT6paqK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C4D606A32D;
	Mon,  7 Dec 2026 19:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScT6paqK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15FDC1F00A11;
	Mon,  7 Dec 2026 19:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671155;
	bh=fkPJORkRbyEZa0XH9SiUDmyWCINQvBsF9CCx7itVRQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ScT6paqK642iJ+M+2T3tCo0EdBw6yRJtopFrD8NTw8ZXmMwbfKbVOR26HMwPFAG56
	 3EkBoSUxtih35M56AafRoRLSx4Cdncflgc373BKlVJiSFsCU6+vGa8uJXUGg22XJzW
	 p128D61Csmy9UUJS9s8UNzskAKY+sHGZMcgVXcz9vPOGtgbZHVQ8oAYrVgqd+YHjxv
	 bfT9VUUD5cza97zmnF5kU7f1d5JoJLXoVhfBX5tGSSloXdp1mLES+kI7+VOMgX4ePD
	 u0floCs1cKp4IAeu3iahGgJ2BrEOBBk0eBzbCuycpTBEl0pnLMtaewjLpl0nWll1Fp
	 CbbP2+24VhAmA==
Date: Mon, 7 Dec 2026 19:19:09 +0000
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
Subject: Re: [PATCH v2 2/5] dt-bindings: timer: Convert intel,ce4100-hpet to
 DT schema
Message-ID: <20261207-bullfrog-headset-c4bf05935e8d@spud>
References: <cover.1796654085.git.daniel@makrotopia.org>
 <090f61200e72ed91d3fd908f0a7ef7bb57397c2d.1796654085.git.daniel@makrotopia.org>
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
	protocol="application/pgp-signature"; boundary="72eWnd6EtP6rWCvo"
Content-Disposition: inline
In-Reply-To: <090f61200e72ed91d3fd908f0a7ef7bb57397c2d.1796654085.git.daniel@makrotopia.org>

--72eWnd6EtP6rWCvo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 02:50:28PM +0000, Daniel Golle wrote:
> Convert the binding of the HPET found in device tree described Intel
> SoCs to DT schema, so that device trees using it can be validated. The
> reg property, which the kernel reads to find the timer, becomes
> required.
>=20
> Sebastian Andrzej Siewior, who added the device tree support of x86
> and the CE4100 device tree, is listed as maintainer of the schema,
> and the schema is added to the x86 HPET entry of MAINTAINERS.
>=20
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Conversion is fine, but you'll need a patch on top adding a compatible
for lgm.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

Thanks,
Conor.

> ---
> v2:
>  - Sebastian Andrzej Siewior as maintainer of the schema in place of
>    me, as I have no CE4100 hardware
>  - schema added to the HPET: x86 entry of MAINTAINERS
> v1: https://lore.kernel.org/all/1f0ed22909f5051d243b02678e5ebc047e7119ae.=
1796234065.git.daniel@makrotopia.org/
>=20
>  .../bindings/timer/intel,ce4100-hpet.yaml     | 37 +++++++++++++++++++
>  .../devicetree/bindings/x86/timer.txt         |  6 ---
>  MAINTAINERS                                   |  1 +
>  3 files changed, 38 insertions(+), 6 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/timer/intel,ce4100-=
hpet.yaml
>  delete mode 100644 Documentation/devicetree/bindings/x86/timer.txt
>=20
> diff --git a/Documentation/devicetree/bindings/timer/intel,ce4100-hpet.ya=
ml b/Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml
> new file mode 100644
> index 0000000000000..38e5b93c0ed79
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml
> @@ -0,0 +1,37 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/timer/intel,ce4100-hpet.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Intel High Precision Event Timer (HPET)
> +
> +maintainers:
> +  - Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> +
> +description:
> +  The HPET of Intel SoCs which are described by a device tree. Like other
> +  generic devices of these SoCs it carries the ce4100 name in its compat=
ible
> +  because it first appeared in the CE4100 SoC.
> +
> +properties:
> +  compatible:
> +    const: intel,ce4100-hpet
> +
> +  reg:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    timer@fed00000 {
> +        compatible =3D "intel,ce4100-hpet";
> +        reg =3D <0xfed00000 0x200>;
> +    };
> +
> +...
> diff --git a/Documentation/devicetree/bindings/x86/timer.txt b/Documentat=
ion/devicetree/bindings/x86/timer.txt
> deleted file mode 100644
> index c688af58e3bdb..0000000000000
> --- a/Documentation/devicetree/bindings/x86/timer.txt
> +++ /dev/null
> @@ -1,6 +0,0 @@
> -Timers
> -------
> -
> -* High Precision Event Timer (HPET)
> -  Required property:
> -     compatible =3D "intel,ce4100-hpet";
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 82073ff639b21..d24d4b983aa37 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12253,6 +12253,7 @@ F:	include/uapi/linux/hpet.h
> =20
>  HPET:	x86
>  S:	Orphan
> +F:	Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml
>  F:	arch/x86/include/asm/hpet.h
>  F:	arch/x86/kernel/hpet.c
> =20
> --=20
> 2.56.1

--72eWnd6EtP6rWCvo
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcGrAAKCRB4tDGHoIJi
0rbCAP4jcNzaRhm8Hg6gmELQLWQ7snYC2Ldqy5++WmkmmW/XJQEAitWctPW6+Cu8
MdTRATBfnMOKAHknWM77L4lOoD91nwM=
=9GPf
-----END PGP SIGNATURE-----

--72eWnd6EtP6rWCvo--
