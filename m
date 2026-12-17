Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471967;
	b=oS2RkQ+S1h/foP7RParXYr5Se1IGjNExa84YSFFLmGYv0LT4Yb7fSC3TwaQAu2MZITae
	 lOrWVs26cWLlMkXmaIoIC751Gpn025zyNa+lUQTwUT8rQk3bB+oBo1ahH6/AuDK7Ftnnx
	 TKRQPZOBVdFI+WsF+bVCb9nGclqbVSfwswoFuSZIZPJTpxTCDNdKQ3KKXrZVpUexDC6+J
	 QoY++i12TMxRTd+a3XsM9rdg5hvKI0/MqpdvdxsBuZWu0yb/6t/YCGI3hZOXYZEhkIEar
	 lN6F4Ng5qlnqHbxHHQFgkuyeDA7nMniiwFvUo6+lmQ6mdQ4OCNzPYvrtGuC9Ox6Rd+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471967;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t9AKW6XfZcen70bUQRReHQZ5m5xTt5obyhwIrgpZ2VA=;
	b=Nxv6IyXY1IDLboONwQKCOEUrCx9PGBsbK4auKEAmj9TDFb4rCsASn947wVHAtwrXGsgn
	 GHiql3HQYDDEB71lM+WoKVaPm/Rgcbk5z66f1gQBKo4UlPRfruenweYxESGqiWjBAEAIj
	 mItIDr8PQf1w2E6J+qCbfbV4CAek7hk4HUkq/UxxjWjahAxBRouMIoNmKQmebVx5EtMof
	 Q9orUQKLVeQH6G1mHRK5z0M6qesm64m1B8WlVAnGz6Q51ee7l2dqMGP0oSu9JTNjQ/wGo
	 kPKX0VDIo7KAAQMgck6iW8Y/EKgAk7VnHCyC690Rk9hvBFJ6t8FnRrdc+7kTWaFqf4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8778606A31D;
	Thu, 17 Dec 2026 01:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8778606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xdyyH-000000008PX-0b3T;
	Thu, 17 Dec 2026 01:46:01 +0000
Date: Thu, 17 Dec 2026 01:45:58 +0000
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
Subject: [PATCH v3 1/7] dt-bindings: serial: lantiq,asc: Add Lightning
 Mountain
Message-ID: <3ca588bdee5e191373e216430165fe74e5a4c888.1797469863.git.daniel@makrotopia.org>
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

The ASC of the Intel (now MaxLinear) Lightning Mountain SoC is matched
by the driver as "intel,lgm-asc". It signals TX, RX and errors through a
single interrupt and takes its frequency and gate clocks from the CGU.

Add the compatible, describe its single interrupt and require the
clocks for it.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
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
