Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798190563;
	b=tkFBnwDsRHeRlNXC4vcIT+27j/5xeUZo55vNi3GqEhNwEWZpy11nL78s87mEogbwCQs9
	 7cukM4fDCLqkJCargqByvgpL9SFnWkEYWuiW17XZP2izcyz0GxVOX+f4fXP9CT+ym7BRn
	 fpQNsv9iqLhfRSi8HK69e3DyKstaB0XzoZ515oMUJ0OIplu38ay1+zbFz9ATEd/Xui8b0
	 oiRxbu0vD0LFYpLqpd0mCXgKiB2dFNbVEN/j92odmD/kR4VbR9K7yzBYEpS90BDx1T3rH
	 gKxH4loIMwm6LKT6JclwNmdqxW+yA50/ibM5VUc0Z1ox62iLUEcdXVA5ayLx6WRyXbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190563;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-OriginalArrivalTime:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-SET-LOWER-SCL-SCANNER:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=JQB7qvflvFN2073FW64SQ1Kr2GYNGEoQCX3iIYVxI3w=;
	b=gPY47E7tMr9Br6UIEfte2+6YhKM6Czzs3AyQbKxqKzqvjHAp1j1GEBfcRXL4AJ9kpEd5
	 xfX/6m1l1/EjLuR1PRz6HkZUNC6oan8lNJkIJlKrVQYBIv7Ox9hC4LVj9Nhy7s6X+4GR8
	 P/9v2jZ/Y+rx6QDsFq/wtS0PicaZSgijRYhDxsdwa5iOh+5Xo33nIrLBrJ2htiEfxqhKs
	 49ucJzcQqSmH5/4/HQLW/mdTfIqJiHGxoKLcX7kP4a/pOiv6INoJZuak0lfoE/FEYPLN/
	 sapkpKPLwi9XFwGVFaKrwni64rxYgHnIhRr6VrkBE9RvIZkoJZPv+XQRrdmhw+xf2og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=khqEee74;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.0
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013000.outbound.protection.outlook.com [52.101.72.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59826606A32C;
	Fri, 25 Dec 2026 09:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59826606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=khqEee74
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gFMFiZUGl3n2jFJnziiVomx6lFQRsUbC6n56a9W4KtfVAOBVmNymtkZtf804FgN6czmmNas+CCbceg5ijEvloMaS9E2vyBfrIm/uXzznfRvTdjBRTCLDzpC2rKG4kfrxlbCmIrSqeqUupG24+0l6IPsVM1HjpBYtGbsdaxcTHfPFdP8aXjhFeNyNOfSLyvyGJtVOP0rYgKYWMyKWq8YE13bkPt7RMHokJeorPwKw6FtUDIwpQVfc8Wc+Tbw1n9YASp3B63Vvn0lP2q33khiHFBPYLX6K177TYojpNgEGl2KLE4bpMqW2tqvu8XSf/K6b5XPbpNhTiQY3wqzSru7whw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JQB7qvflvFN2073FW64SQ1Kr2GYNGEoQCX3iIYVxI3w=;
 b=GjbCm10Hs8ENLu2SL1eXcl4IhwVOmPXMyWDdVfAqPH1na6b0Vh4QxvA7I4vMSBFLB3A8XPkIzWg2EFeArRvyheSMEa/oI7wAcBTY2sFRVU+9CTcJwd4e/YT1Udhrl2fqruAuHYJQVrUitEo0d6Dp+eLm4YJMhyh2241vQYk5b/U4AyOU5v4sOZcstS6r+PTbv3TjZOgAG+FR4T5dW33kYMmjbYUSUaNxLs1WzivWgwDKIG/BXfDF+FV3MW7gG8e3V3XRyOChu1X/y/ZIlI0hbrdabOdzI4IkKoaVtJCLrORkBF7iqmkSJp+pYioYIbV0SLCQoCFjbRLwBGBzL8a9IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JQB7qvflvFN2073FW64SQ1Kr2GYNGEoQCX3iIYVxI3w=;
 b=khqEee74cEj+Z3aN6q2p34JQk2qLQH+Wcpy+mbLgZuc33OeDmEe+kwwXaRZhWapUssNRBpYW3dW2skK9btUHcofNFRXS4seoHFfbuVm40WoBR9g5owMWxu0Gw8JOo2eI9pRlUAe1Taa0S3i43HHh4kdCrPegz4EOkethL1jX/uA=
Received: from PA7P264CA0020.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2df::16)
 by PA4PR06MB8452.eurprd06.prod.outlook.com (2603:10a6:102:2a4::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 09:22:39 +0000
Received: from ZR1PEPF0000E462.eurprd04.prod.outlook.com
 (2603:10a6:102:2df:cafe::22) by PA7P264CA0020.outlook.office365.com
 (2603:10a6:102:2df::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 09:22:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 ZR1PEPF0000E462.mail.protection.outlook.com (10.167.241.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 09:22:38 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Fri, 25 Dec 2026 10:22:35 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/3] dt-bindings: i2c: add NXP SC18IM704 UART to I2C bus bridge
Date: Fri, 25 Dec 2026 09:22:33 +0000
Message-ID: <20261225092235.1647033-2-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225092235.1647033-1-johannes.schneider@leica-geosystems.com>
References: <20261225092235.1647033-1-johannes.schneider@leica-geosystems.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-OriginalArrivalTime: 25 Dec 2026 09:22:35.0989 (UTC) FILETIME=[7A86A850:01DD9451]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E462:EE_|PA4PR06MB8452:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 4a6da9dd-8e6e-4a38-f45c-08df62689e50
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|261223233116899003|376014|1800799024|36860700016|11063799006|56012099006|3023799007|13003099007|18002099003|22082099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DXknalzHDoSBhjhlHqE8z7Gfyv+26aVGCJF9TfqCZeHkORbd174hc4lWFmlJPNGAYuAybejoRFCLPwj+LY21EqpKoVmu/yJDHsP6h6Pae2Dh/l1rrX/perDMpw+VooBhESom/i72e/qFk78Rg0sbHKb83TWI2lHsi5jx4m0C5mi+NwTUBuLqFZl1uYIuE7wB5F16jsF4wMXyEnM311NjsG9lmcp+9JsHyV2R6JJMiwwjUO0RnwkzK/6WDSGe1E6WP+lgcmGWPGh9CL3AKcErrvyAjdARMkjSzMWNFJMAnYwvJvRdzdW29CbYZ3srcdSjDs7n65AVB1C/8i6Vz82w87UxrNvugb2P66O30kKBWBJff9bseidNCrqDTf5rO6xr+jcHGadG3gyMC4/AVAQop179lQveIqvmu1EWBOhp44LjXukfu3esRs4fZJ8fX0Mq4ufCN4WDD8fWV6Zhe438Q2eqi/S0aboDoDXOrNTXtf4t2mIvK/7AicIMlhbvZbgE2fyeXHY5pJHyJb3ZzXYEYy7ZqqDowHeesyqfpO85/7mTdexzKOBlZZX8nlWfWXaLd6znLNlHI3il0clYSBpYz03uhC6hhHncTYzs9JbCNe/J2acjfd6Io5WmQM/ytV6SpZmAvgyrOcLMlB412B06Dg==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(261223233116899003)(376014)(1800799024)(36860700016)(11063799006)(56012099006)(3023799007)(13003099007)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JZ+7fUzYHeJWLWiAdebO2QYVysrX4OYGpxPTx5a5ZdvgXyNQgvp48eAD0CXRjWHQijsPXRVN5tCcvm9D6j5F8FVradnFbr/L4ysn0za/sBeFHF+XgmA60k+pcenxMp/WKg4m60CofeCECZvF6p6iDbT6vUMbFv8dSEqtOLxacHY0hP8CkLcMDMKl6JyhSHZvjf2roid6q6htgN2sjDTPeEs1/gqbdZJBqBW7J2NXqhBYWuSdOwY8EcX12NDiqibxKfij/NXGDTO4uveSqc2tcxUehnapEkxz3/t+XzGZAkpTwnDuMcwKZvlP7+kZDa0SkgH/ghsF8I3euNFpmQbl+k3bVKeO1FawCsHFDRLsnUmwGSHv5qhwJ+9Rp5lcGJESbYeXp9O0msjPfyY5bWUK1WP1ADjEQZMfSdAlImcJ32OWMkqYYMBr8BK17+Le7KP4
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 09:22:38.1492
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a6da9dd-8e6e-4a38-f45c-08df62689e50
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E462.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR06MB8452

The SC18IM704 is an I2C bus controller that a host drives over a UART
with an ASCII command protocol, and has eight GPIOs, described as a GPIO
controller. The GPIOs are always there, so the GPIO controller
properties are required, as is the vdd supply. The bridge is a child of
the UART it is connected to, so serial.yaml accepts a child node named
i2c, as for any other I2C controller.

max-speed caps the baud rate as for any serial device: the bridge is
switched to the fastest standard rate its baud rate generator divides
exactly, from 9600 up to its maximum of 460800 baud. clock-frequency
takes the usual I2C rates up to 400 kHz; the bridge runs at most at
375 kHz, which is used for anything above.

Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
 .../bindings/i2c/nxp,sc18im704.yaml           | 85 +++++++++++++++++++
 .../devicetree/bindings/serial/serial.yaml    |  2 +-
 MAINTAINERS                                   |  6 ++
 3 files changed, 92 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml

diff --git a/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml b/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
new file mode 100644
index 000000000000..7066b96f317b
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
@@ -0,0 +1,85 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/nxp,sc18im704.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP SC18IM704 UART to I2C bus bridge
+
+maintainers:
+  - Johannes Schneider <johannes.schneider@leica-geosystems.com>
+
+description:
+  I2C bus controller with eight GPIOs, driven through an ASCII command
+  protocol over a UART. The bridge is a child node of the UART it is
+  connected to.
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+  - $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+properties:
+  compatible:
+    const: nxp,sc18im704
+
+  clock-frequency:
+    description:
+      I2C bus clock. The bridge runs at most at 375 kHz, which is used for
+      anything above.
+    minimum: 7353
+    maximum: 400000
+    default: 100000
+
+  max-speed:
+    description:
+      The bridge is switched to the fastest of 9600, 19200, 38400, 57600,
+      115200, 230400 and 460800 baud that does not exceed this.
+    minimum: 9600
+    default: 460800
+
+  reset-gpios:
+    maxItems: 1
+
+  vdd-supply: true
+
+  gpio-controller: true
+
+  '#gpio-cells':
+    const: 2
+
+  gpio-line-names:
+    minItems: 1
+    maxItems: 8
+
+required:
+  - compatible
+  - vdd-supply
+  - gpio-controller
+  - '#gpio-cells'
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    serial {
+        i2c {
+            compatible = "nxp,sc18im704";
+            max-speed = <115200>;
+            clock-frequency = <100000>;
+            reset-gpios = <&gpio1 5 GPIO_ACTIVE_LOW>;
+            vdd-supply = <&reg_3v3>;
+            gpio-controller;
+            #gpio-cells = <2>;
+            gpio-line-names = "OC_FAULT", "AL_PWR_EN", "LED",
+                              "HW_VER2", "HW_VER1", "HW_VER0";
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            eeprom@50 {
+                compatible = "atmel,24c02";
+                reg = <0x50>;
+            };
+        };
+    };
diff --git a/Documentation/devicetree/bindings/serial/serial.yaml b/Documentation/devicetree/bindings/serial/serial.yaml
index 96eb1de8771e..a30ae3766261 100644
--- a/Documentation/devicetree/bindings/serial/serial.yaml
+++ b/Documentation/devicetree/bindings/serial/serial.yaml
@@ -91,7 +91,7 @@ properties:
     $ref: /schemas/graph.yaml#/properties/port
 
 patternProperties:
-  "^(bluetooth|bluetooth-gnss|embedded-controller|gnss|gps|mcu|onewire)$":
+  "^(bluetooth|bluetooth-gnss|embedded-controller|gnss|gps|i2c|mcu|onewire)$":
     if:
       type: object
     then:
diff --git a/MAINTAINERS b/MAINTAINERS
index e73a0dd44097..b4374d8cf786 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20487,6 +20487,12 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml
 F:	drivers/extcon/extcon-ptn5150.c
 
+NXP SC18IM704 UART TO I2C BUS BRIDGE DRIVER
+M:	Johannes Schneider <johannes.schneider@leica-geosystems.com>
+L:	linux-i2c@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
+
 NXP SGTL5000 DRIVER
 M:	Fabio Estevam <festevam@gmail.com>
 L:	linux-sound@vger.kernel.org
-- 
2.53.0

