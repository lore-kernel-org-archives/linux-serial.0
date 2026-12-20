Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790840;
	b=L7PNzW/mfCeNYN+NPWpSrJag6ghUYcQQQ8W/i5PZHd5NzGjyS0hTrqSq+VLlzOyNIOUy
	 1YSqb+kNbJmiqoQ0Hd2cYmqXO7+tl5ZG/3ysNyhlNTy1kS4el6fNgiuVK+XfZDKdYN24I
	 +nAyjJL2Cr1+JYBq0b0AlCnO1VyWwmyMutRlpG0AJk18CeUvS5+z8XfesNDh8ZmpCwRP+
	 nLOg71JTqiW29LUoX0c5CdHRuwfrAXRJKcv/yEe76vBF3TOavdAWke7BaPsQ4W2VOuSdY
	 DD04YU1vt637RmYMIHtsuY1q9kSq7na4Q1+3qww0eOOwPgWhoOFpnzNTZYpN2JDXDLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790840;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mCTZxSqZ4LoLb/sRRD0Ewp85MsobTKQI69xbpkFWV1k=;
	b=oJKK/QtIzAHgTj15KvvJQtQN+cKQS+2p2xXREWyeIEmfFQAz2xDr916zI1SQ52a/NtVx
	 80LRLnbXUkq8e+IeCcJfGxyYwv17eMCcNvYTQ/rC/NsMLMHoTucRGIhMFceW5Vbssrjeh
	 wkDixdco1sUzgmKndhqXYHfdEKRP03G7WJVewKU/EcZDLB4KWrXB9CRSU//KOe5cxvmIP
	 vZZRFGlcNYLAPs77AF+gGAPQt7oQ6Yw5npD7Gqna4iTGVaoNV23B5WyoVq1tc64+BhCcw
	 oziaHg3K1Irsheo+iTp3clwDWCZwQm9Bw9rlXBfItpKnH5mCudfNWvoRKlu04DaZIwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5NzU6Rl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321B9606A31A;
	Sun, 20 Dec 2026 18:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5NzU6Rl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADCA11F000DD;
	Sun, 20 Dec 2026 18:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790840;
	bh=mCTZxSqZ4LoLb/sRRD0Ewp85MsobTKQI69xbpkFWV1k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G5NzU6RlgSz0kdkqnZ/x0Q4g4viiwfYrrPI7AFu0UxQ3W060+hLaMGCoe7V7XyudQ
	 fJAt//VoBx07Pud3enifhmeqZRwTnOwWdljAg9SnLMlyECo4gOen1oCUc84RSuHWnA
	 UT8W2FUI9RpNU5YgFGsB1o7SG2ZnCTQkHm19Ay0O5vb4D10OGv1Jyctuaq4M3+P3X0
	 n8CCHCoQvqoagvj4lzNTbhg6MdYqimq1jiIlsYRDFYmLtLvoVWF7BXBcKnajjZmYbs
	 +i3mHwK+BBHQRsVtuqrrrLFr+q0RleB7vBpdiMwKG2v1ACBOV3oABfG/OGCcZF74O+
	 wrR80hmsfoj/w==
Message-ID: <sashiko-outbox-280615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/9] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261220-t2n_bringup-v3-7-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
 <20261220-t2n_bringup-v3-7-0c49efc7d5f2@bp.renesas.com>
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
Date: Sun, 20 Dec 2026 18:20:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: renesas: r9a07g076: sci1async mux bypasses DT
  clock-names for sciextclk
--

commit e667ecc8375b352b8fc43b36934d5dd93ac6d081
Author: Biju Das <biju.das.jz@bp.renesas.com>

clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support

This commit adds clock and module reset support for the Renesas RZ/T2N
(R9A07G076) SoC, reusing the RZ/T2H register layout and extending the
shared module stop and reset register tables.

> diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/renes=
as/r9a07g076-cgc-clma.c
> new file mode 100644
> index 0000000000000..ec2d8a11404b0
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
> +	DEF_INPUT("tck", CLK_TCK),

[ ... ]

> +	DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> +		sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),

[Severity: Medium]
Does .sci1async bypass the DT clock-names lookup for sciextclk?

DEF_INPUT("sciextclk", CLK_SCIEXTCLK) resolves the DT input into
pub->clks[CLK_SCIEXTCLK], which is never used.  Instead, sel_sciasync[]
passes the literal string "sciextclk" via legacy parent_names in
rzt2h_mux_clk_register(), which only does a global clock name lookup.

If a board DT supplies sciextclk from a provider whose global clock name
is not literally "sciextclk" (for example an external clock synthesizer),
parent 3 fails to bind to it, leaving .sci1async and pclksci1 orphaned
at 0 Hz when selected.

Using clk_parent_data with .fw_name =3D "sciextclk", or wrapping
CLK_SCIEXTCLK in a 1:1 DEF_FIXED internal clock, would honor the DT
clock-names binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-t2n_bringu=
p-v3-0-0c49efc7d5f2@bp.renesas.com?part=3D7
