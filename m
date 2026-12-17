Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472059;
	b=13S2mIeQD8gpbmdH2h6PrDLzEVQgSp3MN4wtN0GF86Jo+jVW7jOFDTlGIshT89Xw77LO
	 A91MpnHSvtu7OxPyYCx+UTU6fDI0h/HMoAwZdQAJIuPK23P8JdynPw6dDqqMc97R/vrHI
	 /B6jBppGgMiABFtdiftgPx1m7o9cXdBdI3WeVEzH9HGi8MhRCFTzVAibzQQ2A4rg8hvWu
	 zZ8/3lGgSzL0jhTF2Or0qa/SioTs4MsBO37iE73D+Z9oFPdCH+t09oCVMuWyRRSwHM9Sw
	 Q3qB6wDSgoCI0K2vT2ACqlJn4EQEZO5WNtpn06VQyHHAiaEmkgdVqcWjXhyOEceQJgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472059;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HplHinnDw4zFgWzWuTojUUr6NnBJrK4J87Bmp8OmlP8=;
	b=q3CzCdEEtBJvwvzxo12Q5QsBzSt/zWN4FtaUa3tBNcNoAOaRzSJ/2HZ6sSZpqaO7rVJ6
	 OsNV74ZxEn6A/zBbDTbvUkpWCjejweFve5LSLEYKogcSH4gS0glXNIqlk6DlYY7GkAnzT
	 FzR+c7pwjNydll/EvkjPCLRBXTUwc+g1qCjnUFO9aXZrXv6CO/9CrQvQ7UbOui/0n9mpZ
	 2RiUbD3RMByRdhiThtLO/iqHf4ivo4/XxtEQZ816BDn9bq1ueE0/feKauAy/D+j1GsoMs
	 fJVAf0Fjh9h82eAnfN4S8X5qU4ptJ+6MZQAETzt/kjqqyIiCVMWc0r26RcrQJPPYShw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F786606A32C;
	Thu, 17 Dec 2026 01:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F786606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xdyzl-000000008WF-2VTU;
	Thu, 17 Dec 2026 01:47:33 +0000
Date: Thu, 17 Dec 2026 01:47:30 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Rahul Tanwar <rtanwar@maxlinear.com>,
	John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>, Krzysztof Kozlowski <krzk@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v3 7/7] x86/dts: Add MaxLinear MxL25641-HDK-6 board
Message-ID: <dc415c474bff756e1814429949d0fe990e2a71a1.1797469863.git.daniel@makrotopia.org>
References: <cover.1797469863.git.daniel@makrotopia.org>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797469863.git.daniel@makrotopia.org>

Add device trees for the Lightning Mountain SoC family, its two-core
member URX641 and the MxL25641-HDK-6 reference board. They describe
what is needed to reach a shell on the serial console: the CPUs, the
local and I/O APIC, the HPET, the clock and reset controllers and the
ASC UART.

The device trees are placed in arch/x86/boot/dts, where the dtbs,
dtbs_check and dtbs_install targets of the top level Makefile find
them.

The e820 map of the vendor boot loader reports RAM above 4 GiB which
the board lacks, so mem=4G has to be passed on the kernel command line.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v3:
 - SoC-specific compatibles for the I/O APIC, the HPET and the
   local APIC, which fall back to the ce4100 ones (Conor Dooley)
v2:
 - clocks and clock-names before interrupts in the ASC node, following
   dts-coding-style.rst (found by Sashiko AI review)
v1: https://lore.kernel.org/all/3e045651bcb25b2852aa8703e94fd55fb0ebec95.1796234065.git.daniel@makrotopia.org/

 MAINTAINERS                                   |  1 +
 arch/x86/boot/dts/Makefile                    |  2 +
 arch/x86/boot/dts/maxlinear/Makefile          |  2 +
 .../dts/maxlinear/lightning-mountain.dtsi     | 87 +++++++++++++++++++
 .../x86/boot/dts/maxlinear/mxl25641-hdk-6.dts | 26 ++++++
 arch/x86/boot/dts/maxlinear/urx641.dtsi       | 13 +++
 6 files changed, 131 insertions(+)
 create mode 100644 arch/x86/boot/dts/Makefile
 create mode 100644 arch/x86/boot/dts/maxlinear/Makefile
 create mode 100644 arch/x86/boot/dts/maxlinear/lightning-mountain.dtsi
 create mode 100644 arch/x86/boot/dts/maxlinear/mxl25641-hdk-6.dts
 create mode 100644 arch/x86/boot/dts/maxlinear/urx641.dtsi

diff --git a/MAINTAINERS b/MAINTAINERS
index d38a0574dedd9..1649fb3c0f17d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16619,6 +16619,7 @@ MAXLINEAR LIGHTNING MOUNTAIN SOC SUPPORT
 M:	Daniel Golle <daniel@makrotopia.org>
 S:	Maintained
 F:	Documentation/devicetree/bindings/x86/maxlinear.yaml
+F:	arch/x86/boot/dts/maxlinear/
 
 MAXLINEAR MXL862XX SWITCH DRIVER
 M:	Daniel Golle <daniel@makrotopia.org>
diff --git a/arch/x86/boot/dts/Makefile b/arch/x86/boot/dts/Makefile
new file mode 100644
index 0000000000000..d1ff013a06201
--- /dev/null
+++ b/arch/x86/boot/dts/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0
+subdir-y += maxlinear
diff --git a/arch/x86/boot/dts/maxlinear/Makefile b/arch/x86/boot/dts/maxlinear/Makefile
new file mode 100644
index 0000000000000..e4e8d079e4374
--- /dev/null
+++ b/arch/x86/boot/dts/maxlinear/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0
+dtb-$(CONFIG_X86_MAXLINEAR_LGM) += mxl25641-hdk-6.dtb
diff --git a/arch/x86/boot/dts/maxlinear/lightning-mountain.dtsi b/arch/x86/boot/dts/maxlinear/lightning-mountain.dtsi
new file mode 100644
index 0000000000000..258bf42b280fe
--- /dev/null
+++ b/arch/x86/boot/dts/maxlinear/lightning-mountain.dtsi
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Copyright (C) 2026 Daniel Golle <daniel@makrotopia.org>
+ */
+
+#include <dt-bindings/clock/intel,lgm-clk.h>
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu0: cpu@0 {
+			device_type = "cpu";
+			reg = <0x0>;
+		};
+
+		cpu1: cpu@2 {
+			device_type = "cpu";
+			reg = <0x2>;
+		};
+
+		cpu2: cpu@8 {
+			device_type = "cpu";
+			reg = <0x8>;
+		};
+
+		cpu3: cpu@a {
+			device_type = "cpu";
+			reg = <0xa>;
+		};
+	};
+
+	soc {
+		compatible = "simple-bus";
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		interrupt-parent = <&ioapic>;
+
+		rcu: reset-controller@e0000000 {
+			compatible = "intel,rcu-lgm";
+			reg = <0xe0000000 0x20000>;
+			#reset-cells = <2>;
+			intel,global-reset = <0x10 30>;
+		};
+
+		cgu: clock-controller@e0200000 {
+			compatible = "intel,cgu-lgm";
+			reg = <0xe0200000 0x33c>;
+			#clock-cells = <1>;
+		};
+
+		asc0: serial@e0a00000 {
+			compatible = "intel,lgm-asc";
+			reg = <0xe0a00000 0x1000>;
+			clocks = <&cgu LGM_CLK_NOC4>, <&cgu LGM_GCLK_ASC0>;
+			clock-names = "freq", "asc";
+			interrupts = <128 1>;
+
+			status = "disabled";
+		};
+
+		ioapic: interrupt-controller@fec00000 {
+			compatible = "intel,lgm-ioapic", "intel,ce4100-ioapic";
+			reg = <0xfec00000 0x1000>;
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+
+		hpet: timer@fed00000 {
+			compatible = "intel,lgm-hpet", "intel,ce4100-hpet";
+			reg = <0xfed00000 0x400>;
+		};
+
+		lapic: interrupt-controller@fee00000 {
+			compatible = "intel,lgm-lapic", "intel,ce4100-lapic";
+			reg = <0xfee00000 0x1000>;
+			interrupt-controller;
+			#interrupt-cells = <2>;
+			intel,virtual-wire-mode;
+		};
+	};
+};
diff --git a/arch/x86/boot/dts/maxlinear/mxl25641-hdk-6.dts b/arch/x86/boot/dts/maxlinear/mxl25641-hdk-6.dts
new file mode 100644
index 0000000000000..16be62aa28357
--- /dev/null
+++ b/arch/x86/boot/dts/maxlinear/mxl25641-hdk-6.dts
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Copyright (C) 2026 Daniel Golle <daniel@makrotopia.org>
+ */
+
+/dts-v1/;
+
+#include "urx641.dtsi"
+
+/ {
+	model = "MaxLinear MxL25641-HDK-6";
+	compatible = "maxlinear,mxl25641-hdk-6", "maxlinear,urx641",
+		     "intel,lgm";
+
+	aliases {
+		serial0 = &asc0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+};
+
+&asc0 {
+	status = "okay";
+};
diff --git a/arch/x86/boot/dts/maxlinear/urx641.dtsi b/arch/x86/boot/dts/maxlinear/urx641.dtsi
new file mode 100644
index 0000000000000..9897e1fdbc2d8
--- /dev/null
+++ b/arch/x86/boot/dts/maxlinear/urx641.dtsi
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Copyright (C) 2026 Daniel Golle <daniel@makrotopia.org>
+ */
+
+#include "lightning-mountain.dtsi"
+
+/ {
+	cpus {
+		/delete-node/ cpu@8;
+		/delete-node/ cpu@a;
+	};
+};
-- 
2.56.1
