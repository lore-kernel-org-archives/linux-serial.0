Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797774297;
	b=z+jVgRHToqN+Z3++uMMKg75kv0GQ6JffKznCXS98z8vvzfxWPeaXixs7EVg5qFly9+5b
	 DvbnRQ/B+qISXkVXP4ggzb0BiWIxWuM/q/9VXI9DIiMVC7WZHW580fCjEMtlfNLspz1Sw
	 vbwa9jcTgnske335+QhSMHntPFGCGA4zRq6iL/QKR3o4mdjgHZ1l47FuGnK5eme41JItn
	 yFl7vIhjOp0mFP/KmOTtyLJixOeUZdrfC9N83a3cO636iA1fX1bRoy71Ir2xLzaE2rmdf
	 oPuphTqrqcJf8RvqCLJOXPuQJ/OjagXQfmOK51JPoE2LEWFBjBDl/fiHxURJ6P92D3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
	b=nj3HH0bz06xV6HOLKrbOE/viCYqIXsjuQ8eXUWxpkYwAoA8KbwBYgV5jgVMPlOaE3R6z
	 y1BzJ7bKk4FfiDhDl44J1u0b29OxM+EbdZkpmDlILhf9e7w/xbXH/OU5c9bmjNqFywM9A
	 wGrzMg++eZwoUkRvofMnHIIWMie5Hg2hyM+fc4xKIQC1T09UvCApKRqGvw6r/6FWtOgE/
	 a2W53Lvj8VDVjO9VqPZjglFmDf4qSU6AHBS4nEk27zmYI9DFFme351O40OPpNg16YOJ1p
	 auhdGhTmN36TltNqjQayCWBwdJY3Iusx27AuvewH5vy0FUU6EjIm7Gwi9W66oT6HDYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bHZvQt//";
	arc=fail smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70036606A32F
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 13:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70036606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHZvQt//
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5602618c178so37200291cf.1
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 05:44:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797774296; cv=none;
        d=google.com; s=arc-20260327;
        b=s2K+HVOsdOyNBw/WZzB05vHQGoTMgi7tpZttTcnGEm5HhIAUzH6tdXcsL9pny2XP12
         SnN3vW5uKv8MOOOduo1RuGPHgI2R6u5NnwerqQcuJm+wtgU0KeLP4fdqaEZ87eRrWZvg
         nQn24Y9bSiwqSIeFsFtDfVULaMBcjvSYzY+M0uTUPPvUNBh455+Mcnju96M21yPWn19w
         v1AffuNdr+2a2/TY7jTUceBEF6GnPFTSL3rRBCGXGhhNFd1v9nOXYg/OR+usHUCvIVv2
         xQ51+AFG5iPdb7QX5MhDxZ3IamWnFPDLvkviK5TStIMM+3yvkU2B4kIqsfFmz/A3luAN
         ehzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        fh=0d3WudYUlSGVu460rBnNFKSVRoHh1kD+RJtT2uOkfSo=;
        b=SDZoQU8CQxrLTdkHz+Rn0PZ4Y0mk2e0D0sAV0UvaADFEZmKp5v12tVS0+L0hIuCIXD
         mCpgB3NGDZW4gQKY685xNT05vG0gASJSgjfGbuEGnmIzFI48kbTHrtkSlAAnDjFKiPIX
         /i7itWb2nWukUXt/KTNW978d8RAU9jTHaLqu+4MAT8XycHUdyg9CVcCev+3py7pZzwmU
         QgkOtM6GePqT8GjpGzQTDqGwsQ9jECNQOBpzDjkqkQg1kSnR5QZ5LPmVviEqbnv425UR
         Mo1P5k9IjDln3rMP96mPOW+cdVLhauSC5OpC4aGCg8oxRzZfEmX6YXvdGyvNN4tmJXH8
         IGcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797774296; x=1798379096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        b=bHZvQt//l3fA+1kYPM7ySp9I0oyv4CMnWC7caFVuzp4Pr/fdMFFvapLs/EaPWeMp6V
         h7XY5Dn0M1EEOUORnaXjzRoBkkdKpCmSlNIyROrag0N3EO960BesIy0W/U0Vujfvz7jr
         GO5r2AwIN49Q8GKCk9cKnbzoaYCvHJoGxrMEGwcVcfte4HD1oGwsXvSTR+K5G/1JDrFl
         jioPrVIHBrJh1hNQiammf4/DMp4ll1vCezkg9FUZ3/WpZ/OI9N1skx79Dcz7tD48lYq1
         u4XFm0utd8ls+9rMo91TULBafTnoqUsxzEVrvzVQ9CZScOYIhlDQHkx1DrfOMWh10EWO
         CLaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774296; x=1798379096;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        b=DGVoLGbATcZ4XtKFPXTci4dMIeJA3RX8/GGdvE38y4SBJZ/kmNolfJ8BrrkglybXNN
         w9oy3w0mkCcuu5oRyBLPLhsbZJxhoaPRTPjtQT5OdYaVQhJpgEihA1NEz01ynDH/QaiH
         /Rhpuzv++9PYryaknfJwAVrdTkek2TIxzVZntKg44YTfgoyxpZ/OgJV6jVzzYkFxKDeA
         055RrEX+v4tyw4UEtKvo9JHlDNuzYVXFbxuFaPJa5iTroukKy6+ru3bt6nBRnW0N3M8n
         HpfFlHFjUy2Kqn4Vr1VwIOLL9PCM/vSZzpFVdGfPK+3KK2J8RFL9MBGeCr4TSQLRrMeV
         1EhQ==
X-Forwarded-Encrypted: i=1; AL+hErFukj9zTGJNGsRJ/GFSyXEJelHAWXQilRR6fBOqdWDKtaovKSOYaJLCkXcmxyo+QwGe/Tepk1m8/0MZJjM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhB+9tdsu0mGzruuv3XoKyJCaNwz2YSbsJ+pC+/26rLovsgven
	5fb7INRCxh25JxB/oNybqQ8So1tBdGtS4BYynRbUXH07N6+eZHiaqzqB4DpT1A5hZSrcanK2zeU
	gPhcvSOznxWrAffjAWdDxv8cULAfhxX2IpoQC4A4=
X-Gm-Gg: AZFdTZc1f3Ec4aO3614MQVRzmWjK4jQmqSJK4vy3SfIkdigvvOJY0n9QwWUVhtCk+L1
	KLTtAWwWY8J9PcJaugflFs18IP7L4Lru+WhyQmXQ4hz5c5o0DKGGTLIAMqdWoXO11ntMRaKp0R6
	Z4HKjzIdisEQX5fMP+14PYMxM/8p5GPgBAwXD4LTLsofgB4jfsraaDpSyJG9VO9PWo0JoVIAWpV
	2FoScoCqQC30/cg3/ODAUbX8G6UAAdfjhXsPOy/YRNu+WZePmQv5RLsAz17XIcoXWRTwCNcjxXc
	C1v1kEZIbUFnIQp4RPP5jys7vFVNm21P2wLVGPSOUVGfVNy3YrbXGwpYxErZivKft37FROJDC5c
	4p9O3zk/N78YOnCMuIDsNc/tragmNmIrUNJ6WyVQBZBNTlq90qS34x6jjmq1kc57ZnDj4rEWj8t
	N9UlA6hYkJ6al9fk3buSpVIWZZgc8Hq2yVQmQC
X-Received: by 2002:ac8:5fc4:0:b0:560:7791:8ead with SMTP id
 d75a77b69052e-56077919368mr33905301cf.20.1797774296336; Sun, 20 Dec 2026
 05:44:56 -0800 (PST)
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
 <20261218-t2n_bringup-v2-2-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278630@kernel.org>
In-Reply-To: <sashiko-outbox-278630@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 13:44:44 +0000
X-Gm-Features: Aa3M54qT-aun_GKCKF2wCsT2KGPbaiFSoZTvIZxnVk9qddVQ40w6fCChagPb1R8
Message-ID: <CADT+UeDn4=5LC8qcROcLTe8PqPgHwswe4GjJCJUML9gYFhjh7w@mail.gmail.com>
Subject: Re: [PATCH v2 2/9] soc: renesas: Introduce ARCH_RZT2H helper config symbol
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:17=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] soc: renesas: missing Fixes trailers for omitted PM and
>   PM_GENERIC_DOMAINS
> --
>
> commit cfe21b4b28c7e6b7735acab3f0ca01388db26747
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> > soc: renesas: Introduce ARCH_RZT2H helper config symbol
> >
> > The RZ/T2H and RZ/N2H SoCs share a common set of Kconfig dependencies,
> > but each SoC entry currently selects only RENESAS_RZT2H_ICU. PM and
> > PM_GENERIC_DOMAINS, which these SoCs also need, were missed and are not
> > selected.
> >
> > Introduce a hidden ARCH_RZT2H symbol that collects the options common
> > to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZT2H_ICU), and
> > select it from the SoC entries. This fixes the missing PM selects and
> > avoids repeating the same list for each SoC, so that other SoCs sharing
> > this IP (such as RZ/T2N) can reuse it.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>
> [Severity: Low]
> This fixes the missing PM and PM_GENERIC_DOMAINS selects for RZ/T2H and
> RZ/N2H (without PM_GENERIC_DOMAINS, cpg_mssr_probe() fails with -ENOSYS
> in pm_genpd_init()).  Should this include:
>
>   Fixes: b19376dee3da ("soc: renesas: Add RZ/T2H (R9A09G077) config optio=
n")
>   Fixes: c7968f5e7c7c ("soc: renesas: Add RZ/N2H (R9A09G087) config optio=
n")

Ok will add fixes tag

Cheers,
Biju
