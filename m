Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790886;
	b=Z7fTVGhF+b2N2zgH1zR6RIZSKXnIqtCHSRyZHjYY669koglkMI/aToKKdsREGVoUO6aQ
	 VMo/TGO2IWpkhip1yM43v50HWs06GNK33nACCeiGzuTFdriyqK8Ljyvoi3zS9AxhESMlZ
	 MtW0cuDX1OKxoG56tNSR91Hr8W7po85ekBFmxvTotbySmXAiFR4mFMNjjkSdSpMfM6L4V
	 vTYxXUB+1KhloVz42Q9NSuaHcwfgyYBLBmT52tfhkteQiRedWvEhREiXImF+vFgBVJjmC
	 dNPgSLusstDLWqBwxX+c0EsScsOwKol1yBqVatEyCiBbwqeItWl8ITAha0gVX9LOC0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EvCL5YXb01rgdPRTV9mI7eft27UuRvHvsTlrw2QWwvg=;
	b=3hzwELJdNGhd9/o+UDWN6UQ88P6OVZ5srqFJ2e0Nou4WGtlBTWZQftPkMYGymSBjeMxn
	 sZyuIW7kV9Ne2pVks/S9fAzpLlAKZpoKAIrp1J1PFYsAu5mrT+jdvAMb4D0JSNc3fnnc+
	 11VaePgN3wDwfL3GFAo4FmRezbAcQUdzECVTgqIYFYcgZjIbUYeumrRr9CpoLLlEF9W+B
	 8k/0cOowqw/6afnwQd+ozGCgikhPNdac8AJVuYPJr4XcPAQziIoOtyzOTjM1Y23SkQSjC
	 MHyYjevA3qmAT2KQx6ePw4cYWdZ0Sxha3VPdp81qdgWuNlum+rAymPjxpwPwAYQJ+ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hstpNu3Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68AE3606A32F;
	Sun, 20 Dec 2026 18:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hstpNu3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3C781F000D9;
	Sun, 20 Dec 2026 18:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790886;
	bh=EvCL5YXb01rgdPRTV9mI7eft27UuRvHvsTlrw2QWwvg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hstpNu3ZxSzfXhTx2MU4XJis03ppDq+zJM68ABL3yXS2zmVag5Hctyj29M1E6AYAm
	 ZbFSmyOt8M34XmZe5LE1DIcD4hmLdRvUm1xmJJ6lKpRO6lB7YecRUvDdU1vu4AnFlk
	 4rp0Un8G6XzOnrH/7+5FfX6TGxMqZD5lQb10pcbeAumEouvXmdKDvQpVWmJue5CNsa
	 zg9l637UxmlXjcKiNW2rtYPuAWkjTUThjTLaGDGYSkRptQBS9UhVek92OwpHMDcLjP
	 cwhNOGCw9hTKy8pdZlvM+3hIEAqYPz/VEBaKmESHifU0//btrR0B9R+iVoFS6b7pv5
	 SPrAFoCzp5yMg==
Message-ID: <sashiko-outbox-280616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 8/9] arm64: dts: renesas: Add initial SoC DTSI for
 the RZ/T2N SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261220-t2n_bringup-v3-8-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
 <20261220-t2n_bringup-v3-8-0c49efc7d5f2@bp.renesas.com>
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
Date: Sun, 20 Dec 2026 18:21:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] arm64: dts: renesas: sci1 uses undocumented
  renesas,r9a07g076-rsci compatible
- [Low] arm64: dts: renesas: root compatible renesas,r9a07g076 missing
  in renesas.yaml
- [Low] arm64: dts: renesas: non-generic fixed-clock names coupled to
  clk driver ABI
--

commit 4a661066942c6047965a99bb0e041d5705cf2dc7
Author: Biju Das <biju.das.jz@bp.renesas.com>

arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC

This commit adds the initial device tree source include file for the Renesas
RZ/T2N (R9A07G076) SoC, describing the external clocks, two Cortex-A55 CPUs,
RSCI1, CPG, GICv3, and ARMv8 architected timer.

> diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot=
/dts/renesas/r9a07g076.dtsi
> new file mode 100644
> index 0000000000000..09044cd5f4809
> --- /dev/null
> +++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
> @@ -0,0 +1,124 @@

[ ... ]

> +/ {
> +	compatible =3D "renesas,r9a07g076";

[Severity: Low]
Is the root compatible string "renesas,r9a07g076" missing from
Documentation/devicetree/bindings/soc/renesas/renesas.yaml?  Without a
binding entry for RZ/T2N, make dtbs_check fails root-node schema validation
for board device trees that include this dtsi.

[ ... ]

> +	extal_clk: extal {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		/* This value must be overridden by the board */
> +		clock-frequency =3D <0>;
> +	};

[ ... ]

> +	sciext_clk: sciextclk {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		/* This value must be overridden by the board */
> +		clock-frequency =3D <0>;
> +	};

[Severity: Low]
Should the fixed-clock nodes extal, sciextclk, and tck use generic clock-*
node names?  Documentation/devicetree/bindings/clock/fixed-clock.yaml marks
arbitrary fixed-clock node names as deprecated.

Also, drivers/clk/renesas/r9a07g076-cgc-clma.c hardcodes "sciextclk" in
sel_sciasync[], and _of_fixed_clk_setup() defaults to node->name when
clock-output-names is absent.  That makes the sciextclk node name a driver
ABI: renaming it breaks .sci1async parent lookup without fw_name.

[ ... ]

> +		sci1: serial@80005400 {
> +			compatible =3D "renesas,r9a07g076-rsci", "renesas,r9a09g077-rsci";

[Severity: Low]
Does Documentation/devicetree/bindings/serial/renesas,rsci.yaml need an
entry for "renesas,r9a07g076-rsci"?  Although the "renesas,r9a09g077-rsci"
fallback allows the driver to bind, make dtbs_check fails schema validation
on /soc/serial@80005400 without the SoC-specific compatible documented.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-t2n_bringu=
p-v3-0-0c49efc7d5f2@bp.renesas.com?part=3D8
