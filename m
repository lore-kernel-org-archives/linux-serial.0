Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798190562;
	b=bHgUXRBxQ1IIuw8Kn3Idn7DoWzuXfUOGZmgQP21TfzdgR8SQVGIWUhgrBD8cajYWU7tr
	 KBfpzN+C2UMhsHh9LvRkUFE+xo151qsCgfycVTrwe0OmoW3BJT8E+x7qyxUdvWXuGKz7b
	 PG9JxoxYmhXLgK9uF4hj2ypnvi3V25nDEsZP711v/kB98QERC9KkNht/pXQGWzmsJCyyF
	 xBry9T7igNsz0JRcOgsp1jd1l6QZKggipZ/BgUqqES/moZSuB9jS8463LUpeVz+DXaEbF
	 2iEnHG5WvAVSsS9+UyNTSgy0a29vqIBss+3rCDQQTgW9s3b9G5HGtOtK45SRkIKShkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190562;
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
	bh=8SUEWs/2yNbIJMbIl9JgZkr8uXUWAS/EySqbDmfcLSI=;
	b=lz6RUEuukqrw6/hpgrNn0ZwzGp0Yi1q6R2pRnvlAjlY/yGZemwJ/Hij/V5hqEnZ9NRaY
	 UvIzF1oXvc6InSa85D5P++/SdB6RAxZrVeHIYIeBvOsy1+Xhs9/vHQYTP87rMAALTqWdb
	 M2PGygXgN8Zs/03F5lHJwybf/gjG9ZiiFrgbEwBGtFK9VRXOzH5X+9aJFo37UFB+Q2/V0
	 iLM6XN/CVVqAAe3jnApLq436sJneosVqNHIqEWIpnis7ILIvIAGpqbhIDoWfLB2aPAZaS
	 FyNfqicLTJAH+mUkEPqUggXJvRMD/7XiE8/IqnrEla7u1mKPFC0ohqDO+Qk3RmqFvsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=t+aGCNEJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.68
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013068.outbound.protection.outlook.com [52.101.83.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABF2606A31A;
	Fri, 25 Dec 2026 09:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=t+aGCNEJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sQBsyToj7Qw1CLFXCldeuBGgnvsa2yl/KYL+LDv3nXComTnLG/GYLy0Hhlkue+2ZjmyQ90I0Lf0H4t38PN43e493v/LB3zuHorFQ2qzBIg8GUimx/PAoVqX6bcBR2FuGeS0TlEOIIRYepmRv2bdUI+q03yWM1Y53/ZPiGH65wMfcq/AqYPuK9iLQVSrHcnp5t75vt0Ry5QHputXSRiTsM7TyvZp2OCkC/nOaxm5CxQkToXlWUmBndfUHZFaRaNLKMev6w2HIwv4OTwo8Dbr969wxjX1Wax3lnvNuLsMy+YC9x+0kKyeCJ7mUeL8/MTSXUaF8UmhxXeTpDBw34JJxsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8SUEWs/2yNbIJMbIl9JgZkr8uXUWAS/EySqbDmfcLSI=;
 b=zPDD2g8HljDmlS5m/LVIVF6RibSbqMMUwnpW2cBMof4crCIRqjMrDNBWOufcX0bcQJNokJ1vkDBmjgwoIKUbAArVnKXgFatqO6Mq/JXflD2+pAW83ixT00PYZLZYcitOGoNORSqjWVB+xWU8cfUv7Qie3mUaYVmFBzOG8t2WBh0+E/NqSrHV5eXFzHqMyVIM0FKz9T7NBSAz5WED9ikfned3EtQYuoy6fBAaobpb4Z/Yp8+2KGhtaAwSiCsePP7RQVZCiNxURZ4dAhubsnQXCAN0CKeijyyYYCfQ2QPGjT591fVyInEYCkUAOJDmgVmVa/IU8sK69fqZ5XcRvNV1yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8SUEWs/2yNbIJMbIl9JgZkr8uXUWAS/EySqbDmfcLSI=;
 b=t+aGCNEJWBiSiWcLOtJm7loOLbK1Sq5qEcUsG6mAHcZp8R0LOHTd90IWp3TUeF4yN3VlHXkkPK4v2cFQhpq4hPBuOMx0deTEhgbbuzSuAXt3QOfEy6Vsb/SV5EEsklggjZjsPmGT/3H0Y/IGrlT06l25S0KIiZxzu8LPl9RAWS4=
Received: from PA7P264CA0026.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2df::6)
 by PA2PR06MB9173.eurprd06.prod.outlook.com (2603:10a6:102:404::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 09:22:37 +0000
Received: from ZR1PEPF0000E462.eurprd04.prod.outlook.com
 (2603:10a6:102:2df:cafe::25) by PA7P264CA0026.outlook.office365.com
 (2603:10a6:102:2df::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 09:22:37 +0000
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
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 09:22:36 +0000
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
Subject: [PATCH v3 0/3] i2c: add NXP SC18IM704 UART to I2C bus bridge
Date: Fri, 25 Dec 2026 09:22:32 +0000
Message-ID: <20261225092235.1647033-1-johannes.schneider@leica-geosystems.com>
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
X-OriginalArrivalTime: 25 Dec 2026 09:22:35.0958 (UTC) FILETIME=[7A81ED60:01DD9451]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E462:EE_|PA2PR06MB9173:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 6f92ee89-c73a-4f49-3a92-08df62689d16
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|261223233116899003|1800799024|376014|82310400026|23010399003|18002099003|261021123027099003|10067099003|261026140227099003|261009220027099003|261021121427099003|261026121527099003|261022075727099003|261009221227099003|261009223327099003|261009221727099003|261009223027099003|261022105027099003|261028144727099003|261102123227099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	hhaNavHZc4Ee5Q86rW1oR1rP7CkKoxQegcGGhDCIiRpKVPnewmmFr2sjeso/vJdj3sVRlQXpGDa4GeP89pReRI7LpQZfS4oFJkO1s8OjjJ7LTgh1PmbfRrWgPzwnCoQ+RB9AFkuWVbl31fjsKu4MSRFUklnCiahAt+foLlhvfDuyoJplO+vhScQeaauj8ffQXZlneCm+4RWLFTTjjUDn7XlwWT3uENSSGHOm1OFMxcY7IfmUP4le7T9AG2kehPtqrJCh+zE1HyapCUjtssaLbsP0PICqm/FRKqAVbmFOH8KZ9ktoDNpkMlsudV5MJKwpWI1PBkUU+rMcxBQTDT5KARIrwAMw8V2iSrLQA2g0EcAYg3FX2WDjMP6ovlr/O+SGATne2vwBCYzuUCfNNbb9QT1YdkSpSR8XC0hwIBWAXD81Qre9x+q/MtOdwjmTI/0hvDcIfMYuQCG4xVGvHuOTWW1jUgc+JP6b5CjGBV4xDWciTHlqPegVk4facTnmTob3BuhqFHsudDvr8/Jnc5xDiMlsigAuGZOduZmpydmLpHvOd9YinLfVGFoAW5voljKVnfOo0E4NSA1K1S5WynMTPMbeTsNP2cb4mZgwO8YkL23CnGZHLngf8mKZnEKBD1v54+1S+5vcA2dKzlSkNsuJKg==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(1800799024)(376014)(82310400026)(23010399003)(18002099003)(261021123027099003)(10067099003)(261026140227099003)(261009220027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261009221227099003)(261009223327099003)(261009221727099003)(261009223027099003)(261022105027099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iWuxCOHxv6IJpDUYTOwnNbPsHzpkiS6SEkbVxJNDO9Cgjf6YpPKvZEJtCaN7uwiwtLFddi2znRYxalM6s5wG+yIdTFleRfhjSMsmjQlTsM7MAM0Fv9X131owdhL1NflCqOtuDIjkfEgFJie2elRLJHY89psDpL1f2XvkoozjxT3uk/FtA0TLQlz4+ocTBzgQAjNwOIEeJq4I9Wh+kpFJR30gKvtamzFMuay4IqrEiMGKqVr0oz7AWUJ6Ms0SX5PnGl6+UJYQmugBIRt1FtpxC3QdDH7Q9C3InWZuKXsl44jfkvN4+iMGV6xylw/yDMWB/IAetzvEwnPCx5wFVrlg/oaPYxIAeU8WCpXrH7gMhl+3wQMTaSUIWEdR/BKymOTrX+qdaGGpy4hWQSyezCBof6IZcdl02wsJAzSnFFeKFHVs5oa/M4miaFsGcgzkXoWj
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 09:22:36.0932
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f92ee89-c73a-4f49-3a92-08df62689d16
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E462.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR06MB9173

The NXP SC18IM704 is an I2C bus controller with eight GPIOs that a
host drives over a UART with an ASCII command protocol. This series
adds its DT binding and a serdev driver that registers an I2C adapter
and a GPIO chip. The binding patch also lets a UART node have an i2c
child.

The bridge limits what the adapter can offer:

- A transfer goes out as one command frame that, with the status read
  after it, must fit the 256-byte FIFO: reads up to 255 bytes, writes
  up to 249.
- The length field is one byte and cannot be zero, so there are no
  zero-length messages and no SMBus quick command.
- The datasheet only documents a repeated START after a write, so a
  read must be the last message of a transfer; anything else gets
  -EOPNOTSUPP. SMBus emulation never needs more.
- A failed transfer returns only the status byte, so a NACKed read
  waits for the full reply timeout: the time the configured rates
  imply, plus 200 ms for a UART interrupt held off by console output.
  A NACKed read takes about 215 ms at 115200 baud and 100 kHz; a
  NACKed write returns with its status byte, in about 12 ms.
- The bridge has no interrupt output, so the GPIOs have no IRQs.

Tested on an i.MX8MP EVK with the bridge on a UART and a PCA9632
(leds-pca963x) behind it, on this base:

- 255-byte reads and 249-byte writes read back without corruption, a
  250-byte write gets -EOPNOTSUPP
- -ENXIO for an address NACK, -EOPNOTSUPP for a read that is not last
- 100 consecutive write/read transfers without error
- GPIO get/set, single and multiple, concurrently with I2C traffic
- module unload and reload with leds-pca963x bound
- max-speed absent (460800 baud), 115200 and 20000 (19200 baud);
  clock-frequency 100 kHz, 400 kHz (375 kHz) and 1 MHz (rejected)
- an SMBus read with PEC reaches the device (the PCA9632 has no PEC,
  so it ends in -EBADMSG instead of v1's -EOPNOTSUPP)
- a GPIO write takes 1.7 ms at 115200 baud, the status read included

Also on a second i.MX8MP board, with the bridge behind an FPGA UART,
running a backport of this series to 6.16 together with a separate
leds-pca963x fix:

- 405,049 LED brightness cycles over 13 hours without a failed transfer
  or a wrong value; with a 20 ms margin, 2 of about 228,000 cycles
  failed
- a register read takes 9 ms at most when idle and up to 99 ms while
  960-character lines are printed on the 115200 baud console; none
  failed
- reboots and power cuts

The EVK has no reset line or switchable supply wired to the bridge, so
the reset and vdd sequencing is build-tested only.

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

Changes in v3:
- Squash the serial.yaml change into the binding patch (Krzysztof).
  Krzysztof's Reviewed-by on v2 is not carried over, since the
  binding has also changed as below.
- dt-bindings: require gpio-controller, #gpio-cells and vdd-supply
  (Conor, on v1). VSS is the ground pin and gets no supply.
- Write the Kconfig help text once, in the driver patch (Krzysztof).
- Raise the reply timeout margin from 20 to 200 ms: on a board with a
  115200 baud serial console, a single long console line delayed the
  reply by almost 100 ms, and transfers failed although the bridge had
  replied.
From the Sashiko review of v2:
- Reserve room in the FIFO for the status read that follows a
  transfer: writes go up to 249 bytes instead of 252.
- Request reset asserted before enabling vdd, and reassert it before
  vdd is disabled.
- Wait out the bridge's command timeout after a garbled status byte in
  a transfer too.
- Only an I2C transfer takes a lone status byte as its reply; other
  short replies wait out the command timeout.
- Update the GPIO shadows once a write is out, even if the status read
  after it fails.
- The driver patch's commit message no longer mentions GPIO writes,
  which come with the GPIO patch.
- Not changed: no wakeup-gpios, as the RX pin is the bridge's wake-up
  input.
- Link to v2: https://lore.kernel.org/all/20261223063303.990787-1-johannes.schneider@leica-geosystems.com/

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
- Link to v1: https://lore.kernel.org/all/20261222234237.4193143-1-johannes.schneider@leica-geosystems.com/

Johannes Schneider (3):
  dt-bindings: i2c: add NXP SC18IM704 UART to I2C bus bridge
  i2c: add NXP SC18IM704 UART to I2C bus bridge driver
  i2c: sc18im704: add GPIO support

 .../bindings/i2c/nxp,sc18im704.yaml           |  85 +++
 .../devicetree/bindings/serial/serial.yaml    |   2 +-
 MAINTAINERS                                   |   7 +
 drivers/i2c/busses/Kconfig                    |  12 +
 drivers/i2c/busses/Makefile                   |   1 +
 drivers/i2c/busses/i2c-sc18im704.c            | 717 ++++++++++++++++++
 6 files changed, 823 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
 create mode 100644 drivers/i2c/busses/i2c-sc18im704.c


base-commit: 0662b78f24f4917e5ee43cb7a8e976e92c3a686b
-- 
2.53.0

