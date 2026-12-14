Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249569;
	b=qegYggkyKFnHkuxfYtzBExM2X4HOCuJ3ITmX8TwRzsVo61BPmywaAzdYuWVWbywBZLOH
	 uHfEoQD+4sLoO5ogPNdXLZIEWlBpAlSsq9raQYBVvZAQEvIpDC03WwFqooff0WxZLbJ6u
	 t7s6jrD8ozItTwsJZO/5p/JGQdP1KDZFV6QPYLJ+fvAr8TU4lsFoZl6Jsjddz8c07VFbA
	 vCCZi17fwE04hxHdWqqWalnmCIVdAn4b1rLwUAN6KLQc5G4Nm7iQ5VnDvBvEiOf42fWsV
	 vozor8jPS31Mxxp7isgvWM7l9AlGmOUQjBlr1yMnfT/wvN2jPFtgGDxX/CILur0451A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o93MnVzWCbLjNYXgygpsi4/NTbaPxgdvIknO1OgQXmc=;
	b=BkK8tLPr1pTiNq1mphALOKvHT7jeqWk0Ffmdo295WpkBD1Ff/9a5N4Kfwybtx9O+xAft
	 lojB2Xjs3fhSKK1PYXRcvelir5G1onzvlFkAwPcmqQekxSf6YANeCzhRo3BqNF8DW06Qr
	 IR38doWeXWdyKOqkhGs/P0stKdDWgsmoEE9E/mX19AKhcTgCFvFI5rUvmCQz2qo7w1Tfe
	 uxUfEKcUuErtLH6kFZNawE9DxM7RrKp3SV1W39jp2kVGvmB6gckhbdmKI9wAEYWm2w2LJ
	 uQzHKzpEhrINg0Z2lYEZGoyFCPsUeZdlILEdC/mYDBOHFsWX7Nr18HAbLnX1kP3RoPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQUX6B7F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA81606A31D;
	Mon, 14 Dec 2026 11:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQUX6B7F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EE451F00936;
	Mon, 14 Dec 2026 11:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249568;
	bh=o93MnVzWCbLjNYXgygpsi4/NTbaPxgdvIknO1OgQXmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PQUX6B7Fkqt22V1h+rldC/nDqEzygLO25F/TGaLkWly4ckhqhEZuq7el9zU6N6+8K
	 gyEvJv8trO6cE+yiInrdu29GkzIyJWlWiTjCKMiZe/EKLhWtB0qHgpw7gCbhcAzVZx
	 KTl64UsehyiQlMIMjBglYUeNUsZbUHe9Q/NuFWHDsiN9SDDwobJJ8+3EGGyOwfzaqa
	 WONITg/a52u01N79us9x+hlWukatw6QZWhu1z5LMYD38TIMxTx5H7PezfftNymBfrH
	 5y7FvFV1kMcgRbwGKXn+mSuiTFwOVdHZmKUWJCxQnCsPS5sO9yIPWfwe69hKuqNu2h
	 ORRj/fYudj/Tw==
Message-ID: <sashiko-outbox-268496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 11/12] riscv: defconfig: enable A210 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-a210-scmi-v5-11-11697f355c38@iscas.ac.cn>
References: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
 <20261214-a210-scmi-v5-11-11697f355c38@iscas.ac.cn>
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
Date: Mon, 14 Dec 2026 11:59:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] riscv: defconfig: ARCH_ZHIHE breaks dtbs build due to missing
  mailbox header
- [High] riscv: defconfig: TH1520_MBOX cannot bind or translate A210
  mailbox DT node
--

commit f594bd1b9d1dd33728bbc2ec0f7b9a927f96f8e3
Author: Han Gao <gaohan@iscas.ac.cn>

riscv: defconfig: enable A210 support

This commit enables Zhihe A210 platform support in the RISC-V defconfig,
including pinctrl, the TH1520 mailbox driver, SCMI, SCMI clocks, and 10
8250 UARTs.

> diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
> index 383fdd07a99f8..05c7e64bfd386 100644
> --- a/arch/riscv/configs/defconfig
> +++ b/arch/riscv/configs/defconfig
> @@ -34,6 +34,7 @@ CONFIG_ARCH_SUNXI=3Dy
>  CONFIG_ARCH_TENSTORRENT=3Dy
>  CONFIG_ARCH_THEAD=3Dy
>  CONFIG_ARCH_ULTRARISC=3Dy
> +CONFIG_ARCH_ZHIHE=3Dy
>  CONFIG_ARCH_VIRT=3Dy
>  CONFIG_ARCH_CANAAN=3Dy
>  CONFIG_SMP=3Dy

[Severity: High]
Does enabling CONFIG_ARCH_ZHIHE here break the default RISC-V dtbs build?

With CONFIG_ARCH_ZHIHE=3Dy, arch/riscv/boot/dts/zhihe/Makefile builds
a210-melonpi-v1.dtb and a210-melonpi-v2.dtb, which include a210.dtsi.

a210.dtsi includes <dt-bindings/mailbox/thead,th1520-mbox.h> and uses
TH1520_MBOX_REMOTE_POLL_ACK and TH1520_MBOX_LOCAL_POLL_ACK, none of which
exist in the tree, so dtbs compilation fails in preprocessing.

[ ... ]

> @@ -264,6 +270,7 @@ CONFIG_CLK_SOPHGO_SG2042_RPGATE=3Dy
>  CONFIG_SPACEMIT_K1_CCU=3Dy
>  CONFIG_SPACEMIT_K3_CCU=3Dy
>  CONFIG_SUN8I_DE2_CCU=3Dm
> +CONFIG_THEAD_TH1520_MBOX=3Dy
>  CONFIG_SUN50I_IOMMU=3Dy
>  CONFIG_RPMSG_CHAR=3Dy
>  CONFIG_RPMSG_CTRL=3Dy

[Severity: High]
Can the in-tree TH1520 mailbox driver bind to or drive the A210 mailbox
node?

In drivers/mailbox/mailbox-th1520.c, th1520_mbox_dt_ids[] only matches
"thead,th1520-mbox", whereas mbox_e902 in a210.dtsi uses compatible
"zhihe,a210-mbox-ap".

Even if it matched, th1520_mbox_xlate() rejects two-cell specifiers and
channel 0, and th1520_mbox_probe() maps "remote-icu0" with a 0x4000 offset
that exceeds the 0x1000 window in a210.dtsi.  Without those driver updates
in the tree, SCMI, clocks, resets, pinctrl, and UARTs on A210 fail to probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-a210-scmi-=
v5-0-11697f355c38@iscas.ac.cn?part=3D11
