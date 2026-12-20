Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775761;
	b=zqU2DYfdyB60YdJq31bhfAcanhrLlC/aVH8gXEFrw7vDaJ/XeQ2W8k6x13Z+K3uqVuFs
	 lWWlB60NHI5OiqS6FBFUwh0J8h/LITJBUanFr+MwD7CISBwpdjfBoBXqLRp2L0p4wXICf
	 BEnQuo89hbvcMiFL1q1P5d99YIuuGyow2yU27DoLe8an6Elyu1yGaMdfEoAzuxQxz9xw0
	 Xk2MPdkwyArICcdZmdhctCzrYkNZJZCcgj2ki8DIvb5zG01NxP4lJ17X6wnEeLEmN5Fsn
	 f1UPX9TXnc0rScia8VOUBjN3fgzr9jo/Lu3h2bDm+SfcqIIUOGCACo8jFNztaqYuplg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
	b=lIycJfKS8+FZmBVyViFK7osZcmKUsXnoc/EIM3VIkWmjPs6wC0q0I2WjQ6MCuFFCC61O
	 jo5qr8SJ8rQM+qRX1Tn0EXOsX1DZVwddAvhQrpmKj/X88+poWSSJWDFfTf94aS17UqQPI
	 BOPgZVZonjgkIB0LWw8Yr1c8EaMT6YAVwnLxYaiEjqpG49fn64C+3mJxLdDESSQjFcbEv
	 A72TNSzGHqZClFfHASqfe282Vsp6dphrDQae/FFoyiz3zRDHrskjjpT364RvJkFOdCSfG
	 hPcu7HX9kQiUGmYjtb/tA3YaetxtsJy79SbNKPx1r85lToaVRKiHLua8x9I9C7fQFQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvzV4cAS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C670D606A333
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 14:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C670D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvzV4cAS
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-560203069c7so45312911cf.1
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 06:09:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775760; cv=none;
        d=google.com; s=arc-20260327;
        b=BI4My+nM3xEBHPzD5s/qfjRq5xia1ExiZq15ycKkvM778xuzIjcjN7yh9eTtbLDCgk
         oucYxLx2Lh75RLRVey3pGKdxT4x3+mUXm0XQ1NWcTwxWrJdzyJ04/XNnv7UB4yQhaN/P
         rPGWt2gmOhHWSLfHTfBLuXXbv4rqmZlQzDW6YGD9hmfnGLDR3HSj0y4E5zbRhOKBUMFM
         Yggi/+SAnGYTyLE5m8T4NqyrE3QiU9xl4iExZhm+2qpmb0YpIiqRpmhCc30COKA5T8Ck
         pJLcAuySbi8SDc2eo34yh2qprXm6dBtuaAuXqqDyIN14+Vmif1uYHruYweMhFZY00qbT
         YRnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
        fh=dgYO9BIlMPSYE16Kc+1IU9IdrvO+8eMHCZj8FrArpks=;
        b=TYS5fVehTuEErZ4XlrjA56jVSsskOFEZEh+XbgxLyZBr/TPXvBzpxafq8LTqz2g3XB
         4vWsHFALx9zxOHIjAQ5U/xL1MKDb/KcDzpw/qaxEReAefzTJdJ6mYdzIgYSLbmE8747b
         ltIJRUVrcdZJ56kyPiaMw6zowDOh8aNys5yhUorIcbK4L5v/dqz2aK3yGrCYAxnaTxWE
         bWX71k4kiY5TvTrlCMe9KpxaZ1e9ji9m5HaYdBUe2AJso+k+rgQpgJXhCLK9wBxdpDY5
         yonWZasfVlTIK+Lj0ZSkcvXZz5vrJsoshMCrEvlC0SWJaina6qODDdGrwY3OY5U+FkEJ
         HVmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775760; x=1798380560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
        b=MvzV4cASuM15YAFSPkoz4w588WlKV0cERBEd23cRSH79LD3LeTfqySeMa4BYKXGmfg
         mTDRuh58Mj/tEXaZy0rNMRSC3p3L5jTZuC1AGjdcPGcKfTdwNi7zkicNizBlXLkzaVkX
         A9aCEZ+VwwW4wnilNkgtodYZqoYd10ZxMLh4v1NI3cetMpkYC0kpykGwlCuPsphqS1Vj
         Z2dvmYxKTVZTE1/ImyNpIi8n/dmf4RY5K9nuF+Tv/MlLD4fis8icOilrnd8qDNQwpV1h
         ysB4RQytBC0xlw21e/UPtlt0pWTTGXJSiHm0UsJcmt92TO4a3/dhc3/vD3tVpBYc2hW1
         DKpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775760; x=1798380560;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
        b=Az3SJm8wat7blZi3UZ6BHEn4WHp5qYhD7ND1pqgIKyBy8rgz04i+ylDF3CTnMypY9y
         dbfZeP8ObgOZEa1hvAlMh0T0IgYeIk+mq7IU85mOjmBOQ4Wwrtd9TvmkUjIXnyHKBnh3
         aUMHzBFWkCpgHwkXZnByPXZ3/Yp+N4HLcGFLtw5qrnOCCXhb+6Fif4v7SphIehuUsmT0
         89wjxKzEZFCFCcRPa9Ppp5vT6It4IL/t9XK1H8x9w7+UCfGoLrCYplmXATwRNgUKSTRJ
         ALisGH+33dA/Q+hy2EC+t8BHThYmCV9y6bOj7eGIjOTuTkGXxKa3DJeuqbwjJT+XGGci
         PRgQ==
X-Forwarded-Encrypted: i=1; AL+hErEvogvXCD+xbxZ5nl7Yv4cAeoi+9L9KFPj42AKbXzlKzNBAPhJFyzYeXKpl3nUnLW8Z3VP8nmkwKuHkqsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF++kNzdIIOuCXHyLeeuQskAXXoh9PO10IlmrPLp/oFyLvCse34
	GhoL6vGcmjrqNOriT+fRtOsQojKJ6UAWjHy9Q71tSJ8Xw09MgZ1DeFGid1Z/SmjCwAlw1i6Hxpt
	bfxcAmKbmtZg+gYbPS4IQRYjm0QSfmCU=
X-Gm-Gg: AZFdTZfnQ1gcKhzkj223LQd3+SlRtGthjvLS3B/0UrFXmjafLYSsL9QrPyCuzDt5V8u
	94+MgTq3ceEGLRyd6QZBBB5827ghTHhdVQ/IIb6Ce8qCergyr99Y8PslRunhHJDuLzp2yL5KItf
	kefOSMH/lKnsDkaeQhJG92Rek+EvP3gHLLwxPX0yvsh5Y3zAr8uzWDlDzWmvBpTmJ2jEv9CGfyW
	4i28hp6Lak2HugrENXSMD6hbHJ7frgDmtiPN6BqDxvZXfVW/nGjsm63QPlWdXmKJTHqmwNPV4Qf
	94cOFFO8kfSTZ3NpuXp7qTJVxJY/9vwY6kAxwkfBGHVOOMfd8YZqAfLZSXkX+NyKuMGhX9wMNFj
	XnwsPt5nbgvgOBoOrSSHqqsI8nEB2ut8b63AzKVvRoTT2girNqum/iMecPHm+nNEgfYIyZy4UDw
	85Cdt9rzbCJjci3/8=
X-Received: by 2002:a05:622a:4110:b0:55e:ad68:7a65 with SMTP id
 d75a77b69052e-5606a64e6d7mr76106071cf.26.1797775759771; Sun, 20 Dec 2026
 06:09:19 -0800 (PST)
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
 <20261218-t2n_bringup-v2-8-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278634@kernel.org>
In-Reply-To: <sashiko-outbox-278634@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 14:09:07 +0000
X-Gm-Features: Aa3M54oeGL2KPp-QOvZYolfEf4T7kmqzfU5_kUz6djH7VEdflgU_FTNUrqdbrLc
Message-ID: <CADT+UeCQ5YmyRcJps41M-3jrgCGQMBZ_+xk4QJs6uJQr4xHjtQ@mail.gmail.com>
Subject: Re: [PATCH v2 8/9] arm64: dts: renesas: Add initial SoC DTSI for the
 RZ/T2N SoC
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:22=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:

>
> commit 25da070a1abc57ed3b1bfea8be3c67e686876e5f
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
>
> This commit adds the initial Devicetree source include file for the Renes=
as
> RZ/T2N (R9A07G076) SoC, defining the CPUs, external clocks, RSCI serial
> port, CPG, GICv3, PSCI, and ARMv8 timer nodes.
>
> > diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/bo=
ot/dts/renesas/r9a07g076.dtsi
> > new file mode 100644
> > index 0000000000000..5d09526e1ac47
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
> > @@ -0,0 +1,124 @@
>
> [ ... ]
>
> > +/ {
> > +     compatible =3D "renesas,r9a07g076";
>
> [Severity: Low]
> Should "renesas,r9a07g076" be documented in
> Documentation/devicetree/bindings/soc/renesas/renesas.yaml?  Without a
> binding entry, make dtbs_check fails root-node validation for boards
> including this DTSI.

It is already queued.

>
> [ ... ]
>
> > +             sci1: serial@80005400 {
> > +                     compatible =3D "renesas,r9a07g076-rsci", "renesas=
,r9a09g077-rsci";
>
> [Severity: Low]
> Is "renesas,r9a07g076-rsci" missing from
> Documentation/devicetree/bindings/serial/renesas,rsci.yaml?  That schema
> currently pairs only "renesas,r9a09g087-rsci" with the
> "renesas,r9a09g077-rsci" fallback, so make dtbs_check fails on this node.

It is under review.

>
> [ ... ]
>
> > +     };
> > +
> > +     sciext_clk: sciextclk {
> > +             compatible =3D "fixed-clock";
> > +             #clock-cells =3D <0>;
> > +             /* This value must be overridden by the board */
> > +             clock-frequency =3D <0>;
> > +     };
> > +
> > +     tck_clk: tck {
> > +             compatible =3D "fixed-clock";
> > +             #clock-cells =3D <0>;
> > +             /* This value must be overridden by the board */
> > +             clock-frequency =3D <0>;
> > +     };
>
> [Severity: Low]

>
> Also, sciextclk is placed after soc rather than in alphabetical order
> among the root child nodes without unit addresses.

Will sort the name.

Cheers,
Biju
