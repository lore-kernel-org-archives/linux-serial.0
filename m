Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642517;
	b=0miBmhSjt1d2p4g4thOytqu88joFgT+chtx89vx+3H2+tNyra28rx5tflTHEkkPip+4I
	 ZTTlVP3Kdj3ZjzWKTpDitHuadVz8jIGr1Xk6Rkjiam69QA5A9Ywc8ox9UhHozngjrImkW
	 1+0NLpQWmBvixRwOlJwukFrwhhp8B8FLPtSDSYwGAANmuUU7nw8qARXkjrFKvlyPHFnlo
	 ok2/53ftJ14Dg8piH+2y5deL7Ttf81abpEcVxCr+7JaiiscgflWUJxM5Z+Yfw54QDBfP/
	 92gx7KxZ/S4ZLbc9QGMqsHaM76iPngxFDS9rGXZqam3zMd1L4rErpxeAdmxwjHQQh9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642517;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZgKBHOS0wxF1ZHaeppgNeZ39QRujz8T1Jls1MXUxzVs=;
	b=4kSAsoU84+wQCb90aqbALAURPVbeR6EaX0zPsQUtiyAamIP+pzI3YA02FzNEUYymKiAR
	 y37ninPvLaf/yQViRYrwElR8CYcP3wqwgb45UdskK7h78bhVlb1qdUiIuwV/MRTGsrLJR
	 jvb27XdKZmlQwUpiWSHnpf9gvrJktZlyu5Fb0SGt1GDqdRxtwiBaxnyQtSm9O/hiNTpFx
	 ZE76WXMNgKevwZ+fzfdBTmErpqUyC4rF7zhWbJ3zzLgaEUOBVmts73P+TD05r+rQvG5i7
	 Gd+pcOFZjeJuXzf+E31Xzn/kZHm1axJ+T0Ouj4GIo2R/jzCPvQKEQGTfr9jvrmhpcOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9121606A32D;
	Sat, 19 Dec 2026 01:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9121606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xehDy-000000002yD-1Iwa;
	Sat, 19 Dec 2026 01:08:32 +0000
Date: Sat, 19 Dec 2026 01:08:29 +0000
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
Subject: [PATCH v4 5/7] dt-bindings: x86: Document MaxLinear Lightning
 Mountain
Message-ID: <26b71eac627ff537e59520a1290d3f65dcde05eb.1797641956.git.daniel@makrotopia.org>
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

The MaxLinear (formerly Intel) Lightning Mountain SoCs are x86 based
network processors without ACPI, their boot loader passes a device tree
to the kernel.

Document the root node compatibles of the MxL25641 SoC and of the
MxL25641-HDK-6 reference board built around it.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
v4: use MxL25641 which is the official product name instead of URX641
v3: no changes
v2: no changes
v1: https://lore.kernel.org/all/199d8843c2d9fa3e3c59f0e6f299ea12ddd22e88.1796234065.git.daniel@makrotopia.org/

 .../devicetree/bindings/x86/maxlinear.yaml    | 29 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++++
 2 files changed, 34 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/x86/maxlinear.yaml

diff --git a/Documentation/devicetree/bindings/x86/maxlinear.yaml b/Documentation/devicetree/bindings/x86/maxlinear.yaml
new file mode 100644
index 0000000000000..7031ac1cdbff2
--- /dev/null
+++ b/Documentation/devicetree/bindings/x86/maxlinear.yaml
@@ -0,0 +1,29 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/x86/maxlinear.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MaxLinear Lightning Mountain SoC based Platforms
+
+maintainers:
+  - Daniel Golle <daniel@makrotopia.org>
+
+description:
+  Boards with a SoC of the x86 based MaxLinear (formerly Intel) Lightning
+  Mountain family shall have the following properties.
+
+properties:
+  $nodename:
+    const: '/'
+  compatible:
+    oneOf:
+      - items:
+          - enum:
+              - maxlinear,mxl25641-hdk-6
+          - const: maxlinear,mxl25641
+          - const: intel,lgm
+
+additionalProperties: true
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 49fbc91a1c1dd..46cfaea4c3873 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16623,6 +16623,11 @@ S:	Supported
 F:	drivers/net/phy/mxl-86110.c
 F:	drivers/net/phy/mxl-gpy.c
 
+MAXLINEAR LIGHTNING MOUNTAIN SOC SUPPORT
+M:	Daniel Golle <daniel@makrotopia.org>
+S:	Maintained
+F:	Documentation/devicetree/bindings/x86/maxlinear.yaml
+
 MAXLINEAR MXL862XX SWITCH DRIVER
 M:	Daniel Golle <daniel@makrotopia.org>
 L:	netdev@vger.kernel.org
-- 
2.56.1
