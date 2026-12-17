Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533930;
	b=4s4s1qaSf1mv8Zsbl0gi7JQO/Q8iBQtVjAIte9o5LdBMjcDJVg9SclpxF4f/B6kckYol
	 UHbQ+4mbgr4miJfqEb7S4S8CSoI3jnmPaiA4UX10MQU9KVerhyJV0B5B3TMgo5Sjmb0kx
	 BJXf7BNFUuuKzXFw5kWA91KBrAGyodahn8GCBM0DDakDbzMKlVKRQyZe2Dd+azYE1tPKS
	 CEODjI/sCRSIFAKZtQG7mevYb06wLEGChQRXDvpJbT7HpLHouhKM4pordmgs89nLaF/NF
	 Fz14cTAP/Q5BDQzGp9hRvHBFtEk29oavsmPCiVwxk4N1h0FhxVvvgqpl59FvdcwXlHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=EznLC4BIfPlloA4sqZKmjx6IGxkcTPaZHBMKNjmMQZ0=;
	b=wT1xp3WN/vY3zOmkc30EiJiFcSA36P5qUCXKWiPderA8PI+DVkn7jGu478i6spKLNwL/
	 Y1IpOdl/RmwfHxBZCbnFVk349iZP2KzElMqyDJmKMRDe+IpoPlWtSgeQqEKfXMNrySlFc
	 +31uxQyleJi9O0OBh4J+SnbuxPa/5g79liNBkuq6Cu/Gnx2gEsCc+bR3B2tQyZjnPiwXT
	 hsbmz8yYAXSXZB6LyL8xR7e8e7SiFw5K/SB3xG9Wms0mS2qVIciCL3UptvZ80s8yaBIPa
	 uWaV+CMtq1bzgeJfib9QLYIPxnbQyg2neWdMQ0Amep1xK70Sk47orPOTMEp2GvcY55A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yg2QEnyx;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A69D606A6BF
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A69D606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yg2QEnyx
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-866154e7ca4so497959a34.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533928; x=1798138728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EznLC4BIfPlloA4sqZKmjx6IGxkcTPaZHBMKNjmMQZ0=;
        b=yg2QEnyxGzrEI8SJZyNOcQXgQeOxxCypK5dBjiM/XRrmrvwusL0LmM5iPIZd72D67f
         JqJHMbKkSuP+lMA0HeJTGo7INwTOhNWxKZsvYcnzf2M5ugIS3u53atTjOMb8SYsbI4Mt
         gmg444oK6IYJqHFIuGfNqNi20eCxiD3oOZy3SJgW3qJbjpdw/I0Qn1y0/iRWD0THaSIZ
         YytDFiz1sn9qVn4NQMyG0YY0P0JqhBGTWi6bX/WIlC+uvLb+28KRvPYN+WXk/TZkFFum
         a+IMUJ1hjsvfgXzVVm46r6axi6ry5a1L6iN5PP/RNxpYBGf3aIKTY4iNqmfb8ir0/rev
         t2Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533928; x=1798138728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EznLC4BIfPlloA4sqZKmjx6IGxkcTPaZHBMKNjmMQZ0=;
        b=wSj5QHsZe5KTScFU43eSKykuBpR1uYIqBrHQrxThsY1GnlDUQgWFOjBaGJI2iczkuC
         9NDaiEuVvbhD0v3Iac+HVrXHr516EJBfjE0apLseb1yTArCag1tfOzuHsiBOWUn6KK13
         0lQ4IfrkRo5O+p9FM8zDfmHPUFI2DOr7pIBiXg7d3WQgYtSZkyb1yA8DbW22MbwyZHIZ
         KqlzdDC3qj9VUYmB2+YlXSF2DFsvuwmmoUipFMWd9L4SnPFF+/B/2iC3Q+njyrJBXyWD
         yHwtStPERV9mnLuPEhNqiBeKt8j8CfMBQv3VM4+G7c1zO5li1u+zUzSQ58q3N9BwEE8e
         HmIw==
X-Forwarded-Encrypted: i=1; AL+hErELmTVbX5Q/HXiLfO+tcGHWVrHdZPLIb7RLsQcjBGIJWezPvCUZy2V16u88yhScszIQb9+VlEV3nIH6oQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKQCloL61DdHOOtyAJGSJVjcNW5T7vEJK6JABOBvs7URT2Nrx6
	czVDuu8zcJLAt3YMQhpmKtS6piIpEJVCwnHp+vyBRw1Lsh1dImkS6w/F
X-Gm-Gg: AZFdTZepwmiDFacwP7Lmvoi/atiNn7tQogZ1ZIFJhPba6s+pgO/aPQfFb+BDG8J8TnT
	nHfaj5tTGiP4r0aR74zF0Ve3Frl0uaAxOLvpoxHBJpdiGho8S2vVmvs6eL6B5v3WKFvMbduXLnu
	jkPYE5m1NzPjnccKgR+QyErBiAiONGRhjBVTSWw8FD91avKr2BacjK45b7NY4+QW8/uHGhvR03A
	wYClh9xwaqRYnanVYlu4vQ3nagiMx9ySBgvLSoMbXsfH2h8OqreIFTjkcThO1BBA/Nyvx9VHHB4
	lW7eVHBma4wy+hhF9cTzedjYb3BXByMgArfxaZ5ErIsTrFCaehXTwKwyo4hxgdV06ZNflSv0glF
	METU8ipjvcqAEcbRcADE4fdqB2a8aXn7A2l8ltdlfug23W57ITCsjz2dVbJ9muZYvEp7333tqzV
	bxqQqW2hpJozQpvQ98uZq06rekjUCBrB8rYAT1VrTRxHoWYLPCPyHQF0pdutenlsoGXCajnvjNc
	KYjxgKsjax61A1Jp2AFj0uVFWeRZS/l335uxvcuRdoWfxlFrQ6HenxGp8lOsXh5nXUOAxjID+2B
	R9NmrAGzSpuFl0h+0I0o2zlANgtOnE5BiM+ILYVwva16mZFLeHa7jVuKSqrOg5SMWLM4PrOJrIE
	MFGEz/tkxMYqnFX095jQjGv0CEuVzmOpNd5dYbbUDyGstTNAgC3gKdrqrIKSWcMsgIkdrQ19qWF
	hQBSusNkH0oygBB8i/1ZAvWAze8o80G4LZ2Dkfa++U8zO7K9VQmeaO/ASSFYjBYXUb26BQwtaAm
	Gf5
X-Received: by 2002:a05:6830:719e:b0:862:9bc5:5c24 with SMTP id 46e09a7af769-8663044b2a0mr2276339a34.31.1797533927935;
        Thu, 17 Dec 2026 10:58:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:38 -0700
Subject: [PATCH v15 07/12] serial: 8250_dw: configure the Allwinner H616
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-7-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

H616 has 256-byte transmit and receive FIFOs, but its optional DesignWare
component parameter register reads as zero. Generic 16550 probing leaves
the port using the 16-byte FIFO configuration and its trigger-level table.

Keep PORT_16550A and supply the fixed FIFO depth through platform data.
Use the shared DesignWare receive-trigger setup to describe the 1, 64,
128 and 254-byte thresholds, with the normal half-full FCR setting
selecting 128 bytes.

An immediate termios change can drain TX with interrupts disabled before
clearing the FIFOs to deassert BUSY. A full 256-byte batch takes about
267 ms at 9600 baud with 8N1 framing. Keep the 16550A's 16-byte TX load
when BUSY handling is needed and size the PIO wait for one batch. DMA
can fill the whole FIFO, so retain the full-depth wait for DMA ports.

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
 drivers/tty/serial/8250/8250_dw.c | 48 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 4863aeb0298c..3f57f582e6b3 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -18,6 +18,7 @@
 #include <linux/err.h>
 #include <linux/io.h>
 #include <linux/lockdep.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -70,6 +71,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u8 ier_mask;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -140,6 +142,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
 	struct uart_8250_port *up = up_to_u8250p(p);
+	unsigned int tx_count = p->fifosize;
 	int retries;
 	u32 lsr;
 
@@ -165,7 +168,10 @@ static int dw8250_idle_enter(struct uart_port *p)
 	 *
 	 * FIXME: frame_time delay is too long with very low baudrates.
 	 */
-	serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
+	/* PIO refills an empty FIFO with at most one TX batch. */
+	if (!up->dma && up->tx_loadsz)
+		tx_count = up->tx_loadsz;
+	serial8250_fifo_wait_for_lsr_thre(up, NULL, tx_count);
 	ndelay(p->frame_time);
 
 	serial_port_out(p, UART_MCR, up->mcr | UART_MCR_LOOP);
@@ -691,6 +697,38 @@ static int dw8250_setup(struct uart_port *p)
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
+		return dev_err_probe(p->dev, ret, "invalid FIFO size %u\n", p->fifosize);
+
+	/*
+	 * dw8250_idle_enter() drains TX with interrupts disabled. Keep the
+	 * 16550A batch size on ports that need the BUSY workaround.
+	 */
+	if (!data->uart_16550_compatible)
+		up->tx_loadsz = min(p->fifosize, 16U);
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
@@ -916,6 +954,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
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
@@ -980,6 +1025,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0

