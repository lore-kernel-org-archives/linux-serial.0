Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798007595;
	b=z/XS6Aw/kGN4hnJnJiXgMhBP/Y2IaxHueQyf5qosF4JKk3wtCD7txZEi5UnM9VOsBULZ
	 6OMsPB2BLaiid9DE/3AWWnmXu8sZtQIkjZm9VUJQCBVRhjilO7QbgzU3Bc0HM7rDMjv1t
	 5LGLhNSWc/7ZN/2GPgfJ+Une8S3r/L+otAMxDn8P76KI4m8twbRO8eWq3VXFIuSR2mvp1
	 FdNWHX0TWo8xUoITYnx8XADNXpumOVNEokn+18YMbKg6V5lnR7rN77eHbKeLxFs0+qtLS
	 jl0A6zzs6QcBiAKVNDmnGsa/5IvRq7Gkkgcf5WLH4PLEdZMFa0ZCFMzQ3Pv3nytWAtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007595;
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
	bh=/Lo5Qac6qTcbKdsn0t7zrhECU/+oDgSlXuHpOG3sVM4=;
	b=ax5DCjnuHxSR0zjZhPWlUHmgoYwOkktaDLuo3ujaPmQNHBZtcuZpp4Ot7ciHpsduQKnj
	 jsikzH14gl5X97ZfidxudZxWhavgzslAb/yquJcFqs+VxXAxU4jF77CP59UzfWnG3TRo0
	 QicF1WR1bcApk4lmxN1J0hyA4TcRRrvg/LMbyCdv1nlIoyP9cswPddWUHZ0YzEopXdEV0
	 cfqm0JYUuhEB8x3n1SO8MPvNYw7pl+z1aK2nTR3PNbi2dP+71qNG4jqcbMyIMvWYoB8i+
	 a/4GMcPqqIgsrTA8smFg+KPu8Rcj/bmJv5KGDdCvoTrr/TKsUzS7+lic93c4BfWQslA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=AvboZV+3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.18
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010018.outbound.protection.outlook.com [52.101.69.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDC9606A33A;
	Wed, 23 Dec 2026 06:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEDC9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=AvboZV+3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=giwCrf9k0Bo5X6LZbdl7zxBOV2PYtYDiOeGxNep9TS/jLfp7Du60sps0ZbPIY1cf+SZgrS0UZ0fHEqcEchlnz+96EWlJ/i0HMBZeUk+AtRdsLm1kvyDrKU8EHcaW1hV7bhuGR3jMeDdmhOZEL+15uAnSp8Z1wBB6lbQYldQdm4bKATcONGQYEW6s0sqNi2054uyE6KfeIBgTIS95BIwp+2uaeLVSwDycmPILZfsuliNSfXibneltr/bgp4YDReqQJYpnACLaSnz7wE+//4wFm2gC4DFN4G2l9w6Sm0qwnHlHlETGUCpRiQpjCYQO3Lt9Y2UsD1dRc6621kd4BfiV+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/Lo5Qac6qTcbKdsn0t7zrhECU/+oDgSlXuHpOG3sVM4=;
 b=U8AOgzYpAhyrKPyarsQLouqhYBB4+do+7ug/phHt0jP30bu+VQV2zCi910Se3wWTmjqeW5Lw9NXCCOqvTw/P0Qs4detqZ7sAV2yeFSyPmkyS5mmN/DloUxghyOCfAefuP+njBF6bISKTVXfcETKdupgWHamyBYvig75IgZkCvpeO9qqioaCgvOmdW7UT6edsmZQdKtOe0kkrFZgkFZzWpV8lkWMUao0ixsd8cfQJsTlAQPeEZo+wEg7s2+FlFjcNrdekbvpGww5S01xe9whBLxjrnf4CgdRj59uGMbBydbclQeEVBMpkBf7oAFCbJ2t3uaKA0EzajatgvI+Vg29VRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/Lo5Qac6qTcbKdsn0t7zrhECU/+oDgSlXuHpOG3sVM4=;
 b=AvboZV+3MnHSOzlOo1bASijsMEz8q0SLRT0LSI3hgP1ECDr5c8+/sOVXqPV95itykHDkRn6+7XTLBCU3YOM5pI9Q5XmzmnCYVJxPWQrI+Z9KS3XZqTCbbInKNG9vHzYuidHQ39O4obIh/QYQtHJhDqA50jSLCbq0Glyo+qwvNKw=
Received: from DB9PR01CA0007.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::12) by AM8PR06MB7492.eurprd06.prod.outlook.com
 (2603:10a6:20b:317::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 06:33:10 +0000
Received: from DB1PEPF000509E6.eurprd03.prod.outlook.com
 (2603:10a6:10:1d8:cafe::3c) by DB9PR01CA0007.outlook.office365.com
 (2603:10a6:10:1d8::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 06:33:10 +0000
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
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 06:33:09 +0000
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
Subject: [PATCH v2 1/4] dt-bindings: serial: allow i2c as child node
Date: Wed, 23 Dec 2026 06:33:00 +0000
Message-ID: <20261223063303.990787-2-johannes.schneider@leica-geosystems.com>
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
X-OriginalArrivalTime: 23 Dec 2026 06:33:03.0967 (UTC) FILETIME=[76B3C6F0:01DD92A7]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E6:EE_|AM8PR06MB7492:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: e3926927-33f5-459f-6989-08df60be9c67
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|82310400026|23010399003|22082099003|18002099003|10067099003|261009223027099003|261021121427099003|3023799007|261021123027099003|56012099006|261102123227099003|261026121527099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	kS1tuRP2WJ0o7+4xgFW7uoj4vlg9e7NLdTf1cWtQr5SOUzBkOk0wY29yY1SolJNQvVtUCkTa+a4GubyxUkDzasJvYI2/AQZEs3ZXszzOFdu28ss24ef3FDXs2zVVuGVTnIELY2IHyRc56qFoJbz4M1Tynw3VW9Xy5lEZAjZ4ff7GPFwIPeTRClMAGSm1hcGpyM/zow+trQyUgdMc6avy0LRhDCWPLDUqyU4MORFZ7T8cVH5ocVDKUDQDBwb7H33/45gDWs9n9h+mTWJpJ+ywVP0CxfxgPt3WJqEYzgXWLPMM4Zm/aEMgYMd5nAyYJVnWuU2iGvCT+/ncYAiOQUTX+YA3aV38DYyeI0V34/SJYhlcvwQiB8O8N76+qoApGLtprLH7zzgRuPylI80OrX3N7loxUHR7OyVroabCg9WxFc+oivrOgSM97TqoyQ7wqCOrZPpZ+Yb+HP5gQKfqsCn47oy2ks11Y1GQhhHJT7z3QpoIjVUUF3H9HHeC9L59n7b1zCYOzfEXawopTKHai6hv4f0YQZYHZgOErf4pLWGlvcC2oKU6l16yQUhGKhK1l1TDa93AEilBtPx4IQcNDez607hlBn9usL6ppMJnVrGRyC3O1kndu1GAFYIiz9g8PiOvsJL/o7+P+SeOVVQLCg+A4S9xGQAh/9NpC6+C7VEVt8c90OWgpn1QUWXVdENnZYbEv1C8gUA0d/ObLtFuOJ2uwg==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021121427099003)(3023799007)(261021123027099003)(56012099006)(261102123227099003)(261026121527099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tznCGy8eiM3CXhhNUbWRXSkGhryksl9TRwgLkTn95uy+8UdyP1zn3IWtA3wIsBVEK6adVwANm/AxFJxqtl2VLc+ic2fy5sJtm2uuS6SJz65j0jXp9HXltm6OnXohcVU08Kh3zK+GDiLCgUIRi3F1broWUOQmIfmT4AOgBm4S1IAAXO8/aMQMCiKFBQjy5bI85YxkdIiF+zc0rPlqUijhhqfQAD+xWuiS9MfES7FvPy9SKwc1hOiobebPRode5D1iHilibQx/IWPYnOMi8F7/vEXt1wH04pgrhsBPkmZMd62PNyXVVezhdh0xSj09XLDduFQ08QYnOvVV/hzaAR9c4VCKoic2xSnldvojpinyQzu/fp007hdPs/y0WKoiC34h+AnOtXckD8dD7l9G9fXsZYvqq/EZeqUODm3x0oteL85Bc40BE0xtwGSlKl+c148L
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:33:09.2501
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e3926927-33f5-459f-6989-08df60be9c67
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E6.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR06MB7492

A UART to I2C bus bridge such as the NXP SC18IM704 is an I2C bus
controller attached to a UART, and its node is named i2c like any
other I2C controller.

Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
 Documentation/devicetree/bindings/serial/serial.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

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
-- 
2.53.0

