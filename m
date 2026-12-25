Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798190569;
	b=R9ATh9MFgcU3GyWuJQS1/9fOzSR+NdW+ZxZzgW/ZK9J2ysfKMRPvZgZXgybCtviN9et5
	 +9TjuuDg77iQDy8GP+jVM6ptTHwcsPBshQz0lQev8XIeFQ078JnTCbFqs88oZAyJvAt4Y
	 J3jx9oU2am7rqhi5pKaEXZU4KFnT1kOF3VZYvF/UeszzR0zZVC9Kh752tNSvrsQFcBKnZ
	 +dIVifxOVUCskrhdDAgRSYfm4LEbUJc2ge7BrmudSkxcOril7fJgfzgWMbMP2TYf79a+a
	 0rLLtNubneQrveB2jA+6yYDD/4Xu9uV3fr0PvUf13ajISyptJ56g/iTCVPxcULDgIkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190569;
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
	bh=oOMMgnSH57A+tzC+Mc2/CPQfWzClUd5NT3HxrwbDXPs=;
	b=5K1Ef4915gVrmTi9a5emS+CPppppRSRLKB2l/jT48SgTpLTh2K4o1mZu4ESJaN3kj+I5
	 YIMlQE0WW0+kO8tiUuMZDxqIZg8OArjdmaom5G0xB9kIyWDFt+ou9rK0zyB9RspoY81gq
	 /0B+o8e/sUBtfMaQufQ9SbO5Tdvt0x6Or5frp/wBW3BL+zHGJHwM3FDvnLHHbVoXcYVuy
	 RCDR2g2KtmTGKPtoND5dHcXUZ51Wc1XYwp2EJV3L41+ZD0H8wqBstlyfqeNJXEJ5Kra6f
	 o5YuVWxQuFe17bswCWWJDNtGf/LH0mDjg85hy295MNEygnEtSx0auC/udIcgrWbOOTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b="I6LVIQU/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.8
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010008.outbound.protection.outlook.com [52.101.84.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D586606A682;
	Fri, 25 Dec 2026 09:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D586606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=I6LVIQU/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r+V+fDxJFL7lxG0aPPNQKSZTOHyMXY79iS+9NHtzQtpCgOTv67GaoomlFDHcREAu9xDSoV9cBeMC5MJ3aW44dwqw+6QzCoQzd/ZWl2HwqiMOtwRVSfs0OB938R8DgqIADMUawKt/eoru1X9mOBhxJEW2nbV4xhy/JnRce7A1L7HKlxvoNjNu1rr7EgF8Ebb2wJ+Yvf/Hmpvhp0i4htWFEoJ4BAcsnOUlHruXscSafAFm4rWEGlQYh1LjMPCnKXNF6pZL87p8YYfCOxNkWzqYQE1L92/DzmNF7ArXmmzhEu+nWsSucAiqmvWaTwLMEhw3skESazWVohP4gP/lqN9H8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oOMMgnSH57A+tzC+Mc2/CPQfWzClUd5NT3HxrwbDXPs=;
 b=EVUl6Q+1imqyxQG3GnCnOcyHJsoTqBSnO8IsDS0ppm8sNOdm7WoqG/JZaL+/kLh5AMYa/Jo5/fQfE5hUuV2Ic9alowVa5ot6SVX0D3KydZMORs6VylF/y1OuS7doLXxC4V9rGwFm3cw3nG9p/bbnc/BArONykZERruSy2tuoHrr2c4OfHQY0hnp5FfJxoFc2Rogwo1gAGKCnjr+DmEYXCyULfp8RMVDQbBMVP888jnc3BBnLfMHLjklBSpwjklV1mPp8mDz3bOMhKK9fBopiyHmFEr/qKHjQESNOYqG9xhw86th106SaSi9q3q10RdflMHDSMZzSdc1lbFDkcbJHfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oOMMgnSH57A+tzC+Mc2/CPQfWzClUd5NT3HxrwbDXPs=;
 b=I6LVIQU/+taP+PaJcHEUJCKgX9tt0ApmTNCxfpbQM8okVvix5f/+bfGl4iRCzpd3DyoPBsFczjFk+trN8xYzOckKKqYQgyX8lio5Wknrwg4jMcHeyi+XxbCnsVY3Ote4TLriPFlglUF7eFfmmRKDbt5eH89U+pyY1nx5RfV6iYg=
Received: from PA7P264CA0028.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2df::7)
 by GVXPR06MB9366.eurprd06.prod.outlook.com (2603:10a6:150:1bc::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 09:22:44 +0000
Received: from ZR1PEPF0000E462.eurprd04.prod.outlook.com
 (2603:10a6:102:2df:cafe::a9) by PA7P264CA0028.outlook.office365.com
 (2603:10a6:102:2df::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 09:22:43 +0000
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
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 09:22:42 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Fri, 25 Dec 2026 10:22:36 +0100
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
Subject: [PATCH v3 3/3] i2c: sc18im704: add GPIO support
Date: Fri, 25 Dec 2026 09:22:35 +0000
Message-ID: <20261225092235.1647033-4-johannes.schneider@leica-geosystems.com>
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
X-OriginalArrivalTime: 25 Dec 2026 09:22:36.0052 (UTC) FILETIME=[7A904540:01DD9451]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E462:EE_|GVXPR06MB9366:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: feeb5f16-60ce-49b9-f4bb-08df6268a0cf
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|36860700016|23010399003|376014|1800799024|56012099006|11063799006|5023799004|6133799003|3023799007|22082099003|18002099003|261009223027099003|261022075727099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261009221727099003|261009220027099003|261102123227099003|261009221227099003|261009223327099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/KJwTdKl0demNFecJrRKbtzQulhf/wlop5k4J8yN13oHj/0v9ZJCEcRMQc+b6fTSxkjP3hRfuPKpCKscgwWM7/y0PWGa/+icClk5j7j0jkhzVTgJocizdqK8/pLx6AeqN5EJ4GgwQjFqmlbMsMwfYCMOfP/dQygCd6a7zKIBTRdR6mdxp3zlr+Tiit8j0aVEuAe/lIBvACNHyynx7SetOs0nEcDiyqDD9l+m0Z20/gnJby9hJFTt9CQASR2fL8BGH40ZPT3iO/S7Ldub1ASNmkkL6W++WKhjELAB2RKLNA3TAeUW/DSDZgUsosuiSyqQQ61VHFmtK8gK+g3j1ReDN/CIIuPXdbUiXqStD8iKavLz7XzzE7o7l2Tkaphj+pI0X/b8dbNSiMFxpcao3P5xmUm5XgQHr3Y/0pgHybPbu00G6etVENmPkcW9UOxiGaEwdBIEYenYlBnG7eN/G4DEovJGZG1SE5rXDjkXdsvpEAQ13gJ2bh6r7Ih6UiqJHFxpXq5WpIBe0ZOW+QXbbH8eQT50K0JNZmDhyLrmVvk0jPe0M1YBZJuWmWkvrKkV/piQnwg6gAYKmjjsvN7zIQCbeWi3Q7zIEaEEzF1bg7v/Q4iPHPs5cuhefVN5zxYdbE0X58NwIqamZuJnH/jUp+VLyWAhlF2GfHBb2IPeB77GltY=
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(5023799004)(6133799003)(3023799007)(22082099003)(18002099003)(261009223027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009221727099003)(261009220027099003)(261102123227099003)(261009221227099003)(261009223327099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+ycjKDlsBHJVYBf7WAp4X1G4qxXfPAs56pY67d85ptSM4wUevrbTBz2glp0PNoTW5dhEkmWwuScrQFTEBzDuUYnVKFJTqx9vvQ6zQtBrcIql51sccoxINzu8VkKFraGuup24D5l9gu7MTRfwxjZVVYLTxkZVM90882rNM44n4T77eNglwIHTDYs6KnbEJJi1GY5j7vomd8EtzQgd+OJ5cGHCZjEFI4lq7zP2lhXlaFrE6iZHepCgudRDmRrHj2+3T2AiBohZcvHBLh5w1uc0IX9+qiXcPySLdAu+TvFF47OlGqlL9mvBmcUJZ2pSlcpzgelbwAcqekC4PqHVi6Xm9+6bmz6LwzZxbOe9OJjL2vgTO4QyeKgCZnpkrIewrEWcodAzkKLQioVqLV09z7gkm6FedJixo4ABfOCx2oa51/S7FB5/l4tDfSQ+wWC5sMa0
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 09:22:42.3323
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: feeb5f16-60ce-49b9-f4bb-08df6268a0cf
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E462.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR06MB9366

Register a gpio_chip for the bridge's eight GPIOs. Each pin is an
input, or a push-pull output; open-drain lines are left to gpiolib's
emulation.

The PortConf and IOState registers are read at probe and shadowed, so
a bridge that kept running across a driver reload keeps its outputs.
Direction changes write the output latch before PortConf, in one
command, so a pin turning into an output starts at the requested
level. GPIO writes end with a status read like register writes, and
the shadows follow a write as soon as it is out: the bridge executes
a complete command whatever becomes of the status read after it. The
bridge has no interrupt output, so the lines have no IRQs.

I2C transfers and GPIO accesses share the UART and are serialised by
a mutex.

Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
 drivers/i2c/busses/Kconfig         |   1 +
 drivers/i2c/busses/i2c-sc18im704.c | 212 +++++++++++++++++++++++++++++
 2 files changed, 213 insertions(+)

diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
index 7a7df38cec5b..e5066c3fae3a 100644
--- a/drivers/i2c/busses/Kconfig
+++ b/drivers/i2c/busses/Kconfig
@@ -1459,6 +1459,7 @@ config I2C_ROBOTFUZZ_OSIF
 config I2C_SC18IM704
 	tristate "NXP SC18IM704 UART to I2C bridge"
 	depends on SERIAL_DEV_BUS
+	depends on GPIOLIB
 	help
 	  If you say yes to this option, support will be included for the
 	  NXP SC18IM704 UART to I2C bus bridge, described in the device tree
diff --git a/drivers/i2c/busses/i2c-sc18im704.c b/drivers/i2c/busses/i2c-sc18im704.c
index 60839d95d2a0..c2fc1aa12767 100644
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
@@ -69,9 +85,15 @@ static const u8 sc18im704_stat_cmd[] = {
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
@@ -240,6 +262,8 @@ static int sc18im704_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 	u8 *tx = priv->tx_buf;
 	int i, ret;
 
+	guard(mutex)(&priv->lock);
+
 	for (i = 0; i < num; i++) {
 		struct i2c_msg *msg = &msgs[i];
 		bool rd = msg->flags & I2C_M_RD;
@@ -315,6 +339,187 @@ static const struct i2c_adapter_quirks sc18im704_quirks = {
 	.max_write_len = SC18IM704_FIFO_SIZE - 4 - sizeof(sc18im704_stat_cmd),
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
+	return ret == 1 ? priv->rx_buf[0] : sc18im704_resync(priv, -ETIMEDOUT);
+}
+
+static int sc18im704_gpio_write_port(struct sc18im704 *priv, u8 out)
+{
+	u8 cmd[] = { SC18IM704_CMD_WRITE_GPIO, out, SC18IM704_CMD_STOP };
+	int ret;
+
+	ret = sc18im704_send(priv, cmd, sizeof(cmd));
+	if (ret)
+		return ret;
+
+	priv->gpio_out = out;
+
+	return sc18im704_sync(priv);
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
+	if (ret)
+		return ret;
+
+	priv->gpio_conf = gpio_conf;
+	priv->gpio_out = out;
+
+	return sc18im704_sync(priv);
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
+		return sc18im704_resync(priv, -ETIMEDOUT);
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
@@ -418,6 +623,9 @@ static int sc18im704_probe(struct serdev_device *serdev)
 	priv->serdev = serdev;
 	priv->baud = SC18IM704_RESET_BAUD;
 	priv->i2c_hz = SC18IM704_I2C_CLK / (8 * SC18IM704_I2C_CLK_RESET);
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return ret;
 	spin_lock_init(&priv->rx_lock);
 	init_completion(&priv->rx_done);
 	serdev_device_set_drvdata(serdev, priv);
@@ -474,6 +682,10 @@ static int sc18im704_probe(struct serdev_device *serdev)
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

