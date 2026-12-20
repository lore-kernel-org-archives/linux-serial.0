Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797784809;
	b=w5zBgtY+oll2j/CMENP3c03xmiDatwEzM1lbDkMkvhgFY2B0nBNXBxkJLI4DMnSl9UOu
	 6jx3Qb2ipRYas8+kmMPEcLIH9u9MVNs3BPBxTROym9DU/yD5GdgQV0ktf9ewcDSSa6qS7
	 VHm5KHmGIR6yOhCwX9ekL2rKGSktqX6fiM3Q39a9cjeAT8XlOEWpcKbnsXKBxIjAIGVBC
	 Q34y+j0UOqII8Lbf8+foDiJpn0F+E99zAgA+pQa2LD3eDDIs8igkA0fa+pVlmNJo6q1SU
	 1C/YthHm68SFGUKU4GYthYeUkNQHdWk0ewM4x1fUoOtEOmeFOkyPk1VLOlYKI4UDl7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
	b=CsQMuNyuRmgsNATxLb2a9TF3JG2jMp1IeVUm29xY9EIs3bYZB9RMS70WcPq09mFNBoKF
	 sk9up253VMxtl+6eUWyCeI59H5UaKhxi7xQE88INTohxNCa+/Lewl+va7UhwTWBkjkJcN
	 rhirvxrO3NUTH4k2ouEM8wDbSu9Uuxbc+yEAy3zHPdRh7QIrmUFjlY8Dnz5cKqqgwUPYG
	 P58Wc7PbIA3WBXyxO+jqMw2KvBue/EJiOSMK2jrp2vuBsguzt2J0XWCFnjx8Icdrr2bVc
	 OfevQ5w+EYckquB6E8zHtwo/3N4+sF18VS9ZK9wlAd7yY7WdfU0G0dI0eQFROnfDOXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6DxygD7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97568606A32F
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 16:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97568606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6DxygD7
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5607159eb85so11332521cf.3
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 08:40:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797784807; cv=none;
        d=google.com; s=arc-20260327;
        b=ia82rsRtRC8KrDjZBDFZDXBcTBMprJzYTp3yWB5+1W/P1UkSMIEgytTSNWf2qphvrr
         52C1X8lDQD0C0xH5a6E2ibRfB6FLLZ1QSrL6yOsXDuq6WBvR0IhK2r4lACTLJD9H4Yxg
         TWdDQY98Pi5NkVuc7AMbVySbAL1mnD8WslVyq/Cj2JF/TkHXZxoYSLQXRArkkqyTsKpm
         Ibrpcf+/MosLIOYwn3wwPluv6cXb9pAqwatCG3ghLbJ25rWULDN2URxbAHFirbwWeMf2
         WvUndqlmC9fy9CNX2Q2MC3bwMLr1NzakpaTnJPJQ8zShu5rnhNJ3zAnH6Qdo+IAZ7uQC
         zd0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        fh=6cEzUP8Avey2RlwBF9pJsAZU5oWxLxb46xiXNAiMxto=;
        b=lTVRs8ERTvemDGxF1MT2lkzt43aCOqTR4YKmXrnWIs84El2NEQ2V1gkibSSlT4ky2h
         +yME2zsL4COiXcWgGNTj25XNkjL8EEmHTM3TISwf6Mt4jl+8XRon6v1WdjvO4dT/JSsi
         l/U7QcW5oMfvN8Tchx9TxfJIkx2EqdxW1Cmx7IYzVBh2A2u4XNrCuVnsdUpaJxbhpv7F
         1Pxzgj//3ADjOsb/YqMZh8EpG33sil2VJa6vBi9xqJOuMyun8YVmk2SdUmmWUDkkJvD/
         0xUQJYjl6L20EUxPfTALUX65oAMpccjvWKTk/TOVBT9sgXQUbKTd6T0lMBdeT6Sl64RW
         vr6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797784807; x=1798389607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        b=B6DxygD7imaqaSZBUimbUMIyt5ZPLSn+uJCbbUwU1RqjB/Y1lgpRrmj78PFKWo07z+
         210LVm01PgMIqsg4vOIRHnPkP3atLubpwsoLmK8Y+wsOSO7ivlCwAeSc2ZsrO70JvqZw
         jkeUYBcDZ6S7tbyJ8y7Hee9lK/HoRBSVLW5lABSocgPlUkjyhOVKRfg22kG5QY85FkNd
         wAKKRC7U4scmbnkTh5ftwEL5PNP63Mkj2KGeAaik/3dj2rxOE8NOqd/A2CVHi/wO+Rkt
         fVpAfx/dnb9iYyyV4sao88PxucXeXZxdn0SqyKoa9hXuZo/N3iw8IVWnYSggt8xy3t+E
         wTvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784807; x=1798389607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        b=CSHdN607zWDJ1A/spdwMF1zO7S59QBsEQMUP+XFgKJoaal0wR0ngcXEREFEGTjEEGS
         HjP+2ECIWx5jHluI3vh8WFMmXHG9kmkSSkPYve3ciVdrT4WHlD+lwdC5SOJorHLYkSm1
         i7PJe8s89OpqlqAYclj1hVZAMK1FtsxjuYIh144I1WqSpkudXIDPT/bI9GlobaA7MwNV
         baEFeDFKut1tqQJhFMMtBPCGkJNzU74vbC59rNnBVrnViTdtMMTQWothKvN4jnsxliFq
         3Rd+HKx1wSBHIARKl4zJDZ6CgrzH2u9uua2kqDKPvMj07vLJVRc/V7ewiXSqJ1Io7uYK
         eYYQ==
X-Forwarded-Encrypted: i=1; AL+hErG2UkGDeoyQsrgRDnT3tAyUqhagpq4xvOevZaVr96CXKg8Eft2RNlMGnRDrGlIstNucIaubQqwk6/sdH0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0xVAcbElEHB+nzYyMhXfVvMTV5CHz+Y+oUESloLCWsKM8EsFf
	687JKC1m0W81ssEa7wbWoROywIwUxYeyu2SML6pJK2D8gpjGF49HVavwtpMuU7H3ECeVJXp1W6s
	o+3cg+rgGeEaPPPfDlMV73SfrFVDhBK9Ko+/cfAiQwA==
X-Gm-Gg: AZFdTZf3X6AGxbO1F9fXsVK3b2EP7BxIj+6QDcsL1bqPI3YFqtfC/i6wiBGOrp3PPmr
	tjPnQNodlC3Aamt31o8HiQXcB4CRMCNiZX5sHu7RrAde8Q12u1ppqtzj9COZtOR6KamPzc23peA
	nPOKTgwLYJEvcUkeJyBtGYTuQNnbkwsHf6guhMT9Uftlkx9cNGMm6K5uukQk3ceBJxt/kNSAviL
	8cj2HiwtizIY2wY3D7jiYK0P1ZAsNgeN8/+kwW0UPYRa67WEFs9DZ5hcHMoAtIDxdElM9C+g4mn
	8n+JBPE/eNOxmAgfm/fWFShKhq34GlHU3YMIA8yNQil1YndYEI2r0pZDXJaR1Xjq+zS4lVvytp0
	wXn8Ga6/YCShcUgZFnXldK3rHlG+1Otzc4qfWO46snHw/XmZdKkqib8aqlbSYkI1grGBRKBL2gz
	jXX1L+GOO0tq4LqubJ4N+iPPqWnwo18iXeps9/
X-Received: by 2002:a05:622a:1b92:b0:560:1f8e:14f9 with SMTP id
 d75a77b69052e-5606a62aae1mr83722761cf.44.1797784807559; Sun, 20 Dec 2026
 08:40:07 -0800 (PST)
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
 <20261218-t2n_bringup-v2-4-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278628@kernel.org>
In-Reply-To: <sashiko-outbox-278628@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 16:39:56 +0000
X-Gm-Features: Aa3M54oCUpZOoTrsG_1u1xRQDJ7eB6twL58un_jkvrFbsR3RdY7OT-z5hjWzoWA
Message-ID: <CADT+UeBHUF0yV05B_6v3meU27vWZD0TDbFoadb06Ag61BirP8g@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] dt-bindings: clock: renesas,cpg-mssr: Document
 RZ/T2N support
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] dt-bindings: clock: renesas,cpg-mssr fallback allOf drops clock
>   constraints
> - [Low] dt-bindings: clock: r9a07g076: CR52 macros omit requested
>   underscore
> --
>
> commit b09588b16065fa63aca8530a773f024d745824ea
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
>
> This commit adds the Renesas RZ/T2N (r9a07g076) CPG/MSSR binding, updates
> the clock constraints in renesas,cpg-mssr.yaml, and introduces the core
> clock ID header for r9a07g076.
>
> > diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.y=
aml b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > index 655154534c0f1..7693bceadf3d0 100644
> > --- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > +++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
>
> [ ... ]
>
> > @@ -65,16 +66,18 @@ properties:
> >
> >    clocks:
> >      minItems: 1
> > -    maxItems: 2
> > +    maxItems: 3
> >
> >    clock-names:
> >      minItems: 1
> > -    maxItems: 2
> > +    maxItems: 3
> >      items:
> >        enum:
> >          - extal     # All
> >          - extalr    # Most R-Car Gen3 and RZ/G2
> >          - usb_extal # Most R-Car Gen2 and RZ/G1
> > +        - sciextclk # RZ/T2N
> > +        - tck       # RZ/T2N
>
> [ ... ]
>
> > @@ -119,10 +138,21 @@ allOf:
> >        properties:
> >          reg:
> >            minItems: 2
> > +        clocks:
> > +          maxItems: 1
> >          clock-names:
> >            items:
> >              - const: extal
> > -    else:
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          not:
> > +            contains:
> > +              enum:
> > +                - renesas,r9a07g076-cpg-mssr
> > +                - renesas,r9a09g077-cpg-mssr
> > +                - renesas,r9a09g087-cpg-mssr
> > +    then:
> >        properties:
> >          reg:
> >            maxItems: 1
>
> [Severity: Low]
> Should this fallback branch also re-constrain clocks and clock-names for
> the remaining SoCs?
>
> Raising the top-level maxItems to 3 and adding sciextclk and tck means
> all other compatibles now allow three clocks and RZ/T2N-only names during
> dtbs_check, contradicting the commit message.  Setting clocks and
> clock-names maxItems to 2 here and limiting clock-names to extal, extalr,
> and usb_extal would preserve their previous constraints.

OK will add constraints for non T2H clks.

+++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
@@ -156,6 +156,15 @@ allOf:
       properties:
         reg:
           maxItems: 1
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+          items:
+            enum:
+              - extal
+              - extalr
+              - usb_extal

>
> > diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/i=
nclude/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
> > new file mode 100644
> > index 0000000000000..047a40641a764
> > --- /dev/null
> > +++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
>
> [ ... ]
>
> > +#define R9A07G076_CLK_CR52C0         3
> > +#define R9A07G076_CLK_CR52C1         4
>
> [Severity: Low]
> As reported by Geert Uytterhoeven on v1 [1], should these macros be named
> R9A07G076_CLK_CR52_C0 and R9A07G076_CLK_CR52_C1 with an underscore to
> match Table 7.2 of the hardware manual?  Fixing the names before merge
> avoids locking in the mismatch as part of the DT binding ABI.
>
> [1] https://lore.kernel.org/r/cc4eedaf-626d-428b-b1c2-ed0922e3488d@app.fa=
stmail.com

Actually it is Cortex-R52 CPU0 clock (CR52C0CLK) and Cortex-R52 CPU1 clock
(CR52C1CLK).

Cheers,
Biju
