Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625268;
	b=5MwQlv+RxZYadsiiPBeU2U72soTx1rFvy5WMvBm930vQF48u7/v4wEM7ekorJ02Y/IOH
	 peQn7lhezFhLOzpDO7wBHpK9JJSZVsE1bsJbt8Vax/0NsaRmJPmSa2EQtgGZxfQ5vOf/w
	 nkIEGSJBHr5aUoBgu5Tt/b5tvH7orAbnQs0u7yS5fmgfpDWrTn3C8zgJ/iAbe099hivtT
	 lf9Y0yrXXhgftgE4ixLfBRNMFWYC3sxQy2lWe3+TFu5eCZkcfrXwVnVZu3mFvnS67mrVR
	 bnxAZNs0muuhg2bIy1V04AethLYGvTmRVKOv+yEVtIKXcn+oZ5/BHU+huPm2QqXf/LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E8ydILQZXsd8bKOiAbmrc0zpe1oVaX2t/44ftMiji3g=;
	b=tbO8kS17NWAtItAl6Dym/heVMGKINLNyF1XkaAfAL2Dp8HvnD1wC2aGpv+jpwin9PJ8c
	 I8e2XF/qxGVVFKyfu+zRgnVDzQvwkVWn69mW0w/N7dcNhp29DrjoXT+uZvMX4TMS0JzVt
	 YR9qH8ZyIFiO1RIaf5TaglhSZkBKP2DxUfQGlHa9nDKN9+dXw5emUSP40qUtRtOMC8Ha5
	 im+MwNpvc7BZ39tYl8clWv5CVm1Y3XegxhrsA+nVOTBs47H4ZdSZvJBZgQxxwshXAOWcX
	 1lPWvBUI5pIIZPnuVSemUV/in4N8vBI8Uwx6EtUo8ualPYPYkEGexHTgWZdp9at93nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrhdMeyy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04C0606A32D;
	Fri, 18 Dec 2026 20:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrhdMeyy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 029581F000D9;
	Fri, 18 Dec 2026 20:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625268;
	bh=E8ydILQZXsd8bKOiAbmrc0zpe1oVaX2t/44ftMiji3g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SrhdMeyy5LeBqpnt4+fX5iHIJ0y+sINBgdQ9J1QvKo7n3xo44CSkjd00tbsnP1++X
	 4L6snremA+v9k8lOBu1f2v7T5qo/FWLKDIelSIJLKojJ8sNCRMzkEHvpYoxVoT67HZ
	 GBgdokYxKfo6QR1THacsJWkRhzyXhM9Zfx9WQU4rpSp85FFs18q3GxkApRWaUn+ac/
	 OV0L+38dFbSDsJ9SFha99k6hpgeUu32tQk0V3jDklVIag+xsirffo0H1RK98K0NkBE
	 SMpokZ/fH5ritHNEYRYDybu2m1SsX8Yd4oLxV5t6T8LoNN/gIK2FHuxpq9XHJ2+4MU
	 JgOI0zx0fHh3A==
Message-ID: <sashiko-outbox-278632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261218-t2n_bringup-v2-9-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-9-ffed55f99d27@bp.renesas.com>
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
Date: Fri, 18 Dec 2026 20:21:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: renesas: undocumented RZ/T2N root compatibles in
  renesas.yaml
- [Low] arm64: dts: renesas: undocumented r9a07g076-rsci compatible on
  sci1
--

commit da6dffe61ad3e0262fff7dda0a11d9091041796f
Author: Biju Das <biju.das.jz@bp.renesas.com>

arm64: dts: renesas: Add initial support for the Renesas RZ/T2N eval board

This commit adds the initial device tree source for the Renesas RZ/T2N
evaluation board and hooks it into the Renesas arm64 Makefile.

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
Are these root compatible strings documented in
Documentation/devicetree/bindings/soc/renesas/renesas.yaml?

None of renesas,rzt2n-evk, renesas,r9a07g076m48, or renesas,r9a07g076
appear in renesas.yaml, so running make dtbs_check on
r9a07g076m48-rzt2n-evk.dtb fails root-node schema validation.

[ ... ]

> +&sci1 {
> +	status =3D "okay";
> +};

[Severity: Low]
Is the renesas,r9a07g076-rsci compatible used by sci1 in r9a07g076.dtsi
missing from Documentation/devicetree/bindings/serial/renesas,rsci.yaml?

renesas,rsci.yaml currently only permits renesas,r9a09g087-rsci with the
renesas,r9a09g077-rsci fallback, so enabling sci1 here causes make
dtbs_check to fail schema validation on /soc/serial@80005400.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-t2n_bringu=
p-v2-0-ffed55f99d27@bp.renesas.com?part=3D9
