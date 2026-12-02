Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245049;
	b=M8YbyK04LdujdGcGfLdNHODvzOBFoJunF+uT+4FslfbM8rLPfvXVpBghUfvqoIjzi2DU
	 S4InzXfFoD+eTYRM9QN5siudYxuwYYPRLTzNgTIOPhiItsm6EUhGW8/wxOnvxLomlASES
	 OAlLO5ZN52tJkm+dhaLb0DsPmswSsW7EU7dQnVC+a5B0Z//42roHitNF9C0X3tffh3k85
	 pFrYhfIWusrd3fDGEVXpFNjn6TKDII57+osgju1/wkUj3r6SDR0TtG/WX4E8VdUfZINAn
	 k2UTe6g7YHjxedjWcqojJK0uNSWP+Ufk5soQVTphzErTm2dY5AN/hZwSLHIy+6Bupgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245049;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4zVmnIHNZzogHIYkuuHZ5gSVSkfVD3B0UmR9348tbS0=;
	b=3THp4T+JItza2EBWzl6FZESgmOoe9rQiFKk8xiJhS769vswx9gphWGgOVYTzWS1doBxR
	 3N/zszfX86YxO+V8GpwdTB/EPEvn6B9tN+SbjV9Xly1HhUwrFmqvSVXT724onmpTGmDyc
	 Ns3tYJnz/D9q9jHRERRtWyPm+YEt7LSpaXYKlfH4GdCoZQEV995wc5spDq11cCBey5MOF
	 LtTxGp2jjWlQsyEpmp5dXArgkdooxMXTCne/FTLXoS0aI4xGiWFdAi3I8BxshTm+qBRv0
	 J7FrM3vhE2d/cFVob8leftU4xWdKbExxS4mqLZN4HkjGvs6TF2OG5rHCf8+xN3jkZng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C914C606A335;
	Wed,  2 Dec 2026 20:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C914C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xYpnH-000000004bb-2U76;
	Wed, 02 Dec 2026 20:57:23 +0000
Date: Wed, 2 Dec 2026 20:57:20 +0000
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
	"H. Peter Anvin" <hpa@zytor.com>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Kees Cook <kees+treewide@kernel.org>,
	John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Yi xin Zhu <yzhu@maxlinear.com>,
	Rahul Tanwar <rtanwar@maxlinear.com>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 4/6] dt-bindings: x86: Document MaxLinear Lightning Mountain
Message-ID: <199d8843c2d9fa3e3c59f0e6f299ea12ddd22e88.1796234065.git.daniel@makrotopia.org>
References: <cover.1796234065.git.daniel@makrotopia.org>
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
In-Reply-To: <cover.1796234065.git.daniel@makrotopia.org>

The MaxLinear (formerly Intel) Lightning Mountain SoCs are x86 based
network processors without ACPI, their boot loader passes a device tree
to the kernel.

Document the root node compatibles of the URX641 SoC and of the
MxL25641-HDK-6 reference board built around it.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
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
index f2670f0547b2e..aaededbe26f0f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16726,6 +16726,11 @@ S:	Supported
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
