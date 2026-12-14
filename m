Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248605;
	b=hZ2yboaaa/jPwtl6Zj7IpKRWbpwk2Tc0sqlg5EV8oMhCTHzR44vx6V2+co+thuKn/9YR
	 ZWkPBqk3V1fYvhATOStxcAKEic2zhaLiecs3ORftN4wdYib+RjlSfK1T1hUiNmxFbtBQ+
	 5P83wiex0Vts9d+CzSSo1fJri/xN3SPFkBVGfNcpRB2VOl/EaxgcV0lO67KosDBtBGKS1
	 QVHFmpbalqJpUw5BorH18G3tcDfN62YwRajtnwRWdnvGaihhXVxMq+WDswn35zKjJ8GGv
	 x8vWsRKYaZwXxwGHN1hJziwgHEqUvUrrJp6BrkardM1K6doXFGL2pIG3W6dd1k6EtIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248605;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G3DqfY2C74nAVn4Yv07Gu5cQSSJ5yZzLw1v5Ql3e2io=;
	b=MJ3Y9mzA0s4c5Josy2r7/Wz2Prw39GtCLpCW/iXF+KDjKmHhEbwsEWlwuy6W3pJ+G5Xj
	 fr+FDvBYpO+tcWe8stuiH0mLUsWLq10YxMON06jrh4eWcVC4C4mCC+0o2F0vRNK4XdAI4
	 HI2dNK5N4qhfnvg0lEmt2QFbmJXbnk+ztqBfBfDKDEEoHnZXPMRBXUarQz+e23MNOqHLx
	 VH47BsaeL+g9F8a6Eb2Kc7Rrn+6juasmk/lqpRmzfBdPvmjkj4dL5WLnZQ8l8kdmBJn6D
	 qNsHcKV4yeRRJqfZUyo4Kf4hvvuwLAnp0QQtBd1hzbJmSZM3+we3QPDtPdQyu1COrTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSHuVlwB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B5E606A681;
	Mon, 14 Dec 2026 11:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSHuVlwB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248605;
	b=ljsR4SJK/ngJKu56pab30lBb1a9ohLAZeDVQUZYf/pTBUl6pMBJQNW511BKVG0bo0FUr
	 zVExJEDSj48CYSP2V/tOFzvZXnjY7XKNT1JUWv13Ijniw84ef23ZelKga8kCEQnEKsMjL
	 qmV0KlUZS0Aq5oQ3HUmOFHDud2Mjk5nooLvhXAi5oLslWNnroafMvS8Abx4hmVxM02/Cd
	 bMGTaz1AsznpaA14FgF/bZBcmrm/Ayikk2rDcvvk04sDBUd9ubg3MDpgHSWTgGkyK+Thi
	 K3nfUkuIx6UJQpNxknEEztVfykL0V18X5bKOIw2YDC/gP6zZwY4T/jSFusE7CfLPdJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248605;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G3DqfY2C74nAVn4Yv07Gu5cQSSJ5yZzLw1v5Ql3e2io=;
	b=YrdlJ0PAOb8mGbeI47gJOuvGtYh9FGYuJ3NY2mX8ZONhFD9ZP+Ex2ZwuNp+s4DwCfRo3
	 LG2XTYDwx9F90rhl+VoQ353H2+TSPxI0cKYN1ENo2SswteFRLu2bs937UfSNg7Hobv+s0
	 bSGjLCz0zB5n9Rb83nE7GqklQkNbz7/v5afFhTbt4iD2aWpcJN5kLzDFkMnmdTINEFbc1
	 6yabwJcSS1f887xwBuRWCKaOh5YVMiOkRcdjB579vprxSejDJHP2gaphGCGj19LMaHfiH
	 dxq+bfEjL7bg2TUhjt0Jx2VBmDEdLHOYmzrCzQWtnZ+WhraDFLTO0GucIQ7RxPpwPPA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D07601F0156B;
	Mon, 14 Dec 2026 11:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248605;
	bh=G3DqfY2C74nAVn4Yv07Gu5cQSSJ5yZzLw1v5Ql3e2io=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BSHuVlwBCDavRiEc1tVd2Of2dKWYo1S861jdAstNe7KilAgoEaqicyy8OUIsgB3Ie
	 uNCBegSVI4u8QzzR+mUY+Jj8J9LvE47PpDFL59pZLBLRK4699ymgIqkMq+s14wT1+r
	 gT0L4UKa0CLyuzSqxLbRuXomrDOywqiPbVaE9tWG0Ro96B2aWN4eP5/WEiMrhyVMbC
	 HvqtcM7wLEEFaapiV5+J3j8L8YCmtX8JMSU0vZ41QxH3mSuFaJ34JeK3DI3iGkVfi7
	 aNPS06Ul7Iewwh36q/cjSH5bLq+5QNPocb7FZSkM50SJfMt83EhDGcj3f26lIQe1wS
	 FTLWlOy//bCXA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6045553B65;
	Mon, 14 Dec 2026 11:43:23 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 19:43:19 +0800
Subject: [PATCH v5 11/12] riscv: defconfig: enable A210 support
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
Message-Id: <20261214-a210-scmi-v5-11-11697f355c38@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248598; l=2127;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=WaVlv+/XxU+r5Hh46lmPVEE/dzLzvuuydE6IvD4gFl4=;
 b=FMLmQPUXXL3KtOD+AfxOpeHJDCpaNMSui6u6B/7SE01BXQ5BROOH9nSngLj7q0+jU4aaOGvl/
 pX6VycPUpowDNsdP/TvCJ1LurSP2pqT//R2A9fjPuAD4GmAdobUwH1f
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Enable the A210 pinctrl and mailbox drivers, SCMI and the SCMI clock
driver. The SCMI mailbox transport and reset driver follow SCMI by
default.

The A210 has 10 UARTs. With the default of 4, UARTs beyond the 4th
don't get a fixed ttyS index and end up in whatever slot is free. Set
SERIAL_8250_NR_UARTS and SERIAL_8250_RUNTIME_UARTS to 10 to keep the
index stable.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/configs/defconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 383fdd07a99f..05c7e64bfd38 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -34,6 +34,7 @@ CONFIG_ARCH_SUNXI=y
 CONFIG_ARCH_TENSTORRENT=y
 CONFIG_ARCH_THEAD=y
 CONFIG_ARCH_ULTRARISC=y
+CONFIG_ARCH_ZHIHE=y
 CONFIG_ARCH_VIRT=y
 CONFIG_ARCH_CANAAN=y
 CONFIG_SMP=y
@@ -112,6 +113,7 @@ CONFIG_PCIE_STARFIVE_HOST=m
 CONFIG_DEVTMPFS=y
 CONFIG_DEVTMPFS_MOUNT=y
 CONFIG_SIFIVE_CCACHE=y
+CONFIG_ARM_SCMI_PROTOCOL=y
 CONFIG_MTD=y
 CONFIG_MTD_BLOCK=y
 CONFIG_MTD_CFI=y
@@ -150,6 +152,8 @@ CONFIG_KEYBOARD_GPIO=y
 CONFIG_KEYBOARD_SUN4I_LRADC=m
 CONFIG_SERIAL_8250=y
 CONFIG_SERIAL_8250_CONSOLE=y
+CONFIG_SERIAL_8250_NR_UARTS=10
+CONFIG_SERIAL_8250_RUNTIME_UARTS=10
 CONFIG_SERIAL_8250_DW=y
 CONFIG_SERIAL_OF_PLATFORM=y
 CONFIG_SERIAL_EARLYCON_RISCV_SBI=y
@@ -169,6 +173,7 @@ CONFIG_SPI_SIFIVE=y
 CONFIG_SPI_SUN6I=y
 # CONFIG_PTP_1588_CLOCK is not set
 CONFIG_PINCTRL_TH1520=y
+CONFIG_PINCTRL_ZHIHE_A210=y
 CONFIG_PINCTRL_SOPHGO_CV1800B=y
 CONFIG_PINCTRL_SOPHGO_CV1812H=y
 CONFIG_PINCTRL_SOPHGO_SG2000=y
@@ -257,6 +262,7 @@ CONFIG_VIRTIO_PCI=y
 CONFIG_VIRTIO_BALLOON=y
 CONFIG_VIRTIO_INPUT=y
 CONFIG_VIRTIO_MMIO=y
+CONFIG_COMMON_CLK_SCMI=y
 CONFIG_CLK_SOPHGO_CV1800=y
 CONFIG_CLK_SOPHGO_SG2042_PLL=y
 CONFIG_CLK_SOPHGO_SG2042_CLKGEN=y
@@ -264,6 +270,7 @@ CONFIG_CLK_SOPHGO_SG2042_RPGATE=y
 CONFIG_SPACEMIT_K1_CCU=y
 CONFIG_SPACEMIT_K3_CCU=y
 CONFIG_SUN8I_DE2_CCU=m
+CONFIG_THEAD_TH1520_MBOX=y
 CONFIG_SUN50I_IOMMU=y
 CONFIG_RPMSG_CHAR=y
 CONFIG_RPMSG_CTRL=y

-- 
2.55.0


