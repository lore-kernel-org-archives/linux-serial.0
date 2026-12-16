Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391760;
	b=U+D46drCY7w3rMT3R97tgfmb1TSLpBindFFBCPOoEg5SfdlMFcVRYfiWchA1PepODWlS
	 zg7xsU0RdfWHwecIpK/bophVgSwmFTktBBINoN/7m2X3AbvcwEu+LB3q1tt+rBQ4Nxdah
	 EO12GAFdNtcOkvKCJ1fhh5TCR0uzh/ygUnFsqmqhgR2l7e+M5X6ZkIO6Z2l7lzkf8X4oB
	 wBHreDO/eIZmXvUu6ZrD0Jubou9j4WrlpUeSxk4jSoK4UhM0PcDTjqRpWngR6hOw7Lu0w
	 oL6G74P+/YWiGIqQbzx8NHWEp2Z+8Su4Hgn4WSM0RKozf+5/256FqprTCz8EHU0Le8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cIblKHpRnu+uclB91X6rsXzaCC3/tIKuyPRLznjvwGg=;
	b=B2KlGFwPSnfh675U5PYcLQXwlkMMOU+mkHUkBNjRmHtYXE4Orf7lwRq/M7uRtYu9bjW0
	 hMiwFfw3jFN2xxJp6AwCmHYFXstYXF9k8po/4aAlsud1jDOfuGg+ssD/2LQUBp7AFI2g4
	 URWNsai3a9u+6DvZkaxVdC94VRfR6Y+DvmeKUSXeUVKelKh0uUFRx5djvHl1+E3wB5F2o
	 0+rhPpC3/CUJraJQddr1dKQo7SG/k47t4HEXxUSMXNGRw6TllAkBQDqcAuVXIm+0TU/wv
	 UP2V0/5V9/X0opTVr5sDzADpMDA4E0QeeshLwYgMT5bOWm2OYZBy3FPbsBTLYVZ6eSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rZe/3qXW";
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1D5606A69E
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 03:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B1D5606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rZe/3qXW
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-84a248254f4so795979a34.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 19:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391758; x=1797996558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIblKHpRnu+uclB91X6rsXzaCC3/tIKuyPRLznjvwGg=;
        b=rZe/3qXWgnSfVXStxj6ekGra4mPfSxcJ/lTa0GmcukTRhuoLQPmqQitPf03cE6P+E+
         SYPlgRIvotOv5TnPsV/Cm7rr4axrxYTUiii/txmAebpb5B/dT8g1zT1DR8QKx0rZON/w
         GouLW9w46UATC8e8lDjkJLVl+fwJ62fKIUj7ozLLlQWoyE+zt27DrarkY5ZUan8g9NL6
         rt8IxmZ9iS6kBYURVlk6ECQj3UounZS6YdbLOnwTH/Klbau2y+F9kmBinWst1IjS7o6j
         rfqoRuCHm5oTT5NqmkIowbmPamdYPf+wiZnQo3EZaFhpfoq52Cm8HrkdQoe96UpEEuO/
         Vy+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391758; x=1797996558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIblKHpRnu+uclB91X6rsXzaCC3/tIKuyPRLznjvwGg=;
        b=cCXKHheupO5Byk2N3sRJC7/xq/35Jv+H1EZN3y7CUKUakdt+XlYpienWPThf4PodDi
         TIBmecIrfbgyu2sXjugX/pGkbHwMchzb3M/IIwS1HQ4NevX04icKIKmpwTxDM3Q4zHW6
         n7xYtc/uxamU5HOUnMaDaBkvoTqwXHzvkhFF71NH86LWlXavAEUD6rRGiai2PCJVHqQn
         OgcKP0hRhEQhnJ7cPHzP+cAyX1tgQfJkAC+6p06OUrW6hCpevRv+GiP2PZaJp61QmStS
         v/oune+uN9KNkg6rSI9agVqBApMtsJhUhxEy7EGriS017MUaTodOGQzv55X4y3Coa3Wj
         EEPQ==
X-Forwarded-Encrypted: i=1; AL+hErEa5AvD2nYN3JN1qBZ/pvxuRUc2Hp1nHZ4AD2uPj2YzTT8Co/MBphD/mZCxjB79uUKMZnndRx1M7nCWFxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBFWwOgK4N9iopqckiYPiSlEKVUjI/hSJFG47A2RlDgcVpZNsb
	VAGht0HPk8y08ZUMFJv0P/wLqASvQSwtF9XaavuOt2fjEgNZSazi4/KX
X-Gm-Gg: AZFdTZcidljt2nNT2Q/zO5dIVLFoIjMpIx0hRCiFFdGQT8FkpvjWwCvC8DZzDc33UM1
	nq7LW10VgU/TbEtkiccP7FFcVECkIM4HymGt/1FSd37hXX12TOUXbBTC/ViMDLw5KJ0vX5kdriC
	Va4Y3hCTgK5woT2yFzRvo235VS/U8cCLJEqxlzD1+OR6QEfzAjZ+F6ho8sojvjs69yl0PhNgRpH
	/y68h7sD+0uq9w1Y5sciukGM2X/4I+WbqRN3CFsWporyh9ti3t2WgKC+LCbm4PK0oekj64HgNVg
	Rhu0VNsC2AxdTbFh6/68JZuTZ2hjCv/GdOjtS06N/LFYBh0Yz8v5s4GnPuI7u1LP1V1TR9xGmRm
	D54zzHligNwtkktwTSFj4kUPMg9M7jh7YLS+Ih8ZybF0cA7FcNCr8JkjT5rAoM5Fkh0ot70/Uw5
	MxM5ZiTE6taU0yGRM5FdGI5TbiBhGWPtDkXG4uYoZWGeHGErRE+3/M3sPeDEbErvs8m3KktnwYP
	Kk9069zx6lOuzXiLDxeT3Y81e52xR2PiLYfvjAVoJW1pm6Ocfkble+pkH3IJlKDhYKJV3FBdmWO
	uZOKBl/Eiwnpcy7qi1gH6f+irxwZQf6a2lNea+t4J5JYnBBsHvGqS04DjDIOcLQUssK6WmD3obw
	EiK1ZwjkH7MOGTWCzHP7fsAVP2Ayoj5AnpDsLMzA/0VF5ccRlx6ijlYv8Ev7zPEeFU8vbE2DHI7
	7iUeeyJxR5Y34mG6Vwx/4NdylY7IMDcLnuBLB4y3JBiQpGAV0L5FyTKezbqo8YKZsdbFne77trX
	UI=
X-Received: by 2002:a05:6830:2546:b0:866:13c6:1fb3 with SMTP id 46e09a7af769-86619707214mr1564323a34.17.1797391758560;
        Tue, 15 Dec 2026 19:29:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:07 -0700
Subject: [PATCH v14 10/13] serial: 8250_dw: configure the Allwinner H616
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-10-5236b215cfdb@gmail.com>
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
 drivers/tty/serial/8250/8250_dw.c | 49 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index d0106893f177..b5474bcc07de 100644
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
@@ -188,7 +190,12 @@ static int dw8250_idle_enter(struct uart_port *p)
 
 	/* Drain any outstanding TX before redirecting it to the receiver. */
 	if (!uart_lsr_tx_empty(serial_lsr_in(up))) {
-		serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
+		unsigned int tx_count = p->fifosize;
+
+		/* PIO refills an empty FIFO with at most one TX batch. */
+		if (!up->dma && up->tx_loadsz)
+			tx_count = up->tx_loadsz;
+		serial8250_fifo_wait_for_lsr_thre(up, NULL, tx_count);
 		ndelay(p->frame_time);
 	}
 
@@ -725,6 +732,38 @@ static int dw8250_setup(struct uart_port *p)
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
@@ -950,6 +989,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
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
@@ -1014,6 +1060,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0

