Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593571;
	b=yeO3B4p1vqO9HZ7pb6t4nhHoIYaV6K8OqxDrmKQtlC8LdcBPR83o3GATnVujkItfkgnx
	 FRVPAMZZN1kI9glZZ+8VuRh5c/caoa/a2yaKgJMAozr6jh+xHsSmbwCA9emI74AQDDQy9
	 An/cRfUAuacV6v4jtKMHVOIAxwG4Ux44oSY82Xzku6YOQl87t2seOAFZ8EoJAjdIC8jbi
	 s9NcIgEKAhDodnOvv8NbMduuaut3tpDgoIy/duvK3cCSVYjEs016I/QnoRDh1JQaMA1Ce
	 lTp0o3k2hOSNW50DHSZOEloXeBrrEEUICsY6Pdf0INuVXOh+l5H/0uqxeD32rrP00sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593571;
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
	bh=6r9G2ZFZg0qi5GNDEXo0VglPOEK8cXSZT0kT3k4Qgxs=;
	b=FdykPImEiTgOgYyLi/mA1xJcnSQtGTJmn1+AR+NONw0mQMbuMW2JXa97vrWk57pKARtb
	 KnfNg04UWpnroHkJI3y+oQ+P9jp2bDhjp8KkqJhuG8HSmcuTiutJ7bxOcpG4O/byblhP6
	 JO6BzvGmoVzkhlP4VQCCRqSnRKbH6jmP6GgQDkYzlsxBTRIEsE9E7orjPTCM7P2K8FXXY
	 T74i5M3HfZlCaVGQaQ4zOe0ejf7DyKpVMib6wcPf4FQmF6N6Bkgd/EUybWcMHOSqyYIVP
	 FIt81McNZpNJvGC0HkLoToz0dLdc9Xz71E1z17U118hnOwCYl8C54DzL0/hLTrLmCRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mKgMtE7Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.52
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011052.outbound.protection.outlook.com [52.101.125.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646A8606A339;
	Fri, 18 Dec 2026 11:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 646A8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mKgMtE7Z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DIdmbpzaWGY2oWn6nqXFyvvjUxSZjvcQ1WeBS8HpiXCtmLVuR6Dkw8/ugklTkJZ6mI7taVx8pr2tLI3bKQIYJPvTDSZPsXOoUVWh6s7ayYUManF891wRU/Qs4BY71TMSRG3z8pa507PSUmTxvImmRayYFGMu+4r78OJEm0giQ8dJ0ADQfHeS24RYST2XAMZBxnWmt6H1GtdqPTT/odYm6EuLzBXY5c+vAN0Jccxm2r7XfDZwfNdthfz0ppqXftLQt9+Cf3MoBhCSV0hzeM0HV91c6rzttOxcO5s5BRBi+hWZ+jKy8qzz5i3w0QZAfMChqSvltYoEmkisjUeshq50JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6r9G2ZFZg0qi5GNDEXo0VglPOEK8cXSZT0kT3k4Qgxs=;
 b=i0nUBAViUYtag4GLt0HWCyZgRB7Sq8L2b/Y7lwptcJhRZQ0HFkw1k5h832/xrOMqdWOpZt42kHPFBJAQihcVVEe9fDP8lUNK7EHTWN8KM1pD8z4EKRgfafaXduMr21eS/IajGLFNV9ALaSQ9FdXPA5S2W4EqB4UXtICl0CskFFWdyFKMG63xJv4P4PQeVk9OMcnrRZve6j4GwBccikfakiZPmLO1tHkTJ0ZAMrKFo1NIOmul0Cpb6HjUTK6GlXLjYoda6LUK8EN6dHsPd5yziCPUVLxRKZyjiw7zeBU2pcbJfulXFKKFWjtfyQeg2Vsr8odlxddwA9C7LsU7C4t5lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6r9G2ZFZg0qi5GNDEXo0VglPOEK8cXSZT0kT3k4Qgxs=;
 b=mKgMtE7ZcU6Pl6Folhk4d7EMFBCF1OJQPp4wIQrbeNGs2rQPw1G5TKmxNlW7OTUZR/X3ybBW2U+YIhfdb0Kyf2B8pIo9C+8u2lE5iWWnl6YtNUoTZPImt2z7q1p7NdXSFCmVL8r22bGNukkU+E97N3NSz9PYqdmQw1D81tMbw+s=
Received: from TYZPR06CA0043.apcprd06.prod.outlook.com (2603:1096:405:1a5::39)
 by TYWPR01MB10855.jpnprd01.prod.outlook.com (2603:1096:400:2a9::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 11:32:45 +0000
Received: from TYO1EPF00005025.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:1a5:cafe::57) by TYZPR06CA0043.outlook.office365.com
 (2603:1096:405:1a5::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:32:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005025.mail.protection.outlook.com (10.167.240.22) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 11:32:45 +0000
Received: from [192.168.1.82] (DEU-5CG2248KKH.adwin.renesas.com [10.226.92.98])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 92DB33000249;
	Fri, 18 Dec 2026 20:32:42 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Fri, 18 Dec 2026 11:32:36 +0000
Subject: [PATCH 1/2] serial: sh-sci: Prevent TEI from restarting TX during
 suspend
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
Message-Id: <20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-v1-1-4c53c57f2a4d@renesas.com>
References: <20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-v1-0-4c53c57f2a4d@renesas.com>
In-Reply-To: <20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-v1-0-4c53c57f2a4d@renesas.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797593558; l=1431;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=+Lhmzg8fhjVP0YleHYwaCWnx1GX4XhYGn1IbOjfwKMY=;
 b=6+FK2q/ZOFHt3NZfRDMnLRnWQbcgRe7XQ5Ivp2ShApRADwswoX7kyGbyYFsX0QM2jk9ErLGdH
 DVo1IYhtDjnBowqhP+CMq6d3k16Y/ErTQ0pWb3ItpbXUMlMRzoF4Q9T
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYO1EPF00005025:EE_|TYWPR01MB10855:EE_
X-MS-Office365-Filtering-Correlation-Id: 16d936af-1543-44b4-d859-08df5cfaa2ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	WtSHd9zVUxh9KE/fVTP//3LIVUUa2WdiJ/7w3nMtqMFNLW+dGXVxY1JR1d9lmghTDdSkQyzTnnp4c3uK/hARiD/pyzlebs9ZP+HBHSNPSO8cTuS4iqOVrVrTicPD+zCVDCFkd/myASqUzkj/NDZ0ZcpoMjgR6/rXdwc308iaWpEbd1FSqm7PwWjjaQN5gPXMiunN7YQuD9tzW2lRl+SaOLm982gh4n3/BBAU7tSoK4o8SX3WGTF0c41QXGui2b2Xfl2fERO0SN715kMiZ1DhGdutT817CrMAKkK+Q1dNrCJ7F/4ccqhNX2jMB6JfY3plc8a2i1g+X/+vJYkB3JiVR2AkfR+/f3CndCDzLqzYmTuBtvp/rHa6FkevaoQVf3fklz7dpy2pZMvu1OiYxmOz4vNiWpsTU0i2n8WxPG5j26tzOlzePtbvBjgak1gSTeJ6kqK8kSWP+126sqEQ/dCfXfQdM1l3nrxDh4FcBOfG6XxZvLw14JOQI8lX/ILiux+qm4KkRU/uaW6C5XCHgRK1HeJi/ffMRSWLssFQ83aOP0Blxp7+QsOiMUIjdvMhN6QvzISp8pJhxp4/ewP9SYmmIs117zwiTZBN4pjePJclchQAR/HT7FpiGlyCia8MJT75euSDrm6mK+jUdYeY2eOHKxnAGmE15f5mHcUv+UiIvTWORS/Cm07wUlVZg4JslK/vSVhRhzxG1yEMKmRm6x03sw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Tk1Su73hFmSnB3SKc0HChdNAFFG7q3lcpWSuqcWooqxg1msneoN1IWQfpoMBHLAmLqwgXrIAt6dp1n5p0rj2wt0/4tGBk3gyEOkMRGFMoUDt7/ftk2G+Wf8SKpnk2bmjJhlLi549hsCq0NjQb8B8eRJGqK8s1dwk0eDqX9CdIzZFsk6yjRgvBO4MDV+Alh1nY+530M5JHY0Rt9wTUGcwHZhlDBUAzpPEn+oivIpt6mHwnQTuJzdtvOzfgDYYCPEfWEE8P0LGrBggXGJ6FVFOUn/vHE71W3iPVMycqYWQOYXoR1dMZcYONWiZkP1tghXzzLns7s6l+QOKh2eFmde180fxXhJLjdFwHPRPv5WBN7ct2OsFl+5ncyecrDlm1zdFNyx5pPZlIQwoi7enlEmUYPHM7u9vmiz8wNX6eeDAD3QXL3AUlczJA+4zn3gCie1B
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:32:45.4260
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 16d936af-1543-44b4-d859-08df5cfaa2ea
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005025.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB10855

During suspend the serial core calls stop_tx() and waits for the
transmitter to drain. On RSCI, stop_tx() can arm the transmit-end
interrupt (TEI) so it fires once the bytes already in flight are sent.

If data is still queued in software the TEI handler can restart TX
while the serial core is waiting. The drain can then time out, and
shutting down the port can truncate a character.

Check port->suspended before restarting TX from the TEI handler.

Fixes: 268871f4dcd1 ("serial: sh-sci: Keep TX enabled on TEI while data is pending")
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
 drivers/tty/serial/sh-sci.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index 2ffe89702de2..c13062a3702e 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -2035,8 +2035,9 @@ static irqreturn_t sci_tx_end_interrupt(int irq, void *ptr)
 
 	uart_port_lock_irqsave(port, &flags);
 	ctrl = s->ops->read_reg(port, regs->control);
-	if (port->x_char || (!kfifo_is_empty(&tport->xmit_fifo) &&
-			     !uart_tx_stopped(port))) {
+	if (!port->suspended &&
+	    (port->x_char ||
+	    (!kfifo_is_empty(&tport->xmit_fifo) && !uart_tx_stopped(port)))) {
 		ctrl &= ~(s->params->param_bits->teie);
 		ctrl |= s->params->param_bits->tie;
 		s->ops->write_reg(port, regs->control, ctrl);

-- 
2.56.1

