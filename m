Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245307;
	b=GiN2zYIrR9ubALbXhHiJk227r6PM8YBXQcI9Q1/QBG1jxJBBzidQuX2C4AJdjy0XboeV
	 ma+/2ilh6Gp+cAP8UfuvOyTujrPSQSHxf+oR+VHGjKjzn2T+Oaxgzpd6/SgSOuxR0CeIf
	 nobQ21+SIr57rr15/eI1AS0/XUEp78J7NcPiG1DtLxFPsIM1aumrx6F8IHz0O1tJslDtX
	 epfaG3mh0D7Q2yhagpY2Wy5NDaB5jCVwTtkkWOZoysZjbIx0JhIofQahVL5xWp7nNqidX
	 nqEkebXPMZpqoMdWYv6X3t/Elh9MH0ymlI1Ipex5dXCfxrlMz9wM0Ho3H6swpv23TOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=79hCu/IlGEVTkRG87sJavbetXUbzkV9arkXW24iJ8r4=;
	b=d3sP57rxOlSRz8n4xL9yt+L7HMnttdnLWSWRfbrGJkWaSLZQMCA+yeXkso6GZRk5VemT
	 AQg+Yobx12v591cdYjlrnfFT6JiZ2bGGC9M/LDe4HgWbyxf3k4VFj5X5IpRKbY9G4KFXG
	 yrqX2Tm92rvySssCNSDwU8V9/C+9CXONlKRbo5/Plv5xBTqf7611ro10xXGGTUQJOcRMX
	 BoxITn9OZnrsGJmcXkiZOAE7tSHkcnvkyvUDzvOp2JSrcaxtTI0oClh+sqO13WJ7sxF/a
	 YPjW9yhWg77F8O9vBypVajyfATZHXEmcBeHDJL0+++YEWc/5jHv0v/81Ew4Mo39+9Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtqJaugQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92580606A322;
	Wed,  2 Dec 2026 21:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtqJaugQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCBD11F00893;
	Wed,  2 Dec 2026 21:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796245307;
	bh=79hCu/IlGEVTkRG87sJavbetXUbzkV9arkXW24iJ8r4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CtqJaugQEE7CRZ3Rb5DLqDKkvbQWyqlWSECsmsrMcMCff4WpNZpoMpjsrUZf1nTfm
	 6caKbD7w9qbkREZjAMyhy3q0cJVM1CcFEpJIM1PFHr4iI0v3xCHAnh9iFo54Za/B7T
	 xokRYi+FRlp6/ZX801a+IbwhdqZ8b8aU0IVfqoW8rgQfiYwo0UocPur+y+7IIkgFjq
	 BKlrRwpQBSp9eFzPhO0JVIhwNcxv3rJVafzVQLLuTzo+54jhv9+3vpV/WOdj/QYF27
	 Lh/JIg9M1v7SCtBlfZkwQATmnkByj+E+HjG02iicv45te5CQxujEcVJR9Lkxf5fzz2
	 ew6yyjz5HDhYw==
Message-ID: <sashiko-outbox-246611@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: serial: lantiq,asc: Add Lightning
 Mountain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Golle" <daniel@makrotopia.org>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <86ca83a8bf7adaa37e2f2cd8eaabb00739714a5a.1796234065.git.daniel@makrotopia.org>
References: <cover.1796234065.git.daniel@makrotopia.org>
 <86ca83a8bf7adaa37e2f2cd8eaabb00739714a5a.1796234065.git.daniel@makrotopia.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:01:46 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: serial: lantiq,asc: interrupts listed before clocks
--

commit dfe99524d6819457c927271603303f61be3fd091
Author: Daniel Golle <daniel@makrotopia.org>

dt-bindings: serial: lantiq,asc: Add Lightning Mountain

This commit adds the intel,lgm-asc compatible string for the Lightning
Mountain SoC ASC serial controller, describing its single combined
interrupt and required clocks.

> diff --git a/Documentation/devicetree/bindings/serial/lantiq,asc.yaml b/D=
ocumentation/devicetree/bindings/serial/lantiq,asc.yaml
> index 96e8c79cb0478..1a7a6f8dfa104 100644
> --- a/Documentation/devicetree/bindings/serial/lantiq,asc.yaml
> +++ b/Documentation/devicetree/bindings/serial/lantiq,asc.yaml
> @@ -10,21 +10,18 @@ maintainers:
>    - John Crispin <john@phrozen.org>
>    - Songjun Wu <songjun.wu@linux.intel.com>
> =20
> -allOf:
> -  - $ref: /schemas/serial/serial.yaml#
> -
>  properties:
>    compatible:
> -    const: lantiq,asc
> +    enum:
> +      - intel,lgm-asc
> +      - lantiq,asc
> =20
>    reg:
>      maxItems: 1
> =20
>    interrupts:
> -    items:
> -      - description: TX interrupt
> -      - description: RX interrupt
> -      - description: Error interrupt
> +    minItems: 1
> +    maxItems: 3
> =20
>    clocks:
>      items:

[ ... ]

> @@ -54,3 +74,13 @@ examples:
>                       <GIC_SHARED 105 IRQ_TYPE_LEVEL_HIGH>,
>                       <GIC_SHARED 106 IRQ_TYPE_LEVEL_HIGH>;
>      };
> +  - |
> +    #include <dt-bindings/clock/intel,lgm-clk.h>
> +
> +    serial@e0a00000 {
> +        compatible =3D "intel,lgm-asc";
> +        reg =3D <0xe0a00000 0x1000>;
> +        interrupts =3D <128 1>;
> +        clocks =3D <&cgu0 LGM_CLK_NOC4>, <&cgu0 LGM_GCLK_ASC0>;
> +        clock-names =3D "freq", "asc";
> +    };

[Severity: Low]
In both the new serial@e0a00000 example node and the top-level properties
mapping, interrupts is listed before clocks and clock-names.  Should
interrupts be placed after clocks and clock-names to follow the standard
Device Tree property ordering (compatible, reg, clocks, clock-names,
interrupts)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796234065.gi=
t.daniel@makrotopia.org?part=3D2
