Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655036;
	b=TWl6fIJqAr8R1Brj9KfUYijccw8ExkdzQ9GDkERDuXeT1tPcDwj2GS0B7dUGu4pw5UZI
	 EFp8svk8TYpZcmfJ0M07ZpRLjCRV2pQcIFuCZ6uIiGbOmlYwTZcrDC3AQ7uCDgdzReGJU
	 JnIp+4fx0gulaf4RtHlMjijPyrLQnmvLTWidrQY9Md7mosjWAlKK10UKewDr1hENepDbT
	 OEk3+SecBSY9tDWZU2m+pX7OmxDd6J+asNyHnj604+xJKRrYBEBVoWUTALzyKDul5h9+3
	 62vA+jcdnyGDvVf9c5m9xQPSIt0e760LzxlX43QX8ytRrxfOe4rLh/3K/0fC61Hk9PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655036;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KyF/9kmRBrsU1XWSAnqbKjN4Ahb0LdkUETK+/fYrFLg=;
	b=YY8moW/QwOpyzDgVcy3/Ru2DcS8K9ChFPvif6S5+5QbcOq8gr4OTrRPBgc9s9CAvZz6M
	 zrSF1oGqpvF1NdLae+WPtNtuUJOG9IcBIugK9N9oPryOm5abqmYoEXcAcg78e6fNGvEz7
	 l6fkdB7oewegrjdnosudIX6Lm3glAJ3MWFMB4F0UhsY9fPGEuZ6k8tRSfL2JHELv89mrq
	 YZDDgmJ8XIcP8nq153WwjeM/HDhMuPkvdAIWpAOj/Hw5dTlEWhoBPeBIzQbIfYcz/Fnas
	 9JkEclymjbVQYWBjOAaUG3Ny/4VmIi9a0yI5J0e+aBMM3kJ0wjtaJnrxEoMIkM1iRvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DBD606A332;
	Mon,  7 Dec 2026 14:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DBD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xaYRz-000000007x6-1cHD;
	Mon, 07 Dec 2026 14:50:31 +0000
Date: Mon, 7 Dec 2026 14:50:28 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>, Krzysztof Kozlowski <krzk@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v2 2/5] dt-bindings: timer: Convert intel,ce4100-hpet to DT
 schema
Message-ID: <090f61200e72ed91d3fd908f0a7ef7bb57397c2d.1796654085.git.daniel@makrotopia.org>
References: <cover.1796654085.git.daniel@makrotopia.org>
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
In-Reply-To: <cover.1796654085.git.daniel@makrotopia.org>

Convert the binding of the HPET found in device tree described Intel
SoCs to DT schema, so that device trees using it can be validated. The
reg property, which the kernel reads to find the timer, becomes
required.

Sebastian Andrzej Siewior, who added the device tree support of x86
and the CE4100 device tree, is listed as maintainer of the schema,
and the schema is added to the x86 HPET entry of MAINTAINERS.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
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
index 82073ff639b21..d24d4b983aa37 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12253,6 +12253,7 @@ F:	include/uapi/linux/hpet.h
 
 HPET:	x86
 S:	Orphan
+F:	Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml
 F:	arch/x86/include/asm/hpet.h
 F:	arch/x86/kernel/hpet.c
 
-- 
2.56.1
