Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655022;
	b=2teurePa4khKGI36FVKri2JpkwHh9JqQ7cPwwJvazaETcxlLmVoRlxLMDVoyWlldb0sd
	 5iK63K1L0GJN97EReRQwNHbn3EMnfoPcOfU47Hwr5rEzxwvjvKtUZHZ7PabdseE4cxzq4
	 UuPMzJG3edu/hGIgHCxt0otGW9DjQPL32A99CP/Uc570f8v74AKI1jrwZWyfeuE2tQsFO
	 83jz94fVZt+/SgJxYW7pcEZpmnLKAvlG8rHWBSfrHVLDEfJTfH3OBHgW1nDHmFEi4R9Lt
	 tOOvYppQw6UMLZ2/bzJzBPl240f3cMwy9wO7WpQ06/PTGl+e6FHWOaoVWi1nd0a/unw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655022;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1TsIgU1mM68/JhQxA5atHL7M2q2tdI3TqRwf8AccbPA=;
	b=eerU46vdwdwZ3UFcGrbM0tgYA7IyetO0p6KZHHz5aHsIH0mh6KVTjiTaCo35MOrRm2YI
	 dEjqUf3YF3ZY7y43VZgbJ1S++YpiJVz3JHMDt2rfUcaS6/RR42yxFEeAU/YgyKXfCEOQg
	 mRfOFc2jXFGwNmYCDe5QQ18MopF2NtovjaYK4Xk5GSB/oa+qc5Nk9PPuElPhhLwKxQCRg
	 jkCrmP/ewINkehhxnrZUKPTrJhDWs8tSboxRsRc8/z6Lfl8AAo2uNngAS+PB2sbcEbaSD
	 IL6idA+bXMNj4djBucQbZb8hxMvZjwcaU3yVVh0tyqnDC2FofEGY+t8JKPLijlBGaNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E021A606A321;
	Mon,  7 Dec 2026 14:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E021A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xaYRh-000000007wO-42hD;
	Mon, 07 Dec 2026 14:50:14 +0000
Date: Mon, 7 Dec 2026 14:50:10 +0000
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
Subject: [PATCH v2 1/5] dt-bindings: serial: lantiq,asc: Add Lightning
 Mountain
Message-ID: <20a282c2b349b7fff8e224c24b01161d3025dacb.1796654085.git.daniel@makrotopia.org>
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

The ASC of the Intel (now MaxLinear) Lightning Mountain SoC is matched
by the driver as "intel,lgm-asc". It signals TX, RX and errors through a
single interrupt and takes its frequency and gate clocks from the CGU.

Add the compatible, describe its single interrupt and require the
clocks for it.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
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
