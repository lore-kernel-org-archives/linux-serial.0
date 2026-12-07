Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674535;
	b=D9S8vgxPMJhBZnrugPPprPHU2/EYLwmujNusrAMcoSg6bCRd6RnPQekYynpduheRJsC0
	 dFH6SR24MamUmOMODfSraGnogFTTIlQjMIHJgZ6NG/ePcYvHu5LtjQJcgh7sCyvTvYdK8
	 xHQTr+evulM3VcL0XELho+pa/eniUEf2PYNIcstFxnbuo5fRdmQ4wjTGeRX40vM2JPm4n
	 8SQ2vqSjZNT60ttrV4/YYneGXyqFICy7tb3lE0pw9q9dlJjwOAGgBg/oRNATKXLwrVjhn
	 SWUe8bEtg9UuoSiZxeMR5dxIaD+7ccaMkDnM2B7QZURwC1Ov0XQnOBgqGjuZxE+cCYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=k0KkQMdAIUuwgggRfvqYFOwiDsR6+c1lO56UX6Hrm/0=;
	b=KH8bYHmluEWnf6ZsNWADvucAzzBFgYSQRdlrj5K5c689B0xPNoYW3BKOCWczNhpLUBtG
	 3ez52tB+eFM2XBvArblQP5l+BKkjD/ncX+u8B6avxwRyvIY3UwGeq9kVVotsA0CGTDOjd
	 l5wOHyt27pwVzJC3z7s3dmn43VkgIYh0bg+6fh1r+4kNcTE9OfRqyXIK0EJe3nvVeCd/i
	 kWXZqO+ZmSzJZJTV+zO7SgMHaAkRO9vd3fJO+mOiW9FJQS7zLsYJAhkL6FTkpHv7hg3Ri
	 ohslNEU2q6OgYz140Cu+/FZhTz6qboHSgFJPjLLoekSI5qP+yc9VDNIDJjqAvjXVmcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvBQbiKs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F816606A686;
	Mon,  7 Dec 2026 20:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvBQbiKs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBA501F0093B;
	Mon,  7 Dec 2026 20:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674535;
	bh=k0KkQMdAIUuwgggRfvqYFOwiDsR6+c1lO56UX6Hrm/0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YvBQbiKss/9ao9+P5ES0MJr+YcpxlVYrCI6vDqb9LpsFHBQpOaruFQDKdqoqX4frw
	 p76fOHGFvcpL8hAGjmxZD2OVYTNuJXo87RQgO6cp7bRR5iQBQBW6/bitxXquTuegzc
	 EI1+brM2tlg4eD4KdKZg8KkaF2CzvxGecaNvMo15d8PViPjpBJoWxfepvwvVMNk80a
	 0gvyFnPSNZ6dM6jCtGPn876R6vBgW6SUOnOf9BSUi1TV5bOnxXD01BnO8BV1VlQHTy
	 SR8J69dUkyQwt9iZ9tqrPpR5m1Bl1kiKzxD/7NacDOUVZ2TZXaDL5BVMoTEcMBzHSN
	 CxUK7qbcq8JFg==
Message-ID: <sashiko-outbox-254987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] arm64: dts: renesas: Add initial SoC DTSI for the
 RZ/T2N SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261207-t2n_bringup-v1-7-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-7-16d01baa330a@bp.renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:15:34 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: renesas: sci1 uses undocumented and unmatched
  r9a07g076-rsci
- [Low] arm64: dts: renesas: non-generic fixed-clock names coupled to
  clk driver ABI
--

commit 2f8ad68d58414fcfba76be8d0afd877f822e9a9c
Author: Biju Das <biju.das.jz@bp.renesas.com>

arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC

This commit adds the initial device tree source include for the Renesas
RZ/T2N (R9A07G076) SoC, describing the Cortex-A55 CPUs, fixed clocks,
PSCI, RSCI UART, CPG clock controller, GICv3, and ARMv8 timer.

> diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot=
/dts/renesas/r9a07g076.dtsi
> new file mode 100644
> index 0000000000000..ec9ec25a6fe48
> --- /dev/null
> +++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
> @@ -0,0 +1,117 @@

[ ... ]

> +	extal: extal {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		/* This value must be overridden by the board */
> +		clock-frequency =3D <0>;
> +	};
> +
> +	sciextclk: sciextclk {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		/* This value must be overridden by the board */
> +		clock-frequency =3D <0>;
> +	};
> +
> +	psci {
> +		compatible =3D "arm,psci-1.0", "arm,psci-0.2";
> +		method =3D "smc";
> +	};

[Severity: Low]
Should extal and sciextclk use generic clock-* node names, since
Documentation/devicetree/bindings/clock/fixed-clock.yaml deprecates
arbitrary names?

Without clock-output-names, _of_fixed_clk_setup() uses node->name, and
sel_sciasync[] in drivers/clk/renesas/r9a07g076-cgc-clma.c hardcodes
"sciextclk".  Renaming the node to a generic name will break .sci1async
parent lookup unless the driver resolves it via clk_parent_data.fw_name.

Also, sciextclk is placed before psci, out of alphabetical order for root
nodes without unit addresses.

[ ... ]

> +		sci1: serial@80005400 {
> +			compatible =3D "renesas,r9a07g076-rsci";
> +			reg =3D <0 0x80005400 0 0x400>;
> +			interrupts =3D <GIC_SPI 469 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 470 IRQ_TYPE_EDGE_RISING>,
> +				     <GIC_SPI 471 IRQ_TYPE_EDGE_RISING>,
> +				     <GIC_SPI 472 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names =3D "eri", "rxi", "txi", "tei";
> +			clocks =3D <&cpg CPG_MOD 9>, <&cpg CPG_CORE R9A07G076_CLK_PCLKM>;
> +			clock-names =3D "operation", "bus";
> +			power-domains =3D <&cpg>;
> +			status =3D "disabled";
> +		};

[Severity: High]
Can sci1 probe or pass dtbs_check with only "renesas,r9a07g076-rsci" as
its compatible string?

That compatible is missing from renesas,rsci.yaml, from of_sci_match in
drivers/tty/serial/sh-sci.c, and from OF_EARLYCON_DECLARE in
drivers/tty/serial/rsci.c.  As a result, dtbs_check fails and neither the
serial driver nor earlycon binds to sci1, breaking the board console.

Document renesas,r9a07g076-rsci in
Documentation/devicetree/bindings/serial/renesas,rsci.yaml and either add
the renesas,r9a09g077-rsci fallback (if register-compatible) or add match
entries to sh-sci.c and rsci.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-t2n_bringu=
p-v1-0-16d01baa330a@bp.renesas.com?part=3D7
