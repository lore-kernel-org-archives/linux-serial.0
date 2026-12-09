Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843934;
	b=gDdRAJRv1TrQOBLw1bdIVZD9KqpXTyWKmNtX0ynbN0tfu54FSDbdkYIyzGWhFl8Hv1uF
	 1RF1gF9mkR9xhmg6Rd0QkVt3npUJIhP5DwTka0zD9MDbyLqC3Y1oiB/KPpVZVBGJHi+qH
	 1gsG+WxAlF0mCcxQ4Z1o8RWwjhjSaIR6dB9FqM4Na0EenK+l+C6/u4Wk+qNhxBCf4dlzE
	 XeCOP7IaomhAzfYpxg4XwDhFu8ksLkf4GJN2Jdx23UxscCN1TM6Kw+dA9oN3expC8les3
	 YKUhBK0yEsi2dVwXzE2g6v/t2VYOhi10pAankitTlCARpJ21ICBs/cPeoyzQVNxuVEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=1oXn6COoLlHWLymYC1QK2KVkGCupQSh8eKbI72fqZ58=;
	b=HGWKhV1IRu7rfn9Zgh77Q3CSSBBAvlOndLxOIxgNQprN1ZM4yJ8vleVMyHUxkaYQlqjJ
	 Wgh/iLdqnW6j/9Iw5Rg3yOzRVBmJOnSMCALJndP46NiZG6bBYI7XYIdtCwynNqEcsC6Y3
	 Er+ek3EymEsWb4VOtNkjhC/EqSdkq+E6n2qQUnrae6ER8Y9aQGEPfnTrPg/Pa2QeoIkZd
	 15IY7fAfzABugNMI5EUQhYNINTLdomCn0H0eFxVgqUT344/BTUtRWre8l6L1buN8NPaPS
	 d8cWbLIOoVrOQCxJ//XghJDAroDPBb6sVusKzm/ZHzRCi6EtTUTUJL+wcmDHPcZBxbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRsbr5+9;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5100B606A334
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 19:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5100B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRsbr5+9
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3aff917a861so11436551fa.2
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 11:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843931; x=1797448731; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1oXn6COoLlHWLymYC1QK2KVkGCupQSh8eKbI72fqZ58=;
        b=MRsbr5+9SD+O2RF9xRPhZIFX7VYFoZWJv5M6j80A9gzVi1Wt4zNZnO8bX5P+3GS7/0
         /n8e2XVsAj17VNli9n227P0qGGnnkwnLUWinJp/aqdLJPdgzu+AjrgBbUILgfOQHTSzu
         78IteVDWC4y/1SkDkguudWssjZcZBeef4Dh4HjuoOb8oPX6SypZibR/hR+DtP/QqurN2
         eSK3m3+NNRJiDnAmCD40PNjFKrJoAvxtEBZnQmdYSXK+XM48NYJOHa1yXLY7s0A7+qVO
         chQQu6BnFS6Z0/uSo0NxRZw7c2S4NCNiV6X4sNks5t3RtmbMyISFGp1YDN6s1maGvJj6
         iosw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843931; x=1797448731;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1oXn6COoLlHWLymYC1QK2KVkGCupQSh8eKbI72fqZ58=;
        b=Qpq5XNiM6HPSlst1TOPaFfYK5HgKIerJfyatJUDdPAmUxoNdBEaUmHXkeLefP1P4dr
         tkxDN3A9mF5WPCOM/CNmz1E+OrgFlK2tfkYJzAFhCQcUBjtvr/mIvgPxhaVV0xaS0k6D
         o0VqEO3c1Nng5h/3OcekVqI0aFjFgf9I54MDxvSkjJpdU2uNPN9dOJd9sKETasN5RIaU
         l714d2ftCTr3fnUuVnCPmpLNcadoNB28ZgoHEWfBK1dDbmIyV3Kb9NYS/xI1RvyWTIvC
         ZZuqz1LKuhZnwFV96mBPqLoEnTv8HUvBc5+HeulX2pVbZZRqVSpj/gFhIhLJil14Ffg5
         Hzag==
X-Forwarded-Encrypted: i=1; AL+hErEs97BaSQRCngBc4icjZF1A83oJXSiIW3fDFyi1mbGTDPOL5MADJKluLTjGz/UY5v45vlUTzYAQ7gJKc74=@vger.kernel.org
X-Gm-Message-State: AB4q+uFriFxYFARZIK+Z8V5BlZX6B64vMqRV5aIyyKaj1Xd08J8NG4oo
	EYbtsBDoAjBcKiHA+KsWosekabxieViw7fIx/hNlKENSoa5m+fNsxooc
X-Gm-Gg: AZFdTZcGplOKz+JvygUXeCKFzqfCJcW5kkEM2J9X1dUuZTSCzfMhdJPUqK7iU6KsZg2
	F/dmd9wx6WRCpYv//Yh4+0uxvKbg21FJn39XEfab34R7kBrbxI86RTiFtCo8WLOYk9sz8A4KjnU
	Do+y8U/74QfjybEvr4S54e/oYFtXdj6vJQabJO1V/RJWkuH9R0LNlaetYh8WXkP7R921P3FDUQl
	Ga8uI9neG94dVWacyNHz0Opb4eADZ188kUDNDcllpd9GWgEYUPrkg7fqS5m4cujgjiE8crEWDFV
	CJ8bDhoOexY6wvKHCQFVx2uyUyaIvv6UTbY5ye1qYJoXvJSkS5O/jK7WrMlPNlHItf3sbw3dMTu
	zxI2rSGKpMFJ3bd5wZnklKFqqU+UQxrxlaXtUNSWvVz4B+POWCtP4OWpIIJSnhscUMd6d4ZacXq
	0J0LP5MrVH7rIwoWW95+GQnQe4O12EsZalCmsX/cDhLf+zOL6a0XImH0IcAhMdtJuoaN69lc0yN
	9Jw2ssKsoIddsCLlOlgKFBe+s90hGAJ/g/VO//vv8GRHVQxFIU+8ZlYMZTAgAKRoqCYXtXNHqL3
	cATVQqqiMfCVFGCSSG332PPl2LjIJI0NdhSWhXovvTDXSrII5ZhH02I=
X-Received: by 2002:a05:6512:3502:b0:5c1:56a1:9549 with SMTP id 2adb3069b0e04-5c3b4b2c956mr878204e87.11.1796843930996;
        Wed, 09 Dec 2026 11:18:50 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45c30f0sm741581e87.46.2026.12.09.11.18.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:50 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 08/10] ARM: dts: cortina: Add CS7542 SoC and Securifi
 Almond+ board
Message-ID: <20261209-cs75xx-platform-v10-8-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Add a minimal description of the Cortina Systems CS7542 SoC: the two
Cortex-A9 cores, SCU, GIC, global timer, private timer and watchdog,
PL310 L2 cache controller and the four on-chip UARTs.

The peripheral clock (APB) runs at 100, 150 or 170 MHz depending on the
boot strap pins. Until there is a driver for the global control block
that reads the straps, model it as a fixed clock whose rate is provided
by the board.

The Securifi Almond+ is a touchscreen Wi-Fi router with 512 MiB of DDR3,
512 MiB of NAND flash, a QCA8337 switch, QCA9880 and AR9580 Wi-Fi and an
ASM1042 USB 3.0 controller behind the SoC PCIe root ports. For now,
describe the memory and the console UART, and reserve the top 64 MiB
of RAM which the vendor firmware hands to the packet engine queue
manager.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/boot/dts/Makefile                    |   1 +
 arch/arm/boot/dts/cortina/Makefile            |   3 +
 .../cortina/cs7542-securifi-almondplus.dts    |  46 +++++++
 arch/arm/boot/dts/cortina/cs7542.dtsi         | 127 ++++++++++++++++++
 4 files changed, 177 insertions(+)
 create mode 100644 arch/arm/boot/dts/cortina/Makefile
 create mode 100644 arch/arm/boot/dts/cortina/cs7542-securifi-almondplus.dts
 create mode 100644 arch/arm/boot/dts/cortina/cs7542.dtsi

diff --git a/arch/arm/boot/dts/Makefile b/arch/arm/boot/dts/Makefile
index 28fba538d552..cf4433001dda 100644
--- a/arch/arm/boot/dts/Makefile
+++ b/arch/arm/boot/dts/Makefile
@@ -12,6 +12,7 @@ subdir-y += broadcom
 subdir-y += calxeda
 subdir-y += cirrus
 subdir-y += cnxt
+subdir-y += cortina
 subdir-y += gemini
 subdir-y += hisilicon
 subdir-y += hpe
diff --git a/arch/arm/boot/dts/cortina/Makefile b/arch/arm/boot/dts/cortina/Makefile
new file mode 100644
index 000000000000..93be6c9aedfb
--- /dev/null
+++ b/arch/arm/boot/dts/cortina/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0
+dtb-$(CONFIG_ARCH_CORTINA_ACCESS) += \
+	cs7542-securifi-almondplus.dtb
diff --git a/arch/arm/boot/dts/cortina/cs7542-securifi-almondplus.dts b/arch/arm/boot/dts/cortina/cs7542-securifi-almondplus.dts
new file mode 100644
index 000000000000..e3152fd1dbf4
--- /dev/null
+++ b/arch/arm/boot/dts/cortina/cs7542-securifi-almondplus.dts
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: (GPL-2.0-or-later OR MIT)
+/*
+ * Device Tree Source for the Securifi Almond+ router
+ */
+
+/dts-v1/;
+
+#include "cs7542.dtsi"
+
+/ {
+	model = "Securifi Almond+";
+	compatible = "securifi,almondplus", "cortina,cs7542";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x20000000>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		/* Reserved for the packet engine queue manager */
+		qm-buffer@1c000000 {
+			reg = <0x1c000000 0x4000000>;
+			no-map;
+		};
+	};
+};
+
+&apb_clk {
+	clock-frequency = <150000000>;
+};
+
+&uart0 {
+	status = "okay";
+};
diff --git a/arch/arm/boot/dts/cortina/cs7542.dtsi b/arch/arm/boot/dts/cortina/cs7542.dtsi
new file mode 100644
index 000000000000..29b0b7da8667
--- /dev/null
+++ b/arch/arm/boot/dts/cortina/cs7542.dtsi
@@ -0,0 +1,127 @@
+// SPDX-License-Identifier: (GPL-2.0-or-later OR MIT)
+/*
+ * Device Tree Source for the Cortina Systems CS7542 SoC
+ */
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+	interrupt-parent = <&gic>;
+
+	/* Rate is selected by the boot strap pins, set by the board */
+	apb_clk: clock-apb {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-output-names = "apb";
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu@0 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a9";
+			reg = <0>;
+			next-level-cache = <&l2>;
+		};
+
+		cpu@1 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a9";
+			reg = <1>;
+			enable-method = "cortina,cs7542-smp";
+			cpu-release-addr = <0 0xf00000b8>;
+			next-level-cache = <&l2>;
+		};
+	};
+
+	soc {
+		compatible = "simple-bus";
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		uart0: serial@f0070110 {
+			compatible = "cortina,cs7542-uart";
+			reg = <0xf0070110 0x30>;
+			interrupts = <GIC_SPI 6 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&apb_clk>;
+
+			status = "disabled";
+		};
+
+		uart1: serial@f0070140 {
+			compatible = "cortina,cs7542-uart";
+			reg = <0xf0070140 0x30>;
+			interrupts = <GIC_SPI 7 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&apb_clk>;
+
+			status = "disabled";
+		};
+
+		uart2: serial@f0070170 {
+			compatible = "cortina,cs7542-uart";
+			reg = <0xf0070170 0x30>;
+			interrupts = <GIC_SPI 8 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&apb_clk>;
+
+			status = "disabled";
+		};
+
+		uart3: serial@f00701a0 {
+			compatible = "cortina,cs7542-uart";
+			reg = <0xf00701a0 0x30>;
+			interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&apb_clk>;
+
+			status = "disabled";
+		};
+
+		l2: cache-controller@f5010000 {
+			compatible = "arm,pl310-cache";
+			reg = <0xf5010000 0x1000>;
+			cache-unified;
+			cache-level = <2>;
+			arm,shared-override;
+			arm,tag-latency = <1 1 1>;
+			arm,data-latency = <1 1 2>;
+		};
+
+		scu@f8000000 {
+			compatible = "arm,cortex-a9-scu";
+			reg = <0xf8000000 0x100>;
+		};
+
+		timer@f8000200 {
+			compatible = "arm,cortex-a9-global-timer";
+			reg = <0xf8000200 0x20>;
+			interrupts = <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(2) | IRQ_TYPE_EDGE_RISING)>;
+			clocks = <&apb_clk>;
+		};
+
+		timer@f8000600 {
+			compatible = "arm,cortex-a9-twd-timer";
+			reg = <0xf8000600 0x20>;
+			interrupts = <GIC_PPI 13 (GIC_CPU_MASK_SIMPLE(2) | IRQ_TYPE_EDGE_RISING)>;
+			clocks = <&apb_clk>;
+		};
+
+		watchdog@f8000620 {
+			compatible = "arm,cortex-a9-twd-wdt";
+			reg = <0xf8000620 0x20>;
+			interrupts = <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(2) | IRQ_TYPE_EDGE_RISING)>;
+			clocks = <&apb_clk>;
+		};
+
+		gic: interrupt-controller@f8001000 {
+			compatible = "arm,cortex-a9-gic";
+			reg = <0xf8001000 0x1000>,
+			      <0xf8000100 0x100>;
+			#interrupt-cells = <3>;
+			interrupt-controller;
+		};
+	};
+};
