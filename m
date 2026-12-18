Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625352;
	b=F9mjZa4lndgG3mY5mXmfElufiTnG6OQ0zWSsJMU8TXrnHGPKMYZcqqEQfnTmqqDS2I48
	 5Qu/WxL2Ayp77OY3ZYZ2hDDTyNY4Q6TpTjOYsHJHr65n8IdiLUGBa5p5FuAt7kzIiHw6F
	 KMX6bJOkxk1q3wwdCn0zHHLL3gmaY/VCvNzYt7ktjK64viSQucLnpC4305YD1liM80hJX
	 4TlOwVEXH5XobTXB6mhQFN9BrMOJl0OFS+hr/tY5H0D0Fn1hWGQ8moEsl8K8+uPBpC/XR
	 aC1XgHhil6vJBXHZYC3c+Cs6w5l6dAJqdLs5CJMp7/pnSX314HHpFqRE/Cl3dAF145g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625352;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dcpWDUuspfx8B6y3OC3wYktlidKJUnUn/SepfweeWTo=;
	b=1vllnhABIDTXpt9SO6C4/HdbfejxlC56jfG2gViCMzU2aESZEEX2YMdlqr+7kmw2a2/4
	 l3PyNwQfv1Zj61oaF7df7taMcIJyAQxC2xWhFjBTlJmciwFT9+MWOVd0gYmdBaKjzf90k
	 nkYfDi5BZLplzNMyUw2PiGhOAUXyCm3bjzZeywosikqzfZ8PG+nrCn84ZPEjTKuqwi6/K
	 +khmsJ6lnqVeWGKVIzuw1QNbee+EHW9mwqj+l3BP6xnulnDHpULjKGKWEsDqCB0AGz1bg
	 DLm5W7iwl3ao/s6GQApK+f+qR4rqoyLpr+erhKx/EPxDhk+4pJceinlirOj7YWa8bwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/muvMJV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A71606A32D;
	Fri, 18 Dec 2026 20:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/muvMJV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A375E1F000D9;
	Fri, 18 Dec 2026 20:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625351;
	bh=dcpWDUuspfx8B6y3OC3wYktlidKJUnUn/SepfweeWTo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a/muvMJVcApyQF3GrhWnf1bKldYoG/j5WUqCpOp78nfKJQWssij/dYf/v7Pq7Kaya
	 tCz+w4TMKYTbE3il2JRGzkW+ZCzy++GdEt5Ymke9HoaSvxJtVooT36GTlxp7r3knfC
	 l+Ko4hXsMBm0A9+nrho9Ejqyz3vyNXxZimBBwUxpDxpufydCLd1vuwbLWTEuNaoqKJ
	 +Ry+XKYpvm1f8gUpTGeq8yWHCSCEv33H8qJIHnJjyCYJ35oZPOd7diVPRr1rgfjh/2
	 FvKc37uWw5rk2+5PqTIh4RHMd2e22CtkcUR+/g4GWotN7e1MsXPIRGL3TN2UNJVStA
	 yXojuuyM/vS6A==
Message-ID: <sashiko-outbox-278634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] arm64: dts: renesas: Add initial SoC DTSI for
 the RZ/T2N SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261218-t2n_bringup-v2-8-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-8-ffed55f99d27@bp.renesas.com>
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
Date: Fri, 18 Dec 2026 20:22:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] arm64: dts: renesas: sci1 uses undocumented
  renesas,r9a07g076-rsci compatible
- [Low] arm64: dts: renesas: root compatible renesas,r9a07g076 missing
  in renesas.yaml
- [Low] arm64: dts: renesas: non-generic fixed-clock names coupled to
  clk driver ABI
--

commit 25da070a1abc57ed3b1bfea8be3c67e686876e5f
Author: Biju Das <biju.das.jz@bp.renesas.com>

arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC

This commit adds the initial Devicetree source include file for the Renesas
RZ/T2N (R9A07G076) SoC, defining the CPUs, external clocks, RSCI serial
port, CPG, GICv3, PSCI, and ARMv8 timer nodes.

> diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot=
/dts/renesas/r9a07g076.dtsi
> new file mode 100644
> index 0000000000000..5d09526e1ac47
> --- /dev/null
> +++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
> @@ -0,0 +1,124 @@

[ ... ]

> +/ {
> +	compatible =3D "renesas,r9a07g076";

[Severity: Low]
Should "renesas,r9a07g076" be documented in
Documentation/devicetree/bindings/soc/renesas/renesas.yaml?  Without a
binding entry, make dtbs_check fails root-node validation for boards
including this DTSI.

[ ... ]

> +		sci1: serial@80005400 {
> +			compatible =3D "renesas,r9a07g076-rsci", "renesas,r9a09g077-rsci";

[Severity: Low]
Is "renesas,r9a07g076-rsci" missing from
Documentation/devicetree/bindings/serial/renesas,rsci.yaml?  That schema
currently pairs only "renesas,r9a09g087-rsci" with the
"renesas,r9a09g077-rsci" fallback, so make dtbs_check fails on this node.

[ ... ]

> +	};
> +
> +	sciext_clk: sciextclk {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		/* This value must be overridden by the board */
> +		clock-frequency =3D <0>;
> +	};
> +
> +	tck_clk: tck {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		/* This value must be overridden by the board */
> +		clock-frequency =3D <0>;
> +	};

[Severity: Low]
Should the fixed-clock nodes extal, sciextclk, and tck use generic
clock-* node names?
Documentation/devicetree/bindings/clock/fixed-clock.yaml marks
non-clock-* names as deprecated.

sel_sciasync[] in drivers/clk/renesas/r9a07g076-cgc-clma.c also hardcodes
the global clock name "sciextclk".  Because _of_fixed_clk_setup() falls
back to node->name without clock-output-names, renaming sciextclk without
updating the driver breaks .sci1async parent lookup.

Also, sciextclk is placed after soc rather than in alphabetical order
among the root child nodes without unit addresses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-t2n_bringu=
p-v2-0-ffed55f99d27@bp.renesas.com?part=3D8
