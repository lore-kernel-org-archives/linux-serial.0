Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624917;
	b=ofh6vm/6yDWrABS6ly4J4jtcdsmLf0LFan4LF7LosRDmuZjd9jnMpEdATuidJIR0TnFz
	 GWiBXAEsu5mYL6c09VRnjaeoawHEZtBXU4zD1JCvwBXt/X5ywRkhNFDLWxJgQbDaVeI5m
	 +GVITafN0zV8l7yASw6jQEC9/0H8aXd62mxLPIDVtsGHVoDR18LCvEBk+MkVb4pVFmbwn
	 lC86S+nk9LUQ1nTraTLQ7l5FFP41qhyqR+w/yYXNtjhJFUK9QsfPFf2qope604sz60S6Y
	 cTQiqPYuDar3oQQPI1fSAT8ghgaZyx8OT+gaYyOiLkOsKqA/5w0hjEGd2kYHb9dcIQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624917;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QQJqrjMZGk7krtp67WzgTEY79jWL004O6gsT+nX5GgY=;
	b=O1Wv+eLTihE8bZIRnWmPwOwO62JRdhOBujhwYX3t+PpoWJ9jTiW5xnBXRfeuhh2JU+mz
	 Vsja3Qf4J6BBawmKooPmVuRRkrSzh5ohl69y7Q48b8MESWuJjP91MllB4WK14pCKXdzx2
	 s9Cj/inhPdowCbklf1rMXylsrPMheQBQBEI5y1+u+LIu6xrbAzv0V45/jHOvTiOr460KO
	 TIw66ZUU2CyRwSBybdwy+JKHetQRsLBLZavOLuTVWH7w6U9+jYwHfqkBXp6I77ySsmYRP
	 4nNXP/dID+1LT+zjlAS4pkwq6AzV97adMVooYLrTeTalc7oomL97jLqpCUphmfLIBDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGzU8zRw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56111606A33C;
	Fri, 18 Dec 2026 20:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGzU8zRw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF25E1F000DA;
	Fri, 18 Dec 2026 20:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624917;
	bh=QQJqrjMZGk7krtp67WzgTEY79jWL004O6gsT+nX5GgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DGzU8zRwOr1pu+5sr2CFf8ECyHPbo6ocq9jOKV5rbrgQEEwqHfan1904wpCq5EmrO
	 kKt8xSlysLNd/Ys3WrR3KAiqg2SBtOsWBzPI8JmZdv3eS/jcQXHmqbuWG/r5jajNG4
	 0Z8yvGKZPLRXKKUbKVAFrHiGnOSjv8NE1hJtaXdKW0Dng5da++z2LDMFmpW8aKFbCR
	 aCJzEpDssHxijrTH4Q+8lJo+CFZtE/o3bKoGgcsJgjpxUFMDPYbZzlP7Am7hlSAP9j
	 l9O63bg+s0pHfLo/eOecZY9hxQyPM1tBxjx8O4BaF0hyW3yZK7AfhUCLbxj5QiHAM7
	 Oq4SkPML3vIug==
Message-ID: <sashiko-outbox-278628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] dt-bindings: clock: renesas,cpg-mssr: Document
 RZ/T2N support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261218-t2n_bringup-v2-4-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-4-ffed55f99d27@bp.renesas.com>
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
Date: Fri, 18 Dec 2026 20:15:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: clock: renesas,cpg-mssr fallback allOf drops clock
  constraints
- [Low] dt-bindings: clock: r9a07g076: CR52 macros omit requested
  underscore
--

commit b09588b16065fa63aca8530a773f024d745824ea
Author: Biju Das <biju.das.jz@bp.renesas.com>

dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support

This commit adds the Renesas RZ/T2N (r9a07g076) CPG/MSSR binding, updates
the clock constraints in renesas,cpg-mssr.yaml, and introduces the core
clock ID header for r9a07g076.

> diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yam=
l b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> index 655154534c0f1..7693bceadf3d0 100644
> --- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> +++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml

[ ... ]

> @@ -65,16 +66,18 @@ properties:
> =20
>    clocks:
>      minItems: 1
> -    maxItems: 2
> +    maxItems: 3
> =20
>    clock-names:
>      minItems: 1
> -    maxItems: 2
> +    maxItems: 3
>      items:
>        enum:
>          - extal     # All
>          - extalr    # Most R-Car Gen3 and RZ/G2
>          - usb_extal # Most R-Car Gen2 and RZ/G1
> +        - sciextclk # RZ/T2N
> +        - tck       # RZ/T2N

[ ... ]

> @@ -119,10 +138,21 @@ allOf:
>        properties:
>          reg:
>            minItems: 2
> +        clocks:
> +          maxItems: 1
>          clock-names:
>            items:
>              - const: extal
> -    else:
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              enum:
> +                - renesas,r9a07g076-cpg-mssr
> +                - renesas,r9a09g077-cpg-mssr
> +                - renesas,r9a09g087-cpg-mssr
> +    then:
>        properties:
>          reg:
>            maxItems: 1

[Severity: Low]
Should this fallback branch also re-constrain clocks and clock-names for
the remaining SoCs?

Raising the top-level maxItems to 3 and adding sciextclk and tck means
all other compatibles now allow three clocks and RZ/T2N-only names during
dtbs_check, contradicting the commit message.  Setting clocks and
clock-names maxItems to 2 here and limiting clock-names to extal, extalr,
and usb_extal would preserve their previous constraints.

> diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/inc=
lude/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
> new file mode 100644
> index 0000000000000..047a40641a764
> --- /dev/null
> +++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h

[ ... ]

> +#define R9A07G076_CLK_CR52C0		3
> +#define R9A07G076_CLK_CR52C1		4

[Severity: Low]
As reported by Geert Uytterhoeven on v1 [1], should these macros be named
R9A07G076_CLK_CR52_C0 and R9A07G076_CLK_CR52_C1 with an underscore to
match Table 7.2 of the hardware manual?  Fixing the names before merge
avoids locking in the mismatch as part of the DT binding ABI.

[1] https://lore.kernel.org/r/cc4eedaf-626d-428b-b1c2-ed0922e3488d@app.fast=
mail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-t2n_bringu=
p-v2-0-ffed55f99d27@bp.renesas.com?part=3D4
