Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798190567;
	b=4L2U2FkzEvAG3q7e4MW9tELvGteLaQB/UlOqWeLOUDc+lJdkBofbliek7/fvGQQtnUYi
	 3A/vl6GD3gGhC/xeY/4ONPzouPME0mDol9PidU6F9ZJ3/6tRqrgHQ5c09nVgo4qXCl9u2
	 H8qIg+A25yVgJld1/FvDPSqRdGOWhFdifxgUV293RB21rsg+/IFpABp4mKgDcfjNRGbMt
	 hKZJfce1y+8SHgdwGp4W5u8Rq/hWKNtAPY/ghnkAWstrbhrdMMlzkZG/NBEO3sycS9RWM
	 JQSws2VEk5VzgGxL7ln/h9W7Z/lxt1dx1d/ktJunzL/zsE2rPOjjdnFlKhYgq/aWqaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190567;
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
	bh=XW4bjmi4CjXz36rlG8HszKwJS+W+cJCcwiw+sdKxip8=;
	b=bfcXgkm8Ura+gIn7iVsm1ce6PyZq96pHjFdWwLZjaStUgmjhAtOXCAu0OSb4XmyG015U
	 rBl7Zg2OaiBwl0HIsI531BYNZJ1UYJBpyTBW7zS1HSYXB/AXL1jDJZEZ7ITg4i5uIQCsg
	 Fx4SoOx5RAJsetrsPFR1j++097UQUGOfXGkOksXaK+VLgNKzD0uK3dyl9Xh5GwCZOAOyZ
	 CRVDFDQn0dArMGK/CbUKfh9tx1VdSvpXrbaqhIJ825F13gEZiq4g9Xf3wwwFPB4kguaYJ
	 lqY7gRxRpvLsUzV2lHKzTZqpU4K6OH3GzS1TTNZ8VFxXamWjTi+G8+U+axZBg25hI6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=TDv9SPt1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.58
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010058.outbound.protection.outlook.com [52.101.84.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE152606A326;
	Fri, 25 Dec 2026 09:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE152606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=TDv9SPt1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YWMAO52lEaGjnVk9puW3bHI0mZT9LKprHv2fXip36Y7NdVJdRCwJLPi+ZpdZEE2jqhqJb+0JnSv7O8T7AbHTC9JdOx4aalg710Vlk+xbq8bgUgHndH7C9ff1yncTVTkP7qm0mGmjD5rx5Urr9/UB72KRsFRZ7OAMB1VS2mnTxnsd9T1DHBPi8IMVOO4xok11ZFDOQMRnS7WnXL3xShFFt432OIqHp2UuLHMugQ7Z3f/Bsra5KdtDWymkSV1sOqumsymvwL6xldoQm7cj4Tmp1m8uxoOZcfLS9Ybqg8KWBODpI+kKKfsLkToEk5dYxd5M0eK+7mV2ER/pV4d6+yJC0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XW4bjmi4CjXz36rlG8HszKwJS+W+cJCcwiw+sdKxip8=;
 b=kX7iYl8liwejx8Y+tJnQO+StrI10PnU9NQEYe7rqdGkjB8XfZiEq3XZ4wSGtrGewEC2bwtCfD5ZMunDBWKrNlLaT4fPmm8p6C9qm+bSwKf5owKrQYJW4cyc6LidryoRISyFLtM7Qx1KJl9NURf9rzt2JIR6oLStmnlGnrEaLSLJ2Qyz3J0sCmXCQoVQSHm3jfDqk8KTopQ+P+HgFsVgea5aGb1/uw2h9ILrGCGtZf55SRg92aDD6VhDkrBQD/Dpr4QUxSRVz4BMCM+A5wKSaT6kS9XJRABI0nLgzjPSHJTPM44Gbd4pNnIzmUNRJRXj6fJQPhj94hUdZ7OEEckchZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XW4bjmi4CjXz36rlG8HszKwJS+W+cJCcwiw+sdKxip8=;
 b=TDv9SPt16Wiu00vyo8te2L/OotGhbjNobVMbUCiFvCxzzoKZ0rjsMwuTOxkXYVjl+RGgZo6Y7TUdlCARf9FoyX7Br17rtkkm5GpBgsoQ7HyZ5QSjn85DSDznl2SNZxn6Tl/MGNmB/8UpqqHtBz8EmQbVMfPBhbUAm6r4e2uPqq8=
Received: from PA7P264CA0022.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2df::10)
 by GV2PR06MB11125.eurprd06.prod.outlook.com (2603:10a6:150:340::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 09:22:42 +0000
Received: from ZR1PEPF0000E462.eurprd04.prod.outlook.com
 (2603:10a6:102:2df:cafe::4) by PA7P264CA0022.outlook.office365.com
 (2603:10a6:102:2df::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 09:22:41 +0000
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
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 09:22:40 +0000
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
Subject: [PATCH v3 2/3] i2c: add NXP SC18IM704 UART to I2C bus bridge driver
Date: Fri, 25 Dec 2026 09:22:34 +0000
Message-ID: <20261225092235.1647033-3-johannes.schneider@leica-geosystems.com>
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
X-OriginalArrivalTime: 25 Dec 2026 09:22:36.0021 (UTC) FILETIME=[7A8B8A50:01DD9451]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E462:EE_|GV2PR06MB11125:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ba659bc9-7153-4435-187f-08df62689f6f
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|261223233116899003|1800799024|36860700016|376014|82310400026|18002099003|22082099003|261028144727099003|10067099003|261026130827099003|261022115727099003|261022105027099003|261022075727099003|261021130227099003|261009220027099003|261022113327099003|261009223327099003|261009223027099003|261102123227099003|261021123027099003|261009221227099003|261021135927099003|261021133027099003|261009221727099003|261021121427099003|261026135527099003|261026121527099003|261026140227099003|6133799003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	T2YyxKq8eAebYv+Imfoy4gfjAy8SCpLoNwGit168Kvw1SZ91UG5+rKTsNT0HrIc6nB3LoTttGMr6h8jF2MDMd3MzRYgGlpk5pKzBp5lU7Z1O9En9RnK5ogTRbU/AneH9Q+aW3yWBwmjc4zeKcnY9vXlG62leyogEd+DE2H/9usGLntqmneS+n7pKKFMBDuapaeHgFOHql4j42J/yybLBWn+nIqBkABjfz7VxDfqNwm0zBHRR6G0keALAcH1qVERhrnOLSCFSuqq0mj+daxFt96l4b/tuYo1B+Gxqu7xaPq/XIRtrLtnB8QBNO2FMIL0ZNdp9BMg1dE/1rf8RU9zZ/rqfIMDtPH/4t6eJhEvBhfq7uI/XDASJmj8CibFP+CA01/Z/Rj4iI7UQs58I+w/hkmPRsjwE5ymoqaES6OpI1bl5Wqw1RUsUNnDO+Xz+zbSCScaN0v+TSK3pr18zdYqjJ81c6cZfvX6cKkHtfzXFwaJkCSW2F9pe5ytox2EYaVg70InUvehkmaeVN5gTN8GPhhbjwUA6go43ACRNvvz3fHrfA8Mlq3eEv3KNcEY0Sm3Fcrys1c8uBbSVOVrm1EEfXQyud400iBsuSlTFW8LthaAR9HDQ3zsW7PlgieRojr4f9qoaWoUvVmNs90WrTfoDgqS1G0ycCs8fMM6d5RSwYkE=
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(261223233116899003)(1800799024)(36860700016)(376014)(82310400026)(18002099003)(22082099003)(261028144727099003)(10067099003)(261026130827099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021130227099003)(261009220027099003)(261022113327099003)(261009223327099003)(261009223027099003)(261102123227099003)(261021123027099003)(261009221227099003)(261021135927099003)(261021133027099003)(261009221727099003)(261021121427099003)(261026135527099003)(261026121527099003)(261026140227099003)(6133799003)(11063799006)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3HHD6I8RlBJqsTAPRvQ6lMuv2cWfaFOf+LqNrDbKOtome1mAD+62KQW7SA8rpzl5LMj+QYb3hLY1hTjkUyob6DRADiXZHzpnoanSmSDetFRVPfR9hNJsdxPG73BW20SUvPY2fmNg+q2fHkIzqAEVx/DwGhf2ZfKz5DI+HC/xs6bPOsNHLDNjM+aJvhgN+ZDYc/2Kk3fY0MT7Vxs0pZXzJMJviHEqpROJIbfUlr2iS4/nDKg3LaudQASkevithVYPKuF9ZW7Yxyb2sPUa9vUhsbP0Ohw+pvvvJ1k0iT+a+fIVH3aHTbb+ClJVyg5QJrxouRHuKeZr06wgu1PhqoQjMqeCBQPlCGa9a5Z90H906UbAJN8tAa+iCFrCa38zpP7zNiHod9K6dvhoM6uNq0EvWg2OfuPA2ua5tTRX4IHlcj0Za23VSdCyp+Fkj0u9yjas
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 09:22:40.0240
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ba659bc9-7153-4435-187f-08df62689f6f
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E462.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR06MB11125

Add a serdev driver registering an I2C adapter for the SC18IM704.

Each transfer is sent as one command frame, START/address/length/data
per message and a final STOP, followed by a read of the I2C status
register. One round trip thus returns the read data and the status,
which maps to -ENXIO (address NACK), -EIO (data NACK) or -ETIMEDOUT.
A failed transfer returns only the status byte, so a failed read ends
in the receive timeout. That timeout is derived from the UART and I2C
rates rather than a fixed second, with a 200 ms margin: a single long
line printed on a 115200 baud serial console was seen to delay the
reply by almost 100 ms.

Frames, the status read included, must fit the bridge's 256-byte
FIFO, and the one-byte length field rules out zero-length messages
and with it SMBus quick commands.

The datasheet only documents a repeated START after a write, so a
read must be the last message of a transfer. The bridge takes up to
0.9 ms per written byte, well beyond what the bus clock implies, so
the timeout allows 1 ms per written byte. When a reply comes back
short or garbled, or a command goes out only in part, the driver waits
out the bridge's command timeout so the remains cannot mix with the
next command or its reply. Register writes end with a status read, so
they have taken effect when they return.

On probe the bridge is taken out of reset if reset-gpios is given and
its "OK" greeting awaited. Without a reset line it may still run at the
rate a previous probe set, so that rate is tried after the reset rate.
The bridge is then switched to the fastest standard baud rate up to
max-speed. Reset is held while vdd comes up and reasserted before it
goes down, so the reset line never drives an unpowered bridge.

Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
 MAINTAINERS                        |   1 +
 drivers/i2c/busses/Kconfig         |  11 +
 drivers/i2c/busses/Makefile        |   1 +
 drivers/i2c/busses/i2c-sc18im704.c | 505 +++++++++++++++++++++++++++++
 4 files changed, 518 insertions(+)
 create mode 100644 drivers/i2c/busses/i2c-sc18im704.c

diff --git a/MAINTAINERS b/MAINTAINERS
index b4374d8cf786..96088c31c82f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20492,6 +20492,7 @@ M:	Johannes Schneider <johannes.schneider@leica-geosystems.com>
 L:	linux-i2c@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
+F:	drivers/i2c/busses/i2c-sc18im704.c
 
 NXP SGTL5000 DRIVER
 M:	Fabio Estevam <festevam@gmail.com>
diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
index 8e54f24bb06d..7a7df38cec5b 100644
--- a/drivers/i2c/busses/Kconfig
+++ b/drivers/i2c/busses/Kconfig
@@ -1456,6 +1456,17 @@ config I2C_ROBOTFUZZ_OSIF
 	  This driver can also be built as a module.  If so, the module
 	  will be called i2c-osif.
 
+config I2C_SC18IM704
+	tristate "NXP SC18IM704 UART to I2C bridge"
+	depends on SERIAL_DEV_BUS
+	help
+	  If you say yes to this option, support will be included for the
+	  NXP SC18IM704 UART to I2C bus bridge, described in the device tree
+	  as a child of the UART it is connected to.
+
+	  This driver can also be built as a module.  If so, the module
+	  will be called i2c-sc18im704.
+
 config I2C_TAOS_EVM
 	tristate "TAOS evaluation module"
 	depends on TTY
diff --git a/drivers/i2c/busses/Makefile b/drivers/i2c/busses/Makefile
index f19df25eb9e2..91f24a953c99 100644
--- a/drivers/i2c/busses/Makefile
+++ b/drivers/i2c/busses/Makefile
@@ -144,6 +144,7 @@ obj-$(CONFIG_I2C_CP2615) += i2c-cp2615.o
 obj-$(CONFIG_I2C_PARPORT)	+= i2c-parport.o
 obj-$(CONFIG_I2C_PCI1XXXX)	+= i2c-mchp-pci1xxxx.o
 obj-$(CONFIG_I2C_ROBOTFUZZ_OSIF)	+= i2c-robotfuzz-osif.o
+obj-$(CONFIG_I2C_SC18IM704)	+= i2c-sc18im704.o
 obj-$(CONFIG_I2C_TAOS_EVM)	+= i2c-taos-evm.o
 obj-$(CONFIG_I2C_TINY_USB)	+= i2c-tiny-usb.o
 obj-$(CONFIG_I2C_VIPERBOARD)	+= i2c-viperboard.o
diff --git a/drivers/i2c/busses/i2c-sc18im704.c b/drivers/i2c/busses/i2c-sc18im704.c
new file mode 100644
index 000000000000..60839d95d2a0
--- /dev/null
+++ b/drivers/i2c/busses/i2c-sc18im704.c
@@ -0,0 +1,505 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * NXP SC18IM704 UART to I2C bus bridge
+ *
+ * Datasheet: https://www.nxp.com/docs/en/data-sheet/SC18IM704.pdf
+ */
+
+#include <linux/completion.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/jiffies.h>
+#include <linux/math64.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/property.h>
+#include <linux/regulator/consumer.h>
+#include <linux/serdev.h>
+#include <linux/spinlock.h>
+#include <linux/string.h>
+#include <linux/units.h>
+
+#define SC18IM704_CMD_START		'S'
+#define SC18IM704_CMD_STOP		'P'
+#define SC18IM704_CMD_READ_REG		'R'
+#define SC18IM704_CMD_WRITE_REG		'W'
+
+#define SC18IM704_REG_BRG0		0x00
+#define SC18IM704_REG_BRG1		0x01
+#define SC18IM704_REG_I2C_CLK_L		0x07
+#define SC18IM704_REG_I2C_CLK_H		0x08
+#define SC18IM704_REG_I2C_STAT		0x0a
+
+#define SC18IM704_STAT_OK		0xf0
+#define SC18IM704_STAT_NACK_ADDR	0xf1
+#define SC18IM704_STAT_NACK_DATA	0xf2
+#define SC18IM704_STAT_TIMEOUT		0xf8
+
+/* baud = BRG_CLK / (16 + BRG) */
+#define SC18IM704_BRG_CLK		7372800
+#define SC18IM704_RESET_BAUD		9600
+
+/* f_scl = I2C_CLK / (8 * I2CClk) */
+#define SC18IM704_I2C_CLK		(15 * HZ_PER_MHZ)
+#define SC18IM704_I2C_CLK_MIN		5
+#define SC18IM704_I2C_CLK_MAX		255
+#define SC18IM704_I2C_CLK_RESET		19
+#define SC18IM704_I2C_HZ_MIN		DIV_ROUND_UP(SC18IM704_I2C_CLK, \
+						     8 * SC18IM704_I2C_CLK_MAX)
+
+#define SC18IM704_FIFO_SIZE		256
+#define SC18IM704_STARTUP_MS		100
+#define SC18IM704_CMD_TIMEOUT_MS	700
+/* a long line on a serial console can delay a reply by almost 100 ms */
+#define SC18IM704_TIMEOUT_MARGIN_MS	200
+/* an I2C write measured up to 900 us per byte, more at higher baud rates */
+#define SC18IM704_WRITE_BYTE_US		1000
+
+/* the standard rates the baud rate generator divides exactly, fastest first */
+static const unsigned int sc18im704_bauds[] = {
+	460800, 230400, 115200, 57600, 38400, 19200, 9600,
+};
+
+static const u8 sc18im704_stat_cmd[] = {
+	SC18IM704_CMD_READ_REG, SC18IM704_REG_I2C_STAT, SC18IM704_CMD_STOP,
+};
+
+struct sc18im704 {
+	struct serdev_device *serdev;
+	struct i2c_adapter adap;
+	unsigned int baud;
+	unsigned int i2c_hz;
+
+	/* protects the rx_* fields against the serdev receive path */
+	spinlock_t rx_lock;
+	struct completion rx_done;
+	size_t rx_len;
+	size_t rx_want;
+	u8 rx_buf[SC18IM704_FIFO_SIZE + 1];
+	u8 tx_buf[SC18IM704_FIFO_SIZE];
+};
+
+static size_t sc18im704_receive_buf(struct serdev_device *serdev,
+				    const u8 *buf, size_t count)
+{
+	struct sc18im704 *priv = serdev_device_get_drvdata(serdev);
+	size_t n;
+
+	spin_lock(&priv->rx_lock);
+	n = min(count, priv->rx_want - priv->rx_len);
+	memcpy(priv->rx_buf + priv->rx_len, buf, n);
+	priv->rx_len += n;
+	if (n && priv->rx_len == priv->rx_want)
+		complete(&priv->rx_done);
+	spin_unlock(&priv->rx_lock);
+
+	return count;
+}
+
+static const struct serdev_device_ops sc18im704_serdev_ops = {
+	.receive_buf = sc18im704_receive_buf,
+	.write_wakeup = serdev_device_write_wakeup,
+};
+
+static unsigned long sc18im704_timeout(struct sc18im704 *priv,
+				       size_t uart_bytes, size_t i2c_bytes,
+				       size_t wr_bytes)
+{
+	u64 us = div_u64((u64)uart_bytes * 10 * USEC_PER_SEC, priv->baud) +
+		 div_u64((u64)i2c_bytes * 9 * USEC_PER_SEC, priv->i2c_hz) +
+		 (u64)wr_bytes * SC18IM704_WRITE_BYTE_US;
+
+	return usecs_to_jiffies(2 * us) +
+	       msecs_to_jiffies(SC18IM704_TIMEOUT_MARGIN_MS);
+}
+
+static void sc18im704_arm(struct sc18im704 *priv, size_t rx_want)
+{
+	spin_lock(&priv->rx_lock);
+	priv->rx_len = 0;
+	priv->rx_want = rx_want;
+	reinit_completion(&priv->rx_done);
+	spin_unlock(&priv->rx_lock);
+}
+
+/* Returns the number of bytes received and stops receiving. */
+static size_t sc18im704_wait(struct sc18im704 *priv, unsigned long timeout)
+{
+	size_t len;
+
+	wait_for_completion_timeout(&priv->rx_done, timeout);
+
+	spin_lock(&priv->rx_lock);
+	len = priv->rx_len;
+	priv->rx_want = len;
+	spin_unlock(&priv->rx_lock);
+
+	return len;
+}
+
+static int sc18im704_stat_to_errno(u8 stat)
+{
+	switch (stat) {
+	case SC18IM704_STAT_OK:
+		return 0;
+	case SC18IM704_STAT_NACK_ADDR:
+		return -ENXIO;
+	case SC18IM704_STAT_NACK_DATA:
+		return -EIO;
+	case SC18IM704_STAT_TIMEOUT:
+		return -ETIMEDOUT;
+	default:
+		return -EPROTO;
+	}
+}
+
+/*
+ * Wait out the bridge's command timeout, so that the remains of a command or
+ * its reply cannot mix with the next one, and return @err.
+ */
+static int sc18im704_resync(struct sc18im704 *priv, int err)
+{
+	sc18im704_arm(priv, 0);
+	msleep(SC18IM704_CMD_TIMEOUT_MS);
+
+	return err;
+}
+
+static int sc18im704_check_stat(struct sc18im704 *priv, u8 stat)
+{
+	int ret = sc18im704_stat_to_errno(stat);
+
+	return ret == -EPROTO ? sc18im704_resync(priv, ret) : ret;
+}
+
+/*
+ * Send @tx and collect up to @rx_want bytes into priv->rx_buf.
+ * Returns the number of bytes received or a negative error code.
+ */
+static int sc18im704_xchg(struct sc18im704 *priv, const u8 *tx, size_t tx_len,
+			  size_t rx_want, unsigned long timeout)
+{
+	ssize_t ret;
+
+	sc18im704_arm(priv, rx_want);
+
+	ret = serdev_device_write(priv->serdev, tx, tx_len, timeout);
+	if (ret < 0) {
+		sc18im704_arm(priv, 0);
+		return ret;
+	}
+	if (ret != tx_len)
+		return sc18im704_resync(priv, -ETIMEDOUT);
+
+	if (!rx_want)
+		return 0;
+
+	return sc18im704_wait(priv, timeout);
+}
+
+static int sc18im704_read_stat(struct sc18im704 *priv)
+{
+	size_t len = sizeof(sc18im704_stat_cmd);
+	int ret;
+
+	ret = sc18im704_xchg(priv, sc18im704_stat_cmd, len, 1,
+			     sc18im704_timeout(priv, len + 1, 0, 0));
+	if (ret < 0)
+		return ret;
+	if (ret != 1)
+		return sc18im704_resync(priv, -ETIMEDOUT);
+	if (sc18im704_stat_to_errno(priv->rx_buf[0]) == -EPROTO)
+		return sc18im704_resync(priv, -EPROTO);
+
+	return priv->rx_buf[0];
+}
+
+/* Send a command; once it is out, the bridge executes it. */
+static int sc18im704_send(struct sc18im704 *priv, const u8 *cmd, size_t len)
+{
+	return sc18im704_xchg(priv, cmd, len, 0,
+			      sc18im704_timeout(priv, len, 0, 0));
+}
+
+/* Return once the bridge has executed the commands sent before. */
+static int sc18im704_sync(struct sc18im704 *priv)
+{
+	/* the bridge answers in order, so the reply follows the commands */
+	int ret = sc18im704_read_stat(priv);
+
+	return ret < 0 ? ret : 0;
+}
+
+static int sc18im704_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
+			  int num)
+{
+	struct sc18im704 *priv = i2c_get_adapdata(adap);
+	size_t tx_len = 0, rx_len = 0, i2c_bytes = 0, wr_bytes = 0, off = 0;
+	u8 *tx = priv->tx_buf;
+	int i, ret;
+
+	for (i = 0; i < num; i++) {
+		struct i2c_msg *msg = &msgs[i];
+		bool rd = msg->flags & I2C_M_RD;
+
+		/* SMBus emulation passes I2C_CLIENT_PEC on and adds the PEC itself */
+		if (msg->flags & ~(I2C_M_RD | I2C_M_DMA_SAFE | I2C_CLIENT_PEC))
+			return -EOPNOTSUPP;
+
+		/* the bridge only repeats a START after a write */
+		if (rd && i != num - 1)
+			return -EOPNOTSUPP;
+
+		/* START, address, length, data, the final STOP and the status read */
+		if (tx_len + 3 + (rd ? 0 : msg->len) + 1 +
+		    sizeof(sc18im704_stat_cmd) > SC18IM704_FIFO_SIZE ||
+		    rx_len + (rd ? msg->len : 0) > SC18IM704_FIFO_SIZE)
+			return -EOPNOTSUPP;
+
+		tx[tx_len++] = SC18IM704_CMD_START;
+		tx[tx_len++] = i2c_8bit_addr_from_msg(msg);
+		tx[tx_len++] = msg->len;
+		if (rd) {
+			rx_len += msg->len;
+		} else {
+			memcpy(tx + tx_len, msg->buf, msg->len);
+			tx_len += msg->len;
+			wr_bytes += msg->len;
+		}
+		i2c_bytes += msg->len + 1;
+	}
+	tx[tx_len++] = SC18IM704_CMD_STOP;
+	memcpy(tx + tx_len, sc18im704_stat_cmd, sizeof(sc18im704_stat_cmd));
+	tx_len += sizeof(sc18im704_stat_cmd);
+
+	ret = sc18im704_xchg(priv, tx, tx_len, rx_len + 1,
+			     sc18im704_timeout(priv, tx_len + rx_len + 1,
+					       i2c_bytes, wr_bytes));
+	if (ret < 0)
+		return ret;
+	if (ret == rx_len + 1)
+		ret = sc18im704_check_stat(priv, priv->rx_buf[rx_len]);
+	else if (ret == 1 && priv->rx_buf[0] != SC18IM704_STAT_OK)
+		/* a failed transfer returns no data, only the status byte */
+		ret = sc18im704_check_stat(priv, priv->rx_buf[0]);
+	else
+		ret = sc18im704_resync(priv, -ETIMEDOUT);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < num; i++) {
+		if (!(msgs[i].flags & I2C_M_RD))
+			continue;
+		memcpy(msgs[i].buf, priv->rx_buf + off, msgs[i].len);
+		off += msgs[i].len;
+	}
+
+	return num;
+}
+
+static u32 sc18im704_func(struct i2c_adapter *adap)
+{
+	return I2C_FUNC_I2C | (I2C_FUNC_SMBUS_EMUL & ~I2C_FUNC_SMBUS_QUICK);
+}
+
+static const struct i2c_algorithm sc18im704_algo = {
+	.xfer = sc18im704_xfer,
+	.functionality = sc18im704_func,
+};
+
+static const struct i2c_adapter_quirks sc18im704_quirks = {
+	.flags = I2C_AQ_NO_ZERO_LEN,
+	.max_read_len = SC18IM704_FIFO_SIZE - 1,
+	.max_write_len = SC18IM704_FIFO_SIZE - 4 - sizeof(sc18im704_stat_cmd),
+};
+
+static void sc18im704_set_host_baud(struct sc18im704 *priv, unsigned int baud)
+{
+	serdev_device_set_baudrate(priv->serdev, baud);
+	priv->baud = baud;
+}
+
+static int sc18im704_set_baud(struct sc18im704 *priv, unsigned int baud)
+{
+	u16 brg = SC18IM704_BRG_CLK / baud - 16;
+	u8 cmd[] = {
+		SC18IM704_CMD_WRITE_REG,
+		SC18IM704_REG_BRG0, brg & 0xff,
+		SC18IM704_REG_BRG1, brg >> 8,
+		SC18IM704_CMD_STOP,
+	};
+	int ret;
+
+	ret = sc18im704_send(priv, cmd, sizeof(cmd));
+	if (ret)
+		return ret;
+
+	serdev_device_wait_until_sent(priv->serdev,
+				      sc18im704_timeout(priv, sizeof(cmd), 0, 0));
+	sc18im704_set_host_baud(priv, baud);
+
+	return 0;
+}
+
+static int sc18im704_set_i2c_clk(struct sc18im704 *priv, u8 clk)
+{
+	u8 cmd[] = {
+		SC18IM704_CMD_WRITE_REG,
+		SC18IM704_REG_I2C_CLK_L, clk,
+		SC18IM704_REG_I2C_CLK_H, 0,
+		SC18IM704_CMD_STOP,
+	};
+	int ret;
+
+	ret = sc18im704_send(priv, cmd, sizeof(cmd));
+	if (ret)
+		return ret;
+
+	priv->i2c_hz = SC18IM704_I2C_CLK / (8 * clk);
+
+	return sc18im704_sync(priv);
+}
+
+static int sc18im704_connect(struct sc18im704 *priv, struct gpio_desc *reset,
+			     unsigned int baud)
+{
+	struct device *dev = &priv->serdev->dev;
+	int ret;
+
+	sc18im704_set_host_baud(priv, SC18IM704_RESET_BAUD);
+
+	if (reset) {
+		sc18im704_arm(priv, 2);
+		fsleep(10);
+		gpiod_set_value_cansleep(reset, 0);
+		if (sc18im704_wait(priv, msecs_to_jiffies(SC18IM704_STARTUP_MS)) != 2 ||
+		    memcmp(priv->rx_buf, "OK", 2))
+			return dev_err_probe(dev, -ENODEV, "no OK after reset\n");
+	} else if (sc18im704_read_stat(priv) < 0) {
+		/* still running at the rate a previous probe set */
+		sc18im704_set_host_baud(priv, baud);
+	}
+
+	if (priv->baud != baud) {
+		ret = sc18im704_set_baud(priv, baud);
+		if (ret)
+			return ret;
+	}
+
+	ret = sc18im704_read_stat(priv);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "no response at %u baud\n",
+				     priv->baud);
+
+	return 0;
+}
+
+static void sc18im704_assert_reset(void *reset)
+{
+	gpiod_set_value_cansleep(reset, 1);
+}
+
+static int sc18im704_probe(struct serdev_device *serdev)
+{
+	struct device *dev = &serdev->dev;
+	u32 baud, max_baud = sc18im704_bauds[0];
+	u32 i2c_hz = I2C_MAX_STANDARD_MODE_FREQ;
+	struct gpio_desc *reset;
+	struct sc18im704 *priv;
+	unsigned int clk, i;
+	int ret;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->serdev = serdev;
+	priv->baud = SC18IM704_RESET_BAUD;
+	priv->i2c_hz = SC18IM704_I2C_CLK / (8 * SC18IM704_I2C_CLK_RESET);
+	spin_lock_init(&priv->rx_lock);
+	init_completion(&priv->rx_done);
+	serdev_device_set_drvdata(serdev, priv);
+	serdev_device_set_client_ops(serdev, &sc18im704_serdev_ops);
+
+	device_property_read_u32(dev, "max-speed", &max_baud);
+	for (i = 0; i < ARRAY_SIZE(sc18im704_bauds); i++)
+		if (sc18im704_bauds[i] <= max_baud)
+			break;
+	if (i == ARRAY_SIZE(sc18im704_bauds))
+		return dev_err_probe(dev, -EINVAL, "unsupported max-speed %u\n",
+				     max_baud);
+	baud = sc18im704_bauds[i];
+
+	device_property_read_u32(dev, "clock-frequency", &i2c_hz);
+	if (i2c_hz < SC18IM704_I2C_HZ_MIN || i2c_hz > I2C_MAX_FAST_MODE_FREQ)
+		return dev_err_probe(dev, -EINVAL,
+				     "unsupported clock-frequency %u\n", i2c_hz);
+	clk = DIV_ROUND_UP(SC18IM704_I2C_CLK, 8 * i2c_hz);
+	clk = max(clk, SC18IM704_I2C_CLK_MIN);
+
+	reset = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset), "failed to get reset\n");
+
+	ret = devm_regulator_get_enable(dev, "vdd");
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable vdd\n");
+	/* the supply may just have come up: let the power-on greeting go by */
+	if (!reset)
+		msleep(SC18IM704_STARTUP_MS);
+
+	if (reset) {
+		/* reassert reset before vdd is switched off */
+		ret = devm_add_action_or_reset(dev, sc18im704_assert_reset, reset);
+		if (ret)
+			return ret;
+	}
+
+	ret = devm_serdev_device_open(dev, serdev);
+	if (ret)
+		return ret;
+
+	serdev_device_set_flow_control(serdev, false);
+	ret = serdev_device_set_parity(serdev, SERDEV_PARITY_NONE);
+	if (ret)
+		return ret;
+
+	ret = sc18im704_connect(priv, reset, baud);
+	if (ret)
+		return ret;
+
+	ret = sc18im704_set_i2c_clk(priv, clk);
+	if (ret)
+		return ret;
+
+	priv->adap.owner = THIS_MODULE;
+	priv->adap.algo = &sc18im704_algo;
+	priv->adap.quirks = &sc18im704_quirks;
+	priv->adap.dev.parent = dev;
+	device_set_node(&priv->adap.dev, dev_fwnode(dev));
+	snprintf(priv->adap.name, sizeof(priv->adap.name), "SC18IM704 at %s",
+		 dev_name(dev));
+	i2c_set_adapdata(&priv->adap, priv);
+
+	return devm_i2c_add_adapter(dev, &priv->adap);
+}
+
+static const struct of_device_id sc18im704_of_match[] = {
+	{ .compatible = "nxp,sc18im704" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, sc18im704_of_match);
+
+static struct serdev_device_driver sc18im704_driver = {
+	.probe = sc18im704_probe,
+	.driver = {
+		.name = "i2c-sc18im704",
+		.of_match_table = sc18im704_of_match,
+	},
+};
+module_serdev_device_driver(sc18im704_driver);
+
+MODULE_DESCRIPTION("NXP SC18IM704 UART to I2C bus bridge");
+MODULE_LICENSE("GPL");
-- 
2.53.0

