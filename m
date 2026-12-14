Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248604;
	b=H/Xw8AjUg0IMk+R2fQ7YIc+XpthlGeTqTmchnnz4hHPWos7OWBLRhn6bj+Naojy7J7Dp
	 nJHUASJM87fsRfhC0D8ZYE8a4dn9u4FwrpUGgOGpFMLXiHAFXvpfOVlmwJGwrudwaP3UZ
	 8frYWwOwCMWgRJYtinAkteuqMQAIVjH+QQtKU7bXRMiuwZOJxtSIvOnB+JH23tmlb4NFO
	 Z+9QMtWNHVdSkNrU2MXdM/YEd+BMKfwNZx1r3unYBMcPUZLD1QFy6cp1XmDMpKh9ckFPz
	 3jUtYJRlky8wwl0FwAxUnJXDJCDfwcW6tEDg1LtnL9Yka8y7DtXkKKcNGwVXw8C+Idg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248604;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1BCtPhp0eKEsThrXbSBqVJwkEdz5Nw4WfpgBHSzp1zs=;
	b=HmuiYlBO0ts9VNYh727+ZhDWpHqvimfk6Mft29nj1k2+BNVkxxiwPfsGi2/lnaNoP5Xm
	 bkJz17ThuAT9Gpf+J2loUp8MBDtufbjOH+E6oS0E3Kw+HwFfnzLmLbrid26xuy/x/4Y2U
	 pjXTjnDoVYFbY5Rn+1fM7+uTxGjzUHSPBJqNO46ztemHAIHyKCZ2aGW+3kxEdgF2DiwEf
	 rd27jDU2j/HmIFQkxMhzDmyAVjUz/wPdpfKskYjB56qN7G5xoIJWnve/9ydsGt01J6CZ1
	 1G2GlFg4s5TKbjTI3GDDQxUZVprXPb1IvW+b/hAV3tZ31884gCS/69vVpz6m/5sCwZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FG+ooRo6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F9B606A685;
	Mon, 14 Dec 2026 11:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FG+ooRo6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248603;
	b=ymQtbIbMDTmyxQCntHaCbb+cqDFjsIjB+9jsWe7FRlxeBwTi1wVhbeW+sW3yquto07kC
	 mKv94qpHmPPG9QKyouDLC+NuW40HZKoNS2a7WTHW2S7TdmQxXzn9Npar1FovGogwVmxHh
	 r9NTLJWimNEhkHfhyMOIGhshpKcKqnrgPrmcYC46yTenh2O+aJ6iiYqqlWfz9w+qDltGI
	 NZojRjFgOIwHJ4LTKMr1LVJGCifcL8sAtwYwIEB3VFvSpbpak0r1YHuYxK27HoeIkHFua
	 7xre/X90mA6GcOqG1mo6+TQ6gPGG1N2dFbpLMVbkmkZn1yJWYjlUwiejM8ODJ26IiDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248603;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1BCtPhp0eKEsThrXbSBqVJwkEdz5Nw4WfpgBHSzp1zs=;
	b=vmBfQ2hf4VClVeZqJcEJEoK/VcY6l5rCLk7nt6o9UGUfIlzLfjjX5bxHWtKgpn7ppn7x
	 3cIRUK2IP5kJKRrnF0S8KkMVdoCMdbVYY09xytPl/pY8jHTu7skrwkv4rWLbCGWv/bRiv
	 okLzHhER+XHK5dreswCBevdbOen8I3NuyNFNARzgDeOwcJs6/qMuqV6qWrO2iMPREhias
	 HBA7Z8WdYHyy5eqtoJS9wt8Gmr2cgcD5UZEGX05XvibLbt8SKXnzEN0t35TV22tlfWXoL
	 TucYrSURuidgfbxON1tHKofZ6T+1kkEcPThtZHYP3aO/8eWl8Az6ChXaqR9Fg6MvLeQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E1CB01F00936;
	Mon, 14 Dec 2026 11:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248603;
	bh=1BCtPhp0eKEsThrXbSBqVJwkEdz5Nw4WfpgBHSzp1zs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FG+ooRo6uqGwE8Khi2mVK5R4jkusqDpeeE5FG392qsQry0j366hf3GJngNR9mrsPs
	 ruMQCZr46uwzO4wCqwXjui9qliftSqq8/zX2xBzcw3qeIbgzXch9B+6WavTJT2UPg2
	 eUezCiy/WTytgBcC6NjpkukVSlo4yTJ5TkiNL+NCCAFEFc+P426haifqx63fW2cmHl
	 c0QBkRlntfPOYbb8wdTz+osxDJpXVu9wEorOeV38nS05ES4pFULiHqUps397g6CBSO
	 qPqcasxGYkv2KrTwW5Fu7RkX0kYo/qq0I4Hjp7coKtCSUXsBmMQio6p+aE82QmnoWn
	 39Ox0MqTPgGEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E9D853B44;
	Mon, 14 Dec 2026 11:43:21 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 19:43:10 +0800
Subject: [PATCH v5 02/12] mailbox: th1520: allow building on Zhihe A210
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-a210-scmi-v5-2-11697f355c38@iscas.ac.cn>
References: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
In-Reply-To: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Samuel Holland <samuel.holland@sifive.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Anup Patel <anup@brainfault.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Michal Simek <michal.simek@amd.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Michal Wilczynski <m.wilczynski@samsung.com>, 
 Icenowy Zheng <uwu@icenowy.me>, Inochi Amaoto <inochiama@gmail.com>, 
 Yao Zi <me@ziyao.cc>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Vivian Wang <dram+linux@dram.page>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Paul Walmsley <paul.walmsley@sifive.com>, 
 linux-serial@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248597; l=1421;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=qfk8MQIbYYV9qHyr3Rxc9ys1kSjkSMmsHPCP0NdJr8k=;
 b=hnTi7bBDFpEbas0jhOpKR7gPiZIPCw4+H1NXdqoUmjcOCLm6LNSVG05jANVuC1WeiwGHztZQn
 m6WRGZeM5kXChtU0SXalIkmtYRJLhz1RX+YgcZ4ceWKFiW5xE5ysUPW
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The Zhihe A210 application processors use the TH1520 mailbox driver.
The driver depends on ARCH_THEAD, which A210 kernels do not need.

Allow the driver on ARCH_ZHIHE.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/mailbox/Kconfig | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
index ab869769e278..68d93ae26d4a 100644
--- a/drivers/mailbox/Kconfig
+++ b/drivers/mailbox/Kconfig
@@ -360,13 +360,13 @@ config QCOM_IPCC
 
 config THEAD_TH1520_MBOX
 	tristate "T-head TH1520 Mailbox"
-	depends on ARCH_THEAD || COMPILE_TEST
+	depends on ARCH_THEAD || ARCH_ZHIHE || COMPILE_TEST
 	help
-	  Mailbox driver implementation for the Thead TH-1520 platform. Enables
-	  two cores within the SoC to communicate and coordinate by passing
-	  messages. Could be used to communicate between E910 core, on which the
-	  kernel is running, and E902 core used for power management among other
-	  things.
+	  Mailbox driver implementation for the Thead TH-1520 and Zhihe A210
+	  platforms. Enables two cores within the SoC to communicate and
+	  coordinate by passing messages. Could be used to communicate between
+	  the application processors, on which the kernel is running, and E902
+	  core used for power management among other things.
 
 config CIX_MBOX
         tristate "CIX Mailbox"

-- 
2.55.0


