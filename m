Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625064;
	b=J8yDnJfMp7K+TV3GFEoOkazf15DDSiHhCB277VLF0z01c/PgolTB3Np99wUS8MioBw9C
	 PAsauQGSEer/7CpT4tAavbjsCnMrbLfjk8hC0rXawzCzOnW5+W5+2Tt93vVCo5kyGLUut
	 zNHk6Q3hTfAOb9fyRrxfunUhoTheCa1EMaHRr7M2eGePdSgt2AibDvm3Yia36O95EdAe2
	 PrjBiwjK+JlVb5nBtfTq/5vxmBvEgOgp6CbCC+BbweQhAZKk8DkFrHRu0JqJkqraQYoUE
	 cI+Nhouw5hSweNQaCMbJcdKsvyiTyhJC7p8QfUD8j3Jo32pP1WxstvHT8kV66HhaWFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m7RiWbiz4V6Bj35LK07a4cnEDflY9NBvG4XHqznDQiU=;
	b=WU6a7LGr7dPCP/XjPlG8LrIHN6pzkATaYmfEB1hvMajkpvU22vMtXwhsEG6YdQc3hG9I
	 76tkrIoRFe1qUf+79YTMICjrisYNm20pVd62MbbKwNNR77P1q94EhYiqjRn3ZgBqDqMN1
	 iRGQC5AxWAfoAxGEORPvaX6z8GXRHhROWl9ri698mf5OwbF4A+aitX4TF2xQi9JF2sXHR
	 jakoz87IO+gouDhzpbGnlK+nf20YN+U3mN6rn85161DzVfL0D3o2TO+AXUqeTZubU0Kex
	 uNME+gI8SHJkIJwqBxPqUCeLKRK3Fa94/oVyIX6c88hdDO3VDFBsOtLeYNiaPK3ivAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=affguiie;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66AC606A32D;
	Fri, 18 Dec 2026 20:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=affguiie
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A2921F000D9;
	Fri, 18 Dec 2026 20:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625064;
	bh=m7RiWbiz4V6Bj35LK07a4cnEDflY9NBvG4XHqznDQiU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=affguiieMHx0Jp82yPFzgFTxvdf7I2FbpeqvDJycp8nxRVG4UKPIbobe834kBC6lV
	 J57tn2LCykf+dXLZXqXFHIXs9D9OreLAcItXq/9Q72qQ/n+2v8VQztPgc6h1rd/qvg
	 csPEWRF7M7VD3m9IIyn8dxhCZmiMoAHNVLQ8uCkAeH9xk3qB+91+kFogdwKO0ZeIFZ
	 MM4vairQTfc3pcbufdG/ZO0VPJHGevfftm75FCrFEnbhEoOJ2WN2kBAPJzNYthSayP
	 Qozsm5Z054MSDK5uAOBgg6t04XjquP3r8OUOUu9J1WfGPMNNFD0qIpMFJPsPDtQaXO
	 HNVyR+RPglyhg==
Message-ID: <sashiko-outbox-278630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/9] soc: renesas: Introduce ARCH_RZT2H helper config
 symbol
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261218-t2n_bringup-v2-2-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-2-ffed55f99d27@bp.renesas.com>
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
Date: Fri, 18 Dec 2026 20:17:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] soc: renesas: missing Fixes trailers for omitted PM and
  PM_GENERIC_DOMAINS
--

commit cfe21b4b28c7e6b7735acab3f0ca01388db26747
Author: Biju Das <biju.das.jz@bp.renesas.com>

> soc: renesas: Introduce ARCH_RZT2H helper config symbol
>
> The RZ/T2H and RZ/N2H SoCs share a common set of Kconfig dependencies,
> but each SoC entry currently selects only RENESAS_RZT2H_ICU. PM and
> PM_GENERIC_DOMAINS, which these SoCs also need, were missed and are not
> selected.
>
> Introduce a hidden ARCH_RZT2H symbol that collects the options common
> to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZT2H_ICU), and
> select it from the SoC entries. This fixes the missing PM selects and
> avoids repeating the same list for each SoC, so that other SoCs sharing
> this IP (such as RZ/T2N) can reuse it.
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

[Severity: Low]
This fixes the missing PM and PM_GENERIC_DOMAINS selects for RZ/T2H and
RZ/N2H (without PM_GENERIC_DOMAINS, cpg_mssr_probe() fails with -ENOSYS
in pm_genpd_init()).  Should this include:

  Fixes: b19376dee3da ("soc: renesas: Add RZ/T2H (R9A09G077) config option")
  Fixes: c7968f5e7c7c ("soc: renesas: Add RZ/N2H (R9A09G087) config option")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-t2n_bringu=
p-v2-0-ffed55f99d27@bp.renesas.com?part=3D2
