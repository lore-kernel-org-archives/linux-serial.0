Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673896;
	b=sowlPgvDacqjfKaZ/5TOkkPJAVpIObtvul/vIi1bCWLSHYTpQHTCt6HsQ7zOkdiludTx
	 pTydGFdkDVhZgoAXt8Cl4NgyJzSjGf9fV93nay+2TaLEbrajWMUJ7RBNDDryE0fSmbPvh
	 4H+cgGV+9RkpVqB2vWdjaZSC19PcDNNcPR81UzeVrSJ79A9ouERZClO+J8lAhC5XQZ8Kr
	 jhHY28V/zvMXnmKfAsmaH90ofehe1zZER3jp7X74p15b8JWqwEZkRXPSkZ2s8G5enyTVu
	 Z46IFrnPhhHmuTM9Cq/L7O6ki1T/nZk+pnOi27eX7jHkpIxlmy28fFori4akrVkgsmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cjstS50iZH/nV1a/5jiikZGRLOLDq4l1+tpRcYoNNZ4=;
	b=o48rGTNjYKfjRXI+L8+2MxY6kwyjfD/d0lL9fN80yF03lYbrFpm0bK/PH9k91Kikyrjd
	 UqX4SXGusHgRMZAwZqmYFmnE+1mrNJF/I4gWGPApFyycQO2+RxHaOpreV7YsWD5YalZX8
	 +OEicLqIYkfERJlKPccRkPX6wIRJtXh306K95WcKppg9ReM1IrOWG6HmFMX/3Xzyk4arV
	 iNuYPUcE4880jEwdMG/riwMlB0PYJad5e53esSy0myPetoZ0fwc8zSVJubz8g6VAyBZNL
	 zT9gcVVW+gqKnM2pTmFKDS5L6laQPR4d+/besYNQAoBTay4jCu+QW7PGb/1XLuDpguA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKy8pSiC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831EA606A685;
	Mon,  7 Dec 2026 20:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKy8pSiC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4A621F00A06;
	Mon,  7 Dec 2026 20:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673896;
	bh=cjstS50iZH/nV1a/5jiikZGRLOLDq4l1+tpRcYoNNZ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XKy8pSiC/5LRf40WMgUBO3SYhRDxtVTMWLQ1QezR6fpFKjnx+VsIMO2YIYeKWs6vy
	 Z3OorhfxDGnlcQL+8RTsi+5mxKDmfzkr4mLecyX+LqOTfVuIPcB3vwNrjor1UpJ124
	 faRbUojezQuHZlJmWblXA6oG9OpsFv0CoG5JSCVdSbcYdwv2gfsph6IF+9gbefLlTv
	 74TP0q/n0MOVqBifyQnLdDxsw3uReYFfv2pS8aOVxt3Hwp6A6EiRB8X2w/r5L7wzCl
	 bxbuL+Se9vni0fRSojOi+B5EyWWV71G/nI2IRwkQpM5BDVwLeR7i95mnFLJoNC77DV
	 /w54bNDNTMICA==
Message-ID: <sashiko-outbox-254969@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/8] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261207-t2n_bringup-v1-6-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-6-16d01baa330a@bp.renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:04:55 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: renesas: r9a07g076 lacks optional 0 Hz sciextclk
  fallback
- [Medium] clk: renesas: r9a07g076: sci1async mux bypasses DT
  clock-names for sciextclk
- [Low] clk: renesas: r9a07g076_cpg_mssr_info missing __initconst
  annotation
--

commit 8dd3473645aa760659e5b9da2a1041879739a699
Author: Biju Das <biju.das.jz@bp.renesas.com>

clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support

This commit adds the r9a07g076-cgc-clma clock driver and wires up the
RZ/T2N MSTP and MRCR register layout in renesas-cpg-mssr for the Renesas
RZ/T2N (R9A07G076) SoC.

> clocks and the SCI1 asynchronous clock mux. SCIEXTCLK is optional. If
> the board doesn't provide it, a 0 Hz fixed clock is registered so the
> mux still has all its parents.

[Severity: Medium]
Does the driver actually register a 0 Hz fallback clock when sciextclk is
omitted?

r9a07g076_core_clks[] only declares DEF_INPUT("sciextclk", CLK_SCIEXTCLK),
and cpg_mssr_register_core_clk() handles CLK_TYPE_IN by calling
of_clk_get_by_name() and logging an error on -ENOENT.  If a board DT omits
sciextclk, parent 3 of .sci1async is left unresolved.

Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml also requires
both extal and sciextclk, so either the 0 Hz fallback is missing from the
driver (and the binding) or the commit message needs to be updated.

[ ... ]

> diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/renes=
as/r9a07g076-cgc-clma.c
> new file mode 100644
> index 0000000000000..5ca732b199037
> --- /dev/null
> +++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c

[ ... ]

> +/* 75 MHz, 80 MHz, 96 MHz or the external SCIEXTCLK (up to 20 MHz) */
> +static const char * const sel_sciasync[] =3D {
> +	".pll4d32", ".pll1d20", ".pll4d25", "sciextclk"
> +};
> +
> +static const struct cpg_core_clk r9a07g076_core_clks[] __initconst =3D {
> +	/* External Clock Inputs */
> +	DEF_INPUT("extal", CLK_EXTAL),
> +	DEF_INPUT("sciextclk", CLK_SCIEXTCLK),

[ ... ]

> +	DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> +		sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),

[Severity: Medium]
Does .sci1async bypass the DT clock-names lookup for sciextclk?

DEF_INPUT("sciextclk", CLK_SCIEXTCLK) resolves the DT clock into
pub->clks[CLK_SCIEXTCLK], which is never used.  rzt2h_mux_clk_register()
passes sel_sciasync[] to devm_clk_hw_register_mux(), so CCF resolves
"sciextclk" only by global clock name via clk_core_lookup().

If a board DT supplies sciextclk from a provider whose clock name is not
literally "sciextclk", parent 3 of .sci1async will not resolve and
.sci1async becomes orphaned when selected.  Using clk_parent_data with
.fw_name =3D "sciextclk" or pub->clks[CLK_SCIEXTCLK] would fix this.

[ ... ]

> +const struct cpg_mssr_info r9a07g076_cpg_mssr_info =3D {

[Severity: Low]
Should r9a07g076_cpg_mssr_info be marked __initconst?

All of its pointers reference __initconst or __init symbols, all consumers
in renesas-cpg-mssr.c are __init, and the other *_cpg_mssr_info descriptors
use __initconst so the descriptor can be discarded with initmem.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-t2n_bringu=
p-v1-0-16d01baa330a@bp.renesas.com?part=3D6
