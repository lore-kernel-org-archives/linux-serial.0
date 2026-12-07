Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655047;
	b=hMIvpRdiYOR3Wmnhfzw6UpaIydWC953xDxNiO9xVbNjf0Rne88gCWFUFzfN7uVaGAZ9b
	 fUB+2p7hE+JFEO80cOwR2/ZZF8VGFeX+Ok0lMGiA5L0PXatNXJ6Kkkztvqjsji77FZvYo
	 DziGA0gju/2pD2DtUW+c7IRwAAaQwPGxwVcxnxbVD73lgmbn5EkbUazuzOFD/0syhw4B4
	 wTAMLGFJIAu0/D3akDGcPLvYACQrri5O2TKJoSUZsQah5gPWFCj/Z97I7orWcbKUeAdQ5
	 yNvEI4KOOP5b2a5mQBkCGRkh/FxLssXP83EiCVvdSoJJbRHIFuZK2fdA1FJaO+o0Kyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655047;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qAwLvOcYuZFMDJ5I0xP8OzL7OZ56XRlSpv8+kKX3ak8=;
	b=ZqMaCBl4Pv2Gu+9aP6+h4t9tC8Jr7hSvKmoOoFVs8D2ZVus1x8PMLTigQ777VuzVT1kJ
	 gkjWWuCIw1AH62HDLH7Z0onKWGBvf3dgVPe8zGQckUNkrpltS/YcMbtpXirnoyQ2nLX89
	 yyVu8WX2E8g4nvC+9l6Ijthq2jDFllypd8ZQnEvsICrFc7/bv9EviXhXPq0ERBpXUuUWk
	 zx5UD6OkViJI972IEoi5IEpOiFMyMAxHocoeROcFKRQlwzvrjvq+lTr/x4mgbTiRLciD2
	 yrzgu/jGMH55ESQsIkOz62gVU0zmL+PCJd3KCetu2WcMcbURGmaDAZUyiDg59EZCUiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2F9606A33A;
	Mon,  7 Dec 2026 14:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D2F9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xaYSA-000000007xm-1TKq;
	Mon, 07 Dec 2026 14:50:42 +0000
Date: Mon, 7 Dec 2026 14:50:39 +0000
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
Subject: [PATCH v2 3/5] dt-bindings: x86: Document MaxLinear Lightning
 Mountain
Message-ID: <159bb135295a1b6f004ba81067d20d4ff19b5b9c.1796654085.git.daniel@makrotopia.org>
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

The MaxLinear (formerly Intel) Lightning Mountain SoCs are x86 based
network processors without ACPI, their boot loader passes a device tree
to the kernel.

Document the root node compatibles of the URX641 SoC and of the
MxL25641-HDK-6 reference board built around it.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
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
index d24d4b983aa37..0366c548f154e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16611,6 +16611,11 @@ S:	Supported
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
