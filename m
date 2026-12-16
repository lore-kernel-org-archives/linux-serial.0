Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391762;
	b=dXGz3dsl0gFDFhM0uF9uDWFl3oHG7ZfhB7WeWhg1FmwCl0ZiKLCHnlgt8r8qOR2m+XO9
	 hYUENsIP7wMx55WfDYJX/Ymt1r07p/4E9daEOO75c0RQR94Et2mOE4Rd9rCoGuAZ+aaq+
	 i/pHk31/wbKSN07OG3SHuM0a548qEDeIKA/p/InmLxRoOtTBZuB1Rr45EAvOuHhy6OhFN
	 rxVadDI4uQ/q3W9S0Z2HBX7RewLDYTWLaqfs2VDIg7ze2V4Qp5z+u9xRsUMvU9a/4z9yJ
	 Ub1x/Af1H4Msg8nLMxEa7U2pTd2eNxScblaoCBHHKQukqiF78bZSA8R2/5AcsdtHD7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
	b=3FwCU+lQw1Q1gHMSc43jLY9+QyfoskVzaSIErGcTqiwiZyJAcOf+GvTZRqyNBy+idyZd
	 XK6qFR5XJ3AmyH2Ymj35K1E2xUZNl7UoXpc4Lk1SsYE+PbvECAYfi5b1+WhsCabRsryUl
	 l8b/lT6tk7HD8MXktpvAwRWWg2cRzQy3IOD2t3+Urx72MtudQUmtKFBykeSRT4HUcCUly
	 03NAO3mP1larNXa5FRBHU/ZN/J7ZPizwBS8oVx6IH485g4A9in0Koiov77aPplk7Mqah9
	 jkF4BMTurg2FElVJ+ejf9/crOhW+Vq4Brb5Vhxfdk3TG07ToOS/2DFKowhKZ5WuRERQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQf0n9Ml;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE0460A263B
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 03:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE0460A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQf0n9Ml
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86443cedf93so747333a34.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 19:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391761; x=1797996561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
        b=XQf0n9MlXSd8OvN0xM4YOzeoGVCYSYYEUIFT/BxSYeQQhnWIaCMvYe/ZaM6WhoG+dw
         L5PVwh+IS3ajcrRhqfKIVl6kmhNuui8b6hux7rRxtHbtpGvqxFSBiA+bsbGwmH9kwmKn
         cftJ9DygaRI2VYWoNc14aWXTt6TY+utrMSH8fqtjZiZlrMwOPGLSv+f1qem96QuM1/KV
         QNtYO8S5r89Jt/0nTh0ZBvxuKhOH48n6R5jRBSslFBQ6keOJy9MVqxFpAfQ+WQnwqv4z
         9o3rBai+mW6GSuqh5s3T1B8gSXdV5j7KSt2w3dtbsqmlZrp18m3b+9SLuwKL0nfa1Usu
         bq8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391761; x=1797996561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
        b=yczNjbZCZ0ZPcqsVEHg+tnnwXASdLmr8iOJ9x57bzQc+30uZ1MpeodrtRlV8AGDC6x
         O4lSgOxc1trR2dEGQMEqp/JjkJ7yIKS0ThFaBHE8xc+vnd0B+DdFMrFhDRsheVXP41Zg
         us/bH7dL+ZdYgXVR/AvXUFdJNiyCYfVbPgJ30WghjNSe0I+orkoyJuJNQ0+3K82EqlU6
         xQlNN303sN583MH46iBLEP+ueeN/keDMD7IDghaewxBWL1uuGSaeYuGIbvO6SqEQLIoy
         m620vnqmH3qarhI4YXcAd2zVE1iZOn5xJUkGkR8u/bYUbL/bp01KpF7pui55K6vDpDk2
         LYjQ==
X-Forwarded-Encrypted: i=1; AL+hErFI2QZSpCj1yOzoM46sldjqvAgUXLLMRFbQq2aEE6Bj+kIsFA0tKGFIKeTpQYrpJcSlJsWiujv9TEyNYzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv7W9IOebIcxrpd0jl5Mty/Jus+YkirdOiNavxuA/fWPvt/KiA
	uuWp8HUxWj1+UC7It85J6lOnxsY45vtcv24rprR0Jrg9YDvFbaqvmMCL
X-Gm-Gg: AZFdTZdWbFDeiHF5ewt1H6KziCJ2Y3n5NxrtA0rNNoD2hZWg3slzpsdLR6L1mjWGetp
	f1vNEASTbReuRB91HnF0CoWZUGAxqxoxZyWrCxJM9sZE3k0xwXw/gm7VQqDE7wlf1ohItokRxJk
	cW9gMW5D5VSIGr0E5LmmHjTeQcLij7ITv7TP1hNS8avc99egC1FLKHrk9hx/SONY/AQ839fUqqB
	rsYG01Rld+q0/Ic+X0wz4ohZFpNNTmaHJvsGccPCEtLDqfKUrxEP3THwndZRBTQxc9OQkR6lWeB
	zh0XkF9GLVh1tmrNYcYcpsOkpRLPH1PUnrxGoyzFB1UZp0oRPb7R4BP/jMwP6E0cJMpr4akH14C
	15vcTEju+U3Bdi2vWlvScwYMkCbFR0xGDv6mxcUfFgV4tO3vSC6+Mll4/xAJcPqVtrn8bJU4up2
	5sUB6agmaj1PBv8xv0p0NHhyu+zu/b9huUwjcCCjJZUc1EMvwaH5YN7ONRDtHzCRCa1mO+zUroI
	8ou9plqHd4W1TKUEX+JqFlpi3PRhnvGIQA7M+XEnH/nOpMva/LKHIEX6DdRzOAYIYsSiVprSZ/B
	DhIlgHO1WNeg+bkVjhwYCrH+Upd2XRCPk+4f+gbLfsPhOvAPXYtgoJdoAhsqDvI0oMa2wuVBGOr
	nSPhS66m9Ddnc76bfemOeFR+D/ZmgJJOSFQUejvCAjets+fPWhThTGvHMNyf2N41g6hSCHyZFfs
	wE0iL6oD4Tt/qWZouS5D9u1KA//hCfev3gnzwTK0UdzrWzBfK9/Pc8Q6v+uVbHgmyjCQj7oyHLR
	VMAPc3+N9ACYj+3/jqy+eAW
X-Received: by 2002:a05:6830:2709:b0:85c:4897:f2ff with SMTP id 46e09a7af769-866197140famr1560381a34.25.1797391760868;
        Tue, 15 Dec 2026 19:29:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:09 -0700
Subject: [PATCH v14 12/13] serial: 8250_dw: discover Allwinner A523 FIFO
 depths through FCC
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-12-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The A523 UART integration, also used by A527 and T527, has 64-byte FIFOs
on UART0 and 128-byte FIFOs on UART1 through UART7. Each controller reports
its TX/RX FIFO depth in bits 31:8 of the FIFO Clock Control register at
offset 0xf0. The field holds a byte count, not a logarithmic encoding.

Read this field in the sunxi setup callback when platform data does not
provide a fixed FIFO size. A fixed size takes precedence, so H616 retains
its 256-byte configuration without accessing FCC. The probe has already
enabled the clocks and deasserted reset before invoking the callback.
Leave the FIFO clock-control bits untouched.

Use the shared DesignWare trigger setup to validate the depth and build
the FIFO-relative threshold table. Invalid depths fail probe before
registration instead of producing zero or truncated thresholds. As on
H616, limit PIO transmit batches to 16 bytes when BUSY handling requires
draining TX with interrupts disabled.

Select this setup for the A523 compatible. Like H616, this integration
has Allwinner-specific debug-divisor and RS485 registers overlapping the
generic DesignWare feature probes. Use the common sunxi PIO setup,
BUSY-safe integer divisor programming and software RS485 handling. Keep
the APB clock gate enabled during termios updates with SKIP_SET_RATE.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index b5474bcc07de..4937b87683cd 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -47,6 +47,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Ambarella IER: receive timeout interrupt enable */
 #define AMBARELLA_UART_IER_ETOI		BIT(5)
 
@@ -71,6 +75,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u8 ier_mask;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -740,7 +745,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
 	p->type = PORT_16550A;
 	p->flags |= UPF_FIXED_TYPE;
-	p->fifosize = data->pdata->fifo_size;
+
+	/* Apply given FIFO size or try to autodetect it */
+	if (data->pdata->fifo_size) {
+		p->fifosize = data->pdata->fifo_size;
+	} else {
+		u32 fcc = dw8250_readl_ext(p, SUNXI_UART_FCC);
+
+		p->fifosize = FIELD_GET(SUNXI_UART_FCC_FIFO_DEPTH, fcc);
+	}
 
 	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
 
@@ -996,6 +1009,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
 	.setup = dw8250_sunxi_setup,
 };
 
+static const struct dw8250_platform_data dw8250_a523_data = {
+	.usr_reg = DW_UART_USR,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -1061,6 +1080,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0

