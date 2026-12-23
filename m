Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798007601;
	b=bY/zrgI3RYG2eykJsjynRUsJUIRnxIBUuRI/OG7tFksb3dRFArDM+QsWFVQzAMxErUro
	 Invv+DNkpxfpo2BAV53TBLUU78OnTi7JEh65d97CZMMin7IKTYB3/ABkTRzDFsB6K+X4/
	 DKEhgCvupEdIcPHcxe09q7tR8vDHSjvs9CDh5W8/I6IJGdHJFfulTkiQ2dw3DVBh+KGyl
	 L01vbpgAqniOuKnwl6I6z9b9BhFqva9wNKm0WcjF3m0SxHSG/+NcVqxopbc9ECDBd4uqy
	 Qu1uW+zujVhQdQRyEdj1LkVTYQPfWNqaUNYBhqpljUkTYX1LHfBmnjFjWum28L5z4DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007601;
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
	bh=kcHXht33dIelfFioohvAILPyMJ+1EzgX1jLkhI48BB8=;
	b=ta0MQecL12+TYGUjjpRwybsvEer7R/Z6glSLXpJjpVNZSi7HHXWli6us3JGoJfd01+u3
	 KNgHmdpgmy1h7dtFQPoF+nFCl2cc1qjN1CSNqXBWhLAOogHnoP/5+7f/zN0tR0mnXKotM
	 HWb6gVgTVV0QAoDw27GF6UkABQKzupblkeV7GOFfN/xdnfjp1AOHXBwCURVPgsS/21nfv
	 2UPEeBHZDpmWG/KX5pXay8NCFwBXsQ3PgdzjRBNdpekFDKyBbhfDY9EKT5THvO3YxKAkA
	 7VonSm/g03R3UHCo0o00hd4TunfdpI4qnz2XeAeIRgQCBsYQl9ccJEhtE7AoGwBzqIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=TwSvIPLr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.62
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010062.outbound.protection.outlook.com [52.101.69.62])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C79D606A33E;
	Wed, 23 Dec 2026 06:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C79D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=TwSvIPLr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C7O1sfDUeFl1b7cKPWnf1Wxn6DPI0YURmo9d2xxMAP2znsA7JXzRjstiVwqlbqYk2vLtH5OSBEFf2tGYBwThJ7IuwL80rxLYVBFFC9LKOErttosGfkX4wEb1RpqwpNDil1WG2a8mBgQENpMVnIK+p4XZ8H6TEaZBsBGtOvTsVoaIFitWZIbMwhrh5sPdD2btiszEuRN94pI5A/LBolYWOukQdJ+1sUIWXqSM3kgH9+54mThtt+33yG+Pnqn1hQrdM2TGXOBaVH8ukQ3n6JLV+h5D90uzpKsqIGs7/Y1L6LdTQfjcEhaAc77I0uKO2An4n7XgYRNy2LZuYNCyfLAkQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kcHXht33dIelfFioohvAILPyMJ+1EzgX1jLkhI48BB8=;
 b=YThcJuDCy/TmNVIFmcIztMpHICvf22UWE1CHwcKOTFuwUh4PoZ/u0WdpQ2CZ1pO0JjUQGq74Lfova87fOk1zIl/rW8tcmLXj6L9E/JWRTyqws80N+4tMoyqR8edTY6DBJ2GxnUYfBcUasbbTPids4vcSuvuCY5xdLnB77v6bNoGDnKoDCmLRt3YK+7PpKZ6phSS5o234FMjoE6F8mD43Kgcaghge7M4eyscgkvADgicdvbM1+ZClvoYosCMRZr1f3NhPDN36/myW2CxqtsFv6SBbX6aNBnFkYxx90eXtFKTa/zqYAS+9XBy7x3AZMiJhpOYJ7vPQSGN8nYMsf1QTGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kcHXht33dIelfFioohvAILPyMJ+1EzgX1jLkhI48BB8=;
 b=TwSvIPLrBRqJe1R9h926LErctLMVHPV9Cf4+FdKspWpp6NHm603qNjigTcFNlsf+E1mwQZOpNagnBJaU36amtlKs8hgHrdXlc4J8wl0TlwWBrUfxy8aV8h88RLVE5ANTFB5qvMPiascqVzyeTvIwb+M6VVgf4SqMlHzfk7sd+io=
Received: from DB9PR01CA0028.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::33) by PAXPR06MB8360.eurprd06.prod.outlook.com
 (2603:10a6:102:223::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 06:33:15 +0000
Received: from DB1PEPF000509E6.eurprd03.prod.outlook.com
 (2603:10a6:10:1d8:cafe::69) by DB9PR01CA0028.outlook.office365.com
 (2603:10a6:10:1d8::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 06:33:15 +0000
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
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 06:33:14 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Wed, 23 Dec 2026 07:33:04 +0100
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
Subject: [PATCH v2 4/4] i2c: sc18im704: add GPIO support
Date: Wed, 23 Dec 2026 06:33:03 +0000
Message-ID: <20261223063303.990787-5-johannes.schneider@leica-geosystems.com>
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
X-OriginalArrivalTime: 23 Dec 2026 06:33:04.0077 (UTC) FILETIME=[76C48FD0:01DD92A7]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E6:EE_|PAXPR06MB8360:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: f2d9a739-ff0e-4c71-93ae-08df60be9fb8
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|82310400026|36860700016|18002099003|22082099003|10067099003|3023799007|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	sis2WD21ECqgIlh/XW5ae4uO7Sf0Pg7AWyomumGcAUZko5CCtXV/hZmLmprakeS7epdjkZuaayAXOVxl4T8QoQ9LCo+Nas4GtNcJKDV6OV+yVZL3COBZjPims88uEs3xcjKVvJwY10CmOga7V3bagkRZs3bXw8IXyXe2jpGYbRNkvsvo7c/zmlIAzlKaFYPWokTX8p4lapiLt3eRX3Lr3wwNDwmScSsp5bpefveU833J1AARbuLTIbGyn9mHZeJYVAwZ5/JDBPkjSNVE0vOHMpLx+MgzJ/gYE/wQoHVZeFgs17JobWHkz9JV8d3bOidX+QVcPSxkGk8+dyoyFoAYk4txO5KowwnNnPRhU2aNGYBVnhaNpYY8ggzwMe+gEy9LlTbpWz15XCsGPDfR/R5c/95Yb8XAyQVWHdog2JEfj6QUsSjAYd4EqHS1cMnavgumpYENSBrL0L51Vb58rVn3FNZ/kCs9DwTqqBqpN6BOgGfGFapArIpXjMPoPGWcoSNjZIUZjFvDBBqBD2ant2kRzvLtAFqlW7hQknZU2A7K4Ai9KJldN1+Rom6HoKVe6zxU8C73r0TmCrolrLmdtu6i5zMG1GQi/+uWtNiKwL/DklyRktwjJKeTegysLfkn4mk6hw7L0QJgVvcWWOm+3AE0rK6mCcipS+SgxP2VXo1d6q4=
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(82310400026)(36860700016)(18002099003)(22082099003)(10067099003)(3023799007)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1+7dfxjKxvQWvH7mLJ1FMaraEhjX6aJlE1U7YIekQ2NSpHAKErmu4lyp/xTxFPJ8yE1KQoPKm+UzlmDHHns6iOetCfPT5BgzilcIAZ/e3IRUz42eAGRG/zcnh3cNMD+x1IFW8dL3Nf9Ye4UBjSpYBsLTWGcriPHSfmqXUEiUn2Lx802vF4jHONnFfjaM70uWbaBi6jnjrZo1fubd/6nS8Tw1u69cP6ALe/YXZOfZp+RvfJOOTfDUAhEjNoUAthb+nRHXAOyXFFyuFESZIHsjQNuGJeA9VEjgmU5QgQQjHlcHRfbitzKr0CBPCbMwhK/2O7TMNgoFrARBLvhKlAgqqRhX2Zjdzb7s0FkyLovLrGclNMeGAF2tyyH8U9U1beXaiUEey3BBJ1Wp2KbeJl6ySijYtDqTn3FB+qcLS5oYxInFVjFJD8nMnYKP427VzVo7
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:33:14.8172
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f2d9a739-ff0e-4c71-93ae-08df60be9fb8
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E6.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR06MB8360

Register a gpio_chip for the bridge's eight GPIOs. Each pin is an
input, or a push-pull output; open-drain lines are left to gpiolib's
emulation.

The PortConf and IOState registers are read at probe and shadowed, so
a bridge that kept running across a driver reload keeps its outputs.
Direction changes write the output latch before PortConf, in one
command, so a pin turning into an output starts at the requested
level. The bridge has no interrupt output, so the lines have no IRQs.

I2C transfers and GPIO accesses share the UART and are serialised by
a mutex.

Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
 drivers/i2c/busses/Kconfig         |   5 +-
 drivers/i2c/busses/i2c-sc18im704.c | 212 +++++++++++++++++++++++++++++
 2 files changed, 215 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
index 7a7df38cec5b..da08595da955 100644
--- a/drivers/i2c/busses/Kconfig
+++ b/drivers/i2c/busses/Kconfig
@@ -1459,10 +1459,11 @@ config I2C_ROBOTFUZZ_OSIF
 config I2C_SC18IM704
 	tristate "NXP SC18IM704 UART to I2C bridge"
 	depends on SERIAL_DEV_BUS
+	depends on GPIOLIB
 	help
 	  If you say yes to this option, support will be included for the
-	  NXP SC18IM704 UART to I2C bus bridge, described in the device tree
-	  as a child of the UART it is connected to.
+	  NXP SC18IM704 UART to I2C bus bridge and its eight GPIOs, described
+	  in the device tree as a child of the UART it is connected to.
 
 	  This driver can also be built as a module.  If so, the module
 	  will be called i2c-sc18im704.
diff --git a/drivers/i2c/busses/i2c-sc18im704.c b/drivers/i2c/busses/i2c-sc18im704.c
index f877a310d5da..0b5fc7ed1a1e 100644
--- a/drivers/i2c/busses/i2c-sc18im704.c
+++ b/drivers/i2c/busses/i2c-sc18im704.c
@@ -5,15 +5,19 @@
  * Datasheet: https://www.nxp.com/docs/en/data-sheet/SC18IM704.pdf
  */
 
+#include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/completion.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/gpio/consumer.h>
+#include <linux/gpio/driver.h>
 #include <linux/i2c.h>
 #include <linux/jiffies.h>
 #include <linux/math64.h>
 #include <linux/mod_devicetable.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/regulator/consumer.h>
 #include <linux/serdev.h>
@@ -25,9 +29,14 @@
 #define SC18IM704_CMD_STOP		'P'
 #define SC18IM704_CMD_READ_REG		'R'
 #define SC18IM704_CMD_WRITE_REG		'W'
+#define SC18IM704_CMD_READ_GPIO		'I'
+#define SC18IM704_CMD_WRITE_GPIO	'O'
 
 #define SC18IM704_REG_BRG0		0x00
 #define SC18IM704_REG_BRG1		0x01
+#define SC18IM704_REG_PORT_CONF1	0x02
+#define SC18IM704_REG_PORT_CONF2	0x03
+#define SC18IM704_REG_IO_STATE		0x04
 #define SC18IM704_REG_I2C_CLK_L		0x07
 #define SC18IM704_REG_I2C_CLK_H		0x08
 #define SC18IM704_REG_I2C_STAT		0x0a
@@ -49,6 +58,13 @@
 #define SC18IM704_I2C_HZ_MIN		DIV_ROUND_UP(SC18IM704_I2C_CLK, \
 						     8 * SC18IM704_I2C_CLK_MAX)
 
+/* two PortConf bits per GPIO: 0x input, 10 push-pull, 11 open-drain */
+#define SC18IM704_NGPIO			8
+#define SC18IM704_GPIO_CONF_MASK	0x3
+#define SC18IM704_GPIO_CONF_IN		0x1
+#define SC18IM704_GPIO_CONF_OUT		0x2
+#define SC18IM704_GPIO_SHIFT(off)	(2 * (off))
+
 #define SC18IM704_FIFO_SIZE		256
 #define SC18IM704_STARTUP_MS		100
 #define SC18IM704_CMD_TIMEOUT_MS	700
@@ -68,9 +84,15 @@ static const u8 sc18im704_stat_cmd[] = {
 struct sc18im704 {
 	struct serdev_device *serdev;
 	struct i2c_adapter adap;
+	struct gpio_chip gc;
 	unsigned int baud;
 	unsigned int i2c_hz;
 
+	/* serialises commands and the GPIO register shadows */
+	struct mutex lock;
+	u16 gpio_conf;
+	u8 gpio_out;
+
 	/* protects the rx_* fields against the serdev receive path */
 	spinlock_t rx_lock;
 	struct completion rx_done;
@@ -234,6 +256,8 @@ static int sc18im704_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 	u8 *tx = priv->tx_buf;
 	int i, ret;
 
+	guard(mutex)(&priv->lock);
+
 	for (i = 0; i < num; i++) {
 		struct i2c_msg *msg = &msgs[i];
 		bool rd = msg->flags & I2C_M_RD;
@@ -309,6 +333,187 @@ static const struct i2c_adapter_quirks sc18im704_quirks = {
 	.max_write_len = SC18IM704_FIFO_SIZE - 4,
 };
 
+static int sc18im704_gpio_read_port(struct sc18im704 *priv)
+{
+	static const u8 cmd[] = { SC18IM704_CMD_READ_GPIO, SC18IM704_CMD_STOP };
+	int ret;
+
+	ret = sc18im704_xchg(priv, cmd, sizeof(cmd), 1,
+			     sc18im704_timeout(priv, sizeof(cmd) + 1, 0, 0));
+	if (ret < 0)
+		return ret;
+
+	return ret == 1 ? priv->rx_buf[0] : -ETIMEDOUT;
+}
+
+static int sc18im704_gpio_write_port(struct sc18im704 *priv, u8 out)
+{
+	u8 cmd[] = { SC18IM704_CMD_WRITE_GPIO, out, SC18IM704_CMD_STOP };
+	int ret;
+
+	ret = sc18im704_send(priv, cmd, sizeof(cmd));
+	if (ret < 0)
+		return ret;
+
+	priv->gpio_out = out;
+
+	return 0;
+}
+
+static int sc18im704_gpio_write_conf(struct sc18im704 *priv, unsigned int off,
+				     u8 conf, u8 out)
+{
+	unsigned int shift = SC18IM704_GPIO_SHIFT(off);
+	u16 gpio_conf = (priv->gpio_conf & ~(SC18IM704_GPIO_CONF_MASK << shift)) |
+			conf << shift;
+	/* the output latch is written before the pin turns into an output */
+	u8 cmd[] = {
+		SC18IM704_CMD_WRITE_REG,
+		SC18IM704_REG_IO_STATE, out,
+		off < 4 ? SC18IM704_REG_PORT_CONF1 : SC18IM704_REG_PORT_CONF2,
+		off < 4 ? gpio_conf & 0xff : gpio_conf >> 8,
+		SC18IM704_CMD_STOP,
+	};
+	int ret;
+
+	ret = sc18im704_send(priv, cmd, sizeof(cmd));
+	if (ret < 0)
+		return ret;
+
+	priv->gpio_conf = gpio_conf;
+	priv->gpio_out = out;
+
+	return 0;
+}
+
+static int sc18im704_gpio_get_direction(struct gpio_chip *gc, unsigned int off)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+
+	guard(mutex)(&priv->lock);
+
+	if ((priv->gpio_conf >> SC18IM704_GPIO_SHIFT(off)) & SC18IM704_GPIO_CONF_OUT)
+		return GPIO_LINE_DIRECTION_OUT;
+
+	return GPIO_LINE_DIRECTION_IN;
+}
+
+static int sc18im704_gpio_direction_input(struct gpio_chip *gc,
+					  unsigned int off)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+
+	guard(mutex)(&priv->lock);
+
+	return sc18im704_gpio_write_conf(priv, off, SC18IM704_GPIO_CONF_IN,
+					 priv->gpio_out);
+}
+
+static int sc18im704_gpio_direction_output(struct gpio_chip *gc,
+					   unsigned int off, int val)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+	u8 out;
+
+	guard(mutex)(&priv->lock);
+
+	out = val ? priv->gpio_out | BIT(off) : priv->gpio_out & ~BIT(off);
+
+	return sc18im704_gpio_write_conf(priv, off, SC18IM704_GPIO_CONF_OUT, out);
+}
+
+static int sc18im704_gpio_get(struct gpio_chip *gc, unsigned int off)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+	int ret;
+
+	guard(mutex)(&priv->lock);
+
+	ret = sc18im704_gpio_read_port(priv);
+	if (ret < 0)
+		return ret;
+
+	return !!(ret & BIT(off));
+}
+
+static int sc18im704_gpio_get_multiple(struct gpio_chip *gc,
+				       unsigned long *mask, unsigned long *bits)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+	int ret;
+
+	guard(mutex)(&priv->lock);
+
+	ret = sc18im704_gpio_read_port(priv);
+	if (ret < 0)
+		return ret;
+
+	*bits = ret & *mask;
+
+	return 0;
+}
+
+static int sc18im704_gpio_set(struct gpio_chip *gc, unsigned int off, int val)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+
+	guard(mutex)(&priv->lock);
+
+	return sc18im704_gpio_write_port(priv, val ? priv->gpio_out | BIT(off) :
+						     priv->gpio_out & ~BIT(off));
+}
+
+static int sc18im704_gpio_set_multiple(struct gpio_chip *gc,
+				       unsigned long *mask, unsigned long *bits)
+{
+	struct sc18im704 *priv = gpiochip_get_data(gc);
+
+	guard(mutex)(&priv->lock);
+
+	return sc18im704_gpio_write_port(priv, (priv->gpio_out & ~*mask) |
+					       (*bits & *mask));
+}
+
+static int sc18im704_gpio_init(struct sc18im704 *priv)
+{
+	static const u8 cmd[] = {
+		SC18IM704_CMD_READ_REG,
+		SC18IM704_REG_PORT_CONF1,
+		SC18IM704_REG_PORT_CONF2,
+		SC18IM704_REG_IO_STATE,
+		SC18IM704_CMD_STOP,
+	};
+	struct device *dev = &priv->serdev->dev;
+	struct gpio_chip *gc = &priv->gc;
+	int ret;
+
+	ret = sc18im704_xchg(priv, cmd, sizeof(cmd), 3,
+			     sc18im704_timeout(priv, sizeof(cmd) + 3, 0, 0));
+	if (ret < 0)
+		return ret;
+	if (ret != 3)
+		return -ETIMEDOUT;
+
+	priv->gpio_conf = priv->rx_buf[0] | priv->rx_buf[1] << 8;
+	priv->gpio_out = priv->rx_buf[2];
+
+	gc->label = dev_name(dev);
+	gc->parent = dev;
+	gc->owner = THIS_MODULE;
+	gc->base = -1;
+	gc->ngpio = SC18IM704_NGPIO;
+	gc->can_sleep = true;
+	gc->get_direction = sc18im704_gpio_get_direction;
+	gc->direction_input = sc18im704_gpio_direction_input;
+	gc->direction_output = sc18im704_gpio_direction_output;
+	gc->get = sc18im704_gpio_get;
+	gc->get_multiple = sc18im704_gpio_get_multiple;
+	gc->set = sc18im704_gpio_set;
+	gc->set_multiple = sc18im704_gpio_set_multiple;
+
+	return devm_gpiochip_add_data(dev, gc, priv);
+}
+
 static void sc18im704_set_host_baud(struct sc18im704 *priv, unsigned int baud)
 {
 	serdev_device_set_baudrate(priv->serdev, baud);
@@ -407,6 +612,9 @@ static int sc18im704_probe(struct serdev_device *serdev)
 	priv->serdev = serdev;
 	priv->baud = SC18IM704_RESET_BAUD;
 	priv->i2c_hz = SC18IM704_I2C_CLK / (8 * SC18IM704_I2C_CLK_RESET);
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return ret;
 	spin_lock_init(&priv->rx_lock);
 	init_completion(&priv->rx_done);
 	serdev_device_set_drvdata(serdev, priv);
@@ -456,6 +664,10 @@ static int sc18im704_probe(struct serdev_device *serdev)
 	if (ret)
 		return ret;
 
+	ret = sc18im704_gpio_init(priv);
+	if (ret)
+		return ret;
+
 	priv->adap.owner = THIS_MODULE;
 	priv->adap.algo = &sc18im704_algo;
 	priv->adap.quirks = &sc18im704_quirks;
-- 
2.53.0

