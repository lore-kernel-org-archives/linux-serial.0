Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624503;
	b=QJdDzXZ6WkeO3CPDrlX26HC1Li81VyByEtquCOYon1yxDdus0zPXWzuU4xgtxCyKcncW
	 3+MiMWxnOPdN0PuSPsM8cyNP5xkgrWfE69JuHlTgVf6mTz6delyitoxuwjr5O4thqxtz2
	 hN/Zm506XkaH/ijYTlEre5gsOoaTodZ+ODP8nDPwOg2gC41y3PXxnuPkA1LSW1ps6ffbL
	 dJLverYyUSjjSvqiYfNjJxhs0pJmUQlWSdaUA7a3dUPzNF8selh4V3vroAxR9+Oj+GC+n
	 qT3ul+VojtatZKwJ1xnx2nvMNy3d9V+8kUGLpvWziULI3bJ6+AwWzhtmR/YS9qLeF6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=S2biN1+fMnAA2YC30XD068df4tQrPELKwTh2kI6QXI4=;
	b=cYV6LkTOM5/0cYKMF1mhpjwvzleqqT95WPBfrZEawb699PBt2H0GCmxB3crIo8FasO0B
	 JfPxYWxsC7cvlL/4AMo2adLv4OMNDYiDpYjeHW7oqp6u4jcv2HDUv3oUVKJfa0M9lMWWo
	 IBxgj6PghbHqxK/VMR+6zZ9gKZUcE3f3ApIn5qQzwIgbgu7BH+JZSOHuJYzNBMbxaH5xc
	 gYENnAxLZPfclYUw6AbupuAyWeWq/EhTIyGBgcACk4WzQbapHH4OGzaRz9PK28tWUItXK
	 yFIDPmDUtc9bpSEO77pqHN6r3IiSjFnrKsSV2mIkaoCJ28rfqaE/IMhqwb0KpZer1rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bsjS6X/C";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DF760A2613
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95DF760A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsjS6X/C
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ee4098b973so290639f8f.2
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 12:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624501; x=1798229301; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2biN1+fMnAA2YC30XD068df4tQrPELKwTh2kI6QXI4=;
        b=bsjS6X/CB7qX/TX5SefzfB83Mu2KNCDigdhkHnUKXEKK+31wJFMY3dVLlqrDnS3OAv
         xyIw7M1EXhOLf6XU6lPe06eSpfhD8X2DpZ+w48Kp6Xr6HYoDX81HEFfFRBzOnG7bannB
         8nl/ofwwl8jyRtpVz6EP6uGenevK5RmJgjZdZLXz8rl2ku2MnruqZhXE/oaMJmr66Djh
         dOl1ZPo1oJISXs3XhBOqF6suyXAd7WXJSsggOidG9iY2WxLOngXAotZQ5aEGpjjFXj1u
         Fl9lOAigoYHNOnEeOOfx3pqXoNOvZzd/8QbkqRIGTQnvsAxCHbjaPt35JLTjJGZDc2pD
         O4aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624501; x=1798229301;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2biN1+fMnAA2YC30XD068df4tQrPELKwTh2kI6QXI4=;
        b=vh51cIcMtN9p1QvYlGcvpVkABm2rH0HOugxZ4EuaNGXuhUflCDX5G/A67zv2ha7OOs
         HEpLlmpPEYN/h/gMCXeWlU4ybE8Jzpmv3S568xiRMlgxQRSosclYgU9XNwr+ouQBSfeY
         QCMcdEm1pP9qGhm6bnK1F0DRntznYAfLfTK77ulk7bdNd/fIaO9q4VQy5h7KEWDjE6rw
         5YD73qIIa+1AzvxgJHaH97SM3dSdyRtdxcmNpIVOeDQCju7gqMmE8pxtBbGR+t609WVd
         9LEqjp6DwOWOZr228qkksrBOQ4x7Nlir2Vm/ubvBNM0a082ANm1YqA53gQf1mZsH8q+c
         qeDQ==
X-Forwarded-Encrypted: i=1; AL+hErGzJ+cqUPcuMMc8ZkSRavdurCIq5la5BiUVwc5JsvNnCdzLUyN4lmLhRcAlgUh3xaOQTtITVbCfGMQGKTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6hnyFye6YJNFt7/GWXndSE/MmMv1m3OBmovMtj7pi1uFUCwAE
	vsr2C84KLwpolXi3c16oeniJqgQ6L3QOEUeRxSE+NZhzLIbwyyDvZHk+
X-Gm-Gg: AZFdTZdwUJ90xwBkGQmntBudLo3MFdNy2ATL7FEhtNAG8MGwahuvUYultEAbgqVJFx3
	uJfk8aBkoZpdsI/4JKsowE6VriaxtEkTE04Hob/TxgApz9hJWLF3kO5pxxo6HuHi+5GLNTaeRvV
	Lxa1pLBj9h9yReJYbNLENPU0fSQosf31ltjilWyc+HPkek+l6N3zudWm0mkX5YfmN6XQMgEtMzt
	/gVXhgFsEIiyCihQilW1AjWOGUVjd0bjUxDcF1E2vo1I10zDu+iBSM4kzHNjJI7dbGoK/eavAHs
	wqziAT/gCa+E3eEN/mTKyoB79jykqFkPAht8780G/IiT3pYcN5Z6JZr0UX67I7//mHT5rCpSEj6
	Oife7fuFh4yityIZbi/bTgNQUUjeBcLjgT9i0XsTQ83oJ/sb4gh9/CEDMiWt1UAF6GwK+Kcc2kH
	f9xGM+2wdbGQ19Ec7gjEcpPRQO0EY9uOAcDeqHfFVinRtoQFf2gN853NhBaVqDMD7/EBjS+3Jvl
	CJvOuDg7FnwZZSanzpZIq8fG3uVfTAQZhNOotbFdk7/fIwzEkUVGcq++PvU2NXQAdy37xAveC8o
	8go5BJzfGSvyrYZgaI5RiV6Ps7C5s52jofv0uOKgiL8wjq2gRDSby4/WjYxMMDw4P0keKRV0/7g
	3QBK3nFSKVwU=
X-Received: by 2002:a05:6000:29d3:b0:4e8:cea6:2451 with SMTP id ffacd0b85a97d-4ec1c92bd6fmr8913000f8f.18.1797624500890;
        Fri, 18 Dec 2026 12:08:20 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:20 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:17 +0000
Subject: [PATCH v2 8/9] arm64: dts: renesas: Add initial SoC DTSI for the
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
Message-Id: <20261218-t2n_bringup-v2-8-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=4124;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=rKd9Mhv8jV7Xijt/FVH9NZyqJuMSbSe70GBhJBkz1Ww=;
 b=HJFS5e0RngoN7qPEkzmR+MtWBP5pUqHvU/1S5QAfgkYryMv4VIHQEUNldVewiXozNk+14Nkdj
 52hwz+KA/QgATHSY5CZJTXipbe/lHFMgXsHPpo7VK1a+qnxlmVBG3g+
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the initial SoC DTSI for the Renesas RZ/T2N ("R9A07G076") SoC, below
is the list of blocks added:
  - EXTAL clk
  - SCIEXT clk
  - TCK clk
  - 2x CA55
  - RSCI
  - CPG
  - GIC
  - ARMv8 Timer

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
- Added tck clk in cpg device node
- Added *_clk suffix for external clk labels.
- Updated serial device node with fallback compatible.
---
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi | 124 +++++++++++++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
new file mode 100644
index 000000000000..5d09526e1ac4
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
@@ -0,0 +1,124 @@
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
+	extal_clk: extal {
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
+			compatible = "renesas,r9a07g076-rsci", "renesas,r9a09g077-rsci";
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
+			clocks = <&extal_clk>, <&sciext_clk>, <&tck_clk>;
+			clock-names = "extal", "sciextclk", "tck";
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
+	sciext_clk: sciextclk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
+	};
+
+	tck_clk: tck {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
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

