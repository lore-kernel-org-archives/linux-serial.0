Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642486;
	b=hvs56ytZ8wYS1VDApHzVIAScsOb7ByFq94nUGhxcf8WOuipxmb8Hmy5WGK2KYxDorkHv
	 69j8iGtjW68Hc5win7yolnukNsjtOShEDZIAeUeMT/aZ2yUsHgcbHpkFTyv8WYOpeJtzE
	 DAM7KdwLCc386oAVP0NYIg2Sk77HZjoMvmPMkGj7buSGqL6zAMFirM6HNIYQEjdCiTD47
	 F2jtZnk40/FBi+hf1qrBfm6eGIwOdNcrtr8bn9Oi6c/oJ5+9/Opyal/gHaC0D8fR1DhRh
	 hbniVESaHpMM/D238hJeymfkcMm9VtCJNc0/nm0q1SJlDReBkN1Q/CGksSunEWsEyPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642486;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VbK2WRKHPu21NO6zb3rfiqjkBK0N0N2oFSFSCZyxXik=;
	b=ImPZqasuvQtcNg5FEfDtCfrnufnElvaRlvCKuL8wNXXTDVoFH1DcqOY7bsTmapQgC76e
	 Ou4ypvDNj/9xaw/LXs9GWIjm694B+kXryqAiq/03UVJWKMCM0eRKv/t8LRkyjKbBNYibR
	 hqmpYvz0fjdwcIXuJpg2/DIj+UFdaG/7lll41gp6ioS9Nuu5vmMRrTPzR/Qwqn+UltY05
	 PbalgDJuLOMtQtbgI2ARtuSLO5sIz92Ktm1NX7MdAvlaP6pbh3OvOaVBCjeyndnjx3Nuo
	 Fk4Ri7biJVowPuMSjps87XUr+n6zDT8inZ+HaZvHFjnpHF17fS9Q8qfETrcOmHoi/Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903D8606A339;
	Sat, 19 Dec 2026 01:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 903D8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xehDT-000000002uW-42CM;
	Sat, 19 Dec 2026 01:08:02 +0000
Date: Sat, 19 Dec 2026 01:07:58 +0000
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
Subject: [PATCH v4 1/7] dt-bindings: serial: lantiq,asc: Add Lightning
 Mountain
Message-ID: <874c255973e6c433a51240379b6016b24914be2b.1797641956.git.daniel@makrotopia.org>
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

The ASC of the Intel (now MaxLinear) Lightning Mountain SoC is matched
by the driver as "intel,lgm-asc". It signals TX, RX and errors through a
single interrupt and takes its frequency and gate clocks from the CGU.

Add the compatible, describe its single interrupt and require the
clocks for it.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
v4: no changes
v3: no changes
v2:
 - clocks and clock-names before interrupts in the example, following
   dts-coding-style.rst (found by Sashiko AI review)
v1: https://lore.kernel.org/all/86ca83a8bf7adaa37e2f2cd8eaabb00739714a5a.1796234065.git.daniel@makrotopia.org/

 .../bindings/serial/lantiq,asc.yaml           | 46 +++++++++++++++----
 1 file changed, 38 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/serial/lantiq,asc.yaml b/Documentation/devicetree/bindings/serial/lantiq,asc.yaml
index 96e8c79cb0478..03e883b74bc23 100644
--- a/Documentation/devicetree/bindings/serial/lantiq,asc.yaml
+++ b/Documentation/devicetree/bindings/serial/lantiq,asc.yaml
@@ -10,21 +10,18 @@ maintainers:
   - John Crispin <john@phrozen.org>
   - Songjun Wu <songjun.wu@linux.intel.com>
 
-allOf:
-  - $ref: /schemas/serial/serial.yaml#
-
 properties:
   compatible:
-    const: lantiq,asc
+    enum:
+      - intel,lgm-asc
+      - lantiq,asc
 
   reg:
     maxItems: 1
 
   interrupts:
-    items:
-      - description: TX interrupt
-      - description: RX interrupt
-      - description: Error interrupt
+    minItems: 1
+    maxItems: 3
 
   clocks:
     items:
@@ -41,6 +38,29 @@ required:
   - reg
   - interrupts
 
+allOf:
+  - $ref: /schemas/serial/serial.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: intel,lgm-asc
+    then:
+      properties:
+        interrupts:
+          items:
+            - description: Combined TX, RX and error interrupt
+      required:
+        - clocks
+        - clock-names
+    else:
+      properties:
+        interrupts:
+          items:
+            - description: TX interrupt
+            - description: RX interrupt
+            - description: Error interrupt
+
 unevaluatedProperties: false
 
 examples:
@@ -54,3 +74,13 @@ examples:
                      <GIC_SHARED 105 IRQ_TYPE_LEVEL_HIGH>,
                      <GIC_SHARED 106 IRQ_TYPE_LEVEL_HIGH>;
     };
+  - |
+    #include <dt-bindings/clock/intel,lgm-clk.h>
+
+    serial@e0a00000 {
+        compatible = "intel,lgm-asc";
+        reg = <0xe0a00000 0x1000>;
+        clocks = <&cgu0 LGM_CLK_NOC4>, <&cgu0 LGM_GCLK_ASC0>;
+        clock-names = "freq", "asc";
+        interrupts = <128 1>;
+    };
-- 
2.56.1
