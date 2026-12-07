Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656419;
	b=QUxWMi9ATfUuQZTeZnoZ50uSwEj4g7jHhufd3o1K/r3JQC4qHuCo7/oQ0/Nr5NHp3mpy
	 N7C9iX8uGt9Ixq7PJwMQ5d2AbBkqJTwDJ9w80zFjhZIqe8o8vJodbhi/yyVtXJKRGnJ4V
	 mVjlw0f+8LzpuJOYfaq2lLtRTsnpX7epGCP9u2dCp/p+64riM7yi/RUPTZ8WGSLkk/BQ5
	 RYh6Q9fvCNQUBm3b6Ai7TiQTlzLNV9pHCdxkVK46XZEqGaQfcte9nSVFBol2RBwbmK+hF
	 PVcjXG/4DU6HtJxoFFZ9woxhlKF+SMNKKIeX2A61wcWDM5GaXO5dbjp+B73k5GXi8Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656419;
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
	bh=TLt0SmAmTvHujxbfqa5qLmtnRJ5LKqX+pyOKBYn+J30=;
	b=o/RPKl5hfNyvbUnw70Xf4xPbuFBHF+g0qB/vOiaS7uala0Q0mKojxMHXJJSRmtTllzul
	 +sW5EIr8osz9Jcm1MOOYbLJUE0tKMjK1Sfe4CRqAvD6Dw757RYI0m9yyFh8QPf8nOx0l1
	 uOpzDbrXlaqng0cQ1hv9UGMw3fWQjlHKblbmRi1eP65GgknK2qNJo4NUh8h6wtAWCZCJv
	 EOjlH6521bEhHvYqpx9x3DHfadNL26mPlxjfJNkwmKI+UgeSmeVfea1ntS/RmzBoV4gbH
	 TG8f6njjI+VTbaI2Bsds9P4U3u2oj4CVD6/b7E2BsRyw5RsUKsgXA4A6HbAcH/dDJGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=QI62jXjw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.44
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010044.outbound.protection.outlook.com [52.101.228.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D134B606A6A0;
	Mon,  7 Dec 2026 15:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D134B606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=QI62jXjw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sE9TAzkCYr+McVL5wh9UmFctoCCurqUX+TM13hZUM3Il1NOiepINEgSNfngtZoTb+VIgaV3dFnE5iYYZehxAuogPk8CQZSmaSnojATJy9opyMzXWTQ8nUwvgKxSEtkAV8xwuWevjc7EPkvC0k+78VB3rxAzD5lp2n+gJ30xf/LgK5Yes25J7XniDsNcVEdLfeEuWX+meFS3ZPDb4zgSej6+sYSTNr04/whdCh7huZAl6U/mh0A6/IYvxhHNHst5INI7V57ENXSs9b9H2MEGq0U2KuS5jy0Lex9LB/iC4VDAYjMSR8zzSllsE/rToYY5YoSuQf2T86MzEu+8g1H/hkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TLt0SmAmTvHujxbfqa5qLmtnRJ5LKqX+pyOKBYn+J30=;
 b=flNZHbSe7RxGZb9eGkeTrTK6Onoo00mtFzoMvuxh0gkKBMveOlbxJr3LZoRjXQyfwRgS1SdOLG7zoCzo2rpH9i/0Xm0FNvSEQBxJW4Fg3wUMT3KPbcOzZoRDL2K/Msd18G9xfOkCfN1xCaQaqo6OOnIMMB84uLKZ+ka6zMppRxIPqgeexT0g89vw6jXTm9vH9BOdXiZl7fHsxpVWd4+hHPq/X38MR4XYfYVpQLJLv4TuPq7AC/EETrjl/jAPRhTuh0E+XMQFdkFMpMrAPrtDg4dQOGjW7topbxp/enUmqx4raTo5EGNhIpri/CoxWIEO4B/2S1mcNpJtGklVnAmmoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TLt0SmAmTvHujxbfqa5qLmtnRJ5LKqX+pyOKBYn+J30=;
 b=QI62jXjw+OKO7Oz9dfycGw3FvgUSL9GrloyMt5Ejpch6k6GNzkC2+z0HVT6kmrf41wsNQuu/7eyF786JlUgfQMPaB2cygdGuFEHuJQj4h4Pw8f6onXTaDLRwE9pJSVKKGxxg8Q1Q6cuLz399dLiAzFBnkZJ4kd37ZDlPk09qYbw=
Received: from TY4P301CA0121.JPNP301.PROD.OUTLOOK.COM (2603:1096:405:37e::17)
 by TYCPR01MB18090.jpnprd01.prod.outlook.com (2603:1096:405:3f1::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:13:26 +0000
Received: from TYO1EPF00005021.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37e:cafe::83) by TY4P301CA0121.outlook.office365.com
 (2603:1096:405:37e::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 15:13:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005021.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 15:13:26 +0000
Received: from [10.56.13.1] (unknown [10.226.92.91])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 2A6313000271;
	Tue,  8 Dec 2026 00:13:17 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Mon, 07 Dec 2026 15:12:59 +0000
Subject: [PATCH v6 2/3] serial: sh-sci: Do not kick TX from
 sci_er_interrupt() on RSCI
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
Message-Id: <20261207-g2ul_sci-v6-2-0df23f74433d@renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656381; l=1988;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=AQZECuRftsEsul/cU0PKKuo0RQpp21cfUxX6tWHRWfw=;
 b=cVyKubUGXD38dUmw2m3ipaqL0RTJGKTc3YSU4j0rmXhTyPr0oxKEzqElmwqAm18nPx/212J7f
 OxmtjcZ6ncxAM+3iul/mjmgW0KJjcDMw7bit+wSqb5sN3+pJQzrZg22
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYO1EPF00005021:EE_|TYCPR01MB18090:EE_
X-MS-Office365-Filtering-Correlation-Id: 54de7369-57ac-40b6-cf93-08df5474a4ad
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	nBcef/kfSayxqUDRXZi3HaDTEPUZixXxfUb4qOp3tmVQ7in/Vi4hkMKkB3KZgst0a/Zw9S0U3mRfu73koO+wVvAR/QCwlNwHLIBPQtkqm9QOLqux3hIrHx/X4I8M1JW7Rs/4D/4OSoWk0xIN1HDqRjunU851mMNTCCnYIqwUj0oyPYuYt5UjXVc2rwdEPgPW6t/RnZm2TTlKhIZuO1W7GWgsYXu0vaykrbN2KLd++ELf/w+SF/HbrWnz9wuEisdyIaTvI1olURahF0uHGl7V2NRuvV1HeHDNvuvpGkiWj4Z63aYavrja8QcyZCqvb7LzOJtn5N+wBeLzQHxhpx49bH3Mmv+xD8QkH6cNB684v9zPkJzLFXc07DYtimEKznsZGUPJOghTqPxzz/GeLfN6NR/JRPnDRziht4AqmdU3gE9DdafUtpNhymn9HH2ftTgUfISFhb/kaz0cvk3e+XmhleFvapayp39DcN5sndKGkUXAxstn4/S/6VyteNnGPbXAy8+LZbKCTJ8JoJnq9nxRAkzJk3LDZZPuKrvlemLTkDnQk+JHlm8KANSLpOxyw9mO6zXFj2FZG6vtfBIP8xUliizutJOXFgI/d97D8aX3Djbu8s0XOoNnyvLe0onOUHthGAP+Pm6GgEz/p3ENqF8iSpHkJ+5ke3oOB1JWIt4JGBrI8jx+Vyz9ZmCXn87fT5MAJ7GSIRua9QdMOOS/tzQtPQ==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	K7I+L4hymUHUQp80nHj12MIpz89CP0QLeEUbHx3/FROBEJI00KMpqzWguhByCRdivfm4kzJYELjqFiK3gHXjAJATuVoAtQzxH+j72+K5jB77gtYNsBJxDAr/Q4M/y4NQUxpTebIGNrVqd7UWmtqsDO16vgFV480JsWC0uH/BU6HE3/VFQOn9kZD9Zksx8zadbySlxlZ33vp4vvFCGe8EifCE/1MI/MULkPaamjkypVZYglh9A3NjKwT3uQC88LdVZjpYlCZqlBDwIenCG1FiTyWCggyIl255Z3Xqpp2mIFpAfheGltS+8t+ORZCM2hbHg5LEEXyRCMTnnFXNYtsPFLBif2lNjIWODauUFhH1hE301p6hrmlEKdODkrmbFikGLyvaSaHYdfnHGGgN4+jUrKRV6ks8owF/oH+9YqlL1lh7h2tTlDADVUsP4N6EZCan
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:13:26.5189
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 54de7369-57ac-40b6-cf93-08df5474a4ad
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005021.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB18090

On RSCI, the receive error interrupt (ERI) has its own dedicated
interrupt line and status flags cleared via the write-only CFCLR
register, with no hardware interaction with transmission.

Calling sci_tx_interrupt() from sci_er_interrupt() on RSCI is
unnecessary and causes rsci_transmit_chars() to run in invalid TX
states:
- If an RX error occurs while TX is idle (CCR0.TE == 0 and CSR.TDRE == 1)
  and xmit_fifo is empty, rsci_transmit_chars() sets CCR0.TEIE while
  CSR.TEND is 1, triggering a spurious TEI interrupt.
- If an RX error occurs while the hardware TX FIFO is draining
  (CSR.TDRE == 0) after xmit_fifo was flushed, rsci_transmit_chars()
  clears CCR0.TIE without setting CCR0.TEIE, leaving CCR0.TE set after
  the hardware FIFO drains and stalling subsequent transmissions.

Skip calling sci_tx_interrupt() in sci_er_interrupt() for RSCI ports.

Backporting note: For 6.18.y, use (!s->chan_tx && s->type != SCI_PORT_RSCI)
as the condition. That branch has only one RSCI port type and does not
define sci_is_rsci_type(). The patch can cherry-pick cleanly there but
will fail to build without this adjustment.

Fixes: 0666e3fe95ab ("serial: sh-sci: Add support for RZ/T2H SCI")
Cc: stable@vger.kernel.org # see patch description, needs adjustment for 6.18.y
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v6:
 - Detail backporting changes
---
 drivers/tty/serial/sh-sci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index 73639b974c27..8c36bc754ecd 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -2105,7 +2105,7 @@ static irqreturn_t sci_er_interrupt(int irq, void *ptr)
 	s->ops->clear_SCxSR(port, SCxSR_ERROR_CLEAR(port));
 
 	/* Kick the transmission */
-	if (!s->chan_tx)
+	if (!s->chan_tx && !sci_is_rsci_type(s->type))
 		sci_tx_interrupt(irq, ptr);
 
 	return IRQ_HANDLED;

-- 
2.56.1

