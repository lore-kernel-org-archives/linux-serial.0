Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798007593;
	b=FpuJ/HuIpb5lOP97S7ySooqeE+4sXkynuqEmqTQEc/H7f1DC11hjVxuJ5g9NxpO3oFhr
	 1Olu6KebxxNHM10BEhrgTum3rO7I0yysZLGZIvBMMtx8fhf4fNBFIjzMRnnq+ddi4jPe6
	 BkYsTGFAZJxqocL9XGcqxtYfxOjHInaO2FubM+utm+7OI9UqUGE99jsyDINAGfB4NAxm0
	 3WU+vwdF4FLbIn1Fu9EsC5cKUEr4Em5QRdTam+iM36ej35ZtMKl4iaZISUrqg+u/VXOdQ
	 iQfPbAjBth+PxOXoAzuV+jcGtRrmfooKz5lYxqx3TCbf+g2dkO2IlN2dx9kFK02pdqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007593;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-OriginalArrivalTime:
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
	bh=2iNkxREYVE+GP9vSZT049T9I6R4PINd/vxbJRvGyW8U=;
	b=TWTq3yUIVeArZQUxTH3VBkqP9eRQ29Dn+eS71+HzJLL16fKYWqvhZ1P0i3nhFAHoi9uC
	 jmptiY74FhAEwC6y5QMtwtktWzAWEQJXhd5/3ozKCr8qBe8abs2TQK4Ay56w4Q9M+/qAE
	 YTBeDUZgfJTfFd1qixeyZ3QLMivzk+32FME5jjGG2BAeR2nVXmcVL8KEq+2geFDdT5Ado
	 WpLUQxM36S2X3cYgKFazkeuQJGB23Qz0SiWCyi7N46aWGmwVyYdRrbzBIi/XCWhJ9rt5I
	 E48uybQ5a1zW5Db05E/G2PKNH04zyM5R2OqDnkFJ2zcWybqwMQszzWBI54SPr3NYuqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=kIRvFnHQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.14
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010014.outbound.protection.outlook.com [52.101.69.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65235606A333;
	Wed, 23 Dec 2026 06:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65235606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=kIRvFnHQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jqCWQ+XSQ/8YXgTRgUyq6SgDJMGLTwE/+FrtARREO3VHRzYUxe+tZKX+7SG/VAxL5s64WI1nPVuzUtwshREFf9P9Xt3Js082gwiYrmmTkpTQApd252LdK6++0POxXeK9XoRcQPRARftxR59RcMGZYVSD9vMNIu9qrcZ8NNJjonGFrTICq6X9Qxtq6AYV0JHoKqHilor5Z9NliOHelg+tthVs1zqPbsXb2NySFoV6wrmfWrb6mgWyMdnk7a9p0KWZHVZ9metg7WdqacINGW4QRgBgtw3utsfOjnllGm4ptqSaGugZ/YU3xUQ+IAOcLst/VC9aGDqbZrwXmrtaCvC8zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2iNkxREYVE+GP9vSZT049T9I6R4PINd/vxbJRvGyW8U=;
 b=lSr/2bVzqGgorvi1JjTS3FuXGCdEsYlXhl9IYUnme5mMmmkKtabB5lThO11MrtCl+ujQtEPktMSoqHnW76Ro2tHsB1CkncWrm8LExkaU63pHgOCPpGMSViuag9uwUx5OzwCQDD04J9MzpY/Pf9FPGlKV66KMDJ3PudOMAa5GMnLiZRLb/SU5Ek498fNEQTPh9cF2iFCVDPCXUPR/lx/mW3Eb9uqVDp7ZdAN2rzFQ05z8sPdukajFqYcwYQJPjLU3DApUCyg49EG7Jmx9mnoF3hGPy2Yfb/rKO+HsEZ/CIQqMYDeB7we/retaEtdcvGM/Dyh0cH4pi8IOOe4t0Lm+Jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2iNkxREYVE+GP9vSZT049T9I6R4PINd/vxbJRvGyW8U=;
 b=kIRvFnHQGRBfWNCz1ErcYhMFQCSkN9Coayp63ISlYIQ/xSgqPXFZUKkJKuTOc9U/za2iXYoh4NuZYf31lkZ6nYyEK+mZL6QB00zuBf9OM/a8yz1IdeBhKWr/y/Ktp5HYCXtHYuZ4T1U0zzOVMM0qKrNqiC1Y1/xvKKnGpwABD84=
Received: from DB9PR01CA0003.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::8) by OSKPR06MB10074.eurprd06.prod.outlook.com
 (2603:10a6:e10:9d::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Wed, 23 Dec
 2026 06:33:05 +0000
Received: from DB1PEPF000509E6.eurprd03.prod.outlook.com
 (2603:10a6:10:1d8:cafe::93) by DB9PR01CA0003.outlook.office365.com
 (2603:10a6:10:1d8::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 06:33:05 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 193.8.40.99)
 smtp.mailfrom=leica-geosystems.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 DB1PEPF000509E6.mail.protection.outlook.com (10.167.242.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 06:33:04 +0000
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
Subject: [PATCH v2 0/4] i2c: add NXP SC18IM704 UART to I2C bus bridge
Date: Wed, 23 Dec 2026 06:32:59 +0000
Message-ID: <20261223063303.990787-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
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
X-OriginalArrivalTime: 23 Dec 2026 06:33:03.0889 (UTC) FILETIME=[76A7E010:01DD92A7]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E6:EE_|OSKPR06MB10074:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: d00db889-fa08-4c19-ac45-08df60be9967
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|23010399003|376014|56012099006|11063799006|6133799003|13003099007|3023799007|18002099003|261009221227099003|261021121427099003|261021123027099003|261009223327099003|261026140227099003|261009223027099003|261028144727099003|261022105027099003|261022075727099003|261009220027099003|261102123227099003|261009221727099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	dSn0PUMde6OHLgiXcvA2OxsYU9+d/MGe5SocgEZr2frTIXu58sS+qdu+HK1Mr/+LsH/jl5Gz4TCodnnAHqG2ImDHdRyFT8K9/158Zyg0Vf348TQNOz8eKViYH5vVUpjhwuKKF/kOk9Qw2j+QHkKRYrGykt96ODcPkF6jSd1ZcgucyptY3yM+4nw4+zTb8yU8WSrSwHHw7jV/15hwYHKM/7h8xiuY5TiW5u5bHW8cq18q6IFL/SyH3dQQnSCvSiIe4Nyev/peWRo3wTgVJgGI+24zEAfWzC18dRA2nT9Zf7grA5hY5ltDosN39CUqH3h2SEDkJmMnBtE68a7nXd+bll8nlAb424R3KJ3AgaVvi9zgOCF4nuLqqaT/Ug2LmBrQgR+kOizkHZqDpYBSEqCZPCVop129vfUHfjR5AlICCnmPwRhN2EHOQ0PtsbyJDxYSMR0kqIuq9sDUx6XSWnlQ3sMhgaD3FG8UHo0nmL79cyeSZiuGw3NQnen9xeayfKhY34TYPW7ngX9J1vv1KqZfizzp5zwCo2Kaqo5itSX5EVH2qXwVxSCaxGTqSB/HWEjArIMqHAGIBai/jBdm8kbYSahi/kLeDr0uJjHKEcjFppv/BLnquY5yk48rXkb0He+En32ZdIceqaIwiVcWaHlGNQ==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(13003099007)(3023799007)(18002099003)(261009221227099003)(261021121427099003)(261021123027099003)(261009223327099003)(261026140227099003)(261009223027099003)(261028144727099003)(261022105027099003)(261022075727099003)(261009220027099003)(261102123227099003)(261009221727099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BrZ2rIFyFqS5RMPNdA9HqMw3NwFF703nR8oEapILOJdKWfGk++vmGAR2euppHLisD3VFvsNKoV91+1JnoIP09CbbsIE/FE99C9hxS6RPUqB69S5G1Y2UfH6+eabHiHUPhGgljoHUzhPu33k39OJgE2X90zXHnIYYJcMdTtd+AROfkFE4vWgkb/qANg1cvSyPl3pi/IjGqRGBwmdxBy+sVasIi8HPiwHoVDznq/WQwYxvFistY6dJeLW1cZW3ukaSynjnblpZSKIVoK8qrQgqCI3up59MshXwyYVsqcYX5mx9UR8EueFyHhvXZBhnxh/yNZIjer/MOB+1S4SImPhi7JB385ZMUpusL/LY0gTSWWp/0CM6GXjsi6XoU2YejpvmGaljgdjCOK6ju6a0DDsWlL9bzyieQptAiHoBwusCVmpVly/3omBMxyGZXwW6j2Kw
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:33:04.2222
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d00db889-fa08-4c19-ac45-08df60be9967
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E6.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSKPR06MB10074

The NXP SC18IM704 is an I2C bus controller with eight GPIOs that a
host drives over a UART with an ASCII command protocol. This series
adds its DT binding and a serdev driver that registers an I2C adapter
and a GPIO chip. Patch 1 lets a UART node have an i2c child at all.

The bridge limits what the adapter can offer:

- A transfer goes out as one command frame that must fit the 256-byte
  FIFO: reads up to 255 bytes, writes up to 252.
- The length field is one byte and cannot be zero, so there are no
  zero-length messages and no SMBus quick command.
- The datasheet only documents a repeated START after a write, so a
  read must be the last message of a transfer; anything else gets
  -EOPNOTSUPP. SMBus emulation never needs more.
- A failed transfer returns only the status byte, so a NACKed read
  waits for the full reply timeout. The timeout is derived from the
  configured rates; a NACKed read takes about 40 ms at 115200 baud and
  100 kHz.
- The bridge has no interrupt output, so the GPIOs have no IRQs.

Tested on an i.MX8MP EVK with the bridge on a UART and a PCA9632
(leds-pca963x) behind it, on this base:

- 255-byte reads and 252-byte writes read back without corruption
- -ENXIO for an address NACK, -EOPNOTSUPP for a read that is not last
- 100 consecutive write/read transfers without error
- GPIO get/set, single and multiple, concurrently with I2C traffic
- module unload and reload with leds-pca963x bound
- max-speed absent (460800 baud), 115200 and 20000 (19200 baud);
  clock-frequency 100 kHz, 400 kHz (375 kHz) and 1 MHz (rejected)
- an SMBus read with PEC reaches the device (the PCA9632 has no PEC,
  so it ends in -EBADMSG instead of v1's -EOPNOTSUPP)
- a GPIO write takes 1.7 ms at 115200 baud, up from 43 us in v1, which
  returned before the command was on the wire

v1 also ran at baud rates from 9600 to 460800 and bus clocks from
10 kHz to 400 kHz. The bridge takes longer per written byte than the
bus clock implies, from 0.09 ms at 115200 baud and 400 kHz to 0.9 ms at
460800 baud and 100 kHz, so the write timeout budgets 1 ms per byte.

The driver, the bindings and the commit messages were written with
Claude Code (Claude Opus 5.5) from the datasheet and from measurements
on the hardware above, and the tests were run with it. I reviewed the
code and the results. Build-tested with W=1 and sparse for arm64 and
um, checked with checkpatch --strict --codespell and dt_binding_check,
and an i.MX8MP EVK DT with the bridge under a UART passes dt-validate.

Changes in v2, from the Sashiko review of v1:
- New patch 1: allow i2c as a child node of a UART.
- dt-bindings: max-speed is a cap as in serial-peripheral-props: the
  bridge runs at the fastest standard rate up to it, 460800 baud by
  default. Add vdd-supply. Document that clock-frequency above 375 kHz
  runs at 375 kHz.
- Fix bytes arriving after an exchange being copied past rx_buf.
- Register and GPIO writes end with a status read, so they have taken
  effect when they return.
- After a partial write or a garbled status byte, wait out the
  bridge's command timeout.
- Accept I2C_CLIENT_PEC, which SMBus emulation passes on.
- Validate clock-frequency before computing the divider.
- Not changed: appending the 3-byte status read to a 256-byte frame
  does not overflow the FIFO; 252-byte writes at 460800 baud get their
  status reply.
- Link to v1: https://lore.kernel.org/all/20261222234237.4193143-1-johannes.schneider@leica-geosystems.com/

Johannes Schneider (4):
  dt-bindings: serial: allow i2c as child node
  dt-bindings: i2c: add NXP SC18IM704 UART to I2C bus bridge
  i2c: add NXP SC18IM704 UART to I2C bus bridge driver
  i2c: sc18im704: add GPIO support

 .../bindings/i2c/nxp,sc18im704.yaml           |  81 ++
 .../devicetree/bindings/serial/serial.yaml    |   2 +-
 MAINTAINERS                                   |   7 +
 drivers/i2c/busses/Kconfig                    |  12 +
 drivers/i2c/busses/Makefile                   |   1 +
 drivers/i2c/busses/i2c-sc18im704.c            | 699 ++++++++++++++++++
 6 files changed, 801 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
 create mode 100644 drivers/i2c/busses/i2c-sc18im704.c


base-commit: 0662b78f24f4917e5ee43cb7a8e976e92c3a686b
-- 
2.53.0

