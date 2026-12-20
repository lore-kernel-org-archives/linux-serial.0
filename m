Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797783355;
	b=2pDb7aZOhGeVvR7XdoSUftu7w5LNMYEX8l8DQlXkrZTXhFxebA31mKE2sNs1s66Zf2kC
	 f/fYRGSL5NcmVHLTaY5VByCc6nmQXsPCuxm9lNnVQv4REufQQK8VYRE0zLbi0i5hoNIZW
	 uGx2eYGAMmO2YqS+G1roaRgTKdoaCgHbKw5LRm6qHzQk8mUe505BVlGcdMISgQragmj9J
	 EqTpIWqBUFz9BWlMhXnIa3+jszl/wa/ufl3nERziHL7PoJsRJ9q7ejlUvXNxhDmzNoZWR
	 JEjouBcKzLKWJf82HQUX8cCZUDH3Nv/GRarG8+mN4+v/h6w0xytNEPLQ76Z5xH4ViOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
	b=0/Hr6pFdL6wfIDheErNuHxwj+TbyWoG1BsgHSe0q6Kf1WSmn0uMeYIEvsYxUY787Jw+l
	 lDiGhsKlI1yucjdGBpqNaMMHJJ7bkSSejvi18fpp8yB0+tnyTJkk17/Mt6MROM8J5S5wV
	 8DZSJDMDJp8KxHhg3YEMLYXIq5iTL6LizZ38w4+chipwgAqeHvc96mJ0LJ7Groo+b/fwt
	 VeJ+VMGoPWDwQfvz/XzkKneLfNlEjGSYws1prlnyL2lSXYQ6nCB/GHrLtdznlBiR/WA2V
	 PsGqdaC9/QzB7EuHV2XRd8KOEEdbEo5h+oInM0INvseJkO5nS5RMPtNq5qy/+fVL14A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+w+hZ8B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3446606A332
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 16:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3446606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+w+hZ8B
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5604006459aso27714671cf.0
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 08:15:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797783354; cv=none;
        d=google.com; s=arc-20260327;
        b=qUhiQQm3bxFQCqdMVxzEi+gNTHtrcpaPjXEBL0PJO8cf8HWWZjG1ZDENjz0QimgHCD
         LKUxo6H1v1D7rZ5wYfCJrjhtinpB7YpHBelSpUvSwe7rRWNbhsS27d34ftRb+RoBFpjV
         be/d8sRLm96JYXEjRXYX+0w7Fn3MSXm0GXfxOkDBjn1RGmAuoG8zlTuj8JQn5rE/SYi+
         xhPT7BprEG3Urrm7uszqNoLhfNPk0kEg74olu0t/ISIDvi7dsMXsR1OrnFilxkVtTZTD
         mPedotv3y2F8LtZXXSWXKOVVZkq2NgREauXiIaGBJJ0lyfzmdf4yntSJ/ByTllYYj+mK
         jktQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
        fh=pgoBNqEYW5S1c7+gwdxWechMfT7mV/Tkg5NzjpxkduE=;
        b=EbujxqvxAf40dr3Z1x7EAELJEsF1UAe11+JPhb990gYF12sj9NyWxSdf7yC7PdnbUq
         b1RUPdBfVckMFdaR8nmrM+wVvV0oSEVXzMaPMpmxudUUc01DOajuDSvPSYLwXGeHrjxB
         RNc+AKczfI7wlNjUSxffAz+/TGD1jwzS+XDRUXQwoQCVStcVIsWHyFg8a5WwfB4ArFHf
         tANCmyzjG6J7MJnnz8MHBZm8xofd76Wmu4/eHmxYyKfpycsmUuheOi0IfSnsVKo0Z4St
         RCg2A1NxR+G9AmM/TcP1q1tvQOtKzaGsLvDagQipp4iQP8e23IxubFd6PZ3axxJygakP
         ogGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783354; x=1798388154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
        b=n+w+hZ8BcQjwsBi1Db6aLUJmrNxMVlZREI8YC1Npwa32J+mTbYRc2gloDmrlKED37B
         hiCUk2CJuGlBfSq//e+YqG+7zqZkxHips3YuhuXJrvbwBVByDTNs5Bh3JEsw+/fAFc0U
         EZsJm3LIE9pQTqM9cKFdALftPFcw45znQBgqfrXO0ZdL8jEP8zinysRdcrZ+GZPklTP4
         am/a0+6j3Y9D71lQ8xka06JQ1EuNGEnxkb8zp7dja+532IcTvuFXqw1tx3OhUOpWy+Cm
         yZNAXidlqH6L6hWXUZNOA7QOUkwRLkAHHF8crrC5uMG2/O5bCpDClK75AYiyL6iEqHEj
         kLZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783354; x=1798388154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
        b=rJTpuOJ5Q/LmV63FlROUjTa8d6DuqWX1BvTUF8RKk7jXub5LcGO/9Q/sLDlI34U29l
         Z+RjQZxDGi/VykBz2S5FMHEt5rLe6xiR1j0Ynybh1da1P97UmF8OtzqjMeSKNrw4kcw0
         Jmu1Rt9Z36Oyk9A89nnALdW8zSBdqdA0Bi4U+oZYqQeaIET0XoHtyyV1SogalQU4cSc/
         zER1aFXZuNEYKMzroRqKmEqlFD5+o1AgOhgio+7XHDsmtrsz2xHlcusKTkqZ1OOKBohu
         ewIDcNouEN8EoKK444Hw7Roa6/0iHhkkpC/jrNfFuaommHEZHUtUfEEunBAlJgS/BVk0
         fh1g==
X-Forwarded-Encrypted: i=1; AL+hErHGJn7drdxkPjaAILeZqH+wSPSf13avTudrn+CCwBwGWdiu99GvMj1KUjb9iQTAPHO4DK0sqKRWjCWW45A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhoLgWcewaImFeWH8JAArfhRiKzNM2v+S2f8Q1go2iVKmkCAYm
	2Wz07hry9mnJ7UbW7bV6HOFZ4v2XBmbwkAmXxQvlZ3wfwuFdBA1D+T/HkglDrrfJHH5YiH8IcLO
	+HXD4HwsJbwd1cOXxGR/jQxk+vLkSXIc=
X-Gm-Gg: AZFdTZcfK02jAZBMGGCvuNsq2tFvRowfwdwZTRBWfaxDU3Me9n0JMPh3F1kKvemtMfD
	kTEfSiFAtylV3EE7SLmjOAlP3tqUK9O9saCdFoOJSA+HOc4z3y1gYbLE9w/5DMvWBmhQENTOBuS
	e7kEBl3H2WItlfwieWVKTpMww7xP3YktM49v+hM2epMcarVKZmnDSsi1nQeWu7bCRGQR5aL/GpA
	dW3i7WeIOAdyjZhzzLfmOwdVEKH4haFj/U1XxMaovZ+xWBEzaq8/xJlnJHmz2cqrCtjhV53SXTL
	ZnKlOgEQvvMV6ev/hOsd//d+gmvNqnh2klVlfFDkmnIfXLq6YSOg0DO/zHXFx5vV9OnhkVhX/3L
	2AxQOQdXFpTVJHytseVpHlLIhXb9xw7SXBGyC6QIT46RPD6OH0/9noo03f2edPtXyyVAfHuFBwM
	Pe6YyD1jv1ihOB4Ao=
X-Received: by 2002:ac8:5987:0:b0:560:8014:5167 with SMTP id
 d75a77b69052e-56080145361mr9323701cf.59.1797783353837; Sun, 20 Dec 2026
 08:15:53 -0800 (PST)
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
 <20261218-t2n_bringup-v2-5-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278629@kernel.org>
In-Reply-To: <sashiko-outbox-278629@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 16:15:41 +0000
X-Gm-Features: Aa3M54pWLyk52HRV54593fVCUuiLDwV_e0iXiGGLx6EpQvtSTgRc2-uTby7fUwk
Message-ID: <CADT+UeCf-50UjG+QyEOgSp+sYRNN2uWfxonynEQvC18BBjvJPA@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] clk: renesas: cpg-mssr: Handle RZ/T2H reset
 registers in second bank
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: renesas: zero mrcr_for_rzt2h entries alias SCKCR in MRCR
>   reset ops
> --
>
> commit 5738b54c66bd7f28e16a180940a7aeb997d97b98
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: cpg-mssr: Handle RZ/T2H reset registers in second bank
>
> This commit adds cpg_rzt2h_reg_addr() to select the register bank from th=
e
> RZT2H_MSTPCR() encoding, updates mrcr_for_rzt2h[] to encode the bank for
> each MRCR register, and adds cpg_mrcr_status() so MRCR reset operations
> access the right bank.
>
> > diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renes=
as/renesas-cpg-mssr.c
> > index 42236917a830e..ea593507ad3a7 100644
> > --- a/drivers/clk/renesas/renesas-cpg-mssr.c
> > +++ b/drivers/clk/renesas/renesas-cpg-mssr.c
> > @@ -139,19 +139,19 @@ static const u16 srcr_for_gen4[] =3D {
> >  };
> >
> >  static const u16 mrcr_for_rzt2h[] =3D {
> > -     0x240,  /* MRCTLA */
> > -     0x244,  /* Reserved */
> > -     0x248,  /* Reserved */
> > -     0x24C,  /* Reserved */
> > -     0x250,  /* MRCTLE */
> > -     0x254,  /* Reserved */
> > -     0x258,  /* Reserved */
> > -     0x25C,  /* Reserved */
> > -     0x260,  /* MRCTLI */
> > -     0x264,  /* Reserved */
> > -     0x268,  /* Reserved */
> > -     0x26C,  /* Reserved */
> > -     0x270,  /* MRCTLM */
> > +     RZT2H_MSTPCR(0, 0x240), /* MRCTLA */
> > +     0,
> > +     0,
> > +     0,
> > +     RZT2H_MSTPCR(0, 0x250), /* MRCTLE */
> > +     0,
> > +     0,
> > +     0,
> > +     RZT2H_MSTPCR(1, 0x260), /* MRCTLI */
> > +     0,
> > +     0,
> > +     0,
> > +     RZT2H_MSTPCR(0, 0x270), /* MRCTLM */
> >  };
>
> [Severity: Medium]
> Can the zero entries in mrcr_for_rzt2h[] cause reserved reset indices to
> corrupt SCKCR?
>
> cpg_mssr_reset_xlate() checks the bit range and rcdev->nr_resets, but doe=
s
> not reject zero entries in priv->reset_regs[].  For a reserved reset grou=
p
> such as 100..331, cpg_rzt2h_reg_addr() decodes 0 as priv->pub.base0 + 0x0=
0,
> which is SCKCR on RZ/T2H.
>
> Asserting or deasserting such a reset then performs a read-modify-write o=
n
> SCKCR and corrupts system clock configuration, while cpg_mrcr_status() re=
ads
> SCKCR instead of returning an error.  Rejecting !priv->reset_regs[idx / 3=
2]
> in cpg_mssr_reset_xlate() would prevent reserved indices from aliasing it=
.

ok, will add below check.

@@ -886,6 +886,12 @@ static int cpg_mssr_reset_xlate(struct
reset_controller_dev *rcdev,
  return -EINVAL;
  }

+ /* Zero entries are reserved groups, which would alias SCKCR at offset 0 =
*/
+ if (priv->reg_layout =3D=3D CLK_REG_LAYOUT_RZ_T2H &&
!priv->reset_regs[idx / 32]) {
+ dev_err(priv->dev, "Reserved reset index %u\n", unpacked);
+ return -EINVAL;
+ }

Cheers,
Biju
