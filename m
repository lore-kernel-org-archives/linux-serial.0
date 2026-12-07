Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656427;
	b=tZNBNqIlTAPb8DPxviHnZUjmEO5gA4rfBMqlrPmoI2peNREtC3OQqkw3gz7m70J+twTF
	 p63SunKmEwSesZbRTi9X5Kq42VIWMpKDbPmteGInGIqu9Ck8rFcvObp3N/kzbbo4hS1x3
	 xGSVI/7gl1wA7X2yNooygQUn/+5khKFTJgjdTUudb1eKIL35LamI/RslQKFsq3Hd9huDv
	 cqmF63NGa2JwI7+gjnDfB8MCj4frNYdu840STOWkWDyKI2rUg8WteRcS0kA+nLn/Sc3bH
	 xzQwiKiPvet0MxZ616LsivZGrmFRs1JSlrVpJsyeC+M6j7uVgTIsnxhORjFQUzMrWNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656427;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=McA31GKN2rOgKw3F0EjBjNgpGbDni9V3x+M/93xgigY=;
	b=FeJXbplqIl3sRZlC+LyzAvESvQx1moE1HG+E+giAdA89rmXgrxUhQEZwgpKtuig9C4TT
	 BMCzVKgiC+yaOtpNzz+e0AeEPFZ47JkcxZOfznijTvdrgcGjzkXqER8BnYIZ7xKZG8uUI
	 axnE4LJHTyKY+4GJh/gvXJIjGjjQMvtjE2mUaDMEgGrMXCD0fhmGW3X8SMiolQWqNQtYn
	 46XPqjvwAhxnTwOOAWtsK9/NPHNGQ27FYIi72CFolGkA21DnnYC6ylho018kvX+Rqe5TT
	 ca2UXBoGpTfM1aTOItrg2okDpldulpQqeoMmnTciUPBdY70o2Kp0V6PJOcoEUjoRQ/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mxq24fGg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.8
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011008.outbound.protection.outlook.com [40.107.74.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B6F606A698;
	Mon,  7 Dec 2026 15:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5B6F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mxq24fGg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U9RGhSD8BZBM2BL5Jepan4DmW3V8MwvxGCOJ051Gv+P+Lfr3S8FXBqlN+v9ZS6qVBrYsRC2XOYavgPIPG2STzDC/1on/P+KT8T13KGPgoIVnLfreTMGGdnfmRB6X1UHheJ6tGUIvpLmcFjF3tv5AhM2nxI7QFTLi8M/nBBHHLCKpwVTMbELEJ4C/tSPKNbXKGWnElwcEjGlhI6B9dGpLsUJG1AI2seu9v0/u7eBLH5hKhsAUBhcTxjevVFM/F9u4iwDitaF1SwAc36lsnCaRd4dgtokm9NjQwcfiqJnFKTfclND3juyyTDdDAFT8WtJqSv779v3OV+3lyFsZDcrxcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=McA31GKN2rOgKw3F0EjBjNgpGbDni9V3x+M/93xgigY=;
 b=c9Ns6LqqhNjJpv4G5f2O1Eqgvn66u745GbzR7xcrp/Q1v8Zfp8uhd8FpGhjPbDCj5gQthA+ppAUcuEchFNMFvp6ThxxPJelweibRPX3hP6tsHL1BdN0J2xu1KQXN1lG471LGbNXx1ryUhpJgXFx6UAYNZ9xZ6Wa1l4r11CV1q+5n/1xQS8wyoTqXftfeuy7QZxbv+yKVTf/BLca5QkWCxH6pondmaQdJvBHcHJi/c4WL38caVIO65/jT/pdpfKiPI4fZ2AGsGAm48cRydoRyRCnZDhNkPBwilQHwBfjLi5tcAJguTr8OukBBr0mR8sSBWmJzGoq9CltEtcOx6iRYVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=McA31GKN2rOgKw3F0EjBjNgpGbDni9V3x+M/93xgigY=;
 b=mxq24fGgsNDn9FsXygDuStKq+sVZD+hZpSzo5ZI150ziIzhfWVmGOF4V2XOpqXHnVGgtiYH32Of6qHmaM2SeuIHI+AgySpGm6jhH7vsdCtY73SsToh6Sm6MHSxU2jrbgHUHJpkisK9pVvzjzvK/NZ1YbQ6mlMEBPZ7CoYVyHNi8=
Received: from OS7PR01CA0161.jpnprd01.prod.outlook.com (2603:1096:604:24d::18)
 by TYYPR01MB13152.jpnprd01.prod.outlook.com (2603:1096:405:162::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:13:34 +0000
Received: from OS3PEPF0000003C.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:24d:cafe::62) by OS7PR01CA0161.outlook.office365.com
 (2603:1096:604:24d::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 15:13:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003C.mail.protection.outlook.com (10.167.240.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 15:13:34 +0000
Received: from [10.56.13.1] (unknown [10.226.92.91])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 5F2C43000271;
	Tue,  8 Dec 2026 00:13:26 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Mon, 07 Dec 2026 15:13:00 +0000
Subject: [PATCH v6 3/3] serial: rsci: Simplify rsci_transmit_chars()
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
Message-Id: <20261207-g2ul_sci-v6-3-0df23f74433d@renesas.com>
References: <20261207-g2ul_sci-v6-0-0df23f74433d@renesas.com>
In-Reply-To: <20261207-g2ul_sci-v6-0-0df23f74433d@renesas.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>, 
 Au Dang <au.dang.jx@renesas.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
 Thierry Bultel <thierry.bultel.yh@bp.renesas.com>, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656381; l=1730;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=sQ0+H241ikIKKBwSF/TnZpBN0HSBNxxi+6pXhmnUqjg=;
 b=/hcOK1/T/g3V+sAoRmakPpLKuZCibWiGTF+0Kauv7V0BqUDobzUThSVhtGT9wrbvy05RdWiMz
 CEExg990uFYAhKpmzZehQ5BlK4PtVaI12lEy3zYrYUtJ4GiInovjdUb
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003C:EE_|TYYPR01MB13152:EE_
X-MS-Office365-Filtering-Correlation-Id: 889e694a-3d81-4753-fef3-08df5474a937
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|82310400026|23010399003|10067099003|261102123227099003|56012099006|261022075727099003|261021121427099003|261021123027099003|261009223027099003|22082099003|18002099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	UOL/xC+NR0RlbcRJj8mzb5wUT/qufI4pf+4KkAjmXLcc1DDDw+z3yZt9M2fl3IFOnOXZX6JlhPbr+PnHricEvwbJC9KOpmgGgyGFJxQo7JUV9sufzPlyarGcwSp0ynUOr3D+m6zXk2LpzDCjuaAQRH8Lz+g65kNyKCB2y2BilCBNCJtNfFWvhnKU8BHyCwEK7BdOCY1unhbU2JQU97CBvixvqcDm3inJR7ReBSKT8hRppDfBfpEBe2YYHy6O02UX86Tb1rmq1lpHP7o+ach6aBeWrHHD7O4E3CrB/bWIo6jgvVAWbnUQBVfj8GpNGN00oNtzg7EQtH4GzOgVDWc+ohIRoqWoXTKKU7hUMHczOusUC95vkpOd/UVOKEZuw5JmIOHV9iKwgZ6YRcUyljfvnS5lV/zu6hXlu9rCK5fr98p6wWph8VFGf7qqBnxy3B3IZhKHEncyB8DnBKfvfxMvsVLlgOtgKIb4DLshvBmqPt+coequJjwhTCaXWlvI29uG/sGXLnfrOMMOhApyHnxfi5Q9WDFZg42BS5w2CSHH/MQPg4sDlRA37y2ilAiJ/iez28bjTeVBi6H7FOlmPTitXCXdf0fppKfg9sJ4oSKoWifHaNzZHuF5GK/vtboxItdtd4+Babc2hWZD3p+naoffoA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(82310400026)(23010399003)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OcXK2ZQ8zVCeP4uMSdV8LY2LUeIin5s4ilpnw/W/4VgrEMXXE29xulRAPih2AxcfctGdhQVYHvvTjgICl8vasctaPB1AiJgsEQdoqSMvZdXhJHi939dPPSxXTz3JYHFBnhkEHz1iUpU9k//VhXRPCq+ayoYE5BAEGGAqnoxxl3A10ZKoMr+HtYlCngyY13tcj3zIQd55Ca2uzpncRfhO44Gtx9gA8ULITaKfZZRMoT2PkPDwW4CK9Fc2QrZzxNh+KxW2QEl7wSNIdsMRPjwoo0FkMvP71djUHYWgJwjXqjG0tCIWpRCDSryxXNvUXqGnV35iG/6pJgBLAabQP596Zhu6O57Lx2xPAyU2h2FHKYX3VMxSNxXE0W7l+JXfwnHfasF7lYH6rX8UmCKa8/JfaiwuGgJs72HXecTq095OsR844FoKgZn5VM9vZSeg8Um5
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:13:34.1205
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 889e694a-3d81-4753-fef3-08df5474a937
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003C.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB13152

Now that sci_er_interrupt() no longer calls sci_tx_interrupt() on RSCI
ports, rsci_transmit_chars() is only invoked when CSR.TDRE and CCR0.TE
are set.

Drop the redundant CCR0.TIE manipulation in the !CSR_TDRE guard and
call rsci_stop_tx() instead of open-coding the CCR0.TIE/CCR0.TEIE
update when transmission stops.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
 drivers/tty/serial/rsci.c | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/drivers/tty/serial/rsci.c b/drivers/tty/serial/rsci.c
index 05703bb31afd..80087be11808 100644
--- a/drivers/tty/serial/rsci.c
+++ b/drivers/tty/serial/rsci.c
@@ -432,19 +432,12 @@ static void rsci_transmit_chars(struct uart_port *port)
 {
 	unsigned int stopped = uart_tx_stopped(port);
 	struct tty_port *tport = &port->state->port;
-	u32 status, ctrl;
+	u32 status;
 	int count;
 
 	status = rsci_serial_in(port, CSR);
-	if (!(status & CSR_TDRE)) {
-		ctrl = rsci_serial_in(port, CCR0);
-		if (kfifo_is_empty(&tport->xmit_fifo))
-			ctrl &= ~CCR0_TIE;
-		else
-			ctrl |= CCR0_TIE;
-		rsci_serial_out(port, CCR0, ctrl);
+	if (!(status & CSR_TDRE))
 		return;
-	}
 
 	count = rsci_txroom(port);
 
@@ -467,12 +460,8 @@ static void rsci_transmit_chars(struct uart_port *port)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(port);
 
-	if (kfifo_is_empty(&tport->xmit_fifo) || stopped) {
-		ctrl = rsci_serial_in(port, CCR0);
-		ctrl &= ~CCR0_TIE;
-		ctrl |= CCR0_TEIE;
-		rsci_serial_out(port, CCR0, ctrl);
-	}
+	if (kfifo_is_empty(&tport->xmit_fifo) || stopped)
+		rsci_stop_tx(port);
 }
 
 static void rsci_receive_chars(struct uart_port *port)

-- 
2.56.1

