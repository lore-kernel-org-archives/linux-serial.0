Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225591;
	b=l4ATP9suA61uSgwP8jP0O/geT0COvHYvWdjBoWohilTBx44k+bCspZ0E0O/6IwYKeJTf
	 Woddcasu/9sK/8dBFWBe2ZKnr8ZiDxc7SMoWtE1UgVRefupcSWczyU2VvgcnmsacyTGWD
	 xOOGghByBqxBId9hJThIbU6i+qiJPLDWvVgYRjzBOVyxuJ0IibiwBHrM73uR9nL/KKMoM
	 Qk1x6DuEN2tgrUsEQC17pNa9pA57MeHvYBTa/yAlPCbRQGDRcefd/FDJxPMyICU8qJtIQ
	 cCaEJMzkxr6vKChXmz6W+Ig5giTDNUMy3CX0h1JnWj367rWxx1OOeLj90hwY/9ZO0pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225591;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d8/knoQws9u79WXBgzMRRi27uWtptf4UhsNzjLlvxzM=;
	b=chT9a1MioVcOjAIIIzliKeHpm+3So8XW2H5TVoW2sD283ExOTN3f8oj6Q1Bcj2tpQtrh
	 eRF78XaZmUomSyAauZN6ZiaxOWJS6rplX5XL7fJyFZhaK5G8tY6eJ/UYEIGXbCEsuTFia
	 73Pstaqelc5nA0agsgnmEVWAm6ckRulDxd+8XBBgGr1p4EqjbVCJGN/KX7lTUtM/4tqUI
	 PQxOa7FZsE2TS7lc1f+WIYU1vbSjY5btkA0PS21HRjxjsgl4joCNuelrG8BCJiPVfaD38
	 /2W2qkv0qY8m+RvIiOLYUxrhLUFForrdSgxt5GugQod4YYb3/5lIY7rlz0oJNmm5i4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UI6NLje4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138F0606A31D;
	Mon, 14 Dec 2026 05:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UI6NLje4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AA231F00936;
	Mon, 14 Dec 2026 05:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797225590;
	bh=d8/knoQws9u79WXBgzMRRi27uWtptf4UhsNzjLlvxzM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UI6NLje4C0iF5aZY74/wcVE0usml2hGJO2/TTjJ6cGGiO4YgcXD0e1CtgPYt7OrFq
	 Rbqs11jtHz9zv5Kp3F3nvC9D5yBxQDWFeQNP8hBOm0nvytXBdt71iIR1fvRxw1k6Km
	 QzmDpTcsXXH6iSqUCdb6j2CiLGPK+WMil9Hc8Mhp2++hEBRX0h99FKvqR70zYxWGy0
	 i6eFZdvoSVdiSh5XeZT0nNpDh61oG2jcfIojSZjSuw0ye1ujx9XVQaxVLmgE8BneLz
	 IkSIOAEaMlRziTgaWTat9t9MATHMuqyGvQhiDDbsZtA33RABgbIxr49apTrw+KRXks
	 R0w3dANWSLexA==
Message-ID: <sashiko-outbox-267836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 04/10] ARM: goldengate: Add support for the CS75xx
 SoC family
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-b4-cs75xx-v11-4-982af5114756@gmail.com>
References: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
 <20261214-b4-cs75xx-v11-4-982af5114756@gmail.com>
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
Date: Mon, 14 Dec 2026 05:19:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: goldengate: use secondary_startup_arm() for Thumb-2 SMP
  boot
- [Medium] ARM: goldengate: missing MMIO barrier/readback before wakeup
  IPI
--

commit 55709fa27dd92782f607769f04a07744b18daaba
Author: Fil Dunsky <filipp.dunsky@gmail.com>

ARM: goldengate: Add support for the CS75xx SoC family

This commit adds Kconfig, Makefile, and SMP secondary CPU bring-up support
for the Cortina Systems CS75xx (Goldengate G2) SoC family under
arch/arm/mach-goldengate/.

> diff --git a/arch/arm/mach-goldengate/platsmp.c b/arch/arm/mach-goldengat=
e/platsmp.c
> new file mode 100644
> index 0000000000000..d9285297bf670
> --- /dev/null
> +++ b/arch/arm/mach-goldengate/platsmp.c
> @@ -0,0 +1,72 @@

[ ... ]

> +static int cs75xx_boot_secondary(unsigned int cpu, struct task_struct *i=
dle)
> +{

[ ... ]

> +	release =3D ioremap(addr, sizeof(u32));
> +	if (!release)
> +		return -ENOMEM;
> +
> +	writel(__pa_symbol(secondary_startup), release);

[Severity: Medium]
Should this pass secondary_startup_arm instead of secondary_startup?

ARCH_CORTINA_ACCESS depends on ARCH_MULTI_V7, which can be built with
CONFIG_THUMB2_KERNEL=3Dy.  In that configuration secondary_startup is
assembled in Thumb-2 mode, so if the ARM-mode bootloader branches to the
release address without Thumb interworking, CPU1 fails to boot.

Passing secondary_startup_arm handles the ARM-to-Thumb transition and
resolves to the same address when CONFIG_THUMB2_KERNEL=3Dn.

> +	iounmap(release);
> +
> +	/* The secondary core waits in WFI, wake it up */
> +	dsb_sev();
> +	arch_send_wakeup_ipi_mask(cpumask_of(cpu));

[Severity: Medium]
Can the wakeup IPI wake CPU1 before the posted write to release lands?

On ARM, writel() orders accesses before the store and emits no post-write
barrier.  Neither iounmap(), dsb_sev() (dsb(ishst)), nor
gic_ipi_send_mask() (dmb(ishst) before writel_relaxed()) orders Shared
Device writes or drains the PL310 store buffer.

If the SGI wakes CPU1 from WFI before the release register is updated, CPU1
reads 0, re-enters WFI, and __cpu_up() times out leaving the system running
uniprocessor.  Reading back release with readl() before iounmap() ensures
the write has reached the register before waking CPU1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-cs75xx-=
v11-0-982af5114756@gmail.com?part=3D4
