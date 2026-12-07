Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671071;
	b=VW/wh3ohyFK0ewoItZDMD4x3rNAQBPSYyof887WuvPWDKmmsZHGFwbLmYYHuvH52eVy3
	 12NoYtB7zA3lGdkpMomJSmiz753nt3XtNF1uxBdVBrmEmzgKDgRnJmQIRkf+ym1B8h+Wi
	 BzweVA9gCHdaC3fwLiHmVpmuVBIVT60yZoHugmE3cs8ccye48v9u42mSZtE2o90l1L0jm
	 on5na1hD1cUco83c0EdMxSChD6ew9qq5C4Jr8VYZvpwj2Sv5oP+kvsXK8n2DEhpTk/83W
	 uKbc1956uCFXmR9nKhb4KHTl5jBBdTIz0HZkBuu/OQjcPYSUlXhLhcJqrUaFmaRMRqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671071;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XjHgW49NOWEoZlrCVQnogBFCO3/eeYd36JfTrz8s/zw=;
	b=H5GNwdNP9enpNyuuURTjBfXeJkVz8Wk9d8Z2NhuAQnpoHPSKO0ZtOs361JhWuIcVY63v
	 sJGaXX7YjUZWpI8DCoaZHjmiB24l0wiu9k0srkXo/FRSL4QG+My+tBAot/M4cGC3hdn0k
	 oSSz9meR6sBW/ubPcVKFPEXsNpzFXJtSUmxDDWLVIWn1Xkn4/DkEP2Q/XlCxWkPVv1kCM
	 k0tgXrAbbfmlVA7y9qV4rh9k/LYbAOvE8KbAU7tSch493SP9NnNU+hBy5dDLksYCmuzJs
	 dumTZKF1mnQMaldEQut75uUSiQUfhiGJBS6OJi/T4ZLsax/yZ9ZNFhUWuOdqJ2qY3lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdsSgR4A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48402606A31D;
	Mon,  7 Dec 2026 19:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdsSgR4A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F8F51F00A10;
	Mon,  7 Dec 2026 19:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671071;
	bh=XjHgW49NOWEoZlrCVQnogBFCO3/eeYd36JfTrz8s/zw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AdsSgR4AuuUFzBXEnWDIh7PAIpAz6S1d0ahEmjZZI2eBdL7d5CewKCMVTJYjYxr9V
	 Ug18SVbwi0e1suCmrU0HCIvvdCpnm8lGNg7KN3a6E+FweoGLN8U0qRO0RZ+DWby3By
	 Tb6fZ21IafzdIdSPCcK0oVPSAtpt8k/jMz8Q8Az3KdfcI0A2RvMzg7tHhGqqw/JJQd
	 SEM1nQPHy+0kqIpnAoYCBP6egDCVxSx9ub+yNeQFw0PMFppTuiGiuFT/DnUzYUNE7z
	 YEoQANluLUyjxYEzTKLCCKVXZZ0wfOST+jb1OJPpqPspbkOTbqDYabb0Crz9VX6jgy
	 BsiakNJ9TYE+g==
Date: Mon, 7 Dec 2026 19:17:45 +0000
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
Subject: Re: [PATCH v2 5/5] x86/dts: Add MaxLinear MxL25641-HDK-6 board
Message-ID: <20261207-lumber-fructose-943ade918c7c@spud>
References: <cover.1796654085.git.daniel@makrotopia.org>
 <f917085e4c851b7dea272b4386697c25b648a117.1796654085.git.daniel@makrotopia.org>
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
	protocol="application/pgp-signature"; boundary="zkTTTEUWF5V0VV/R"
Content-Disposition: inline
In-Reply-To: <f917085e4c851b7dea272b4386697c25b648a117.1796654085.git.daniel@makrotopia.org>

--zkTTTEUWF5V0VV/R
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 02:51:09PM +0000, Daniel Golle wrote:
> Add device trees for the Lightning Mountain SoC family, its two-core
> member URX641 and the MxL25641-HDK-6 reference board. They describe
> what is needed to reach a shell on the serial console: the CPUs, the
> local and I/O APIC, the HPET, the clock and reset controllers and the
> ASC UART.
>=20
> The device trees are placed in arch/x86/boot/dts, where the dtbs,
> dtbs_check and dtbs_install targets of the top level Makefile find
> them.
>=20
> The e820 map of the vendor boot loader reports RAM above 4 GiB which
> the board lacks, so mem=3D4G has to be passed on the kernel command line.
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>
> ---
> v2:
>  - clocks and clock-names before interrupts in the ASC node, following
>    dts-coding-style.rst (found by Sashiko AI review)
> v1: https://lore.kernel.org/all/3e045651bcb25b2852aa8703e94fd55fb0ebec95.=
1796234065.git.daniel@makrotopia.org/
>=20
>  MAINTAINERS                                   |  1 +
>  arch/x86/boot/dts/Makefile                    |  2 +
>  arch/x86/boot/dts/maxlinear/Makefile          |  2 +
>  .../dts/maxlinear/lightning-mountain.dtsi     | 87 +++++++++++++++++++
>  .../x86/boot/dts/maxlinear/mxl25641-hdk-6.dts | 26 ++++++
>  arch/x86/boot/dts/maxlinear/urx641.dtsi       | 13 +++
>  6 files changed, 131 insertions(+)
>  create mode 100644 arch/x86/boot/dts/Makefile
>  create mode 100644 arch/x86/boot/dts/maxlinear/Makefile
>  create mode 100644 arch/x86/boot/dts/maxlinear/lightning-mountain.dtsi
>  create mode 100644 arch/x86/boot/dts/maxlinear/mxl25641-hdk-6.dts
>  create mode 100644 arch/x86/boot/dts/maxlinear/urx641.dtsi
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 0366c548f154e..a09d7ed1d32d0 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -16615,6 +16615,7 @@ MAXLINEAR LIGHTNING MOUNTAIN SOC SUPPORT
>  M:	Daniel Golle <daniel@makrotopia.org>
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/x86/maxlinear.yaml
> +F:	arch/x86/boot/dts/maxlinear/
> =20
>  MAXLINEAR MXL862XX SWITCH DRIVER
>  M:	Daniel Golle <daniel@makrotopia.org>
> diff --git a/arch/x86/boot/dts/Makefile b/arch/x86/boot/dts/Makefile
> new file mode 100644
> index 0000000000000..d1ff013a06201
> --- /dev/null
> +++ b/arch/x86/boot/dts/Makefile
> @@ -0,0 +1,2 @@
> +# SPDX-License-Identifier: GPL-2.0
> +subdir-y +=3D maxlinear
> diff --git a/arch/x86/boot/dts/maxlinear/Makefile b/arch/x86/boot/dts/max=
linear/Makefile
> new file mode 100644
> index 0000000000000..e4e8d079e4374
> --- /dev/null
> +++ b/arch/x86/boot/dts/maxlinear/Makefile
> @@ -0,0 +1,2 @@
> +# SPDX-License-Identifier: GPL-2.0
> +dtb-$(CONFIG_X86_MAXLINEAR_LGM) +=3D mxl25641-hdk-6.dtb
> diff --git a/arch/x86/boot/dts/maxlinear/lightning-mountain.dtsi b/arch/x=
86/boot/dts/maxlinear/lightning-mountain.dtsi
> new file mode 100644
> index 0000000000000..c226dc99c28be
> --- /dev/null
> +++ b/arch/x86/boot/dts/maxlinear/lightning-mountain.dtsi
> @@ -0,0 +1,87 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +/*
> + * Copyright (C) 2026 Daniel Golle <daniel@makrotopia.org>
> + */
> +
> +#include <dt-bindings/clock/intel,lgm-clk.h>
> +
> +/ {
> +	#address-cells =3D <1>;
> +	#size-cells =3D <1>;
> +
> +	cpus {
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +
> +		cpu0: cpu@0 {
> +			device_type =3D "cpu";
> +			reg =3D <0x0>;
> +		};
> +
> +		cpu1: cpu@2 {
> +			device_type =3D "cpu";
> +			reg =3D <0x2>;
> +		};
> +
> +		cpu2: cpu@8 {
> +			device_type =3D "cpu";
> +			reg =3D <0x8>;
> +		};
> +
> +		cpu3: cpu@a {
> +			device_type =3D "cpu";
> +			reg =3D <0xa>;
> +		};
> +	};
> +
> +	soc {
> +		compatible =3D "simple-bus";
> +		ranges;
> +		#address-cells =3D <1>;
> +		#size-cells =3D <1>;
> +		interrupt-parent =3D <&ioapic>;
> +
> +		rcu: reset-controller@e0000000 {
> +			compatible =3D "intel,rcu-lgm";
> +			reg =3D <0xe0000000 0x20000>;
> +			#reset-cells =3D <2>;
> +			intel,global-reset =3D <0x10 30>;
> +		};
> +
> +		cgu: clock-controller@e0200000 {
> +			compatible =3D "intel,cgu-lgm";
> +			reg =3D <0xe0200000 0x33c>;
> +			#clock-cells =3D <1>;
> +		};
> +
> +		asc0: serial@e0a00000 {
> +			compatible =3D "intel,lgm-asc";
> +			reg =3D <0xe0a00000 0x1000>;
> +			clocks =3D <&cgu LGM_CLK_NOC4>, <&cgu LGM_GCLK_ASC0>;
> +			clock-names =3D "freq", "asc";
> +			interrupts =3D <128 1>;
> +
> +			status =3D "disabled";
> +		};
> +
> +		ioapic: interrupt-controller@fec00000 {
> +			compatible =3D "intel,ce4100-ioapic";

This needs a soc-specific compatible.

> +			reg =3D <0xfec00000 0x1000>;
> +			interrupt-controller;
> +			#interrupt-cells =3D <2>;
> +		};
> +
> +		hpet: timer@fed00000 {
> +			compatible =3D "intel,ce4100-hpet";

As does this.

> +			reg =3D <0xfed00000 0x400>;
> +		};
> +
> +		lapic: interrupt-controller@fee00000 {
> +			compatible =3D "intel,ce4100-lapic";

And this. It's fine if they fall back to ce4100.

> +			reg =3D <0xfee00000 0x1000>;
> +			interrupt-controller;
> +			#interrupt-cells =3D <2>;
> +			intel,virtual-wire-mode;
> +		};
> +	};
> +};
> diff --git a/arch/x86/boot/dts/maxlinear/mxl25641-hdk-6.dts b/arch/x86/bo=
ot/dts/maxlinear/mxl25641-hdk-6.dts
> new file mode 100644
> index 0000000000000..16be62aa28357
> --- /dev/null
> +++ b/arch/x86/boot/dts/maxlinear/mxl25641-hdk-6.dts
> @@ -0,0 +1,26 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +/*
> + * Copyright (C) 2026 Daniel Golle <daniel@makrotopia.org>
> + */
> +
> +/dts-v1/;
> +
> +#include "urx641.dtsi"
> +
> +/ {
> +	model =3D "MaxLinear MxL25641-HDK-6";
> +	compatible =3D "maxlinear,mxl25641-hdk-6", "maxlinear,urx641",
> +		     "intel,lgm";
> +
> +	aliases {
> +		serial0 =3D &asc0;
> +	};
> +
> +	chosen {
> +		stdout-path =3D "serial0:115200n8";
> +	};
> +};
> +
> +&asc0 {
> +	status =3D "okay";
> +};
> diff --git a/arch/x86/boot/dts/maxlinear/urx641.dtsi b/arch/x86/boot/dts/=
maxlinear/urx641.dtsi
> new file mode 100644
> index 0000000000000..9897e1fdbc2d8
> --- /dev/null
> +++ b/arch/x86/boot/dts/maxlinear/urx641.dtsi
> @@ -0,0 +1,13 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +/*
> + * Copyright (C) 2026 Daniel Golle <daniel@makrotopia.org>
> + */
> +
> +#include "lightning-mountain.dtsi"
> +
> +/ {
> +	cpus {
> +		/delete-node/ cpu@8;
> +		/delete-node/ cpu@a;
> +	};
> +};
> --=20
> 2.56.1

--zkTTTEUWF5V0VV/R
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcGWQAKCRB4tDGHoIJi
0nM8AQDt/nZtLbS2XvdbSHwUo4ZOWZcoV8EFX3kllVB5LJBjPwD/b9UdEbfUFw4J
0KxUjIfxHZM7cV1Q77Km4+2fHHWzbQk=
=Tzpr
-----END PGP SIGNATURE-----

--zkTTTEUWF5V0VV/R--
