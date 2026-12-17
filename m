Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472711;
	b=XGHzLP+frTDnAlGAAqKzurm9/4I6nqAXKxT6ZA16Xh2UHpyODgWOiseYR/kmll0KAQAQ
	 md7rgmTTo06L3IdQG22mLZ0ZP1wvC7tN1fV6PUC0DjlaH0G1Y9VmuE2nFT9d+mwI8C8+P
	 faucBFCrsfD5cSTsSsY9ZygX0VAA4F+RnoNFwtdpkgNW+5TKF21Lz8914ei/jWrsavKsr
	 Ol2dUA8hTQcjxZHvdi7GJEZwdu7g5VnGU4U0jWneMEmaoX+2NFQd2d1nXDWSicz6HaFk+
	 a16GSRu+mBZw225cSmLReZMBZYMftKY5aVwIdx8tFLYApj3RH4tarw2WqF4hTBCCygg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=98rsLIDJ6TdjAM8h9tXR+uplcrgTSGPOnsfCZoyKY/c=;
	b=0rCCAB6UGgDlcASLxWZ5XPpFngFL7XoI94s+i3uYOU5JNlSPpi3XwjQUZaL3nySS1AID
	 y+bCx+Zf/Ujzl4a+KDIOqY8rtBhQfxNbU2tURxcuDbwvnIjTlOd9eBbOO2egLrRCwiKwn
	 vBTK4clXpRE1NlqlGNAGaR+Wi+EpQxXhRlnjxi5vhm25UKMvVSUpVKaHSHJdv2/L17zzk
	 ShrOfFi0HjkyA1LQwxob01gukeSpd9ljRHCDKZkdGQ4p8ZI0f4vpKlfoJ19ZesmjPBw4r
	 BACgTasFFFHFY2utu8YOlm+4jyQYpXtrtQC0kjNVzELzpdcDsr6NjhrfUj1pYYOIwpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gprdwJRs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F7E606A320;
	Thu, 17 Dec 2026 01:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gprdwJRs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2B771F00936;
	Thu, 17 Dec 2026 01:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472711;
	bh=98rsLIDJ6TdjAM8h9tXR+uplcrgTSGPOnsfCZoyKY/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gprdwJRs8OdnreXCfJ9qMPQ+FCZBiy04MwfxpwGyBtpy8cCqMCSzHMiGy4DqY1wXE
	 hnguJ7O4CmobBjB5AEeaxqgzryOVVwh8iTWMiDmWfHwDhXbCzfDrh7nxK1XoLYl0Dh
	 ZkwrWpb+JZ+Eq8jDUgsqK5XnuWhrHgJALY6xzzu0UsImcfeVnzryRpGnfA7hei47z+
	 tj8ng9Y5KsnToDbuHzfjS0b/8ZFsGxbrPdEsuotoOKaoDntJOV0mzwp9BhLc2ovDds
	 STxcixNIQEPr9lW2XF6AALrZdZNpI8KLF4wxNhLXU1bYVwr/NbuHwTgkhpsn/6PUFh
	 FH1wlFvx38gzg==
Message-ID: <sashiko-outbox-274338@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/7] x86/dts: Add MaxLinear MxL25641-HDK-6 board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Golle" <daniel@makrotopia.org>, devicetree@vger.kernel.org, linux-serial@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <dc415c474bff756e1814429949d0fe990e2a71a1.1797469863.git.daniel@makrotopia.org>
References: <cover.1797469863.git.daniel@makrotopia.org>
 <dc415c474bff756e1814429949d0fe990e2a71a1.1797469863.git.daniel@makrotopia.org>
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
Date: Thu, 17 Dec 2026 01:58:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] x86/dts: cgu node cannot probe with clk-lgm
  syscon_node_to_regmap()
--

commit 29ffb1aa8a6ed94ef7014ed23822942675d45e44
Author: Daniel Golle <daniel@makrotopia.org>

x86/dts: Add MaxLinear MxL25641-HDK-6 board

This commit adds device trees for the MaxLinear Lightning Mountain SoC
family, the two-core URX641 variant, and the MxL25641-HDK-6 reference
board, along with the arch/x86/boot/dts Makefiles and a MAINTAINERS entry.

> diff --git a/arch/x86/boot/dts/maxlinear/lightning-mountain.dtsi b/arch/x=
86/boot/dts/maxlinear/lightning-mountain.dtsi
> new file mode 100644
> index 0000000000000..258bf42b280fe
> --- /dev/null
> +++ b/arch/x86/boot/dts/maxlinear/lightning-mountain.dtsi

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
Can the cgu clock controller probe with the in-tree clk-lgm driver?

lgm_cgu_probe() in drivers/clk/x86/clk-lgm.c calls syscon_node_to_regmap(),
which requires "syscon" in compatible to create a regmap.  Because cgu only
lists "intel,cgu-lgm" (matching intel,cgu-lgm.yaml) and nothing registers a
syscon regmap for it, lgm_cgu_probe() returns -EPROBE_DEFER permanently.

Without the cgu clock provider, asc0 fails to get its freq clock in
lqasc_probe() and the serial console cannot come up.  Either clk-lgm.c
should use devm_regmap_init_mmio() or device_node_to_regmap(), or both
intel,cgu-lgm.yaml and this node need "syscon".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797469863.gi=
t.daniel@makrotopia.org?part=3D7
