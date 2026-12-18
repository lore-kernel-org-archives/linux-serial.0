Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624945;
	b=C/9Aa6mWXMCdse0ZOJVT7r/xcbT3ThrVht0ftlWEwsftj3eBbLewCtmJ7MH0iApSCExY
	 YnSO9gfuh4C95qHTmlwaU/38bLJRCLRXFb1IVV+gXvHjg7MZykTnamlnEnN6n06REttzm
	 xjJ4sIMQ1Pkml7WgmKyON4Jj+G6TuFJsJTLKjWHy4ilp4P9eo8sssHxFY2MoZQzte/6nL
	 jcMnELZeJ1MrxgxmRgONt5x5E+hk04imIol8IC26xcAMf9J2YKVN3Wo1YVgSBeBByJdaA
	 088uVb3cYvlQtfBwoihxHti7VqZh5IK8ibvUILbIRS9E6ZsTNJHb7LFGyXEENrqgttA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mVuhU6rOIZHeIdPhChaLdSO3lkho6gI0gwNiDh0zWKc=;
	b=nKIh3xUBePNh9QePBdJRwL5AwmlpuSRKF+4yZVwobaNndxBSkkIO/krYXw0F5jH+Za1e
	 PczC4XNn3SRnYq5S3g9fAKU90cXAEVQwqXu6X/GylRziYlqcgNLk7BsUlCrqd5wPbTJOp
	 ZpwI226H85tywKjLC2xBsPuUa0XjJRsHuKevHJ2CdXgwaV2ZDeeuJ5xFnVqMc4zxXIXr7
	 f9kepzz1saJlcCLZzKKkuT7SK63IjWtz7tQ2u89EtzrSvalZCvAWGqkJsqc6s/GkfESsd
	 ZhDWCain/fp6GfoFeR1S8sKMHoycOIt94rqsyu9BotMwXzvESBwX0hblni9t1MewEXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0NLOJ0v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885A0606A331;
	Fri, 18 Dec 2026 20:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0NLOJ0v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78F641F000D9;
	Fri, 18 Dec 2026 20:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624944;
	bh=mVuhU6rOIZHeIdPhChaLdSO3lkho6gI0gwNiDh0zWKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W0NLOJ0vUB8IFYFvrYBbXEmE30ZxlUuFXLI4kSS4k8YIX3e3b8Y8L6jznah5M6e8o
	 IdE/A7dr1HGY0YkWPkp7vVeH7k5bibRje1jgGonH/WJa5Ix8C2Wn5O8dklT1U1DfYm
	 Q51KzueaakGcPrSN37fGPCxao5ZgT8F52Nittbo81D/liLeRSG5oFVA37IpJFfRq3d
	 /pMWdC5ZO1rsMn0JHDpTFWUl9+BbW2x1X5j0bcVuC9BqmNzecmfeUvhfH4knN/gj1p
	 MU0zzu9wJe0Fsb2YkyYPhS593wONJCiC9QvsFAdfyrlfWYbQU1WN4qf1Qg1kaPIV1i
	 maZLr8/+4Gytw==
Message-ID: <sashiko-outbox-278629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/9] clk: renesas: cpg-mssr: Handle RZ/T2H reset
 registers in second bank
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261218-t2n_bringup-v2-5-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-5-ffed55f99d27@bp.renesas.com>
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
Date: Fri, 18 Dec 2026 20:15:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: renesas: zero mrcr_for_rzt2h entries alias SCKCR in MRCR
  reset ops
--

commit 5738b54c66bd7f28e16a180940a7aeb997d97b98
Author: Biju Das <biju.das.jz@bp.renesas.com>

clk: renesas: cpg-mssr: Handle RZ/T2H reset registers in second bank

This commit adds cpg_rzt2h_reg_addr() to select the register bank from the
RZT2H_MSTPCR() encoding, updates mrcr_for_rzt2h[] to encode the bank for
each MRCR register, and adds cpg_mrcr_status() so MRCR reset operations
access the right bank.

> diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas=
/renesas-cpg-mssr.c
> index 42236917a830e..ea593507ad3a7 100644
> --- a/drivers/clk/renesas/renesas-cpg-mssr.c
> +++ b/drivers/clk/renesas/renesas-cpg-mssr.c
> @@ -139,19 +139,19 @@ static const u16 srcr_for_gen4[] =3D {
>  };
> =20
>  static const u16 mrcr_for_rzt2h[] =3D {
> -	0x240,	/* MRCTLA */
> -	0x244,	/* Reserved */
> -	0x248,	/* Reserved */
> -	0x24C,	/* Reserved */
> -	0x250,	/* MRCTLE */
> -	0x254,	/* Reserved */
> -	0x258,	/* Reserved */
> -	0x25C,	/* Reserved */
> -	0x260,	/* MRCTLI */
> -	0x264,	/* Reserved */
> -	0x268,	/* Reserved */
> -	0x26C,	/* Reserved */
> -	0x270,	/* MRCTLM */
> +	RZT2H_MSTPCR(0, 0x240),	/* MRCTLA */
> +	0,
> +	0,
> +	0,
> +	RZT2H_MSTPCR(0, 0x250),	/* MRCTLE */
> +	0,
> +	0,
> +	0,
> +	RZT2H_MSTPCR(1, 0x260),	/* MRCTLI */
> +	0,
> +	0,
> +	0,
> +	RZT2H_MSTPCR(0, 0x270),	/* MRCTLM */
>  };

[Severity: Medium]
Can the zero entries in mrcr_for_rzt2h[] cause reserved reset indices to
corrupt SCKCR?

cpg_mssr_reset_xlate() checks the bit range and rcdev->nr_resets, but does
not reject zero entries in priv->reset_regs[].  For a reserved reset group
such as 100..331, cpg_rzt2h_reg_addr() decodes 0 as priv->pub.base0 + 0x00,
which is SCKCR on RZ/T2H.

Asserting or deasserting such a reset then performs a read-modify-write on
SCKCR and corrupts system clock configuration, while cpg_mrcr_status() reads
SCKCR instead of returning an error.  Rejecting !priv->reset_regs[idx / 32]
in cpg_mssr_reset_xlate() would prevent reserved indices from aliasing it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-t2n_bringu=
p-v2-0-ffed55f99d27@bp.renesas.com?part=3D5
