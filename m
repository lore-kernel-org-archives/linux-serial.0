Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775521;
	b=NYnn77vyTH8WXk9VGNxuDqRzUnXYdO3+RXIoPqzGJUheeTrk0fSu8FQjbx3Gm8qhGPCY
	 qDyl8swk4LzM5GjunkiZmcJK4I/HibDLLbCNQ6b/frSzUv2e8aFzZWshtrbZflOxfEJHv
	 XWRdBEnmiEZ7JGca/IN6nFauYnUoPD/QUBYTwNB+T7mXMIiSuu0PaJpFnJxJuui3QN6OD
	 posObpMCd20DLAF7Jt/HKEG9n1sacWct0NX4lna7tyiP8tW1MJxG3Eer/5bD9fLp6z8K5
	 Fan6Buq7e4XvWi2yspJdkeEh8aeofRmirwrzmvwiGdt5i8KPV6riorhuUrkTvkInI3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
	b=KT3S0ZlbUbTzHt8ih8v2H/wKfviTjd7XQLfHXTfPpupu+atpj5LPi2NUTquH1NRPubcd
	 j0IoGS0u8+8CSozOy42+C5fDL5v5lDWCUDvOrQGeMwCcBUybI/bLzD1Eahiu4VvgFuNRQ
	 yOi3MAh7OuvaOmjyRRik9bUFTQJeo0uVo12PASsmMEeOYdIVHNUZ06mJomJIBE+2vnbEN
	 yG5ZvCoN6OxdcIb79yaSHW941QpkrvwGr1k4R6oX5hS05mIjTbwgDajj2Dj20A6PXnT6E
	 9p9NWjLlFcLOM4tOzInpbGpFtVorqfe/deNQuI7cPHEN1+IC1hSzRiQqJZTFxj1L/Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jGk/cABt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82054606A31A
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 14:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82054606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGk/cABt
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55ece5e9717so27413061cf.1
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 06:05:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775519; cv=none;
        d=google.com; s=arc-20260327;
        b=jopmwpG5k2obkDSDWYl1P9W7zmmCJJu5ZQ/kSmCllaidK7ojnirMGsx0r2jM2AN5ss
         qMjRnG+73q0Hb3jemSVCdrwZf5qK1VLbV8uygFVV9xjyBA9CUngNALFQeyC9X0ktaY+V
         XPonPOUgX6xjCR3ZVBZyAAYzG6VVDpUo0nLTQjCkHgg3g0f+bRPOqCinM0l57RJmZ/9k
         NuZgzLykMlvBqRtSnw2Y31ENjis5sWfaoZpF8SRJTvmC3GTMsSUEq+xlA94TXKcrRC9v
         TgF9wny5FBnAVK673iVFgEyt11s8xsUFkXCzRxfqNMajYb92UE50FkZGQA2NOvzzNdwX
         wdDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
        fh=cAC8zK9ZEg9zKgWjDq22f07FhfkII29QvfD8uFLWVfQ=;
        b=q62hfoA/zj60EVWHxSmiZ4lcqMW2WB5R5Gdb1RePgzs3oSXEO7uj/CXJCfCCfmixc0
         NoEI9nie/G7+oJbcZyX7otBNqTTNZXDw1Fn8Bb+KLCBJvXauU/kH2eIJ+9OE0fg72Hb5
         EKL/+IHnxgGKn2r2Vt5FQ/60YKalZGAXVqtKr6yR3IMjeK0Y3EPQtm4lNRXrIrBiZV5f
         gA5kIfSp5JfBbM3rOhhlsZOmUJvDV7iUFy/NHAjtIxLEVg43AoJoitFZRJU8NkOSX3es
         SusljntZMFvM+93rq/E6h+EvRKWVUr0cUDzQGsdKYH6jSAr8Ob+Qf4xdRlnCyThnEIMS
         sncQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775519; x=1798380319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
        b=jGk/cABt007jMuubHSBR4hGwLlVVz3BemMmnWnFbWE3NnlMgrHI8IHOsre9OeawbG3
         KDGBPgu1d6wUpj4Bj91OZPxYtZTzsb2Jk5SAqintje9LxoxsaN+3Pw9j3T0d6PUOuy4d
         GgQD3bSTz5oB+VjoUMx52ftEUlvBFFgm9TiPtTPoXK71CRMneW0oOQLLyBE9aMcwuSmj
         shAZP1arviRUwBHa+ruHi7avue6RJ0AGUHR8qxdSk4mIQCYF2fQB1W6gaSD6U2OvQ3nH
         MTC8CoiRa4nYsiuANLDzUpuhS99VpLHnZDQDTzCCJExcc7DV/MuCHNo0d7g/4bqmNSzg
         ENpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775519; x=1798380319;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
        b=Q/7gz9XxyYAoAD3hA69EJKtR7AlMSxqWExxtCdt/tZZ2UzdMbfMMeXkzXot6FYUGHI
         JZNUPhsoFh8hgK+UF3HZCqtiGNeF94Orgwel/bWdvGDr+hclYnIvZj7CuzqFaYWTwidR
         z4ldS+pULVPe6PH2ympliYkzQpb2pDRKuFdbB/xVACvBE5svVwOYsu0IwmtJqpOJa7do
         DCkeQ/HvV4Mx7s2YKREVPSVzhajhvXI81IWX5myyQzG/PJrsyfP8tBVAKy3vnH+5nI9r
         eXKMq0QJ21UvnIhRw7I9EbZhna88TNwPMUSQ5Us1vufRDFZ7jj+yAdTf1uILQtm6RKX5
         37tQ==
X-Forwarded-Encrypted: i=1; AL+hErG9myN/tyyUKLzeZlTvETo3fDe6i2cTDGY5sg/VkdmBHU0lU2vvLYzYPNRjvgpugHkz9i327C4cpr0uy/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfsGzHaBEA+h3i12VpcuoUDTLOAZUEZcnm2kfuSopGK5HVTDbN
	xekCQJ5UlHhgkHqck2T5VloW03f4DkKlexFKil59BJSW7ZTd/CEghJ4EfN9XgNsb7FHKX+QSDn5
	HZ2Ouv1RY/rHR9YyFQFeYBga0jWKoRdY=
X-Gm-Gg: AZFdTZcRfbFgNTppjo8yXviKXfQrHipiehR3Xgw735aHwRya5tmkukogHUegoQvUto6
	ZkydgYtomvTXZV4HNe6JS7OVmlsJ7j9xlosGa2ybqesGHRFL3IiA8jumLwSOEz5oSdNYs91lLnC
	PJsqM5NoHVRHR2+/CnXVPGExzKrGsafXF/5q3uINfKed5Ltz9TNHOK0VJ0aauzejj1in1Cpal2q
	yLiEiW54pFrcMuPoB/2KALqtJm1vGM2Mu958AFtMTw6/Up3AzjzF5tKIgnXobjw3/X8cKSz9M5M
	kwGbAE8MYkbqk1hsJTnej2g+gPXHlFhqB5FeYWLJGrd2rNeIim0vI5xDYxQOhhN9NkW9ofqgfzX
	WEWt6eG5PmVuCURlf1I9XXMhkzpVpcYJd8Vu5xqGsAvVSfGPTGtQmqjZjqkxIUFPj4QUl4w4GlH
	gnBEo2dW1UbPmzU0g=
X-Received: by 2002:a05:622a:4105:b0:560:1f4d:d469 with SMTP id
 d75a77b69052e-56066a01addmr87287091cf.38.1797775519466; Sun, 20 Dec 2026
 06:05:19 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-7-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278631@kernel.org>
In-Reply-To: <sashiko-outbox-278631@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 14:05:08 +0000
X-Gm-Features: Aa3M54phBK4I13tuXFeoRPUxiKEzeLRYON8y4euEOC9PXQjdmCrRpv2cCDIuLmA
Message-ID: <CADT+UeCv4Han0AqkSqBbzQ-N+4PmvzDWZK5zOkjv5N=kuvzQAQ@mail.gmail.com>
Subject: Re: [PATCH v2 7/9] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:19=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] clk: renesas: r9a07g076: sci1async mux bypasses DT
>   clock-names for sciextclk
> - [Medium] clk: renesas: cpg-mssr: unvalidated mrcr_for_rzt2h[] slots
>   alias SCKCR
> --
>
> commit 60b214c7b15de4b99d59fb55c0f869736ed0028c
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
>
> This commit adds clock and module reset support for the Renesas RZ/T2N
> (R9A07G076) SoC, reusing the RZ/T2H register layout and adding the extra
> MSTPCR and MRCTL registers to renesas-cpg-mssr.c.
>
> [ ... ]
>
> > diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/ren=
esas/r9a07g076-cgc-clma.c
> > new file mode 100644
> > index 0000000000000..ec2d8a11404b0
> > --- /dev/null
> > +++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
> > @@ -0,0 +1,153 @@
>
> [ ... ]
>
> > +/* 75 MHz, 80 MHz, 96 MHz or the external SCIEXTCLK (up to 20 MHz) */
> > +static const char * const sel_sciasync[] =3D {
> > +     ".pll4d32", ".pll1d20", ".pll4d25", "sciextclk"
> > +};
> > +
> > +static const struct cpg_core_clk r9a07g076_core_clks[] __initconst =3D=
 {
> > +     /* External Clock Inputs */
> > +     DEF_INPUT("extal", CLK_EXTAL),
> > +     DEF_INPUT("sciextclk", CLK_SCIEXTCLK),
> > +     DEF_INPUT("tck", CLK_TCK),
>
> [ ... ]
>
> > +     DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> > +             sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
>
> [Severity: Medium]
> Does the .sci1async mux bypass DT clock-names resolution for sciextclk?
>
> DEF_INPUT("sciextclk", CLK_SCIEXTCLK) resolves the DT input into
> pub->clks[CLK_SCIEXTCLK], but CLK_SCIEXTCLK is never used.  Instead,
> sel_sciasync[] hardcodes the literal string "sciextclk" and
> rzt2h_mux_clk_register() registers the mux with legacy parent_names via
> devm_clk_hw_register_mux(), which leaves parent_data and parent_hws NULL
> and falls back to global clk_core_lookup("sciextclk").
>
> If a board DT supplies sciextclk from a clock provider whose global CCF
> name is not literally "sciextclk", parent 3 fails to resolve and leaves
> .sci1async and pclksci1 orphaned at 0 Hz (or silently binds to a 0 Hz
> placeholder node).  Resolving the parent from pub->clks[CLK_SCIEXTCLK] or
> registering the mux with clk_parent_data (.fw_name =3D "sciextclk") would
> honor DT clock-names.
>
> [ ... ]
>
sciext_clk: sciextclk  is a fixed-clock  node in  r9a07g076*.dtsi .
Boards only override  clock-frequency .
So this is not an issue in practice.

Cheers,
Biju
