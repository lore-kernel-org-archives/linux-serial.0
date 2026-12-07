Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668326;
	b=zOPgh6baiMPhPBYwBLbJsvi1gR4HtIjQKl1KOoIHb4RPc6qXR7YHUKMFdhusleFfja1f
	 esuhO/PEEDBbUHckhuQEFv2Ds7Q5S+NKV5kttR2QY3vcqSUI/bOwKwp0adDT2WSPZWrh7
	 KyRo8be2PCUWt4fBKb2/WxZUym4BKLURd66kcnSBeeD4yhnHOhXdk2GZ7xCMuV+YshO9S
	 YI7znQN60hWqbX/VF9xaefg+C+gLo4TGhkAoi6CHpwoX3Xa7jf8RlpEvMSFYeOYnil3Lc
	 bseYJsxlRhZB9VHIITYlJJIedGI2nfQB/oE5D3UHAw1zloLsnQ3ioD4mp9PGKxOGf5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mHbcXlP18rjg3RRF19LIsnTAMF/PFhW8rwFobXJEkSM=;
	b=YzPxoHGs03THxs15OZdIP8s8JX21s88azRL8D7+gf2Rk44O30bLjJGWdvvXasmH+3KM1
	 OmeE4XvM9aX2zv6B3yY+bR6b0RulIchrWg+VdvYLG6snVO/gWbxrdHbv+XyYnh6b4VIdf
	 AKBb6d+9wNZCI0PIHR7Mtq1VTTYI6246hDR4sWGUygA1PjnxPlJUVSXwfb3NnXeUDvTfB
	 iWYMo/0NjdrojcJKaUo5fHqbEzuF1L9ZyihSJSJujAqiZ45NY1alZT5Ok9uqJzVBqQU6Z
	 wTW1X9sm0eqzi2ugaJi7CISB4LxXB8ZZJOc8ImAgPlNioPH+/OF2+TNMNYD61A1luSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QB/hPs/2";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C0D60A262E
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 18:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C0D60A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QB/hPs/2
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so26914f8f.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 10:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668325; x=1797273125; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mHbcXlP18rjg3RRF19LIsnTAMF/PFhW8rwFobXJEkSM=;
        b=QB/hPs/2W6cHKyOk7wIqNekqN5JFTigdMFYO205zjWJk843jsxCsZiHBcqqCDfEkJt
         wxkVXpHDdWJ9dAy0h7a/MpRVlp8f6rS6hox0iua/ezpyypjp87UT+Ltq/cEy6qIZrAU/
         GBKS9dVWa0kR8Vgha3p3uIHu/NizaPCmgCBBuDGuN96XTF24zoceiAuoEIvnkD5m9Uwx
         A4GUeUhvaiGesxAWba/jRY5G9RPvi1SJsjByjsyU0ESK8f/i3n6cYjVPLGTVgFZb5jjX
         u/K6neDpLvOIV9gTGjnqgA3sJ/xhuBzBCHwfJWcvR9zThaH0hj99NR4Po5AcLiUM6AtN
         e2fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668325; x=1797273125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHbcXlP18rjg3RRF19LIsnTAMF/PFhW8rwFobXJEkSM=;
        b=D63TNPycLArg5wYyiDcmKDHZ+JbdqV7Ufqej+jpm9n08F+R4nr2sSY942Src2c25t+
         7RByZSy2bjvYiyGwoS8f9Nv1698vBDDOp9os/MFMN6H7MdKrPUMZQWI5BnEA6PDDlzIf
         Y/zghVMC+6Zsw9ItPD9QHePt5zokqy0ZSfITO0hJpJun97ZmJgFDQzX6lTa3PMqNfnWU
         esE6LBUfroYTnI18NLa5VAylMv/BiKA9GPS3FC7qYwTR0JNKL+x6zUoKu1Ut+2B8viw8
         qtHMhzzmuKdMtILI3TtUZR88TZwA+MVU6O7ZABbaCzm7e+j7bo78Qz0X4IVkM49/kLMU
         dXuA==
X-Forwarded-Encrypted: i=1; AL+hErFRy/2iTLcXmUVWJlXrabNOtXUvTCYnlvpm/nvB4on7fxhG+EdV72Ncz0Hx8ltFmxyKF6PjiIc1EW5AFdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjPrP5+IDqUZH4R0g2NafZ38sr6wwqnACpdsBS0jpyBDOHsMlP
	6luPnh/aHHe54UkhiUAPog3gCc0moXvcHzmOOW5NzZ3PGDOtTieyqnNe
X-Gm-Gg: AZFdTZerHxeiOuYJ87Fdj/Tk2Ublk3C68HEeNmkQECMvOfC6q7nOlTp9+yL95MSfxXc
	YGwg7+SFEqH6mj1lAKGNi+jU1EZ7BbpiGOk2FWrmOXsR1EgD/ZSXGipJePJQtmLpfq22YV0Onl2
	ywbGAoANZRSgSSqW5GsY7MIMUO8Mbx6pXK6GWOFKhJ1PAwFVP/GV/4ouL+bTHmRhFGJ0+ACMjW6
	Frd+JCviHT1SkhdgeJ3lS+9ZNAMuU4GOHM9gntEIIVxXp03H19bZcW7sPWE/Ddy8MZxJn5WbDVJ
	BoE9qex0gp72Rro73gQA/gqQtDD2/ZDkDNVWe66in6kvOuIpZ/zraieNye14TSX+Fuo2JLYb4M0
	T/XYJQtdUr59GFydAkyYZ7K5r7QVZXS/846o8cZJvhEQsSLsAxBLXdl1nyHaiTy2Kmxl7/Nv0Ij
	9/v/GyXGOoUIzOAYxyzO48By2wK5zBFzmrhCKkMcMTz6FGylfEx9IBULIZ0XHLrmLdzIAoBI1xN
	qJAEf7Stm09H6rF910BwtWWHsa8xJebc5zBnTYZxNSn/eNEqEnu0SQbtHNDMhZzGXajr6VF9Ag9
	1h7jqF0Y2AZerKdaUW3oCcB3e4a0OZ+dnMO2pNESrWdx66SxlxRehCsD8htcFaJY
X-Received: by 2002:adf:e011:0:10b0:4b7:6d41:f12d with SMTP id ffacd0b85a97d-4d1e909ad1bmr16562820f8f.27.1796668324806;
        Mon, 07 Dec 2026 10:32:04 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:32:04 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:32:02 +0000
Subject: [PATCH 7/8] arm64: dts: renesas: Add initial SoC DTSI for the
 RZ/T2N SoC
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
Message-Id: <20261207-t2n_bringup-v1-7-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=3749;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=VkFBjQh73IawCv8CKWgCM3DOhZygLIy2gJhg+GOMyyc=;
 b=W3gy0yk94fzkQ3AF9G8xACHMZYVdEQqoF7T17slI0ZSeIMQJ1rWToZm7IinX4T54CfGm9gZ+g
 ugE4P5np0ygAbk1cN4Xxnl76PwHj4HMwYhTAPq10/Oa73G1RcHwGFCi
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the initial SoC DTSI for the Renesas RZ/T2N ("R9A07G076") SoC, below
is the list of blocks added:
  - EXTAL clk
  - SCIEXT clk
  - 2x CA55
  - RSCI
  - CPG
  - GIC
  - ARMv8 Timer

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi | 117 +++++++++++++++++++++++++++++
 1 file changed, 117 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
new file mode 100644
index 000000000000..ec9ec25a6fe4
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
@@ -0,0 +1,117 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Device Tree Source for the RZ/T2N SoC
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#include <dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h>
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	compatible = "renesas,r9a07g076";
+	#address-cells = <2>;
+	#size-cells = <2>;
+	interrupt-parent = <&gic>;
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu0: cpu@0 {
+			compatible = "arm,cortex-a55";
+			reg = <0>;
+			device_type = "cpu";
+			next-level-cache = <&L3_CA55>;
+			enable-method = "psci";
+			clocks = <&cpg CPG_CORE R9A07G076_CLK_CA55C0>;
+		};
+
+		cpu1: cpu@100 {
+			compatible = "arm,cortex-a55";
+			reg = <0x100>;
+			device_type = "cpu";
+			next-level-cache = <&L3_CA55>;
+			enable-method = "psci";
+			clocks = <&cpg CPG_CORE R9A07G076_CLK_CA55C1>;
+		};
+
+		L3_CA55: cache-controller-0 {
+			compatible = "cache";
+			cache-unified;
+			cache-size = <0x40000>;
+			cache-level = <3>;
+		};
+	};
+
+	extal: extal {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
+	};
+
+	sciextclk: sciextclk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
+	};
+
+	psci {
+		compatible = "arm,psci-1.0", "arm,psci-0.2";
+		method = "smc";
+	};
+
+	soc: soc {
+		compatible = "simple-bus";
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		sci1: serial@80005400 {
+			compatible = "renesas,r9a07g076-rsci";
+			reg = <0 0x80005400 0 0x400>;
+			interrupts = <GIC_SPI 469 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 470 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 471 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 472 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "eri", "rxi", "txi", "tei";
+			clocks = <&cpg CPG_MOD 9>, <&cpg CPG_CORE R9A07G076_CLK_PCLKM>;
+			clock-names = "operation", "bus";
+			power-domains = <&cpg>;
+			status = "disabled";
+		};
+
+		cpg: clock-controller@80280000 {
+			compatible = "renesas,r9a07g076-cpg-mssr";
+			reg = <0 0x80280000 0 0x20000>,
+			      <0 0x81280000 0 0x20000>;
+			clocks = <&extal>, <&sciextclk>;
+			clock-names = "extal", "sciextclk";
+			#clock-cells = <2>;
+			#reset-cells = <1>;
+			#power-domain-cells = <0>;
+		};
+
+		gic: interrupt-controller@83000000 {
+			compatible = "arm,gic-v3";
+			reg = <0x0 0x83000000 0 0x40000>,
+			      <0x0 0x83040000 0 0x160000>;
+			#interrupt-cells = <3>;
+			#address-cells = <0>;
+			interrupt-controller;
+			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_LOW>;
+		};
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 14 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 12 IRQ_TYPE_LEVEL_LOW>;
+		interrupt-names = "sec-phys", "phys", "virt", "hyp-phys", "hyp-virt";
+	};
+};

-- 
2.43.0

