Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012851;
	b=R7xF/Vq/q0deF7/7g6w4UnnsSSIruv8bvh+6M6JsZFIo1KCvEwvm/sEwFdux2/u59uJ0
	 cz/WEghEw1Fy7FBwJmlC8Gzu0NoLhdd8ONTF7EmfnfKz/QbbLwg5zUJsobRlZP4SMnj7S
	 Sw/ssBC15hoaoyAPrgcUTjl/sufjk00vZCFkwUhOqPUAkqdRyejuuW5VOiiuW2wx1x+Yk
	 7sN3p4S+IpXE5DCsCa8bUSfT+LrawGFRj7Ky/eRN1g7qXNYH7ClM262W952zPRSkwnkcs
	 sAJwuPOSsSEtCuap3DTo2cWMoBWBxdJfu/ED2JWpVXXhhxM4GWpUaArmyYvmYY0W0DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
	b=r8wy6Vh/NDuv/ZLPO52CaCxJgsuPGde52XoE0dEQOmf7pKk38E717GMPDTC/t0oHAVtf
	 NPPCYGEPfJVoYBqAwyTHN7MamwnCbSn77dopgAlWb1D7qkAQitN1OusEHklr2pBc8dNkQ
	 05sayVNK+XrG5ArzfmnG6Frq+34qi3IJrIhDYBf0BzUleDtn5F7qeA6HPwWbf6viHF2U2
	 PN4+tWjexpfm+mCEYfzOhK83ppiXKOMiKNNtVahnMwvW9seGt2qvDHZ2g6aV8R9UFXJIZ
	 6ML4zdxUnIE5C+zWqPInLvEvhO/gaBIG1YAwIMrTY5U0uzfJcJKHlruAXj+bop4ClqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnTYq84u;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A112A60A3812
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 18:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A112A60A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnTYq84u
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-864199c81d2so718875a34.0
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 10:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012849; x=1797617649; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=AnTYq84ujoC5xnQ4KA261SLpodqIQDkfw/3+qWSVrfhL11WH6bCwYfHOhXx0s23PHR
         DDORhzwsrMHAm/O8bQzq9ZQP0lVhWhQRH9xMPHyOq/eCU3Gb54hflJA9ln2rXGOGdmlt
         /w10rEatCetJ1dkGKwFr3S2OFFbuPxs5peWpFc0fgSild+tgavoEtDJ9PYXUBM65BkYY
         rob8Ja3GKQANpEBchUldb6INGPGa/U9V/uACPf+QW33r9DJ5RzoeDz/Rwbo4+r9bxg+8
         Joon3vGviNBrOAVB5eQiQjcS3StB2NttaNwUxKAxPXPkyS4MUiJNMi8wRrJkj25aU/os
         n5Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012849; x=1797617649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=YKcM5/jxbK5jLXZsm66eK4XVc3UaP8RAoQbQcpYmWn4dYcVUEy+4uBlGYws8EPvgTT
         FwoDES6ISdYLx9qbmpokykjE8FXv2zewTZYE1WGFjVd4+g5zq1zlspM39bs1y3X33tZj
         VNDjZuZu9y7AHfRXaiH4N5PCPxs1RCKaiHjusueePAUMe4Rbsk7444F8aqIun8zguYb0
         1xH8nBtXlyr50JbpvxbqSAFaS/v4ZiM/hMC3Yad1TPdGKcCwKZpGOdBkDXuJRE1jD7mL
         mb7hBsTIg2oXwqsXNq+7YO4+dvH8l4lGajaYn73+G3wmVYnpNd5XsYZexYmb0pIvyeDr
         FeFw==
X-Forwarded-Encrypted: i=1; AL+hErE+LHw5lSuoneNBsrpQdRWoRT4xwTqBLI1hKsBKXIu7M2a02PGz1itpbCwbJVoLCOM/PW68gM/OeIVo8S8=@vger.kernel.org
X-Gm-Message-State: APuU4Z93LKm0/mAkNtKaSQjhHzcJ4+VzyKDyrdvpidcFUUXRup+TaXFS
	Oc0vIupaSx6VnB9unu4wysKu5W+THDxHTIKLHeGjVqwigxYyCqs05+KV
X-Gm-Gg: AZFdTZejsKbNPXvclIRBFsVf1e9fJN60PGQy/Q3icGkdAWpDVUT+gNv4yr7NJp4Q8bn
	SyuqNlLbUVU+2D/RI9NBpWxTb8XtZB6wiws3ngY7Yb1lnNUcDUPbgLUJ5swxRJQCAtPyNWxo+dj
	IIDS1edEPXKkelO9KuozSkPiXtnP8hDhQH0HKKnHt0LFsS+X7MraqwofgD23eGB54/NSAOiA5jA
	F7uBvOrofwGUW8TOsmBM6fEL5W9PjWVNnOQ22/3JQYQopXw5z0ExXOtJBuFFwQoJpPelGKR3F4J
	n4y+lCXZHq03YMXduPohfDZJRA1ILIWRCoyXrZEtZWQmJe2P0sGj/n7pDG8V9iUMnicBsPsVrTr
	UIgmsTFdcq/cMH14LOdn07IO+Z/6iwMj4+QhG/bFk3kByLOVQQUxoNQAkyQP6Wc21YoaSbQ1E8l
	6kU9fkEYlns83g2yfiXS6Dg42D3JK9rPWYpwmDwYV9u0H4bx1J1Wr8n6c6FNKJKjeHz7yxe8qSy
	fj/FWbS93/5ltzaQRQ9xEaXza0pONyBChpPlp6lLWPRq4TUbdFFmoO6SD8+QYjGKBkbrT/E1A/v
	+TPU6FuA4ccSuApnOh0NFieXE6PupAh1NrEdueY4JwJQoHnyTnN6Cc85DyJkHG7zUzK7/aLDMJI
	y+uLH7/QcQmNUs9It7/ORuCshG3m4TecN/RONQTdyG5coayXS96uyOnsz2Z8+FP44INtSMM46me
	GXjkdbutMMORKuQ5vYiJqraWdI7zxn/cJMws1n+C8m2Z+C727K2aYTTiDHEvxTWa2YLsPtScGzd
	pw=
X-Received: by 2002:a05:6830:916:b0:862:9deb:85c1 with SMTP id 46e09a7af769-8645bf4cd66mr4431846a34.14.1797012849524;
        Fri, 11 Dec 2026 10:14:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:01 -0700
Subject: [PATCH v12 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-10-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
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
registration instead of producing zero or truncated thresholds. The 8250
core derives the transmit load from the discovered depth.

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
index 48f783651581..cbaf712afab8 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -44,6 +44,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Quirks */
 #define DW_UART_QUIRK_OCTEON		BIT(0)
 #define DW_UART_QUIRK_ARMADA_38X	BIT(1)
@@ -63,6 +67,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -666,7 +671,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -915,6 +928,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -967,6 +986,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

