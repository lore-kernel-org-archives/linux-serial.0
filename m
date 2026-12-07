Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656407;
	b=1JuoH4boLPdMXB9FRPwi4ZaDUcG2dU62j1+CjizvYbcZJYJCSShu3MfcudpmeSTrUJGj
	 jCH6X3LoXPT0okJ8FDDjVte21EFOIes2xWgnKyiRQMxX8aG3KyQY0BC3B/G3PdffQICBO
	 S18Rgaw9MhVfc0XbH262qUcG/oQY5IqWpDQONWrxtHlrS9tTGVh+IPMA0EH4kM6vizEk5
	 XNBnu1eVRDpccZ4h2CvPj3Db1DgrUNZEJIyBCDbkxRRFMlT09IptTur3m3pUhyf/Kv0vL
	 sLXF4CrZ4qp/7VQMOqBQEGlEJVOU204jqch0Ev+v9qdQ/bFbUpRvaQCUr0Nya4S00+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656407;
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
	bh=5v3tDZG7mRUPOQs+14M721A1pv1SGmCtQuIFsZl/HDA=;
	b=2Vg82oVbyQTikRB0uw1jjlAzR7U8Kag72xmlvdMIYy25UokwyLaynwrI9BpqPcrUrI4w
	 61+GselVZGGEbFjDp0+kBohCR3gmNPOFpu7Q1sGnyTkEk+AUjJqoouaualj7MUQnHv2xx
	 8fM6YFaQ1P+qjXpB1ZgCHjAqH49mKX4e+zci62LKabrS823/6XW3p+kIu1a+2HQO1wsOk
	 vTK0o010nr6hQJxKfS6Uav8PotULSP02m8o5LhH/2s+VeusHBgbmD/zAWY2qjF0ZZxRV+
	 VT3D4vQ4A9HGZQa2UWcJPRD1NFQZATxGYDfMaiRCbSkEuySgeOyIG4lHORgqN/I3lSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=JyySzqpQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.57
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011057.outbound.protection.outlook.com [40.107.74.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4287606A6A6;
	Mon,  7 Dec 2026 15:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4287606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=JyySzqpQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kgwqQMmitG+EN1V3qWPRCsI6EEuo5RbZBaHDQq3nUCnPnsisD+xWngglO9YmDIruxeglYKHx+grImrCZ195Oj0l8a5tYCpNrxM4cYmRemj6IwLLUwVeONHZdImwpV3YPvmXX3QD4luRrImOqGAnw7G/grgEqkaBb5DXwDygPePyMt8SA3Y8bD/IK2Hyijv3bN4NRtuYqX2rvbRdKDmRQ295XJLIR0Xiy1fUU+3fCcHo4u0/FSiAZQg35C7tEinG75akxskAmS8pdGHxLpyQkkVoMKyB8O03GokxLNbglRP1wJF9Q1AZF/DdaaIdtqwOscxYBirG047nMx5EKtuMHAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5v3tDZG7mRUPOQs+14M721A1pv1SGmCtQuIFsZl/HDA=;
 b=wHX5mo1UdVuTPOriKTRmMzZe8claS3NU1r5xdPeVlPp7obeQdEWFn45MzLaGiVqvctj6+itlvyGRxy2XfP9QfwBbtxusG7+7OWXx7Gh/hr8ycfjh6dsADCXId7+r+i243ALh8poUAjvHSvklqoohon0a8f+lyQ38vCJWHcSK+EtKls2S188ycVbLfB9EO03AGSHoqNWgsji3uXCPOAeBLuzW99HS7HBrN4OxCKLWtxmMi+vv7KgvC6UL+xGA4sFdpcqCP9REsefREbDmVBXLSCuZ4+wjNjKOuqTxQWmLHi9AdG6mXEr8gyBU1ANAKBeFvb1wZWgeMftoBEjFpcz/AQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5v3tDZG7mRUPOQs+14M721A1pv1SGmCtQuIFsZl/HDA=;
 b=JyySzqpQR8chgvbjhVKWApRdRWZ1MGQv2Y7NJvZUjMYSIEHMFzHetk1utNJDtHaX6lcxWB40/HEu62Ttupr70uCEvVsq99L7cf0ETjwSzAbhyA5MRZyMIEHq6ONgHQPNfJ2Q26eGV5kv9gitlOcPNzWrD51Ih74u8CFil2uV0qQ=
Received: from OSTPR01CA0029.jpnprd01.prod.outlook.com (2603:1096:604:221::20)
 by OS9PR01MB12509.jpnprd01.prod.outlook.com (2603:1096:604:2f8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:13:17 +0000
Received: from OS1PEPF0000D214.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:221:cafe::5d) by OSTPR01CA0029.outlook.office365.com
 (2603:1096:604:221::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 15:13:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D214.mail.protection.outlook.com (10.167.240.21) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 15:13:17 +0000
Received: from [10.56.13.1] (unknown [10.226.92.91])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 88A8A3000271;
	Tue,  8 Dec 2026 00:13:09 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Mon, 07 Dec 2026 15:12:58 +0000
Subject: [PATCH v6 1/3] serial: rsci: Enable transmit end interrupt in
 rsci_stop_tx()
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
Message-Id: <20261207-g2ul_sci-v6-1-0df23f74433d@renesas.com>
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
 Thierry Bultel <thierry.bultel.yh@bp.renesas.com>, stable@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656381; l=1413;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=0OQlLn+dpuFnmm9jfClwEo6fjBL2dNEseU13U4pbRBg=;
 b=aPD2NKKhBynAreaPP8DWj53KT1/SMNZxesU+x1Vw+3ILRPJ+C9EHH38jMSDLqzf1FOUKtPRfu
 zQAPtOBuvq4BP+YNrRJG4fhSwVXutYNM7xBlZuKsPOZT5E8zRzdELzW
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D214:EE_|OS9PR01MB12509:EE_
X-MS-Office365-Filtering-Correlation-Id: 34ba995e-7b4b-4f44-3e81-08df54749f3b
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|11063799006|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	iPfuzW4bKSnFc8mvBBuIQLk+42bJN+Df7wfqIrRobtV3GGgnYljRibol6uRaKFChPyrZSuNXA3eHqn2lI7bneIL7qIjx94nmstGt32EJeRlVE9Ng4F2xgpGhj/WDcREfVQQLtkk+Ms/5hc6JTS7n5m6R3v6icQrOB8aWpVV/RCrWCHmxySeVmQV/PIHWsAnTFHjITY1dwl3bb6AdpRyedJ4C0mF9MvttKpUbIcF3kTn4cv6EBepf+6Svm1uhcH/qMixIPhU7OeYtwioAmtHDaUSn/kT+r6mpULJShb/Q7+t2AHod3bP9kmWZNHSJ0FKJ8PYbt0VJGcZz5v3PHHU7qO/BFNz9W067JZvGLqSfYp7vEn+BI8fc2ZbO9xUS78A2Yca26eJSWpQtsCRWOMaY1fVDdHEJMGH113fOX7zCbEYoWyiPUpYvBTdFfR+rhZYHvaWzOeknNaz3qZQ1HWvk8QcgYLG//5E7pd3kpzArk2dNc5hVBANW0fuUAqpOychSZo5QLi019Q/VHgpfZYbbeE2zjAURzdBFonfzbbQU65I18s/wOoRgp4uTfjXvlC9Vq1Eev60lW731LAm7k6BJ66zm1Jij4RpTfGpPmMdOdhfJo3XlYmF5ACAvs5csQdX8TesGc1mQiCjHyFllC1yujEvtAOh418kCWNAS00lmdhfLsZgXBawZhvJOwGGsV+OOkJHjOSbH5AxMBHivfvXMvQ==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(11063799006)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CZu/22Kngvho3/2b4ntvsqtgnTljQ/VVhtHLFxdZslOvEV6a7Qo2Ebuj9QV7AGuY9Isy7aEduIy4GHeFeL/Lu/xMXBOu5NA48SEz578fAP5ONzBUPWLoIBXISMFOjKZ4t2kBjoIuAwZubNc0qnhJTuqHGw3XNONsksSgBldnUVys1Fer3Kz4qaxahiNppxvsZtOz7Sesg5qt3r40XmekGtOMwNKORxuExYpIvukvxomVMxNwFpXg0Dr3ElkGaNtdYCXDp4jZZUcymGhL7r08frnp+z0Yk9VwzJgaJ4OxrZ1dU7GXqkiiCspFOWgGIjwcDSjUlQQbmhAnB5m3P7WcRYolQSlLhk3T2svskFVnsiVTeXMsUYsKZ29s3Wc88rvLYswz4VI/P6TH9S9DMlhgqlkh4sORzWIts+JoCRD6RBMUJqlEolfK+7+MbWDpR53S
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:13:17.3661
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34ba995e-7b4b-4f44-3e81-08df54749f3b
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D214.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB12509

Currently, rsci_stop_tx() clears CCR0.TIE without enabling CCR0.TEIE.
If transmission is stopped while CCR0.TE is set (for example, via
TCOOFF), the hardware FIFO drains and sets CSR.TDRE while CCR0.TIE is 0,
and no TEI (Transmit End) interrupt is generated to clear CCR0.TE.

However, on RSCI setting TIE while TE is already set does not generate a
TXI interrupt. Thus, if transmission is later resumed via rsci_start_tx(),
setting CCR0.TIE while CCR0.TE and CSR.TDRE are already 1 fails to call
into rsci_transmit_chars(), permanently stalling subsequent transmissions.

Fix this by setting CCR0.TEIE in rsci_stop_tx() whenever CCR0.TE is
set, ensuring sci_tx_end_interrupt() fires once the hardware finishes
shifting out in-flight data and clears CCR0.TE.

Fixes: 0666e3fe95ab ("serial: sh-sci: Add support for RZ/T2H SCI")
Cc: stable@vger.kernel.org
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
 drivers/tty/serial/rsci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/tty/serial/rsci.c b/drivers/tty/serial/rsci.c
index 0391111db8ae..05703bb31afd 100644
--- a/drivers/tty/serial/rsci.c
+++ b/drivers/tty/serial/rsci.c
@@ -409,6 +409,8 @@ static void rsci_stop_tx(struct uart_port *port)
 
 	ctrl = rsci_serial_in(port, CCR0);
 	ctrl &= ~CCR0_TIE;
+	if (ctrl & CCR0_TE)
+		ctrl |= CCR0_TEIE;
 	rsci_serial_out(port, CCR0, ctrl);
 }
 

-- 
2.56.1

