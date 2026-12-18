Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588656;
	b=sIHexRC6KoimQqV1HUMXl4cSfFDz1Dx2UqCvhiwAxqR3RFKW02UUJD3yh6J4kaLrALFe
	 kSm2bUnMylkaEK3SUldFn9GgGHdDhNBLk27gecd6ykGp1eq58g95mAXRf/osG9KVvlLI4
	 CbeGU3IU5yEsKAgJkpy72nxDWI+S4TgO9cAspZ1D8b3ltDYG7EENVi+wu0/oRGQQViaZh
	 0OSzQwYih5ftb1jK/uDM+75IU3gMPRBAiWWrK5wsP2Fg8Vos0q1+N8m4fCPop9H0wR7+N
	 7wheNtVg4XZ5C6Y2NIDV2fmmYaRj/lFgsZaKrrn6dutOo6Eycd0tE7g9PFpqkyendOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588656;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=b23+7FaDejSCl+yMonq+6zTUNU+d0M2Fj9y0HMrWpJM=;
	b=hpnOHz7ggq3tNmJvyFcE4DsFJ6/GUcMHHdWOtmZRwH6FsWnAqYwRc+o+Ww69EhPLODKc
	 qpNQyhrtV8CihEqaVdffaqKXTkSlt6sSkJTu8fcUpS9SIOjHm/tZYfApcepIGNMYgcWcp
	 wt0Z4jhpRCvyv53KxzGl36tzLsEjrUJlrD+LEidSN+/1JJxJV2BOYNyAVvaiFnXB5zVMB
	 XyhShezLgdxJFTAnli7phTn4acG0NNSM4E6zPFVLFQ9feBExBhj4sHOSpLW/JMIclpSCF
	 lnQ8KpljRA6k95hb+cSf5MPvOetwFvP90a8dY69T0Cyk5zmsK/Xv1wbbGF6XC31yucg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=UaFnCW6H;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ohqe2Ycl;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D715A606A338
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 10:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D715A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=UaFnCW6H;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ohqe2Ycl
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 2877A13008E2
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 05:10:55 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 05:10:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797588645;
	 x=1797592245; bh=b23+7FaDejSCl+yMonq+6zTUNU+d0M2Fj9y0HMrWpJM=; b=
	UaFnCW6HwdXXHTOEhgeWiaNfGABCk/XLRLz/fEq7B9rtSPVY4d2el3eFQjP/e/3C
	LYK+ijXrTvhm3HDIQavpY40+4tUezsa1ONTcXzS5ft54xG5NZ2SUr3xXqgvSpZSx
	dB4L9O2dWREN/k8b5U1ibCd+O6ZSqUYrq4gQGoxqBMkRN7jA2hPKrOUs58gbSeeg
	/MUlPr0Ydpmy9SpqYDwoxHqpH1WTjq+Pot+lXFHvLn7VTERRlIlHpUIibM7rq5VF
	2ybQlbfTJl7JIigynqNWbKdKPTEA7gifaIdtuKqGzSpx6nh5ox20tNxP1cLzTpvE
	qReY/X5FkYaViDoU8faaKw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797588645; x=
	1797592245; bh=b23+7FaDejSCl+yMonq+6zTUNU+d0M2Fj9y0HMrWpJM=; b=o
	hqe2YclH4rq2bMeRd4b4KAkwq/TsGQ8KraJvRETckrwpep6QxC2tTfYIYxfGqvVF
	KPsx941PwbwheaY2cgbm92YHgLiAn8PTUqnYnP/02DWkwlweuWGSaXavShG8X8R5
	AgAmYCkHko7Gr55fvOIW+dWZ1+SjeK6A6p6cndCYARZO7Sv4+TodcxsKK36pMK3O
	31O/Xrlz6+buA5aLeKL760RLX4+wDkbeZ5d9H9PcmWMsJTB/H6snzEiQd+Voi7Gf
	MHJp7lJkjsMcxM1MGUnFzFX4O0oq+BpyuCy66PQZjtb40k7axoZ1w/tR5UWef48t
	d4oqRxzHBdzoQU+pqOU7w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797588645; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXNlcmlhbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:H6V32HOJAtDBATpuckG8tvnA+QuXw/BbkpR2quodIrWTA7c
	0ilnCrkkg3p7VReAGO/k+clAmazIENgclctMbMp/mR/9Vn3+1lakA8YAbsjE99nZ
	pQ/2AKTjVk0+/Hr1YYj7Bu3pLBgJKSByYp2bR/XTY2nKmLanayTVsMT68Min99wx
	BkMOtmdNwQtUBy0XcDME7CiPhWekRi5aKGgSeO6r1B1eLMtgKoEArzBumHuBqWiS
	Sqrs8klN8kQClVV3jRrLisBIr9Q7cBEc5hb6V7gfYNWdf1vsLfGVaJD0roo0qYVf
	VCrheA87/RUGkV1A6ggvmfjrUOl2LWuvo+vo18Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:oyxcLGQgjjcJ3cW4L3KkRdUxYMc47GpsnsXQdQvwevw=:K2YYBXshR8ItkgWyTlMTnGFKPt0dPw3nXNq+6t4kOGE=;
X-ME-Sender: <xms:oAYla5JunBYEkU0wlzobtLD0GAcp2xrleI7i87kv9al2KYX5BJKtcQ>
    <xme:oAYla_8TGZIosgUqmD4TRWGYgAuQOccX4mXFsIUqMm_MO5zxzCrWfFRqfnooeBtAK
    WkcNbxW12ftJDDaQ3yQS46dso3Oo782LHSAGk951XHo8Nfx9dFcozpn>
X-ME-Proxy-Cause: dmFkZTGOFTTqNwS6WF9etHlt011MZtKZY+ifOk9FoEvcsCHcGrwdcMJZL9FvVRHdi2JVid
    S9etNe0SslrS3DPrI001YJ+uNvjrwV6c6R/FAXFoXbvG2km7Th+Fren5XmuRnbYMu7Mo4O
    hoWhFm7ha4A+kjFBwxZwVzSLr5Lpo/cKrktc6FLuKk+MIeCR6TWEKIvP5ghfxPMIzEiZtO
    moiHRQEU4C0rHmpqnFa+zYPuJ/gOch4CsaC3kSDUe1AcZzUuJKvesishSysCcMPmz65xG+
    cIek9okh7ZH3yMjeG2yUxyZtJrmm80OIJPWvYcwAeHB10RgDp28w2fahk8ZH4Sa6emsWQm
    P5gOkKyZNdo1zy76ZTeqKkpia/spEXxD6lpy3gQWhWOiSKVA35gaXf/7xzJ88XvuUfE7kp
    1uf59fIrrkJw0UChSSLTyRK+H1hmZO3l+jJ+08AlokLLR02RlWeYIwoY8ayQm2ROCvZwq5
    dpfgV0ZAW5a2iv66VPwCELHlILmQLiEURokq1XpLrl8oO3vUOPXdy5X+fSQjxb0YVTaA+u
    r/OVAKSqkjoV3uwaMni5jttU/ruFlc2fryJUBdu5R2ss5zOT3pTjf99Gg9ok7YQexqn3fY
    V6QQlBKu2ermkNwgAZlKIRP/YfGYiBdf3mIaknGKrYni8arjLi+BAMk5K/sw
X-ME-Proxy: <xmx:owYla7LgvAw-JSCcjAsNDyWQ7hvQXauMajlonUOizMNFIcXqLsCJcQ>
    <xmx:owYla7dh5Uv3S4kuWeqIiCM21cMozmUugWZgpjkgnbj0zbc5kFNaBA>
    <xmx:owYla1WnHudjoBtR2mhvczhhVP4hzOxv27XYi6HyHOW9nXMKf2qZfA>
    <xmx:owYlaxhcBDQhNssSrii0IGNnYiKW-mUKlD6LhQExdGQhtfI9fQWv2A>
    <xmx:pAYlaxi1M2biCZkuO3dZKLAzpi8t2PmecuK9SqN4GZ9e4UqpAZrB6igx>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 9E169F8009E; Fri, 18 Dec 2026 05:10:40 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AINSJC1TdyeR
Date: Fri, 18 Dec 2026 11:10:20 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-serial@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Message-Id: <183e9999-f798-4e45-b1e9-66c2de694a4e@app.fastmail.com>
In-Reply-To: <20261207-t2n_bringup-v1-6-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-6-16d01baa330a@bp.renesas.com>
Subject: Re: [PATCH 6/8] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Biju,

On Mon, Dec 7, 2026, at 19:32, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add clock and reset support for the Renesas RZ/T2N (R9A07G076) SoC,
> which uses the RZ/T2H-style block with its own register map.
>
> Add the r9a07g076-cgc-clma driver, with PLL0/1/3/4 and LOCO sources,
> PLL select muxes, the CA55 core dividers, the PCLK fixed-factor
> clocks and the SCI1 asynchronous clock mux. SCIEXTCLK is optional. If
> the board doesn't provide it, a 0 Hz fixed clock is registered so the
> mux still has all its parents.
>
> Only the SCI1 module clock is described for now. More can be added
> as the corresponding drivers are enabled.
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Thanks for your patch!

> --- /dev/null
> +++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c

> +enum clk_ids {
> +	/* Core Clock Outputs exported to DT */
> +	LAST_DT_CORE_CLK = R9A07G076_CLK_PCLKM,
> +
> +	/* External Input Clocks */
> +	CLK_EXTAL,
> +	CLK_SCIEXTCLK,
> +
> +	/* Internal Core Clocks */
> +	CLK_LOCO,
> +	CLK_PLL0,
> +	CLK_PLL1,
> +	CLK_PLL1D20,

Please move below CLK_SEL_CLK_PLL4.

> +	CLK_PLL3,
> +	CLK_PLL4,
> +	CLK_SEL_CLK_PLL0,
> +	CLK_SEL_CLK_PLL1,
> +	CLK_SEL_CLK_PLL3,
> +	CLK_SEL_CLK_PLL4,
> +	CLK_PLL4D32,
> +	CLK_PLL4D25,

Please sort these two entries by divider.

> +	CLK_SCI1ASYNC,
> +
> +	/* Module Clocks */
> +	MOD_CLK_BASE,
> +};
> +
> +static const struct clk_div_table dtable_1_2[] = {
> +	{0, 2},
> +	{1, 1},
> +	{0, 0},
> +};
> +
> +/* Mux clock tables */
> +static const char * const sel_clk_pll0[] = { ".loco", ".pll0" };
> +static const char * const sel_clk_pll1[] = { ".loco", ".pll1" };
> +static const char * const sel_clk_pll3[] = { ".loco", ".pll3" };
> +static const char * const sel_clk_pll4[] = { ".loco", ".pll4" };
> +/* 75 MHz, 80 MHz, 96 MHz or the external SCIEXTCLK (up to 20 MHz) */
> +static const char * const sel_sciasync[] = {
> +	".pll4d32", ".pll1d20", ".pll4d25", "sciextclk"
> +};
> +
> +static const struct cpg_core_clk r9a07g076_core_clks[] __initconst = {
> +	/* External Clock Inputs */
> +	DEF_INPUT("extal", CLK_EXTAL),
> +	DEF_INPUT("sciextclk", CLK_SCIEXTCLK),
> +
> +	/* Internal Core Clocks */
> +	DEF_RATE(".loco", CLK_LOCO, 240 * 1000),
> +	DEF_FIXED(".pll0", CLK_PLL0, CLK_EXTAL, 1, 48),
> +	DEF_FIXED(".pll1", CLK_PLL1, CLK_EXTAL, 1, 64),
> +	DEF_FIXED(".pll3", CLK_PLL3, CLK_EXTAL, 1, 40),
> +	DEF_FIXED(".pll4", CLK_PLL4, CLK_EXTAL, 1, 96),
> +
> +	DEF_MUX(".sel_clk_pll0", CLK_SEL_CLK_PLL0, SEL_PLL,
> +		sel_clk_pll0, ARRAY_SIZE(sel_clk_pll0), CLK_MUX_READ_ONLY),
> +	DEF_MUX(".sel_clk_pll1", CLK_SEL_CLK_PLL1, SEL_PLL,
> +		sel_clk_pll1, ARRAY_SIZE(sel_clk_pll1), CLK_MUX_READ_ONLY),
> +	DEF_MUX(".sel_clk_pll3", CLK_SEL_CLK_PLL3, SEL_PLL,
> +		sel_clk_pll3, ARRAY_SIZE(sel_clk_pll3), CLK_MUX_READ_ONLY),
> +	DEF_MUX(".sel_clk_pll4", CLK_SEL_CLK_PLL4, SEL_PLL,
> +		sel_clk_pll4, ARRAY_SIZE(sel_clk_pll4), CLK_MUX_READ_ONLY),
> +
> +	DEF_FIXED(".pll4d32", CLK_PLL4D32, CLK_SEL_CLK_PLL4, 32, 1),

Please move below .pll4d25.

> +	DEF_FIXED(".pll1d20", CLK_PLL1D20, CLK_SEL_CLK_PLL1, 20, 1),
> +	DEF_FIXED(".pll4d25", CLK_PLL4D25, CLK_SEL_CLK_PLL4, 25, 1),
> +
> +	DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> +		sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
> +
> +	/* Core output clk */
> +	DEF_DIV("CA55C0", R9A07G076_CLK_CA55C0, CLK_SEL_CLK_PLL0, DIVCA55C0,
> +		dtable_1_2),
> +	DEF_DIV("CA55C1", R9A07G076_CLK_CA55C1, CLK_SEL_CLK_PLL0, DIVCA55C1,
> +		dtable_1_2),
> +	DEF_DIV("CA55S", R9A07G076_CLK_CA55S, CLK_SEL_CLK_PLL3, DIVCA55S,
> +		dtable_1_2),
> +	DEF_FIXED("PCLKAH", R9A07G076_CLK_PCLKAH, CLK_SEL_CLK_PLL1, 4, 1),
> +	DEF_FIXED("PCLKAM", R9A07G076_CLK_PCLKAM, CLK_SEL_CLK_PLL1, 8, 1),
> +	DEF_FIXED("PCLKAL", R9A07G076_CLK_PCLKAL, CLK_SEL_CLK_PLL1, 16, 1),
> +	DEF_FIXED("PCLKH", R9A07G076_CLK_PCLKH, CLK_SEL_CLK_PLL1, 8, 1),
> +	DEF_FIXED("PCLKM", R9A07G076_CLK_PCLKM, CLK_SEL_CLK_PLL1, 16, 1),
> +};
> +
> +static const struct mssr_mod_clk r9a07g076_mod_clks[] __initconst = {
> +	DEF_MOD("sci1fck", 9, CLK_SCI1ASYNC),

"pclksci1"

> +};

> --- a/drivers/clk/renesas/renesas-cpg-mssr.c
> +++ b/drivers/clk/renesas/renesas-cpg-mssr.c
> @@ -112,6 +112,25 @@ static const u16 mstpcr_for_rzt2h[] = {
>  	RZT2H_MSTPCR(1, 0x334), /* MSTPCRN */
>  };
> 
> +static const u16 mstpcr_for_rzt2n[] = {
> +	RZT2H_MSTPCR(0, 0x300), /* MSTPCRA */
> +	RZT2H_MSTPCR(0, 0x304), /* MSTPCRB */
> +	RZT2H_MSTPCR(0, 0x308), /* MSTPCRC */
> +	RZT2H_MSTPCR(0, 0x30c), /* MSTPCRD */
> +	RZT2H_MSTPCR(0, 0x310), /* MSTPCRE */
> +	0,
> +	RZT2H_MSTPCR(1, 0x318), /* MSTPCRG */
> +	RZT2H_MSTPCR(0, 0x31c), /* MSTPCRH */
> +	RZT2H_MSTPCR(1, 0x320), /* MSTPCRI */
> +	RZT2H_MSTPCR(0, 0x324), /* MSTPCRJ */
> +	0,
> +	RZT2H_MSTPCR(0, 0x32c), /* MSTPCRL */
> +	RZT2H_MSTPCR(0, 0x330), /* MSTPCRM */
> +	RZT2H_MSTPCR(1, 0x334), /* MSTPCRN */
> +	RZT2H_MSTPCR(0, 0x338), /* MSTPCRO */
> +	RZT2H_MSTPCR(1, 0x33c), /* MSTPCRP */

MSTPCRP is part of the first bank?

I think this can just be merged with the existing mstpcr_for_rzt2h[].

> +};
> +
>  /*
>   * Standby Control Register offsets (RZ/A)
>   * Base address is FRQCR register
> @@ -146,7 +165,7 @@ static const u16 mrcr_for_rzt2h[] = {
>  	0x250,	/* MRCTLE */
>  	0x254,	/* Reserved */
>  	0x258,	/* Reserved */
> -	0x25C,	/* Reserved */
> +	0x25C,	/* MRCTLH: RZ/T2N only */
>  	0x260,	/* MRCTLI */

Oops, (existing) MRCTLI is part of the second register bank.
So RZT2H_MSTPCR() must be extended for reset registers, and
cpg_mrcr_set_reset_state() needs to gain register bank handling.

>  	0x264,	/* Reserved */
>  	0x268,	/* Reserved */

> @@ -1113,7 +1138,7 @@ static int cpg_mssr_suspend_noirq(struct device 
> *dev)
> 
>  		if (priv->reg_layout == CLK_REG_LAYOUT_RZ_A)
>  			val = readb(priv->pub.base0 + priv->control_regs[reg]);
> -		else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H)
> +		else if (cpg_is_rzt_layout(priv->reg_layout))

You missed one (IMO unneeded) conversion in an earlier patch?

>  			val = cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
>  		else
>  			val = readl(priv->pub.base0 + priv->control_regs[reg]);

> --- a/drivers/clk/renesas/renesas-cpg-mssr.h
> +++ b/drivers/clk/renesas/renesas-cpg-mssr.h
> @@ -117,6 +117,7 @@ enum clk_reg_layout {
>  	CLK_REG_LAYOUT_RZ_A,
>  	CLK_REG_LAYOUT_RCAR_GEN4,
>  	CLK_REG_LAYOUT_RZ_T2H,
> +	CLK_REG_LAYOUT_RZ_T2N,

I don't think you need a new layout type.

>  };
> 
>      /**

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
