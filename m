Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472005;
	b=4Nbt08Au5OrnevgU6Q6RifkWHWQkdzXH8A1JcYJ4serQLDLzzP1bDPCN/rV8QsSBgJL0
	 yx9+dTFexMJ2tj8O+xngks7TvTiQxRMZPZAkYUCYkbr4p3tM17nhL0O2INvP62eEiMtkF
	 l7ePPsy1z+ps6XqAgKk40wzWdFEw5ic6qfYLImzeLEBm0GlRhkhIym6xWi9K5bG7DP7bZ
	 wpFoplGcG6E+w7C0Nl6GlPStSg7SJDn96ZRNRbRAw0LH8RjOmfud93DMtBZfzy6X/t3NP
	 9WZ9hbNGps2jACOTaOW4ZrKDALAIE27NnhUV43UdDiaRZHSo8SjlfuYug5XGFuFXoLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472005;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vtG+hTeCXjmYZRok2FfONvdGBKBA+Idqg/08WgONOak=;
	b=l6m5+uFn5N2/Up8fchyge2kILMb+Lpyl0U52t7bjXJGwBAFQvGqYsMAg8A+q3+IMV/Qz
	 EuTZjJ1FmODE+5mO4KTwjQz66JhycraTDZ+0K2pBrC1gDhcOQ0iKgQ3OvVdegIwCkMgXM
	 EWpcKgVs1vszMpL4xZxjU4N7mGHn9+qMlfWJJjsOWHPwfQzJOvu68jO4JOKW5ljrpZVyC
	 b7/L/cwCiv2tKfMFb1DxvqQSfVCByABoXJ/uMj0cn5PpaJaO3zAsQbkrR960T0b+qvvnt
	 dV4hikV0e4ImugzRMF7Guye4gUoj/dlbxPgzW+gbosaLn897XqDo3H2BEzE0N/U+W6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAD5606A31D;
	Thu, 17 Dec 2026 01:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EAD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xdyyu-000000008U2-1o07;
	Thu, 17 Dec 2026 01:46:40 +0000
Date: Thu, 17 Dec 2026 01:46:37 +0000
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
Subject: [PATCH v3 5/7] dt-bindings: x86: Document MaxLinear Lightning
 Mountain
Message-ID: <7161c8f27b200d0121bda0c96f2a925a46603dce.1797469863.git.daniel@makrotopia.org>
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

The MaxLinear (formerly Intel) Lightning Mountain SoCs are x86 based
network processors without ACPI, their boot loader passes a device tree
to the kernel.

Document the root node compatibles of the URX641 SoC and of the
MxL25641-HDK-6 reference board built around it.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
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
+          - const: maxlinear,urx641
+          - const: intel,lgm
+
+additionalProperties: true
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 5f36482e1606a..d38a0574dedd9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16615,6 +16615,11 @@ S:	Supported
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
