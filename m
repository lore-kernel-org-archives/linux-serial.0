Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656394;
	b=HHpawJRq6rXtEjdQps1qk8rh5yTTSo4K231q3LhqIhCrr0M54VaA1BNDLxsE0VliiG6c
	 OpFP48BxC6ApuZJJXmf8XgJYDbT0Yjg1L/1QI2Etd4Kwxgp9zWLuiHIYC9SA5nekqEwXP
	 wWwt2ARJMXiB1YTNI2LpDnFZZUhJqSkpotzwgPEouO25oOH6tLx0xfhXzjn6bzueOdPkw
	 z0qPvjkNAkbduWHNzUgxNqCKRpqGo3W6XkAS15SK1a3menGm/j6SBIl+W6/p4fgsHgamf
	 7CzNuNqUpMpPOWqFNtoU3wILhzsk0LuiOmTK6ow4THTe3OK5tb4YeCtuJCcMJtekplw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656394;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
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
	bh=aYk8i0qErrLQIq1lsWxPKETF/BRO984mbotHcCQrqZs=;
	b=mP6CWFP3BmYnjYw798o1qAfmpmXQkerI3k+Erq9EL5/Q2OMokP3WKPTttGnq/ECQrtLj
	 6W1Mju3/DgVza0XJ+NvaBA0+bdkYczS0NlTTWXgWU9NMa6IFNqXPuPah9z6un256FizZ9
	 /gqS5eacJ5DILdZ0Igs/A2hkkzgYFFD8oEDIhgvLb4tMM5ucz4yyiw0E3JBXGPDwUHtyO
	 2NPFIZwyWxaJtqDvX4BCju30ZZry4RmxYNl7ymz68lsozbdH9EAZun6qAdZ46tO/+z5i4
	 yVms3M5q8W2ERlg4uG8ZLd9UosGvlJNPARoxBdxje7tiF8Pe8fkylifd+PhPIKd/AnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=QRKXtI7S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.44
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010044.outbound.protection.outlook.com [52.101.229.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 099F0606A33F;
	Mon,  7 Dec 2026 15:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 099F0606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=QRKXtI7S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dcAdpr35LT8fMuZ03eyH4f/DMgrUDaBmMSgagsYR1kXb18IRsdd9VfaGnLEvRLAHadK1szSPjzPMhxNo9pZPTIXgp4gnZOW6kI104KCNTRBOBCPGtvzGdbbDZDhRoQmbfsaYZw1g8fPWDhHRCWscms4cT7aBz+ICuoFnHxpTuE0yCaABV5WT2SQKQch6X6qxe/A6/nsGYRRT46fVRLHqC8tvNTq88PohWgU+dAkgT5CkSpQW42SR4KI1d/qnk84PrS8Lx0dx06cF+vxdqgm6GTQ+0nIVSetPAZC+D+4JHRPe9CMku31KN04/5UHZzcxxbz+QIUQ97t/5qookUChtNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aYk8i0qErrLQIq1lsWxPKETF/BRO984mbotHcCQrqZs=;
 b=Zedjbn4ltmEPd7sck8fo82MfwK6gzhO1gyeY7dLdF3NXDOUnDZnnll92ZEDYr4U+Em4XfwJRz7BY2OQ/MXuESwvZ+32Z37rrlkikBok183VD5At4RczI+OZEvHnGjJ3NfDrBZyYZObtOch4eFU6i7Gotx1zYxPrIoCrxnGw/1mxMtgOXUwq7jSq5jYG7qlCJ9nYS44l1CCmt1syQSYZxHYIKWL38vltCGwRsnsDuBX/TPObe6YcAGG7pvOt8hAzIhA96FwWDEPiwf1fz5JV2lf1fDyXmMP/m8Cg92qu7VMZ1o77CQpPemPQXbWBH+elAQqEZY8BIF24yJ8kqmDcDUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aYk8i0qErrLQIq1lsWxPKETF/BRO984mbotHcCQrqZs=;
 b=QRKXtI7SkmjIrNjkCXxn1lcYtKYsYDhYN+xeBwa/eIWLYpmeDCDto0Yg/4lqAIU4FewtWe2fuRiQYxZZV4tJdw7BKF4xJUuIHykry122nF+g+qjebhV64ij7FojFrYA+HLSiteeQUewixdQTcwdwC72FjC7/2eSvVnCBccF79dU=
Received: from TYCP286CA0193.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:382::6)
 by OS9PR01MB053675.jpnprd01.prod.outlook.com (2603:1096:604:514::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:13:08 +0000
Received: from TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:382:cafe::87) by TYCP286CA0193.outlook.office365.com
 (2603:1096:400:382::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 15:13:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF0000BAD9.mail.protection.outlook.com (10.167.240.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 15:13:08 +0000
Received: from [10.56.13.1] (unknown [10.226.92.91])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id A9ABB3000271;
	Tue,  8 Dec 2026 00:13:02 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Subject: [PATCH v6 0/3] Fix transmit handling on SCI/RSCI ports
Date: Mon, 07 Dec 2026 15:12:57 +0000
Message-Id: <20261207-g2ul_sci-v6-0-0df23f74433d@renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23OTWrDMBCG4asErSszM/qx3FXuUUKxrGmi0NpBa
 kza4LtXDoWoNMt30POhq8icImfxvLmKxHPMcRpL2KeNGA79uGcZQ2lBQBaBQO7p/P6ahyh9aQu
 We+ONKM9Pid/i5Tb1sit9iPlzSl+35RnX6+8IdtgCqq7RrXLgJEofj+cm9Lk5fm/9qUk8ci41T
 B9iXZqp0oT3L8wkQXrNoBwRALqHWtXaVlqtWkHXolUcgnmo9V0jqkrroq1DwxpDB4PZ/qOmpm1
 FTaEKvHHco+tI/aXLsvwAOJGqfJcBAAA=
X-Change-ID: 20261020-g2ul_sci-b610606ea5b5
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656381; l=4129;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=IuvI0vUDyXhmRLFHHGkmtJVOsoKAhuABlICK0JS5aI8=;
 b=bfiwHB0gLLWGzSRyMfzelU2I+2ZQW0iAnYyh5iBut1oU+xcnQ4mUXrRN8AaZ4GtF4F5vLRkvY
 wybtCvKR1gmBrS7kOpPK2pHMYdbU+0zPRR9XMx7Uc4l8t3p8pH45Hui
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY1PEPF0000BAD9:EE_|OS9PR01MB053675:EE_
X-MS-Office365-Filtering-Correlation-Id: b4dbee70-6d0d-4c05-6d3a-08df54749a23
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|5023799004|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|18002099003|3023799007|13003099007|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qIFOQc9cdPS+7iich8hrGB5Mftzzpn7gSiaoMDtrxa++jrNRXSg9KC/8mfMUb0QFEhwFwEYEZsoF27LqbHaZ6huta5mQBQ5FqHrRR8TV0LRi/Fam3p0C4JZsHpZvvIf146e5usZMnzn5tybD3vdyRiXuVieBNfbRSCmYrwj5fe5ORVPdThdxy5tlmVdu4lj+Y6ccW+2/dPrtF9I+/72EECoZEXWFrIpFMUU9c77IL1t2cykriVWg1NDnWbJkQ09kllFu3SxOsprG/IMs32Va7wL/onRsoMULfwp1tHkpFXilk0PDku+KDojb9SG/Y9mVl6DnBnEUf/h6f/B0oOjo8BE/E42XWQ6M2x9T1HZuSzSKvQZ5ilagOx7enTu4SWlWIjAqXOBWf2+HiMZOJdnIsN/P6njx3D5L4clEujtkZoLQ7GvPJv1eFYgxDaOjJXSPg/A26P5Si43OjF+nE8WgyvFyZG4FdOfpL06Qg60JeoW0h5DV1mqXChMKkT2e8n1H5ioV4k+xY3NzHXKLy4E9F9xvyOLUAolBMGoEKW3uFvemJZ/t0GVQ0qK/cE7G1VIT0hdnGEXX7Ap2KziQvnLMqU//+UWiYH3rle6lSbrKKKYKprYHR47zyGPYLxbWSWzdaXDkZtfsg0Cg1WW+xEEF+A==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(5023799004)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(3023799007)(13003099007)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nDzwglMylzHjEiKf1OzsEOTVBm1oanJyjz+yD1P2lx2O2mmUwAEBkZgQefH5+QEzVFyLWzKzjXQIkrWhVI5WPvSxdn/AvXXr7Sy4AQT/RT+NQvb+1FycKO+oKXSbwTnd6tkH1i3KHgCZe5d+e/YvmfwS5d4lMAKtviqEgGLTU4n4KedIj2PGDiKn1vzwD7Pz6sowNdG+3YBz2GG6+0dBj3ah4PoQt24JCrEWmA+BuiqTHKmSwi2jtKTY5kscznzm2ad0YJ/t5UB2/PIOdyaSKZyn1Pp3zhAIgFsnyG4Xzo7vmBxpirVkBOMTTIYIVin/lb/sfS99GmyF69SfcSCpyvdIqPKe2RnYXie9HP1jrZN22xj1g0o+EI48xPOxwoTsz9q9fC6GtsDBmYzF0RtZepVThlbS2BDUSAYfMy6+6oSPq4SvTavPdaL4PImv4w6F
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:13:08.8343
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b4dbee70-6d0d-4c05-6d3a-08df54749a23
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB053675

Hi all,

The series addresses transmit stalls and spurious interrupts on the
RSCI ports of the rsci driver:

 - Patch 1 enables TEIE in rsci_stop_tx() when TE is set, allowing
   transmit-end handling to clear TE after the hardware FIFO drains.
 - Patch 2 avoids kicking RSCI transmission from the receive-error
   handler, which could otherwise cause spurious TEI interrupts or
   leave the transmitter in a state that stalls later output.
 - Patch 3 simplifies rsci_transmit_chars() now that the receive-error
   handler no longer invokes it, and reuses rsci_stop_tx().

OpenCode (GPT-6.1 Sol and Gemini 4 Argon) assisted with reviewing the
previous discussion, preparing and reordering this series, updating
trailers and recipients, and drafting this cover letter, as well as
helping debug the various edge cases and proposing code changes.

Changes in v6:
- Drop patches 1, 2, 5, 6 from v5 as they were already applied.
- Rebase on top of latest tty-next branch
- Detail backporting changes for patch 2
- Link to v5: https://patch.msgid.link/20261117-g2ul_sci-v5-0-30b58ea18923@renesas.com

Changes in v5:
 * Patch 2:
   - Make the commit message more succinct.
   - Drop unused tie and teie initializers from sci_scif_port_params_bits.
   - Enable SCSCR.TEIE in sci_stop_tx() on PORT_SCI and call
     sci_stop_tx() in sci_transmit_chars() when empty or stopped.
   - Check poll_sent_bits in sci_tx_end_interrupt() before acting on TEI.
   - Prevent sci_tx_end_interrupt() from restarting TX during suspend.
- Link to v4: https://patch.msgid.link/20261113-g2ul_sci-v4-0-6815e41d90c5@renesas.com

Changes in v4:
 * Trim unrelated x86/TDX recipients identified in the v3 discussion.
 * Keep the code and descriptions of the four v3 patches unchanged.
 * Add patch 3 to enable transmit-end interrupts in rsci_stop_tx().
 * Add patch 4 to avoid kicking RSCI TX from the receive-error handler.
 * Add patch 7 to simplify rsci_transmit_chars().
 * Group patches with Fixes tags first (patches 1-4) and mark them for
   stable.
 * Base the combined series on next-20261019.
- Link to v3: https://lore.kernel.org/all/20261026-g2ul_sci-v3-0-b3097163edd5@bp.renesas.com/

Changes in v3:
 * Updated commit description for patch#2
 * When the port is stopped with data still queued, the transmit_chars()
   paths (sci_transmit_chars() and rsci_transmit_chars()) now also swap
   TIE for TEIE, as they already did for an empty kfifo. Without this, TIE
   would keep firing with nothing the driver is allowed to send, and TEI
   would never be raised to complete the transmission.
 * Replaced sci_tx_interrupt() with port's transmit_chars() to avoid
   lock drop race in sci_tx_end_interrupt() before TX handoff.
 * Added missing has_tdxe_auto_clear init in scix_early_console_setup().
 * Replaced to_sci_port(port)->type with sci_port->type in
   serial_console_write().
- Link to v2: https://lore.kernel.org/r/20261021-g2ul_sci-v2-0-b4e038220018@bp.renesas.com

Changes in v2:
 * Updated commit header and description for patch#2 and #3.
 * Take the port lock before reading the control register, so the
   read-modify-write in sci_tx_end_interrupt() is protected.
 * Extended the pending-data check in sci_tx_end_interrupt() to cover
   x_char and a stopped port, not only a non-empty xmit kfifo.
 * Replaced the PORT_SCI check with a has_tdxe_auto_clear flag in
   struct sci_port, set from the new tdxe_auto_clear field in
   struct sci_of_data.
- Link to v1: https://lore.kernel.org/r/20261019170139.473808-1-biju.das.jz@bp.renesas.com

---
Diogo Ivo (3):
      serial: rsci: Enable transmit end interrupt in rsci_stop_tx()
      serial: sh-sci: Do not kick TX from sci_er_interrupt() on RSCI
      serial: rsci: Simplify rsci_transmit_chars()

 drivers/tty/serial/rsci.c   | 21 ++++++---------------
 drivers/tty/serial/sh-sci.c |  2 +-
 2 files changed, 7 insertions(+), 16 deletions(-)
---
base-commit: db526cdf196e184b39089ac5e7418d2bcf2e7868
change-id: 20261020-g2ul_sci-b610606ea5b5

Best regards,
--  
Diogo Ivo <diogo.ivo.sx@renesas.com>

