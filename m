Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625153;
	b=vsNhvl7CzLFnaSRc19NLs2A9h1YJ1E+YSbPG8FTMPSfXblcQq4lCYeAqV9xMoG5O/tHh
	 Tm53bCs8QKy/v2CiDVHhpLpGHinBu8WA5zacLjjASnrhmmOE7Qw8rnWZgmC3tAlTDoeju
	 No3gAP6b3GFyISFKeiJ7Zm1cEdzHuUWQcvnq+kKMVy8m9HZPJX/lfg9IOBcBLAROyYVBg
	 JFYv3inzJ4JSarVmTsmbuX6gei3Ny5hgsCc/MDjgjnK4/QWY4msMimrYshi0noAmYSH/x
	 TZu+kGyhs8ZOmpmXqnoQWl0yeEJnmIZ6jhl4bsgFOQjozM6hTcrB5PvxXPBF03KN0DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625153;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dsk02CEJSyEVK3hipTXAjQO8yZ2576JcZ7dXajpOJGc=;
	b=RJ3ChRZrXD2yHh6+plLUBPMSL73U1nH5C/uVJUoKB6rF5h5bnViSZj0wbhRNO+JQ7dLY
	 DPfIB35LeBPEdLqaxpJ665ss9tduqlKAaLOho0VnPZ9kEpYZEneAB6jJ9QYt3Yis5r0HF
	 BWcC7L6Fl7V/dHd2DI+VYEikx3kupOYB2a9XALCI6VmzLrBAJEY9coih+xY4cCO8wbTn6
	 ApU2P0YyhlNZiGYgd7VjVi3Wj2NHBcFbzUyYcmrW+/a39APtsG/gw0t0xwk8sY5FGlpXL
	 VdVVS/BsAwft1VKmGcsXCqcZlYYHs/an75m+HHxoLqnTfDlq6FJeJeJIWuPdkAqBBzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQk5loiE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF5E606A32D;
	Fri, 18 Dec 2026 20:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQk5loiE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7F41F000D9;
	Fri, 18 Dec 2026 20:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625153;
	bh=Dsk02CEJSyEVK3hipTXAjQO8yZ2576JcZ7dXajpOJGc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cQk5loiEXLns5EZ+GGDPoRz8dJ8HVpOy8JCaPy2aqDDRlGdbUJbAyut1R5EFFOLax
	 qmWBmEJdY2wRjJv0f/il5Hupo5Ww18kgPYOQ+/yRWNWEhuoWlVqP0TycTll5QjnwZf
	 ZGnEhvFlEUepl26oD9B9o8p1wK3ZJ59dQwvrND6zJR4j9X/J5opxDp/1LYlRs8tGp5
	 Cco9VChlEszyUI0Jj83UEXIxR+r5eMDrTbv8gmoO8k+/Go6s9nMxXhV4Zx3dCt5jeZ
	 uszwPCfCDWEj7x2s7YLUS6xlTCAcIA0HspugIHtRA/ZaGYRhjdmqe2Scl+EJLi5pmr
	 wb/ZgGDSSzfug==
Message-ID: <sashiko-outbox-278631@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/9] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261218-t2n_bringup-v2-7-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-7-ffed55f99d27@bp.renesas.com>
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
Date: Fri, 18 Dec 2026 20:19:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: renesas: r9a07g076: sci1async mux bypasses DT
  clock-names for sciextclk
- [Medium] clk: renesas: cpg-mssr: unvalidated mrcr_for_rzt2h[] slots
  alias SCKCR
--

commit 60b214c7b15de4b99d59fb55c0f869736ed0028c
Author: Biju Das <biju.das.jz@bp.renesas.com>

clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support

This commit adds clock and module reset support for the Renesas RZ/T2N
(R9A07G076) SoC, reusing the RZ/T2H register layout and adding the extra
MSTPCR and MRCTL registers to renesas-cpg-mssr.c.

[ ... ]

> diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/renes=
as/r9a07g076-cgc-clma.c
> new file mode 100644
> index 0000000000000..ec2d8a11404b0
> --- /dev/null
> +++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
> @@ -0,0 +1,153 @@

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
> +	DEF_INPUT("tck", CLK_TCK),

[ ... ]

> +	DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> +		sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),

[Severity: Medium]
Does the .sci1async mux bypass DT clock-names resolution for sciextclk?

DEF_INPUT("sciextclk", CLK_SCIEXTCLK) resolves the DT input into
pub->clks[CLK_SCIEXTCLK], but CLK_SCIEXTCLK is never used.  Instead,
sel_sciasync[] hardcodes the literal string "sciextclk" and
rzt2h_mux_clk_register() registers the mux with legacy parent_names via
devm_clk_hw_register_mux(), which leaves parent_data and parent_hws NULL
and falls back to global clk_core_lookup("sciextclk").

If a board DT supplies sciextclk from a clock provider whose global CCF
name is not literally "sciextclk", parent 3 fails to resolve and leaves
.sci1async and pclksci1 orphaned at 0 Hz (or silently binds to a 0 Hz
placeholder node).  Resolving the parent from pub->clks[CLK_SCIEXTCLK] or
registering the mux with clk_parent_data (.fw_name =3D "sciextclk") would
honor DT clock-names.

[ ... ]

> diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas=
/renesas-cpg-mssr.c
> index ea593507ad3a7..d3a1bcfb263ec 100644
> --- a/drivers/clk/renesas/renesas-cpg-mssr.c
> +++ b/drivers/clk/renesas/renesas-cpg-mssr.c

[ ... ]

> @@ -146,7 +148,7 @@ static const u16 mrcr_for_rzt2h[] =3D {
>  	RZT2H_MSTPCR(0, 0x250),	/* MRCTLE */
>  	0,
>  	0,
> -	0,
> +	RZT2H_MSTPCR(0, 0x25C),	/* MRCTLH: RZ/T2N only */
>  	RZT2H_MSTPCR(1, 0x260),	/* MRCTLI */
>  	0,
>  	0,

[Severity: Medium]
Can a reset specifier for one of the zeroed slots in mrcr_for_rzt2h[]
corrupt SCKCR?

cpg_mssr_reset_xlate() checks unpacked % 100 > 31 and
idx >=3D rcdev->nr_resets, but does not reject slots where
priv->reset_regs[idx / 32] is 0.  When cpg_mrcr_set_reset_state() or
cpg_mrcr_status() passes 0 to cpg_rzt2h_reg_addr(), it maps to
priv->pub.base0 + 0x00, which is SCKCR, so asserting or deasserting a
reserved reset index silently read-modify-writes the system clock control
register instead of returning -EINVAL.

In addition, adding MRCTLH (0x25C) directly to the shared mrcr_for_rzt2h[]
table exposes a reserved register offset on RZ/T2H and RZ/N2H.  Validating
priv->reset_regs[idx / 32] in cpg_mssr_reset_xlate() and keeping
RZ/T2N-only reset registers separate from RZ/T2H/RZ/N2H would prevent
both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-t2n_bringu=
p-v2-0-ffed55f99d27@bp.renesas.com?part=3D7
