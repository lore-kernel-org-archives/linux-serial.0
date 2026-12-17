Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496834;
	b=tkOoeAZHvWS6S+ul0sz7fCfg3djroK1D3rW30eDfPoxRsNH2FeF8JtlG/wpifu1J4bQ3
	 zQlVl3/rRVW/tTfTdNuYEHx86ZsBLWNUU3vHMaI8jJJ8101OrPsWNkywgbyM4qXVDtV22
	 /EQPJodZqoqCk5vgfdjR84MiKkMqzPe+VeGKOHBq6U2a2uAlmRpbv49INqIyZtZFl12Rr
	 clvE8wkfaOjMczGzvzLVohsdd3iBoyneqxAeUPH7eLlzoieudpDVT/TU8YwMIqNjZOi/i
	 bUXu2n12SYKRO6bI2bKXw7PjaT5QhUrBWDeDn/+4/lPrgv2TWyxH8ykNmNO5i1mYLrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
	b=2ZFU1eLfNus9I/x+fgUBc5zD4Iy4V1VTo32WINhIH9PG4mIs2s1BJyLSU2SS7fJtvVNJ
	 siXXiuLdeSrc00vnlEiawngNDWimr4o8qK00j4w6Edv4aSzD1gDLT4EsreuVKkPYRdzNm
	 QoVJTPfF4SMmvun9hf8LTZqNAyTikqFJbNlBC9JkMKudQ0mQGA8lJ4E3WjGMLE7grP6/B
	 CyI5Abu5XBOHjakkyF7IH866WbEDeXER3BrLhn6rTjYiOlbrzVhFlGOuQQdWEN6BBt/oa
	 esMrjk3vXk5xxlZkGOs22sQgMpwC+TmeV2PVmHmWEdPvz7/2M26N8nUrMwJtkOTzECg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ol/t2YWN";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2534860A2600
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 08:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2534860A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ol/t2YWN
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd81927addso3879185e9.2
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 00:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496830; x=1798101630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
        b=ol/t2YWNtcZoqoWssRKriuczvKcnzuUVcPjXal/rRsdxm1IxxVdpZbmf7kzrf/LyV4
         rGRF33NRVPfYezdSXdaV1snerkvtus9MGEP/KX7bbHWaUpFAHozjzJn3poBmiMy8oGUr
         gcEtTYKHetSTBA0LXDlyqsE2uR7MfH8a4xuXUtEwls9W9sM9MFJahwMsaovJoqs2r/fZ
         p1yNV3LEetm7D+bx7zq5COhNuazzVMTmF1wJwp+k+kA6CUFouGnVf8XeO0JVCD7wWPAK
         wWLyxWYlvyKRXZVg5o64Pczxg/W6dp830WMOVv5EpW7I9K/qx8sbEDuVi5ZoT3wK/tWl
         tSjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496830; x=1798101630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
        b=TN4SrX2jbGocAQiUWqCRlL2zVox2pAIUWDj974yBcSdEeq8kHIK0s7oivcK5B2iZYE
         Vkg+JYXlrYzEGHL8Yb5CaaYRT0rk97RQiReyM8Uq7bJhDhx67RkiEFr2VWFHojzHZYZi
         2Kze0zUlo7M/5TkTOmCR9piMSvZLQ5EQzO9sNz3RJ86CANFWkRbD6NbShZXshM8PzQT8
         dJloG0CQ3NLgSo/7WmJKSIzVrNXX17+5q5QHizsmfSPsFBpPfe7sjSUHKUHt6U2CVpt7
         ySQd5e/pR9JqqgC/0vKvbV1Yi0coBhI+k4E+H70iG9EjZaUUkaA9Z7ZV8tqy5y64EThu
         RHrQ==
X-Forwarded-Encrypted: i=1; AL+hErHX0eM2kQs5CtyVde4Ow5BOxUGRM7uhpHLxH0AQNQ2jHqi2wSjwsV5Sc+vyIoe1hbPlo5ap7H5rJ79RKf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg0rBSRrVEeUX3oy+sLSGCipJ3LTnhS1WhzSvZDpJ6f2MH/7nF
	MvkW9tNwJEDEkYFm+8a40U8qfSFWuPDpTTHfH0QPbRs9/t7sj5d4tRdm
X-Gm-Gg: AZFdTZfOoU/mnHu9arnblM1gNUY2GPVWxDZSP8o/IPjGE15nUVsWGDPg6a0PVeaXnx0
	POb6VHfC9DQwW2rnE3HUl1ZZUHuyCLxlADDOrldaoOKR0tC6OG5WSb33nAhriroj++D/L8grqBB
	1s7Vf2hXv2rLLnOCEeQvTaHWfz9sb5VifA18KrE2k/NBuvJcbAKNBLN3VwdnfihDOhYUkjlDACw
	y/XsQqEtgG8z3bVDWxDx7e9z8/NTBQaacKxE6W7c32MD8gya6ThyKsycJgGcK6mWsazscbPTxUn
	/i/qDXw9UbgaqNzgK/9Uo4vhVZfk0yvpL/2U3zGPxMvMHSmAjCVxznmaIhsRL/DSXpchvHmuu+9
	PXEFGc3Q3iC6aHm+KSZEUlJAU3l3LAkSuOdoUTY9b50TPJQgMmApPE48BlEZnwGyi+lW0UdOHTg
	U9hhbGu7DbB4ErlAs5bdhoHx7U9tD/ypjo8So6aKxKEuiFE+tPmn4GJx+e4jBKkiPH8W1jW/SoV
	i7hstDc2BFsFl63RdkT15jwLGUZL1HHcp8EG83PRy1n8WpmhlakFVnzxe+ji0s/vLNjS7Ux5fUd
	uFEtQRp6ccU6OsTS06P4T9EW9xG88rV18BlUFV/wmXF4jPYEA3Ab8VcoV+zZdlFafGsppd4Y9w=
	=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr20584175e9.3.1797496830221;
        Thu, 17 Dec 2026 00:40:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:29 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 09:40:22 +0100
Message-ID: <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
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

The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
CPR register: it reads 0. The port type is then not fixed, so
autoconfig() runs and detects a 16550A with a 16 byte FIFO.

Give a fixed CPR value for these UARTs. From the T113-S3 manual and
from register reads on a T113-S3:

- UART0 has a 64 byte FIFO, UART1 to UART5 have 256 bytes. One value
  covers all of them, so use 64.
- The AFCE and SIRE bits of MCR and the PTIME bit of IER are writable.
- USR, TFL and RFL are there.
- There are no shadow registers.

The FIFO sizes were read from TFL, with the TX FIFO filled in loopback
mode at a low baud rate, on all UARTs but UART3.

Only UART1, UART2 and UART3 have RTS/CTS pins and auto flow control.
The other UARTs have no flow control pins, so the AFCE bit is unused
there.

The port is now a 16550A with a 64 byte FIFO, auto flow control and
IrDA SIR, and autoconfig() no longer runs for it at boot. So the port
also keeps UART_CAP_NOTEMT, which autoconfig() used to clear: RS485
with a GPIO DE line now drops DE at the end of a frame. The generic
fix for that is in [1].

With the FIFO size known at probe, the driver also sets up DMA for
these UARTs, as their nodes have the dmas property. The burst is 16.
The console still doesn't use DMA.

Measured and tested on a T113-S3 board only.

Link: https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com [1]
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 38130521534fb..5795ff0cfaf9b 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -894,6 +894,22 @@ static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.quirks = DW_UART_QUIRK_OCTEON,
 };
 
+/*
+ * CPR is not implemented. UART0 has a 64 byte FIFO, the other UARTs
+ * 256 bytes: use 64 for all of them.
+ */
+static const struct dw8250_platform_data dw8250_allwinner_d1_data = {
+	.usr_reg = DW_UART_USR,
+	.cpr_value = FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
+		     DW_UART_CPR_AFCE_MODE |
+		     DW_UART_CPR_THRE_MODE |
+		     DW_UART_CPR_SIR_MODE |
+		     DW_UART_CPR_ADDITIONAL_FEATURES |
+		     DW_UART_CPR_FIFO_STAT |
+		     DW_UART_CPR_FIFO_MODE_FROM_SIZE(64),
+	.quirks = DW_UART_QUIRK_CPR_VALUE,
+};
+
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
 	.usr_reg = DW_UART_USR,
 	.quirks = DW_UART_QUIRK_ARMADA_38X,
@@ -951,6 +967,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_allwinner_d1_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
-- 
2.53.0

