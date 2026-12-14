Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248602;
	b=W9ZDtWf74yzJy+MHKneprM2tqiMHIRi7eNSdTehOUR6SpYjZBgNFQq+ckgnhCjisGI1y
	 An9AQEVbIolcNCclvIeKOvpKfCppg8OTEz8WMgyk8xukoEbiSsmD69k0Yen+26kyMugYw
	 1IQ6yJgIf2WDlisWFQ87NeU0u4v3QTVEH6K9mtb6oLVMR/6VmsTmAqcfzuAmHLtFfc9N+
	 KKalLbFpOH2F/4Ac3y/UbjxRc9BEZ6NE6c6HyRHAPOLJB3KOAPPSfAof48D7NDFWXs8fc
	 OnZpjFl5EU0eOhoxcrshDdloox2Hq8Ksh7Vj1Upyq4R8xyBENvKrh8y/cspJ9CZ5HIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248602;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=X1gs5KeCo1v5nVzDOONX/rjGPthdxfNaqSCGYiFENeg=;
	b=tHVnmTafWBL30oLnm4N7DnxAh8CHrV7O4tqFfxbdvdjgNkkdSYji4e8VAzKcfE48kTuT
	 iSmNpqd8tTGiJAuDvaN5488SZMoxA32XASHCrqKM/Ts/8dHTZ6hKKEeom4CKkIWqUR9DQ
	 rGjdmHh5LhAPBL4DBZhWGnYnjK3LCm8qXT4qCGCmyT8F26OeKtjPH524EURaoncDM0jIE
	 susC03ouHhdgelFQzB5jRGum+4LgiG0PvKul76D17hCawDYPpdiLXb9CfYHw4WRvxK8x2
	 3ymsyt7HQ99eJkFKE1zZMEOUJca2+D8MYjeqwWXF91Hq7r9oKHxV/B9f9rDa16j/6jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+BWI7pV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F5C606A31D;
	Mon, 14 Dec 2026 11:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+BWI7pV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248602;
	b=pZvA/0lUNl1lFFaBGapEuwx+Fy6NuUwvjMGDdQUbQp5H5HFI3wlmZl4gOvA48v144A6E
	 9c4FvoA2XliGOKX+xMiWuy6LFB7BgkY0p440v76nJndrv2+nd0TQRLL8GiMHfe8zwi6m+
	 IiYgpFyWA2EymawbNyZoGunREIO2hEBXe2wb/AVmX9laHDNx1Rq/V7zkYY3/par/UC7UG
	 J+kgQHqDqJoyocuESqJ5p8h70j1xD95h6nRRCbQVw3oDXm0xMGLeNmFepTMAkHles6u1V
	 9fTmaPwH4oP2pm2KVfWUgSqcErzqq2xrwtMlOzpiJ9gGwBx1WFUlHGLiFrgfcChGPVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248602;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=X1gs5KeCo1v5nVzDOONX/rjGPthdxfNaqSCGYiFENeg=;
	b=RuyasRATuJ4IA9+lzZk3urQGNcghwqEiHx+IxbWc+gdmtHBPER2M/usPHlkDDOz9ZHod
	 7f2Qxg/zgxqNABOR6ophgrsN3sOWtVDVDucBSbDXJei6RH2fIG0hY4RRgkrd/V+2YRGC5
	 b/tIpjel0twbl+VfH0g8ViCxfexgNx15JusWy4YpY7IT+vKZEWzVJ82ojUf72xsQxzJRZ
	 6Lg1yTWimvovUQpZD+Ik7oXIzUgaX9W6Oa/RUpQJkcIP+BkyIAVANx9Usq7zgynI/GKsn
	 /xKook8c1ahsFcoJCPJVmzTG1vmxe3bKeIi0F1TCmG8fYQ6oWaQRIuFEvPPASMb/xWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF4121F01563;
	Mon, 14 Dec 2026 11:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248602;
	bh=X1gs5KeCo1v5nVzDOONX/rjGPthdxfNaqSCGYiFENeg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z+BWI7pVjWJ3lFQc61MJW27E+4E/D2Pk2RhXM55Nf6UaPeVeGRpa+EMrwqZXi3Is6
	 P8u9YESGPwrhpyP6vkMwG++z3MR9E04BgzpJkHajKJvcHcMpx35r86samr9blAu4UT
	 xis3hInO9IOHURdyCgBrH/+Jyv27vvNWSESrLMS686Sx9NI018fDGidXrwKgT/nzwU
	 JLromC3MAvI1IVgvOFlLyS6IOUxNxHpr8k0zEBZdb0iKu0TwOy4yQuabQiCVRVKy8w
	 eQthlIDzMzGx0oqy+6nlL6YFo12mqvzrVI6uoKg+A7SV6UyZKgJa6C7jM+4ayrh0Io
	 Oi6AtLKTDYLew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A16253B38;
	Mon, 14 Dec 2026 11:43:21 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 19:43:09 +0800
Subject: [PATCH v5 01/12] riscv: add Zhihe A210 support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-a210-scmi-v5-1-11697f355c38@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248597; l=1016;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=Xvkj+SoMFEM0aCTapUCLJM3XOLxV9bGDyfr9qshYbdY=;
 b=FwmZjqzhvcfAUU2VWmGCjm5kCWMTmH/ZfmN9TxP41XlQriqb61MnrFR87hanBz0FqeKJvAhEm
 9zeqLfd13qJAOxQTuAImXHxlXbv87xWYQ263jhSei/nT5RZUF+8g71R
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn

From: Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>

Add the ARCH_ZHIHE option for the Zhihe A210 SoC.

Signed-off-by: Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>
Co-developed-by: Han Gao <gaohan@iscas.ac.cn>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/Kconfig.socs | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/riscv/Kconfig.socs b/arch/riscv/Kconfig.socs
index cecbce0c4983..9e096feb79b9 100644
--- a/arch/riscv/Kconfig.socs
+++ b/arch/riscv/Kconfig.socs
@@ -91,6 +91,16 @@ config ARCH_ULTRARISC
 	  This enables support for UltraRISC SoC platform hardware,
 	  including boards based on the UR-DP1000.
 
+config ARCH_ZHIHE
+	bool "Zhihe SoCs"
+	depends on 64BIT && MMU
+	select ARCH_HAS_RESET_CONTROLLER
+	help
+	  Enable support for the Zhihe A210 SoC.
+	  A210 has four C908V and four C920V2 RISC-V CPU cores.
+	  Supported boards include the Melon Pi V1 and V2.
+	  Say Y here to build a kernel for these boards.
+
 config ARCH_VIRT
 	bool "QEMU Virt Machine"
 	select POWER_RESET

-- 
2.55.0


