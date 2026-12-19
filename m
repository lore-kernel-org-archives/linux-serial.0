Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642495;
	b=qvP40VVKxc8uIMlQZUM4dwduDaAm4hRRaCcpuSHTLbCFAmEOeZgu1srgqUTaxm1qYIm7
	 zX/elovtY3okj3pAkHy3FZd4Q2XsVjo/aZDyQ3R+zadMBITK7EVGZSqCVi5sTYc7x/QKA
	 UzemF51DG9r0SO3aXGW/JmzJXTDSg8CMddkouHVnRrCzXOfx1NLEHoDPZTPy4HR3V9GJs
	 /0zQpk/F7yQp0JvTAGfuJxPPt4YnxlBrs31cXcFYdalbgtfkWttQD777WclyaF+69xCiO
	 hHFWzsXBTeMmV37ISQLMFWUdSrSsbx4A6RlYfqGpFP03Jrbhevq00GC47KIPqfes9LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642495;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SnJgZxuJtYl972h9UfGzYuk2YiG+GGmrZn7DnJYnqJ4=;
	b=zOFrcBiDPxHmscdx/+LVXN0mNM1qf+upJYvGIJxp6+YQlxNVI3qnf7fkZB/UUvXT3O6Z
	 bk2UG1S/IXOs2o7GkVqIjmDMZkgVu65JsGPJlG94pxGTrEG1uCJ0YgTa1J5VGzIaZ51e+
	 BfwqFsR2EH0hnNpaJCNQ83eLyypHnAijoUUK4uobsE9AToFy94QJxqVHckzxXygMXEKmR
	 LNxZy99aDc5M5mLPJlVeaeFCWkFomO69rj3qQZ2DX+1mHJJkUoEg8X7LRPbCBoYYa2sBh
	 QEudpUSIs77quon1E4jWXOcpFJBKEGlrLUcSS2+qkwG0nG1sU51JNx+kQfYiB4DEGrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B602A606A333;
	Sat, 19 Dec 2026 01:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B602A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xehDb-000000002uu-1ckz;
	Sat, 19 Dec 2026 01:08:09 +0000
Date: Sat, 19 Dec 2026 01:08:06 +0000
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
Subject: [PATCH v4 2/7] dt-bindings: timer: Convert intel,ce4100-hpet to DT
 schema
Message-ID: <8bfc96ddd3470e44b5feb717e5088240c769d2b4.1797641956.git.daniel@makrotopia.org>
References: <cover.1797641956.git.daniel@makrotopia.org>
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
In-Reply-To: <cover.1797641956.git.daniel@makrotopia.org>

Convert the binding of the HPET found in device tree described Intel
SoCs to DT schema, so that device trees using it can be validated. The
reg property, which the kernel reads to find the timer, becomes
required.

Sebastian Andrzej Siewior, who added the device tree support of x86
and the CE4100 device tree, is listed as maintainer of the schema,
and the schema is added to the x86 HPET entry of MAINTAINERS.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
v4: no changes
v3: no changes
v2:
 - Sebastian Andrzej Siewior as maintainer of the schema in place of
   me, as I have no CE4100 hardware
 - schema added to the HPET: x86 entry of MAINTAINERS
v1: https://lore.kernel.org/all/1f0ed22909f5051d243b02678e5ebc047e7119ae.1796234065.git.daniel@makrotopia.org/

 .../bindings/timer/intel,ce4100-hpet.yaml     | 37 +++++++++++++++++++
 .../devicetree/bindings/x86/timer.txt         |  6 ---
 MAINTAINERS                                   |  1 +
 3 files changed, 38 insertions(+), 6 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml
 delete mode 100644 Documentation/devicetree/bindings/x86/timer.txt

diff --git a/Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml b/Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml
new file mode 100644
index 0000000000000..38e5b93c0ed79
--- /dev/null
+++ b/Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml
@@ -0,0 +1,37 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/timer/intel,ce4100-hpet.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Intel High Precision Event Timer (HPET)
+
+maintainers:
+  - Sebastian Andrzej Siewior <bigeasy@linutronix.de>
+
+description:
+  The HPET of Intel SoCs which are described by a device tree. Like other
+  generic devices of these SoCs it carries the ce4100 name in its compatible
+  because it first appeared in the CE4100 SoC.
+
+properties:
+  compatible:
+    const: intel,ce4100-hpet
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    timer@fed00000 {
+        compatible = "intel,ce4100-hpet";
+        reg = <0xfed00000 0x200>;
+    };
+
+...
diff --git a/Documentation/devicetree/bindings/x86/timer.txt b/Documentation/devicetree/bindings/x86/timer.txt
deleted file mode 100644
index c688af58e3bdb..0000000000000
--- a/Documentation/devicetree/bindings/x86/timer.txt
+++ /dev/null
@@ -1,6 +0,0 @@
-Timers
-------
-
-* High Precision Event Timer (HPET)
-  Required property:
-     compatible = "intel,ce4100-hpet";
diff --git a/MAINTAINERS b/MAINTAINERS
index cb14984324448..49fbc91a1c1dd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12260,6 +12260,7 @@ F:	include/uapi/linux/hpet.h
 
 HPET:	x86
 S:	Orphan
+F:	Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml
 F:	arch/x86/include/asm/hpet.h
 F:	arch/x86/kernel/hpet.c
 
-- 
2.56.1
