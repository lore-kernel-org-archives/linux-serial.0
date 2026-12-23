Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798007597;
	b=FYuRMnEvSXaD3meb8mIKra4X/oXV4T2L44hVmi7TYGca2gMvm9DUAcLb4rn2H8A/FPdJ
	 /oiVarvI0zWH90ztRzxO1BNEqSY2uY3+p39MtOOyYeKf2JWilj4FEEUnuizch0BZp4kkp
	 sIFJABnruQAog5Kjx4qSeo5tq2W1fv8eWi5gMCi8Ae1gXsLga7VmIQ6zY0+gDG3vWoGpr
	 wAZB9BKr+08cOVYWSxfZp4Frc+5kYner2D/K3AMIw0eXwoPz/w6vD6InQA2xqjZGpv9MT
	 +NWdQjdmRvJPczrxez+UJ0Qc/pKF3XAA+VN5cAdUnYQHUuIVEHN4tHWuj8UuyjqDS4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007597;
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
	bh=yRX+L4ZSsc3uBiwu1WYzhpWVD5Rmv10ajd8jsCkMWjc=;
	b=BUptl/aBlgHz0KRYeQlCI4rsUm7DD0scx6y8go2pv9E+DiRmkccnOFf5xGiqVuQbeCSS
	 TO/tQ50XV5h004ulzNdNFwyVGY/CjjPfZyoUfaDniQ3ViwaERhuRmcFkmjgk9HoFE2hf1
	 3fQLAPIFExLVxhtNWHMkOLBIt32amnBTdFSPIPnNf9E6V0MXWAW89m41oTNT1pEI2dClU
	 N3AwfniJtx1hnCwMen6SXsoLM2ZA9ZZ0CQdTt+i79LJonyJlpSwXuG+h+yAtSyAMY8xEZ
	 OzSO8PYA7t0l/04bou7BFzY7rZjkW7Zo+QAIN73IoPwtAl3bhmVEmJj33Dm6tOTzM/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=Np3GQLT+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.42
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013042.outbound.protection.outlook.com [40.107.159.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043E1606A68D;
	Wed, 23 Dec 2026 06:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 043E1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=Np3GQLT+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dQf839lj8FXHvf/KzH9m01viLmQq5hYm9lr0Skdn4gdvrJvXXmzdKrp4jAR5yFIc1j02sjeiXoKDo97gyGvDIMnsGATtAOx1FymP2BX+KdU24U3cAtKDaQYJEibEddESCDYYmijzsMIhHoKAIPmZFUU2veOlcFzR4b6+k5RUJhn5ItKKrKRFYbZYLg9NAFtc0BFJs+7kcAoW0+4o7ksxPwoIhzUW7BHHmGlg14wwbS2l8xLGYsBcprMWx2h8hcHq8SLxWe3QOCIDXEgXkhLsOAVwpPyT3xplNonXf+gOaUbrnQglwci0OWZSqzdkHK83dzkpYwj0Z4b2jGp/dwdKxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yRX+L4ZSsc3uBiwu1WYzhpWVD5Rmv10ajd8jsCkMWjc=;
 b=OFYCx756Y/yWnB7AuR6ob4Zub4SbPcozhvM+63b8RgQuZzsVSGeh1zg93i++dzN16af6DcJcUrEvHU3BdU7/sRbuuN9RpPRDGHADZ2kz8yCiWhUlrCgandfRS2VEM6EMwYE74r+U/eGPuC+1STFHHDM/LUXpovaywqHHVQUmaY5P3qzM53XwZEQrrse6FffzP7Qq+wAofhnjrBLYyaXciEsM7PKdHOiCk2KIHrd7VT1+18QMXOL3BuziaMS9z62bwP4LflsKEsDWbkJNCwlLx6gHQKXEYeqwch2zXS7tZWRQmxlzQlruq79Ya8EFDGb/CsDZLJ0fpdaFX6uisBS0mQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yRX+L4ZSsc3uBiwu1WYzhpWVD5Rmv10ajd8jsCkMWjc=;
 b=Np3GQLT+eyB+UpsnTgujvAYn95uCjfNhlVcn3skAWdSJ6HxhdySsAVH4jjm4QWnxKyiGYjxLyCG1uDN3UJvX78noiVKzwLldXVUMyZ10tFCy9tpmZ9xs6lq5nN9AvhRVkBqrZmpHVXOl26oAfXLCJ0bwzqY21xOUvqDCUGVktxI=
Received: from DB9PR01CA0029.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::34) by PA1PR06MB619509.eurprd06.prod.outlook.com
 (2603:10a6:102:54f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 06:33:12 +0000
Received: from DB1PEPF000509E6.eurprd03.prod.outlook.com
 (2603:10a6:10:1d8:cafe::11) by DB9PR01CA0029.outlook.office365.com
 (2603:10a6:10:1d8::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 06:33:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 DB1PEPF000509E6.mail.protection.outlook.com (10.167.242.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 06:33:11 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Wed, 23 Dec 2026 07:33:03 +0100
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
Subject: [PATCH v2 2/4] dt-bindings: i2c: add NXP SC18IM704 UART to I2C bus bridge
Date: Wed, 23 Dec 2026 06:33:01 +0000
Message-ID: <20261223063303.990787-3-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223063303.990787-1-johannes.schneider@leica-geosystems.com>
References: <20261223063303.990787-1-johannes.schneider@leica-geosystems.com>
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
X-OriginalArrivalTime: 23 Dec 2026 06:33:03.0983 (UTC) FILETIME=[76B637F0:01DD92A7]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E6:EE_|PA1PR06MB619509:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: b46dc47d-749a-4009-487b-08df60be9de7
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|376014|23010399003|10067099003|261009223027099003|18002099003|22082099003|3023799007|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	pmDy8C/3L/KxuY0lRWYIEJFxVs8xuhMXaKy0TfT5U7nTQFOOowZ698P+fzAJP9iZIrd+abL5HMF+ogUHXS5MJ/3L9GMxy49Mj+HC6g2NjEdWkHFqKliKMP/cVrxzGVKQwiOMK6zpdfKf7PHBOsJxN+PmSemMuOWL40UzBsxwfNVm44wi+lpx3AoDOyutJ+VLA3Vb5F2EF2DngkrhCZw0+iP5HT7yduhAWmWLDWERw//uQNOyHTHpCr3fhgMwk8jL424+zVPIZlY5KB6o7LLEIqY7Y6IDkU3kpCOORhxK2x6XS4a4zux4tAgdt+PLrpp+kaMiIeyYpE/dmoqJQtPeWKwu1Y+7TqQqdDEcbCLQSzQy06qFQkhbCdVrCdD3dF/KEtpbrfdF3j/ULimQj7ieWkBigg8gNxK2fQveoA2c/gEYs9wsWG8iTJjvBCaGjXv04HdLBxUoAj3HXAz9+geOpKLxVq7uade0OWME/ponFKC8YnfYinzM9GVP7hi5zrbxSHHvKmKTVMA8ZOy+p0YW9kJirLM+wbJqYJlciQmPZcDL3wCgVcEHqbwnWXoslEkTcOTqVQNCqfMotTWYEGpgAbNk7ud1tXTrtYGs2Gwa3R347Hy4prfSSEelPmYA6xUj7qqgGCy4LOLTG49uAR/bCw==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(376014)(23010399003)(10067099003)(261009223027099003)(18002099003)(22082099003)(3023799007)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Wapzd8UThdIpoFmTvDaSFvb/eJYhWJa5eDU1KoY4mDC68/j207M28F7lh9sHwdWxSZpSxzok8i+eqm7zooIMhXIT4uQRbvEHrgsQd0wRy7TjXh70LHL2wkg38o5BGnWuDaOm8l3mNznX5Wl9mTpsdFbB4USTQcH750U+Px/AI4iH++X/JeUNn5SKavF/6w4wwx8IiW21GPheA4zMd6sk1URiy1f107HscLayTw5xYR/jNOgGOl2x4wB731l+92F4DlYWBNHa7+4oZhyiOjsgN62t9zjUY5scHhNA1ICcoQS7jqCrQ4EpKQAszwLfRy1EEBvAevr9eWoQrEtc0Q7C8/y+LOSur6qW5fJoFFxJtgjxTdRtZmWcQ3hs+hiQXS3SSWHIljIlCdWC9wPpbEZQkXa94K00AFl/k/M34S9TVpS50GTprGb7BtH2Dn9TbNdw
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:33:11.7671
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b46dc47d-749a-4009-487b-08df60be9de7
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E6.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR06MB619509

The SC18IM704 is an I2C bus controller that a host drives over a UART
with an ASCII command protocol, and has eight GPIOs, described as a GPIO
controller. It is a child of the UART it is connected to.

max-speed caps the baud rate as for any serial device: the bridge is
switched to the fastest standard rate its baud rate generator divides
exactly, from 9600 up to its maximum of 460800 baud. clock-frequency
takes the usual I2C rates up to 400 kHz; the bridge runs at most at
375 kHz, which is used for anything above.

Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
 .../bindings/i2c/nxp,sc18im704.yaml           | 81 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 87 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml

diff --git a/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml b/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
new file mode 100644
index 000000000000..d986d8b1665a
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
@@ -0,0 +1,81 @@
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

