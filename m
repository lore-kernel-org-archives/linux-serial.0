Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790690;
	b=KoR7mA8usgoZDRQxT7pzbMlU4iO9ZU3UzKHMwtasdECLXAG5wD5z9GDtFZ6vQ36nITFI
	 82yevJAwnHaBsBHYRCJwwZmKkWYuQ0Szmbwx3oWFMOQDoDsPaVG15ixntHkGtBCRwtQBG
	 nMyHJ8roMba9OL5oHC4N7gK7NC0Eub5sW+Fzvi/svNEt/n3Z7IA/WWWF1vnxtTkHflLos
	 gnwVFF3JRV4gQSBfiA/tuqmdrWrEwAAn4uE3N16+n/v+Iq//nm0/PWfbfRTYdEzigAYI2
	 yoCADuR1OnmwN5Bcug6Ifl0GfzaFv1Gq5+0rbt2pYIhVLfZKqrA0aV+KmMbPiB1jg+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790690;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jlh2GlrbErQ6+8bEmDMwT9yuQUdqwjYr1la3olPV3ww=;
	b=t2BgbfHqoXLRGdRuFP4+VTSpd1Zh4ZuDZrSet+xG7BOUPHc/hl5Efvz8q9xPmVuNRoex
	 ippSV7+UpFeMy5Mhf6aFxwH7vjjaGPYKKBOxTEjX9Xlc798FuHPQwmnEIeemcFyYhHXB4
	 BizFDf5qXD8ZvWv9+0j3S7PTMeUEdvvUpu+6bIUTE8KLQx9y6JY6LKaVsMrev+5gVMmsj
	 14FhOP2vsWtE5dAD+yLJLbahCLE2rcbFYpKf0W+uDOZZ4FDFmbY86Slca47q9VkWfEluy
	 O33Vryse0EKMB/sC2HcBUF9fVvEm+5aUiJSOkpoN74fTH+CwGEQodvlkIr8EKIHr3qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHOSmrGr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36CA606A31A;
	Sun, 20 Dec 2026 18:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHOSmrGr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 994CB1F000D9;
	Sun, 20 Dec 2026 18:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790689;
	bh=Jlh2GlrbErQ6+8bEmDMwT9yuQUdqwjYr1la3olPV3ww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dHOSmrGreHyQlTfn1LD8BeZ1E6FW3ghzfebA7Jzcu6ior/v8z1oD18P7R6QMapgvq
	 WKVjr5N9Dt1O2TxNOwKd1UKYcLAqYe2znhzBib/7WQwdtNkmYmrfOMdvXhKJH0bJXG
	 tb+Dzfh69nUIGAGKtT7bwbwd3igMZA7uW0FNSBVnqS6ikW90jWaG0x1L/dLL33MD00
	 eT/Rzbxr0HyY8dsxd4KY1xb/eQunWk1illcPQo6rKL875eURfoBiVNSSE2HS+ktBvO
	 LjdEQjbpYasRnIQBV6GV95oNRWc2h6tLjB9Ye0CPd2YMwuQjJqgsKFnr3hDOEe3lXc
	 vU6QaLIxcE8Sg==
Message-ID: <sashiko-outbox-280614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 9/9] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261220-t2n_bringup-v3-9-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
 <20261220-t2n_bringup-v3-9-0c49efc7d5f2@bp.renesas.com>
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
Date: Sun, 20 Dec 2026 18:18:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: renesas: undocumented RZ/T2N root compatibles in
  renesas.yaml
- [Low] arm64: dts: renesas: undocumented r9a07g076-rsci compatible on
  sci1
--

commit 505ed3398c727e60f694e84c2518b0aec0108303
Author: Biju Das <biju.das.jz@bp.renesas.com>

arm64: dts: renesas: Add initial support for the Renesas RZ/T2N eval board

This commit adds the initial device tree for the Renesas RZ/T2N evaluation
board (r9a07g076m48-rzt2n-evk.dts) and adds its dtb target to the Renesas
arm64 Makefile.

> diff --git a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts b/arc=
h/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
> new file mode 100644
> index 0000000000000..387de5034b4bd
> --- /dev/null
> +++ b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
> @@ -0,0 +1,42 @@

[ ... ]

> +/ {
> +	model =3D "Renesas RZ/T2N EVK Board based on r9a07g076m48";
> +	compatible =3D "renesas,rzt2n-evk", "renesas,r9a07g076m48", "renesas,r9=
a07g076";

[Severity: Low]
Are "renesas,rzt2n-evk", "renesas,r9a07g076m48", and "renesas,r9a07g076"
documented in Documentation/devicetree/bindings/soc/renesas/renesas.yaml?

Without an entry in renesas.yaml, make dtbs_check fails root-node schema
validation on r9a07g076m48-rzt2n-evk.dtb.  The v2 discussion noted that the
binding patch is queued in the renesas-soc tree, though it is not yet in th=
is
tree.

[ ... ]

> +&sci1 {
> +	status =3D "okay";
> +};

[Severity: Low]
Should "renesas,r9a07g076-rsci" be documented in
Documentation/devicetree/bindings/serial/renesas,rsci.yaml before enabling
sci1?

Enabling &sci1 exposes /soc/serial@80005400 from r9a07g076.dtsi to
dtbs_check, which fails because renesas,rsci.yaml does not list
"renesas,r9a07g076-rsci" (runtime matching still works via the
"renesas,r9a09g077-rsci" fallback).

The v2 discussion noted that the binding patch was sent to the serial
subsystem for review, though it is not yet in this tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-t2n_bringu=
p-v3-0-0c49efc7d5f2@bp.renesas.com?part=3D9
