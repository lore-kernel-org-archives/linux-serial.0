Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593573;
	b=AY/MepjGl/mG6y4KTEjacqPDtYpFoo6NrnkVilCIeQVwYsNUnFsXrIwHdaC9QYnfiJ8W
	 dM6+ld6OLY+NLKxHsHGd1+/K6ZMepRVOhP8cBMrmsLRiGjyjW369LrV/54go+ZVQGPKeG
	 18F/nqMBH6OYdwC8uK77Qm0lVEcqRzO8OvpIDHcZuNgrpjj7i5ID6yt99yLpSf2JxcvnU
	 zMLcCc7iGfDNGNp4bgLpDmK0PjI/zwCsRhPZz60LEU/Z/wmHhyjlnWA68QhYddyS0eksL
	 CHx6tIAuiyuZPE/t6mFkRRzsemFb5ednQOwvT8QO0WHVwedhOxXy8CBO7aleSmn9K/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593573;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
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
	bh=9mtFJH6G6qNDvSbIRT4wA+4+5mPLKJ4e5jwk1a9P1Ho=;
	b=XyONtgUZMbAw0HasNRDyZLY8HCfuvdpD0gCnqWqqYKYYTZ4oOjNn452oJlipEpA83jjI
	 bzw1ZFMpjo9S/5pVI+kEv09acxW0JmOoXPrJs2Q7Igisu7BWMupT1+OeL7K3QfggEs61y
	 gF+Aupeln1Tlxt6iS3KE1osNgxCxiK2n2w8peqcgYrqriKW0EWsqRU1iX4GSY21aB4WGr
	 X32hrIpsyKLo/FXUQtLxQ7e84+wlxcEIewnpBKHQSxjMFs3q83pQl/zvy2SbcBb98jDR8
	 7cMYan+0t8CDeby3iT8ynoLpE6CjOTXh8f8yVc/NA8EXgj8tKUWpnFbz1usEkTbF5TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=XQW3KT17;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.4
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011004.outbound.protection.outlook.com [40.107.74.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1390606A33A;
	Fri, 18 Dec 2026 11:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1390606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=XQW3KT17
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YRrB3AUS3+zx5P4/6SZKrMfXt5U2vr0T0VVGNTIYscMYtdYf7diGIGQlra1P3TZJ8gFlu0E2cxOrx/hI2z1IWEc4ZLvA0zXA/9cF9QsxzregpFtPgr2QWNnvxJIZVfrrsOc7oJusrC08U268+6RkLDYfg5vt0Q8vebqHZymoF8uipfW9FIXH2AKS+jfNjaX+bDfDUYZzvMv+LViDKf2WyEVHFMfGrr6xU80w5XscmH6gtWDjZX3riA0CBX6YVx7hp0ZrIQGTZyT+pLeU6V9iCcSKVEVcxx/W00SHYVOfBf7BvyS+lRbNLNiiHgghsXmlStsRI86SvMhKUyPcy62qRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9mtFJH6G6qNDvSbIRT4wA+4+5mPLKJ4e5jwk1a9P1Ho=;
 b=Hk1RG5GhKIYvwd/5AYStcGhADvyCV5a0mecZCF3x4E89GW6EZ2xxGnUOI4QjPnynEO1uT6J86ndR8m/PPYQfH7iEXVE4k+WaZRiUqWyegVqg6vVbyevTxcf1ogMV4K2t3UFpv9agJfCr1CLS9ZvGTGD29Q4yEZW9+Y1zYYTpV49HiN8X8ep189VGjAvXcxVhjcxTPMBr+Zqak7dst6GEfwYj3bsqJ4FoBr1/zg5WvooXOV3nlvI5J9oWRZ1ljlw8YNtZHQ34y5ER6CYTTvUuIRMeV4QdUjemiS9+9eoMHexloF893puJKs1EYAcq1nnt1351N42BuF0XrKzNl0eS2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9mtFJH6G6qNDvSbIRT4wA+4+5mPLKJ4e5jwk1a9P1Ho=;
 b=XQW3KT17WNQOfwKMVbYXUIZ0yQAAGbIZv7/aqVSYz+v5ACRa8j4Ufm/2ztcXixX/seazm6T2K/viLs03Tn9ih4EVffj0Pa86Sk/pTGrNSt2kNZaA9K03OnoBK10a2F5c100Zj7iKpjAbEMwnlcU87ik7MZhkxfmxYOudIeyREq0=
Received: from TY4PR01CA0003.jpnprd01.prod.outlook.com (2603:1096:405:26e::11)
 by TY4PR01MB17817.jpnprd01.prod.outlook.com (2603:1096:405:34b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 11:32:48 +0000
Received: from TY1PEPF0000BAD8.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:26e:cafe::43) by TY4PR01CA0003.outlook.office365.com
 (2603:1096:405:26e::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:32:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF0000BAD8.mail.protection.outlook.com (10.167.240.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 11:32:48 +0000
Received: from [192.168.1.82] (DEU-5CG2248KKH.adwin.renesas.com [10.226.92.98])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 007A73000249;
	Fri, 18 Dec 2026 20:32:45 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Fri, 18 Dec 2026 11:32:37 +0000
Subject: [PATCH 2/2] serial: sh-sci: Disable TX interrupts after x_char on
 a stopped port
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-v1-2-4c53c57f2a4d@renesas.com>
References: <20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-v1-0-4c53c57f2a4d@renesas.com>
In-Reply-To: <20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-v1-0-4c53c57f2a4d@renesas.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797593558; l=1809;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=+JjLYtX8+Q87nkQChLWikk5YHPyLrB2uxnc+8bIZgiA=;
 b=+kS8AKjp8XW8eBJ8zQpWB0MJEI1B3CKpVKik0cBA20dOLk0bYxj+lK62HSJj+GoeSImZBgicV
 VQe1LlnY4vjBIvCjtZ7gS3mGu48zvSg2C5BpPUmwqU6Wp1DUAlcot03
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY1PEPF0000BAD8:EE_|TY4PR01MB17817:EE_
X-MS-Office365-Filtering-Correlation-Id: a0b34466-79b1-4659-0270-08df5cfaa4b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|261021123027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022075727099003|261026121527099003|261026140227099003|11063799006|5023799004|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	yVNSjoo8VWxloTeAZXetFAKLRiz6Z47aAjU4yULI3bh64UJvr0po8+L68f7i63gpTFd7c8srfGC7+7HKvX999iNT7bbQ5zl3Ju9TDOCILpPxaZqwGpfFxJqOSA3WbXCpgG9FbkaDBT1n3PgaWyeEL1sDxK+8J2Y/F8W4bJtiTy6GdWiIPNH/QzSd95xGQjihNHxGuJJRSvXCdQqYJhOXFQQwn2C8g+YKWMWqorQ7rPX9ItiPysoyP9BvGQHUGbCpgxCeHSUevY7Ea2niJ9+xH9ChG6DviFTfpLpC4tIrOhBFS3H5F94zttNBQ8rRpZpcNRPEO6bon6yA4r67iFIMg7QzBtprDpTbUAtwtHFjuVG/2qK/kLuYXAFtt+/tUzQH1qHlLSplJIFifmkEICtAwqtSAWeMwPVSbnZOxyFeWM43ibospr87wklfuT9nZO6GobnqzxwUf40TGN5t+cnNWr9Dm492qy8ma68e5V/jPth75XgfcK6VeywGSIAWV97ydtIGGDILcbGUxxQIOK/dR0X7JCbYGYILJZ+cfWZVVA2G8mDouXDOOw/+3n/jKzDnpf6a9d4vd2eb2GM+sBrBjg4eMrX0x8EoSu/AiZOBwnMCqAivY2Ik7PuFEnssG7WcF4D0ujpBWkOOdAYVH7RPEmxUW50rh3UfSo+hZ51PNCZgRVMsF3MekrpSrhrauy0TgFEV+9mkPeTsDF8s9EbnTQ==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(261021123027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022075727099003)(261026121527099003)(261026140227099003)(11063799006)(5023799004)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pKk2oYNtVCMnqEYVGYg3OFspieBmkwPKkqCKQ/ZnfWCIjmy4Dwrl6PKvjqq034Bt/McpmbRMWdB/tLe2K4PIwudroKh+n5u77HUzbELaMNhrIQtfCeiIvJ4MMMKZO7H7OZLqFkzUXsPSy0ol2AnH/cM3FthFdIQxU/RnQEs/ASiP8PoqKSs8MEEccqS0b7gAU7cjH0x+ZXoM1We19AqT7sSMkb9Fch/KZsPrhEmgInPGvjS06UPmkl+Pvwk9xwzTtOVQQqxgb5h4HHla7Y8s/m+s+6MVVDWls4uymdhfdEfrngWNQd0cJ+495pg+geKDGRpmAO/Bza6EGyybPRJERN4Mrtko3VtO2mMYzuWQ1LQm1P2PIDG6HmhBN2kdaw9JfYxPRv4XDQGpV/oJkLOginNfz9iTRrJPD/4/Eu0UrUDc6cVeelkxU+mv4nIWQDmW
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:32:48.4366
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a0b34466-79b1-4659-0270-08df5cfaa4b6
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF0000BAD8.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB17817

A port can send a high-priority XON/XOFF character even when normal
transmission is stopped. If data remains in the software transmit
queue sci_transmit_chars() calls only sci_clr_tie_set_teie() which
does nothing on SCIF ports, leaving TX interrupts enabled.

When the hardware FIFO reaches the TX interrupt threshold the interrupt
keeps firing because TIE is still set and the driver cannot send the
queued bytes.

The bug can be reproduced by executing the following sequence on an idle
port:

            tcflow(fd, TCOOFF);
            write(fd, buf, sizeof(buf)); /* buf can be any data/size */
            tcflow(fd, TCIOFF);

This caused an interrupt storm on an RZ/G3L SCIF port (~2 million IRQs
in a few seconds) leaving the board unresponsive.

Call sci_stop_tx() when normal transmission is stopped even if the
software transmit queue is not empty.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
I have not added a Fixes: tag because the SCIF driver already left TX
interrupts enabled in this case in the initial Git import so there’s no
identifiable introducing commit to cite.
---
 drivers/tty/serial/sh-sci.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index c13062a3702e..39cce89572f6 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -1069,11 +1069,9 @@ static void sci_transmit_chars(struct uart_port *port)
 
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(port);
-	if (kfifo_is_empty(&tport->xmit_fifo)) {
+	if (kfifo_is_empty(&tport->xmit_fifo) || stopped) {
 		sci_clr_tie_set_teie(port);
 		sci_stop_tx(port);
-	} else if (stopped) {
-		sci_clr_tie_set_teie(port);
 	}
 }
 

-- 
2.56.1

