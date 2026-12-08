Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715116;
	b=dW7GqlFyg+BMVYo9JSP/mLnSJem1jrw/jmyYqavD7qkepSlS1zpE7SmehFK7IYAoqVdy
	 nlOo0lDwZkcpWmuSG4im3bc8aYlsKacFTBzkLL7K68NtYboag+DXqfS7YM7EWBGDqpIvo
	 aBy/t9VTScKzNWkOAz7/inIwgdGtYNSGRJMq1Ld8W+POGwIW2rlAxZta4rpqUE9PaAV/U
	 xHkJAa0oEJNNekvZNpjm9tXeM8AgZB8T0SnOHs1JTRi+srDhkFml5azpariIrrpl55v0p
	 XjnBBTP1I17WX1xPJcQF3s3R66Iv3wKjM5mF8JSbxIcnT8k3AdohvxSM7iehybe93vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
	b=WVAkQGZS+Iy+otBI5FMR5Trj7H4T9LYLassNYyUOwAQYAaWnMwdXjelRp05D4Ebm/pwR
	 uwftRzKuXgcSKr739nQg6CT7fyGAblxIxIg2iYuZUnO27S7LzY9kZd5XLxxbqD59EbwNS
	 BtnLCOlARbzfN97bP1DM4VxhsYeUCBFGILdiMY0ga/+eoVXq5x5k9hioNYNptboBQ26Nu
	 KNrF6h1+3IiTyh/e8CRKyRLNdet57gTTl4+Ei9Jc4CWOcck1Tz2pGaYnoLaNw9xPzuGQa
	 Bm2b/Op3iSE/uULHFPIiasFZPARH/vfD3wkIfYsG5nav40Kms0xvWhoGoP4iSIECM5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw1mq3PK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808B8606A335
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 07:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 808B8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw1mq3PK
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55c5b6584ceso32946221cf.2
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 23:31:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715115; cv=none;
        d=google.com; s=arc-20260327;
        b=WMZRw+Sov9KxUjxjjnjuCEK5D2jciIVOr3Zs/ib6a+T+zsr+eHkOCMhP3gPY99mioV
         XN46RrcUxbF259dFAssbzd7xlH+S8f2EOylgAoU0PxbOUuUSCEFWBW70rOTwti1gMo3w
         nfpSI1YMlceFh0h94ZURidaZCPlXiFrUQH72eGx/Tpsmya49KNP6V664GpvdArpA+unz
         lhqWG+Qka6L6OXR799nx8iAfqNVLjwJ5Jb7kZgDtsIEEmo+BtjC+fX6C71jkum2FkOeQ
         UCEnphfurJC8LPnAxSslYPKI7COwRwoftZ05kUJNzYcKkl8Amx1WIHlkLorvg2t6Unjq
         pwNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        fh=3EodwlK+UrlpGDm1kHzQMDnnYGaaLLbkhN3CBoYA6zc=;
        b=n0k0MtxHVG+87QC6nb9VNtJA83pN+P0L9ZwhSSSfggPOsfJRjqLetS1P0qRLjgTag9
         uDtooXMsTmhAscZOBg6FqFLY5i/BavW2OJQqlIsDKzx1k2meCSy3RhuwaNrZNcbGNoHl
         wraLuq0eyIw5nFbO+Az3ZpTZogQxynC6MHPzXAuQfVDdWBH5ch/gEylwRjYC6m04cXLb
         fNB0F0IUBUbUIH47f7HR8URFdqWxvARqzYq+LTGkueV/1lgTXOyxSCYoJwiAC35Zc8cz
         +T+XHUsY57NX7Y/dlE5Kwn/aEzmt4vsuBy7+ecOdg7YD9OAMcxE3jp7Yk8oBdBBXTAtk
         iDRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715115; x=1797319915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        b=Nw1mq3PKT5hpg49C28+5t40ok8OV7yagf5lrL1oayBtLOn3U58+OnUb5ROgM5T/GoU
         WHo2Lt4rd8Z89BoLkJZ9PjFxASshpUWFklY3nguhvtos3LoqZ5zTOhBWT+Y1QZoRzPIf
         xe6i3u4Do0uH6GZSmsxfEYuhOaB1ecBPFiEQUwfdQNnGzx3Gk89obtxzwMLZ/iAE8SXG
         ckRBEFLvsYQfwV/tXCX58IuWxULB95tqISiRTSDdytEZjO9Rm0inIbntnYzE+Z3jkoil
         LdxRrrr8FQ2HgBR9C+2KKVvBAyasjxsuaNDUOPkshT2/kBunxZmcyuRA1cA+SUOQucL8
         8wew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715115; x=1797319915;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        b=RFbc20CcmqQ58XhUPtUZ4oPabCQ9sGpyD5bHBe4W70BkqLT2P4nqURs3Ny0tVb1E93
         qXNfI4DGwWVDFaTMTpUanmgj9oxaR0MHqIHeIO2QPwSJxt1RioMAv6MYEmYzhUXmtor5
         pFSBaJBSDaL6DEmfDMsMBs7efxPQryH3l5/iy6pUd3xNOX9zzPtnK1AwFKcuVkLjTTzx
         p+nLEQojzeOXH+KM/OUdxg5BlzklPbl/vgEgcvcI3GuAquGerkxgtLxVJ0OC9oL8brFi
         C5QmFGZTo6eezu9KEuWO/KHq0YdDQumGpbPIz1bBHKHlGiqN3wI7q5OdALgK9DFuxPWv
         BWxA==
X-Forwarded-Encrypted: i=1; AL+hErH4lJbsHiGGwo0DsVwkcnl6I4aFpJ4xpGhJaCSgK4TtqhOOtx6I/k0PfnogM51/HMPKHpUt+/JzKWJvrLg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eVCJfZec7CJlTcDGFK9WSBDlYTzBb1zWzg9gJp1ottqycDzUL
	5eWQ7oZqK/fWKJQXX+yeguuXMMOggAC1KHUYFUx2DOwY3q/9XQpy9E53rKiuAZPvKMCkOup+X4G
	A7HFsCAzLnsa51ujiXhns2zqozSHS7jU=
X-Gm-Gg: AZFdTZdb/NsHEBm1oZxx/aJLIHfHLZTfAET3sBoi8emrncDxcWerEZ9qK39vGDiQ3Zb
	fvGG7L6Mjd3JdbpkHRvnodWdWXJPWEP83WlKWkTYeCA/7dMVEbFlEvi/VV/dMbeTj9opAdOQPQb
	BiufxpqQKCx7KorHu9kaGcOx9388YBCMccLH6iUWx0u5EsqbwCSXhuOGnoqCrqaIvtDQQhjxTH7
	6/ZxZYW6Mrpq7KQbJgJmxqxmGDI8VbMRGbtoDcaFUcrlRabjzBu2araVBreiu7hI1jkeW6PsXpn
	6J2RMNFwkAHB00Jw5ZZad483iQY2BU8V2QhpqK1+bG1Ris15r5ZA6WguFx98lVg/aHv2JfrCjSF
	vnp/mNBjYiNBNN4mboBF9aBIB5xw018RyP4e1IJB50Q9IPgsgE4C17n1P1DkKP4nfSVSpzz4=
X-Received: by 2002:a05:622a:248b:b0:55c:37c1:aef7 with SMTP id
 d75a77b69052e-55e38f9e864mr168737171cf.77.1796715115472; Mon, 07 Dec 2026
 23:31:55 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-6-16d01baa330a@bp.renesas.com> <sashiko-outbox-254969@kernel.org>
In-Reply-To: <sashiko-outbox-254969@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 8 Dec 2026 07:31:43 +0000
X-Gm-Features: Aa3M54rqFUKm_B34PB4Y3prvWrkQOZK360Q6YrRFZacWTwvJ587GQIlWAY1w8nY
Message-ID: <CADT+UeDne0oqAd-bii-wzMXfHM5nomx5iZJ3LsnhDAqvq_YMog@mail.gmail.com>
Subject: Re: [PATCH 6/8] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:04=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] clk: renesas: r9a07g076 lacks optional 0 Hz sciextclk
>   fallback


> - [Medium] clk: renesas: r9a07g076: sci1async mux bypasses DT
>   clock-names for sciextclk
> - [Low] clk: renesas: r9a07g076_cpg_mssr_info missing __initconst
>   annotation
> --
>
> commit 8dd3473645aa760659e5b9da2a1041879739a699
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
>
> This commit adds the r9a07g076-cgc-clma clock driver and wires up the
> RZ/T2N MSTP and MRCR register layout in renesas-cpg-mssr for the Renesas
> RZ/T2N (R9A07G076) SoC.
>
> > clocks and the SCI1 asynchronous clock mux. SCIEXTCLK is optional. If
> > the board doesn't provide it, a 0 Hz fixed clock is registered so the
> > mux still has all its parents.
>
> [Severity: Medium]
> Does the driver actually register a 0 Hz fallback clock when sciextclk is
> omitted?


SoC dtsi by default adds 0HZ fallback. see patch#7.

>
> [ ... ]
>
> > diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/ren=
esas/r9a07g076-cgc-clma.c
> > new file mode 100644
> > index 0000000000000..5ca732b199037
> > --- /dev/null
> > +++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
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
>
> [ ... ]
>
> > +     DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> > +             sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
>
> [Severity: Medium]
> Does .sci1async bypass the DT clock-names lookup for sciextclk?

Clock binding defines this clock and is ABI, moreover 0HZ fallback
clock defined in
SoC dtsi.

> [ ... ]
>
> > +const struct cpg_mssr_info r9a07g076_cpg_mssr_info =3D {
>
> [Severity: Low]
> Should r9a07g076_cpg_mssr_info be marked __initconst?

Will add  __initconst

Cheers,
Biju
