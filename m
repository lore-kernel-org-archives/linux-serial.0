Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593566;
	b=24DYKOnf/QCgOoI0IuVk7rInaBnI+yyREZjFu4lnDO/w6vMLeN3EKfV8WaCazWjUqkvy
	 JLZzTw3enIfQQHJxWOwh3CILWWgg1Bb834WDj4Q/dU9OW/8iB0wczLW7XholY/kfhRm7B
	 LKfthoG9v4+P5HvgsJajQD1PljwL+l6nQ9PqhCurfxLM5jjVxwvjHf5DPGWs9mHIImRt3
	 dabr0l4M+3xg9CXlk6lxdqOfLAqXMdc1yOJmaHgdG4qpbIU27BUWBZqIItasvTxXwTMfn
	 Xyv8FXGjQuiV9HSzEwmj1bJtmPOr0xc0WuOnwWX7ozA5OTMaJlyD+FhmHaF/Qu3MWXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593566;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jPCkWBbRyYKlM2zXr2xpeyL9EnYeTKrS7oM44Yb9VNs=;
	b=VWG68n8mtytBzkEor0C/5n7SSHaOzazN0asvR2qUGdrg8NWgEtl+IyVI4AVcjmV1kF/v
	 0rYOkGM1Lm2em4cRxGYN0n/s9LMa+LF8ErBrg9YtX75fn5ZbdS70exu07ANy0DtxjQAFV
	 mcCyh4D43SBA07wTwfdjPPrR3wy9RzY4rOlLPkfrLcxQFnVTq4WDTNXw0nxA0VP5u8rAs
	 /S9DKMwXvGa9c0KoGq2tlccYC4e6AU3Eiv1DwCliokjbfFU5Tawsyc7MczT35IzjFd/Il
	 CMKeOCoJl4KMj3oovoYMyiXgodSqduWVGY6vu+r0yujSh/n/uBdvzgLx3GujdtqMlPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ZmPiEkOX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.40
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011040.outbound.protection.outlook.com [40.107.74.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE72D606A685;
	Fri, 18 Dec 2026 11:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE72D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ZmPiEkOX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jw0ZSwWqxp1Z/cDL05+2NwCGdn1Dftssd1d7Gl0uoSbIXHef/DG1+rEOln6U3pkReU+TDEpu4N0Jav4dPcGHQNu78EhoTVrFJTtYqxq0DiPh9BHmA2POOPFsJJ4iXg90MTnqqyhq8I0fuOLOyNhoBmb5btsQvNCQcC1FlGJknmfoC2GwmM/iIcKpUs1pAGuaVSXaZGWA5xPLN0HdJX3M4JfNz/Fy2cbjQ/vfJ8BKvsge9wyOPRWAqFjnZhm9HxFTrKAdux4tA0BRfAxtyTMAmqWzSdnD1KUNv8npmJ6BcASU21hswYMEQ/uPP/dOFztPpYXUouhvPH1ZqqxzCTjGXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jPCkWBbRyYKlM2zXr2xpeyL9EnYeTKrS7oM44Yb9VNs=;
 b=gyEuUy5brO3cSOkQOsl5iw91qnouFhyskNsF95OUEydofMsCGa4I+nD98upc678Yt0np+MXXGfDO9JrhF5gaIDeL5e+hwcvrfPEmINWZgizcB3gSvj+ViVqhWYRrYtvhP1jarPLZAaOni6wSfQ3ynQZkGtMaPtmv5jppxzwZNi67E9qiP2aktbLafrv4duJ7bFz9N+KAjw3UC4C35EIXYJJ7AEQ8EpApAHELpLlDxJY/arf7M3ImkzUN5GXtcIWnw6uI9krgnhIFp+epTHaFT89aZNds2kd6Ww3m58sTyLC/mjnqDxOvrMJX1EOnzh3QP/xN2gen1c/eCWd9Tv9qJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jPCkWBbRyYKlM2zXr2xpeyL9EnYeTKrS7oM44Yb9VNs=;
 b=ZmPiEkOXHl+uG6ldrf8nr0n32Ipzxe+tGUAkgeVQoHwi05rb2dlEhc6TVzNuUE+OHrYuc7iIlCEZwHi69jKT8DTsWJ+8QscNOjHY0lwSCftxG203OJ0Cwbp2OFvmsapqwrl6G/bWytpFyqWhj9GX2ANsvdWftC7Az02sV3Xcucs=
Received: from TYCP286CA0268.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:455::13)
 by OSCPR01MB12705.jpnprd01.prod.outlook.com (2603:1096:604:33e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 11:32:42 +0000
Received: from TY2PEPF00005623.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:455:cafe::a4) by TYCP286CA0268.outlook.office365.com
 (2603:1096:400:455::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:32:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005623.mail.protection.outlook.com (10.167.240.54) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 11:32:41 +0000
Received: from [192.168.1.82] (DEU-5CG2248KKH.adwin.renesas.com [10.226.92.98])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 9A0663000231;
	Fri, 18 Dec 2026 20:32:39 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Subject: [PATCH 0/2] serial: sh-sci: Fix TX during suspend and flow control
Date: Fri, 18 Dec 2026 11:32:35 +0000
Message-Id: <20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-v1-0-4c53c57f2a4d@renesas.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2OywrCMBAAf6Xk7EKS2rTpr4iHdnejkb7MVhFK/
 934OA4Mw2xKOEUW1RabSvyMEucpgzkUCq/ddGGIlFlZbZ2xpgGKzxlELmlYUBKC9d5BEowQ4os
 FiIe1g8VAwNCVwWqsyKmcWxJ/jVw7nX8sj/7GuH76fyPx/ZEf1p+m+k4YcB7HuLaFrpqefI3a2
 N4fiajihppjXZIOunYlOWdr77w67/sb8qeXxNgAAAA=
X-Change-ID: 20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-fcfa3f20c5d6
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797593558; l=2429;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=OMjMRJUyJq9+0rM+EP1iRTESouA85RjQ8qXWqRQqWRU=;
 b=GTmdMFHUeppLW1oJRDfFEgZ90/rQeKLI6oXYCDMtHEoP3LX3rmGs0jE9c+CET1uSrD14B3Jk0
 ZQZsttGTIZMCn36+agRIKg9JOBgFnddQ8csSMZsY8F2eDLdhVHUp/PA
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF00005623:EE_|OSCPR01MB12705:EE_
X-MS-Office365-Filtering-Correlation-Id: b7abc342-5a15-4fc6-8ec5-08df5cfaa0d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|56012099006|11063799006|261009223027099003|13003099007|18002099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	N8YL065TpZSPHVJ1cjCUoiqeSW36CHl2shhUPKdDwaG4GDspRxpLRBCOqbMd3k48OWDX0/RLc5582ZZfKj/agac9W+bH5GVHuehTNRAuPBeZ1uI03apoAi2LStTi4KLH2MtUl2P7AiQV0Pvg/2XaBczW7env3GM3jATB03VOlzgjEn4lXp3ljiaJEwZveBPhRKiJHx0CLtyMP2lvNrTyHxy+CPSeh9f/f1GKiJhAd9ld1S6PgXj8FhZ5LJaj/Pqnc5Xra+VE5Wyalun4zsdgBx3o5XH3tmhX2+jSQ5i5FOqCdO2pFOtXVIIXbx/gpQF1+Q7pknT4Q+OR0FSz8HoUgqSpcfmodps9rc2tDQeIUUunL9WyQVkpnoNnnLEeNx4rrVdosuPU+JZPthaHuCMXk2cT6krRx0Er+Hj2tqZFKISKMAasfZHZ1S3zjMcWlRWr2R1B7XSxT7O1aMMDWbqYqJpdTaCJzdw65KyPZrlDdx3oPYdQbLSZrmW9PFUZFzNWbLmL1dRBnnw/0xTNSnz1h1GjYiE7zyDORKeMUtNTV2dneoJX3luSK4sfzd/7B6OMk9R1rrNxpEtwdsXE5Udhpe2YeQGm6RTWz2gIU1IwT51Jc4kvoXfxPbJNk5A5UbGBjPoyszrPyYGJJ5qGwzCAJAvARrsjtvHtK54A4oU6RGs=
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(13003099007)(18002099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cJ3XXAUWwwLacI9MLqIEfUj2Q6WJ0cRbw5z0y7y9pYv8XDvkfIHelJ11IPg/8QvbSPrYFhhFGuceg5C0yfulHOSOVNei8bj7t3mYwcFWavIW6jOeGxVZ0jwtCQDOtuc8U8Sm+LbQ4N69+P0sNaljQmWK9kVpCL2QD4tTvL17IHosf6sjci2u3FavIxZyhT889A5RbSIKfZXHYURageDpiLXIVapQ6xtTMdhgDipFap4oekIHsVkm0+CGFCVp5l4077uLq6iWfMX0RthFJcUkyQAFwa/stv9Ak0nfAlIXriC4rYolwWNJLcAmNPQZIf7SF7DvT7/NATQxBOmWkod01w8xUbdq5DzoKrlih3DKaco4TAboIPq1JHzikupzku5mKJ9p97JaAbFcxtn8/3oXJutbIZI+g+ucSJpRkwoFKj/7rI5b0JFHbdNt+44n5h7e
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:32:41.9539
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b7abc342-5a15-4fc6-8ec5-08df5cfaa0d9
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005623.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB12705

Hi Greg, Jiri,

These two patches fix transmit problems in sh-sci.

The first patch prevents the transmit-end interrupt handler from
restarting TX during suspend. The serial core is waiting for the
bytes already in flight to finish but the handler can start sending
more queued data. That can cause the drain to time out and the port
to shut down mid-character. This behaviour was introduced in commit
268871f4dcd1 ("serial: sh-sci: Keep TX enabled on TEI while data is
pending"), currently queued in tty-next.

The second patch fixes an interrupt storm I observed on an RZ/G3L
SCIF port. A stopped port can still send an XON/XOFF character but
if ordinary data is still queued the driver leaves TX interrupts
enabled. The hardware then keeps asking for data the driver cannot
send until transmission resumes. This problem has existed since the
initial Git import of Linux, and the reason for me to send it now is
the simplicity to reproduce it. On an idle port, the sequence

    tcflow(fd, TCOOFF);
    write(fd, buf, sizeof(buf)); /* buf can be any data/size */
    tcflow(fd, TCIOFF);

reproduces the problem and renders the system unresponsive. Commit
268871f4dcd1 ("serial: sh-sci: Keep TX enabled on TEI while data is
pending") attempted to address this bug but fell short of a complete
solution.

These two patches cover a part of the delta between v3 [1] and v5 [2]
of a previous series addressing various problems in sh-sci and RSCI.
I will send out patches covering the rest of the delta in the next
cycle, when the timing is more appropriate. Please do let me know if you
consider any of the patches too late in the cycle and I will happily send
them at a later time.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

[1]: https://lore.kernel.org/linux-renesas-soc/20261026-g2ul_sci-v3-0-b3097163edd5@bp.renesas.com/
[2]: https://lore.kernel.org/linux-renesas-soc/20261117-g2ul_sci-v5-0-30b58ea18923@renesas.com/

---
Diogo Ivo (2):
      serial: sh-sci: Prevent TEI from restarting TX during suspend
      serial: sh-sci: Disable TX interrupts after x_char on a stopped port

 drivers/tty/serial/sh-sci.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)
---
base-commit: 058bd97c012b94ddd5e8d8473d0f0763d6627969
change-id: 20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-fcfa3f20c5d6

Best regards,
--  
Diogo Ivo <diogo.ivo.sx@renesas.com>

