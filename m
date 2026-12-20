Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790323;
	b=ksn/TiPREvRvUxUZ7C7KqhKKYGAtGTC31iFABdRCgYHHo1Bp5iGHEaCo06Z6lzTK+DS8
	 PBGuzs7YClzSOJXWwXNRDdorIbURd867N48XyHjn3AG3Ncen4ky2UPWbu7H6l9NE9kDL3
	 sQMrBW2JKIequac/q9Dzuq6Nl/PF42GBfEgN2cuvh9NP8CH/ZatNQYCBvZNjbzC6ZQp+9
	 hThsUAIU3GOsirxze8lrDGcANg1rDZBCpUBvzJ5NFc61Ok2drfJ8LQlvXbBIvf5UqjAtn
	 C1PKjxg04uaIB6yHWn/mM9QhXhpnjActgmES3or0urMqnHHVoN8lctOK6iaXLRKfnHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k51lXS1WenKtPAJhmHrDLPHG/IP2kbdP0Nv29jZfLrM=;
	b=Zfg3OwoCAojjXfqGeRidMTGTkgliA91IKaPuHX08WMg9gGwmNsYLxBSo5NPJuHaUB8G5
	 vG34OBA23AkaDIR09yabjcbhTbMGFAWjDLskcraudfqogP942x+IUoxH+AjpfT87yn7W9
	 XCJiXpgzep9cyeLVpGpTxgQnG2QOprPXroh+IvGOv5Vpl0UmWjGSQzodlg7lqu/MG+O+9
	 P331E9DCe4WgU5dhj0aZ/TV0dD0fNcFiriPczTnx/UlO8kcx48WEyO8PXtDCcyhIG3Ax1
	 2rMXTh8FPpNbgn5fkcPUHfEgFBprXzzlO4PEbcVXIop1OchkN2WHvX3xwfjBYjOrx+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7Bt6lYw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF23606A31A;
	Sun, 20 Dec 2026 18:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7Bt6lYw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F0021F000D9;
	Sun, 20 Dec 2026 18:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790322;
	bh=k51lXS1WenKtPAJhmHrDLPHG/IP2kbdP0Nv29jZfLrM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c7Bt6lYwpERAdBU+xXr345mQroY6iB3EM9dr1nvqcSPzbWi4BVW0GRtrqZ7K+KkeC
	 uHjMrQglO/cRsP7u0u/f2iCLY4SIgY2M1Xslol1278XIU/swjyA6v+2Xc+XAzoSD6G
	 8nR6/KbV5Vw0OPDV+374Pm+x799ErDB4gIbfvEmBVXCIADfHNaJUcUMlhZ/1ddGZZF
	 mJqhDMPszzZuaavm8KSGeCYRW7ryFRlupJBTq/h4PT+uFM6j40QgVSIZ7WYTsToZ7w
	 RiwsXc2/UHzRkODtYbtsaRhKF7GOl9gnAv35APF8n/81FW6hJoVCdnPkGEwoq+kWzq
	 DPugNkMu8Uldg==
Message-ID: <sashiko-outbox-280599@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/9] soc: renesas: Introduce ARCH_RZV2H helper config
 symbol
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261220-t2n_bringup-v3-2-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
 <20261220-t2n_bringup-v3-2-0c49efc7d5f2@bp.renesas.com>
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
Date: Sun, 20 Dec 2026 18:12:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] soc: renesas: missing Fixes trailers for ARCH_R9A09G047/056/057
--

commit 5f47f5992c35d585440702fdc2aefa69301fcf7d
Author: Biju Das <biju.das.jz@bp.renesas.com>

> soc: renesas: Introduce ARCH_RZV2H helper config symbol
>
> The RZ/G3E, RZ/V2N and RZ/V2H(P) SoCs share a common set of Kconfig
> dependencies, but each SoC entry currently selects only
> RENESAS_RZV2H_ICU. PM and PM_GENERIC_DOMAINS, which these SoCs also
> need, were missed and are not selected.
>
> Introduce a hidden ARCH_RZV2H symbol that collects the options common
> to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZV2H_ICU), and
> select it from the SoC entries. This fixes the missing PM selects and
> avoids repeating the same list for each SoC, including future members
> of the family.
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

[Severity: Low]
This fixes a Kconfig bug where rzv2h_cpg_probe() fails with -ENOSYS in
pm_genpd_init() when PM and PM_GENERIC_DOMAINS are not enabled.  Should this
include:

  Fixes: 0be9a3223079 ("soc: renesas: Add identification support for RZ/V2H=
 SoC")
  Fixes: 12e0bd600e3c ("soc: renesas: Add RZ/G3E (R9A09G047) config option")
  Fixes: 31d358e611b7 ("soc: renesas: Add config option for RZ/V2N (R9A09G0=
56) SoC")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-t2n_bringu=
p-v3-0-0c49efc7d5f2@bp.renesas.com?part=3D2
