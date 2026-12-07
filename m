Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660253;
	b=TrOGKCnSF0kdmg/bYVZFom6ZhIQYMMqpYgiCI1HCVpdjP7rve3+AhuCKlhHTQ++cGeZx
	 SAchgiVJSoUFkGBtUhLNSObEheeNc6H6vhklmh8y6VgrjWvlxmRaIfOgJMplr0lFeeNkC
	 GjqVA2vb0jrglZqjDZWFhKH/npEdgetFk7mUnleu01KeFnZNkypmwgGy6JMLwPFHZO2Fd
	 DRwmX2tvxmNpdZ/Dkr7uELk/XYo/evCDG9oDYJzVnnCm6v0hEkXydvU4Bz12e5sotJTPA
	 EcS+GMq8K30VxXEi1EHKdSSru8PD37NOzck0jgeZBgyv0XsKwPlFi7XLNBpdSsA3YAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EfoDDNvne4iDox7lcifsPWIt7TJAbXCfsaAwe7mpDoQ=;
	b=I+OI2pc+iSvhN4HVTpJZdsuGhTiaddwI25N6Eeiikm75TQZavlYx6NfOGKyCB9OQy5rC
	 zFK9UU/cQTNV5rwzelJ1SKCvn7uGRzIssIEd1jsce38R9bpcmjm4wJam6lk3HxhwBGolj
	 y+UBDI7K6NSyRzXkoa3sHFGBFqg9fflRW558nvw1gbiHEPrrEBbkcYIo0OMWUrKUhHqXl
	 uVfOM8BcIsWnZLhhlod7Ih14j2P42MrD7ilP1e1KZzQxT2ZP1eZ4fDOMonOBOaZEvzU+x
	 05jJiAWQb986PhV5mMDzvroEj2CotD49TrX8p4OGTGSIaZWCqDV332SWwLvKFvm5n5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWluzLkP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F42606A33E;
	Mon,  7 Dec 2026 16:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWluzLkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 575631F0093B;
	Mon,  7 Dec 2026 16:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660252;
	bh=EfoDDNvne4iDox7lcifsPWIt7TJAbXCfsaAwe7mpDoQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DWluzLkPK1134RF7nXb6x6FH76enQDE0HwMTcyNURrNuokiSX4To6dtW8W2g58We9
	 0YXus7vhiS6kTqgreayWFMIEiIfheG4XDB7+6blnX2NgvUgeoaPiuJuASlfWt3DeBG
	 RSZoOLf1oE5tQ5d/OOo4lOiIY3EELoTcyLrfZnqao3V2MhClRq5gP3jcccGCQ7kQbv
	 rFxm1njnJfocXFfyCA9zcwnaQiYTdBVVT3E4ZtjQm7ZqpR3+DjKArG2uj8HT/sOY6+
	 lCTzKAtvfF1/oFz2lP+WT/TFVBe+Qexp+VgErooKWi6UpZgdFffOgORBjfgNTGwhGD
	 sVvGnzbNmGAqA==
Message-ID: <sashiko-outbox-254449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] x86/dts: Add MaxLinear MxL25641-HDK-6 board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Golle" <daniel@makrotopia.org>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <f917085e4c851b7dea272b4386697c25b648a117.1796654085.git.daniel@makrotopia.org>
References: <cover.1796654085.git.daniel@makrotopia.org>
 <f917085e4c851b7dea272b4386697c25b648a117.1796654085.git.daniel@makrotopia.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:17:32 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] x86/dts: cgu node lacks syscon compatible required by
  lgm_cgu_probe()
--

commit 5a15880491c5ea59d7ad63f4ed40aca5339718d5
Author: Daniel Golle <daniel@makrotopia.org>

x86/dts: Add MaxLinear MxL25641-HDK-6 board

This commit adds device tree sources and Makefile wiring under
arch/x86/boot/dts/maxlinear/ for the Lightning Mountain SoC family,
the URX641 SoC, and the MaxLinear MxL25641-HDK-6 reference board.

> diff --git a/arch/x86/boot/dts/maxlinear/lightning-mountain.dtsi b/arch/x=
86/boot/dts/maxlinear/lightning-mountain.dtsi
> new file mode 100644
> index 0000000000000..c226dc99c28be
> --- /dev/null
> +++ b/arch/x86/boot/dts/maxlinear/lightning-mountain.dtsi
> @@ -0,0 +1,87 @@

[ ... ]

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

[Severity: High]
Can lgm_cgu_probe() probe this cgu node without a "syscon" compatible?

lgm_cgu_probe() in drivers/clk/x86/clk-lgm.c calls syscon_node_to_regmap(),
which only creates a regmap when the node is compatible with "syscon".
Since nothing registers a regmap for intel,cgu-lgm via
of_syscon_register_regmap(), lgm_cgu_probe() fails with -EPROBE_DEFER.

Without the CGU clock provider, asc0 cannot obtain its freq clock in
lqasc_probe(), breaking serial console bring-up on this board.

Because Documentation/devicetree/bindings/clock/intel,cgu-lgm.yaml constrai=
ns
compatible to "intel,cgu-lgm", lgm_cgu_probe() will need to map the registe=
rs
directly (e.g. with devm_regmap_init_mmio()) unless "syscon" is added to bo=
th
the binding and this DTS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796654085.gi=
t.daniel@makrotopia.org?part=3D5
