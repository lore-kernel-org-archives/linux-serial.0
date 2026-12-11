Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012849;
	b=LlkOVqi/5EnIyrP54ZWKtyK7+Po3d0ZYuC35mcBLxXqCxMW37BcGo8bzcPwnqiq0192R
	 QtVPwxqu5kLQqQ3IKaUN/1id/xh/f7Yp7Ku8VcHDXy5NxFNo5tR7vFU0sM/OwXzTgGzR8
	 UMAQyxXpFAjk/WlvWLMXMdPcbPWT3LQrbi43o6/NjHlKqGIGzewzrCwo5qwKGWgz23wLz
	 YedcVG+fx2HIKiksZES/8rB4EsvTANIERfxXnpHwuC8ggky3HrHN9GOKzELmX6/aXYVxB
	 3zgDPuX5Ic48wohr0eR9jtD5Pl2HvIMORagVtmoWO43E+/0TeiuCWGxsFNdLrdYtN6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
	b=MVyXIzK+hsM7D5qSHOrEiDIwOudlAOhsCA+vsSSki19ziE1o22rPQNy8GploFM91QcyD
	 e5lJOavIrfQwGm3BuoFOVdVuZLSBSUbkWEqbDaOPL1IsBOh8wBQj/eGJCPcUVEio2VZOW
	 vfqlPZPiQNYrJAyktdqkh4tPSc+Dsl93xQCJxHwb9hQWr4zthM/T0p/+ibt0SbUhdV75f
	 1QNXP0UDIdULZ1FlYlNMErjWFiPTf4U5GLzzE446TNlb07YXH1fEbyXa/jBm9DQQiPXcm
	 ch8Toxc6uVBN4F16iyPpkrRYVawUNqSRhrfljZjdKKPI24Kfi3lzgM/8dWSXINYw4Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daZJDy46;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53EF60A2628
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 18:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B53EF60A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daZJDy46
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-845788309b4so578590a34.1
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 10:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012848; x=1797617648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=daZJDy46TxmoBtpkpb432Lwiyc7pVq9qmhMKQkk+FgZGixJEofLPu0vuzZ9wv/u7nW
         L8u3eKRyv6uBg2iqRd5psZxH4HDF7l6bjpaeL1PXL7y8C16bWhvK9kXhmWC30oAauy1u
         Juv42fpJ6wO45K8iv/lv1hyLDC6Zt+jQu9zncwNSVNjVyDJcJc6T2k4KcJld292MiBth
         yRuzMlqcM8yOaanT5XUFfUBy7/tvDF1mUYEfcktHATsQLK3v7Bhz6giHdojmwv24KPhH
         WXgUnmbtOrq906psGEQANUPC9ijqrVzuQ35Kavg5Hre0tMzR8+WQwT4XRocr49rsBLdz
         BsKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012848; x=1797617648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=y7xIpmp5QmHmguXiyL9wFR06BK0vjk9FfjTuvh9D4RQLTszHUAP9bPTgNmS2XxX+IA
         BjVotpNGLquFJVw/kpS8iJEgiRa9kI24kHnbVbaUHsa9BAxjYmzA4xOxJNtd6sM3rJO/
         g+QtIjp42UyWEiY87zCxMgdzOZHMFBwpo6aQlctyW8To1I+xsscisDiG+iYTGfR0ukZ4
         uGuSlYU0lvJptkK+QwiJbba8tBJ5rCx2pmU2P/M8L3ggMyKpKUshGWYcRZxESxLAeZo7
         Yl0pbnXnz9sUDHlFBQbprbzdu3ISxrPxqzeDg0hjEA78y7TZ5Y9jScwOYrXD6KJlko8x
         UruQ==
X-Forwarded-Encrypted: i=1; AL+hErFjTiRXV6yHRlJcWLbFc9nD7RWciZtcJvHOcXwN3Qe2GFs4Ew2upwhQWNI42BXmsnjfmG4ETINgViHTQME=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qU0DEBYTIn1E8MtQNFBv2PShW+KwdFbgvALSTR68ujtqbQ74w
	Fht3qPLGM7TE8YE48QNLVkmL0Rt2KPoZ9cC4OzfamvEkF1Y+9IDurCe5
X-Gm-Gg: AZFdTZd42TS89bULXaVeznSL3B1CILasoXR6XK6/YVoMxs3R0sm++LXWkEQBXcne5DT
	baEa0IeOH/YvKqO73mwjX5Z+iBSHStjUIFmE6fEh1hsUj1VCe7QmHFT6E1pLJ0KAyQ3+b+v+bJx
	hL+/VfWgHKCfgt6FauaaXv1wqDoL5NCsmarALYRD8ZkCEysOsXp2qIvl7ZjoNGvWnX1S4rerHga
	/9pz0CZzFDs5MqZ5xGfRGBVb0etUUAJzYTSBCLhb4nntpUF9g3MFIkqgdtUNDeR5rZYqW6qvUBz
	XvtgmXzM4CSLKpODalf85pIYh72P4KmnNge6KYkzWtvhg0itnKp5Fe8d7wq2Rkac/fwwVldH4HV
	vXfaitjY9bswueVAwgcTTzN4z/vQAGOoJpkq3ewfvB06I80ogRl4yBCETMA63Glg681JPrbY4Ws
	qblN7Fci8V2SUfZcHap3pQ44qWSi+wcFB4qyozeq+djlAWVSdttay+SXXCZLHOH4pRIfz+QYDXT
	2DECBCYfAgkjyvPdURLHQDipc9e0lKB3SZlHNQX4RQzijB2BK6ZSJljawnVQOL0RL8qzbjZL2SL
	k3O6KeCNQFhgMXB/epWgJm9QJKy1f4oXUvfGAkGOUx+nGqbcnMpF3mrwjIuiGHMUho3t+b46mic
	LfLsvIZU2AwVLup3lGmlBDmtvrjREyND4Ek8uPLFk9KHq5RymNAuwwZSePD6vvHVQzHdqNLdTRT
	dhLuhP0YWZwHDhXhGGOWC07imdX9I/NWuGSQNNYgxBJTCQYIwKYHnXpY542xcoYW8Bcm90oiiuo
	kM=
X-Received: by 2002:a05:6830:43a5:b0:864:4a00:97ba with SMTP id 46e09a7af769-8645be1cd94mr3771969a34.2.1797012847698;
        Fri, 11 Dec 2026 10:14:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:59 -0700
Subject: [PATCH v12 08/11] serial: 8250_dw: configure the Allwinner H616
 UART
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-8-baf5da5c300f@gmail.com>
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

H616 has 256-byte transmit and receive FIFOs, but its optional DesignWare
component parameter register reads as zero. Generic 16550 probing leaves
the port using the 16-byte FIFO configuration and its trigger-level table.

Keep PORT_16550A and supply the fixed FIFO depth through platform data.
The 8250 core derives the transmit load from that depth. Use the shared
DesignWare receive-trigger setup to describe the 1, 64, 128 and 254-byte
thresholds, with the normal half-full FCR setting selecting 128 bytes.

Advertise automatic flow control so CRTSCTS enables MCR.AFCE, matching the
DesignWare termios path for hardware CTS handling.

Select this configuration through the platform setup callback. H616
has debug-divisor and RS485 control registers overlapping the optional
DesignWare feature probes. Use the fixed configuration with BUSY-safe
integer divisor programming and software RS485 handling.

Keep the H616 UART in PIO. The generic DMA setup requests bursts of a
quarter of the FIFO, or 64 transfers on H616; its DMA controller supports
bursts of at most 16 transfers.

Keep the UART clock enabled during termios changes with SKIP_SET_RATE.
Its clock is a gate on the shared APB2 source rather than an independent
baud-rate generator.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 8ff10063c7ca..48f783651581 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -63,6 +63,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -657,6 +658,31 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_sunxi_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	p->type = PORT_16550A;
+	p->flags |= UPF_FIXED_TYPE;
+	p->fifosize = data->pdata->fifo_size;
+
+	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
+
+	ret = dw8250_setup_rxtrig(p);
+	if (ret)
+		return ret;
+
+	/* Use software RS485 with the Allwinner register layout */
+	p->rs485_config = serial8250_em485_config;
+	p->rs485_supported = serial8250_em485_supported;
+	up->rs485_start_tx = serial8250_em485_start_tx;
+	up->rs485_stop_tx = serial8250_em485_stop_tx;
+
+	return 0;
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -882,6 +908,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 	.usr_reg = DW_UART_USR,
 };
 
+static const struct dw8250_platform_data dw8250_h616_data = {
+	.usr_reg = DW_UART_USR,
+	.fifo_size = 256,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -933,6 +966,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

