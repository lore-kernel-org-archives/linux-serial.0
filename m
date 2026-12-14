Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237756;
	b=tx0DlL0rw3t48/HMUrxP0mItCyFfxLqBdpc+kcNcGMgJU/Q87cGsoj9YLwRfX/Ev9gfk
	 Eehg07QvPVE0cuYVwaQubxlQm9Fintb4c/KKTBjlFoD24Yu5Tpg9XEuM6t/0WvMWE9rAy
	 AX0/CPYFIB1ZAJFTiLQTNYrvYyGSpJPTMIyAaiQOksPtjK27+3RIKZ/govk11wwIZvW6+
	 nRP9BRZJO37cBJWI7YmeH4LybR2Hgr/IKkzf1VCtEA53oMW2+nwpvqCKz3ddiD0gXncWZ
	 7+Opo7Or9jLTSaHErH2n7yURCZKUMwghNh65B5odArmTTXA1MbV8d8xpi15P1RdqYzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iFeoUad31QS5HbBiepBKow0dk+HHmZUPXFIixV2ovrM=;
	b=M/wJa3/UjwC7LE4/e87HoTxWWhlVRxb5zklagmXofEU0Vq9uResXX+pddvihnUoElaA7
	 GYcyWdcS2OQcZW7QKNH/IKqZlFeS4XQ4pSy27Ba67mDrX9yiR61+t5CNfHcU4yHAcUJOP
	 YRTyKLDpnp6SEQGyx2TIcpFci1brqo6yhnPezpXc05t84Wxjx3mKWM22g6cvr9Trs1xB5
	 nI7Bt4+bSkBMGXaGbUNS6FhUiAr+Kl3dmZVnj+XHNOkCsgJgQ9lzwq+ohrnKg9H0E1JTX
	 39KQhPCdeNO1rvK2LgBieqOsCnV1ZXoq4UCAQ4/ulnU9fE2weTv6mC+Qpw9T+YLIonA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXQithiZ;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F1260A2613
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 08:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F1260A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXQithiZ
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-483d290f398so1366171fac.2
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 00:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237755; x=1797842555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFeoUad31QS5HbBiepBKow0dk+HHmZUPXFIixV2ovrM=;
        b=lXQithiZHaDWpDQAcOQLu7CsxBEGG4aobQ2DcOtqyN1U9ztyXkflDp7taemRX5YuBn
         uwV/TfqJ9pnRN1/wnK9Qun0nJwNgEliecq0pXdSCgRAW9DtOTTefZeFyWWlZqeg851yY
         2W9zK+KrIDitTz8e2Z/yESZibzPXMRgG4M4CCbAuU71g+1mX/eM5lc9hB5fA1ezxAshy
         P8bh7t5jdDDEbNg2omUh95tXN5+GDgM+K0IqlHl3OXoQ5OtMbbS/Zmn6TH9CA1A5Lvvk
         lrvn0hZ13Rqc+e9ICj1zXrdtGyljytayYz6+HDE2IyAcHKeBzA+YAOFKnGkDQ3y6GjOi
         QxVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237755; x=1797842555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFeoUad31QS5HbBiepBKow0dk+HHmZUPXFIixV2ovrM=;
        b=oB+K++q0c9isz6fBUnSdf7LGyxlHCxpGngwHXdNvfMh65aV6nLZ5xygtIeDxUU3LLm
         VfH4z1cA0EWzkGbDYSyO7CrE8RonpgNodLqUyGjkMH8I5IzyBIU5/TqP5ryHspluzGMm
         Y++E5pUhopqQyU6cp/74vv5bQTJdGDARIsow4OCmO4kPxl631StBuqmIMkwqh5eLTrAJ
         ATJ0iw+JtkdcTYaC7yarwxaFcJ5kjGZPH1ahvRINLwHUhgqZ4K4YwJTUOeQM07mVeGbl
         MKzDlvlU3vFITm+PEFq8edi+nXRUEAwCvAE8CsWAQqylIj8hrBFOpq8QRlb1WBOUv6vA
         ig9g==
X-Forwarded-Encrypted: i=1; AL+hErGRS30zv34wLQybZP2KOrSRxUhRYdfJ2qaL7ITRojv+Y5j7qfa5Bd4Ytof7vkisIDXKSOpfiJ3YT98aB0A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NB9IhLpCPIQTB79dZnPI9kARUHAAZaA4R/gPaZIIA0d/EHUA6
	c+h7qG4qzb/hvRwIkWtyP7elcer/HzPJhFJNLYDP2aF96SdnPuqKv1YZ
X-Gm-Gg: AZFdTZc1Cwj23ny1dBB87LY6AkI3SpR3OsJyejq1WcbreYofpEJ1y2bQeSGjaskUGG/
	t5/tcYZYawPw9TDhoN5jI58Q+5bV9+5Gxcz2wXpeaNs3ReTyirn22xJzMIzXCBQhDbS7CfAeTLf
	YtvyDlnLHghlo5f4MssxftUVeMIEfWFNH35DsV6u5eMgvhTUVA+Q5zLmQujmHuz9VxtZK7whGfp
	cZYfETRVMif4zGu44doGzy2AhD3r5XTikMpzl25u+radirD4c/jpfbwDcnhEXwr487153DsP2PA
	koqClAU9ODfLPMYBhD5vPzHARultEGus4U9qNN2wHCkK0V6cujoHWs9jws2Q3jcjwRjHFFF83mH
	gETnH2mvpfl5BazTEUL8w+LG9S3cgfPEy1zzGI4I2lu/NtouG5JsEqzfgAMCOGW+VugTy/4IoqH
	DUA1vH5GyrGZ507x8Cw8MbIuvrTBQALHwNSlXfvARPBxVE3V26AjPzIOdMlMXzbZ5VBF8720JnU
	FQ5cCsdrv6ueUqihj/D2bwiqZ4eYY3MOQEHMAITAI2vvm7b3sMwXjfAZU0uBvPq7CQGL30Mxem1
	BEcuFnI+hwMjpVNAmRqDTWeEG6nx8YWGvsX+lEGr3N5I1yFnWoMFOyOwCozPsvRKr//0BKi5/Y6
	BzjXKwr47jYSPTxp4n6bD4J/evhjuOBBXtSL5nuULiFtroHV1xrHmz9xgipUPHGLECCCrWG/qw4
	giyEjI8d5EEmVVHqVmYhSOX/05LCvfMcOMm5EXhDQbdzl9wrm4yPyX6btuxfpnn9Bbps1SSNq/r
	s8k
X-Received: by 2002:a4a:d1cf:0:b0:71c:6017:a019 with SMTP id 006d021491bc7-71c6017a0cbmr4892539eaf.82.1797237755286;
        Mon, 14 Dec 2026 00:42:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:24 -0700
Subject: [PATCH v13 09/12] serial: 8250_dw: configure the Allwinner H616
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-9-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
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
 drivers/tty/serial/8250/8250_dw.c | 48 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 8ff10063c7ca..43d056349528 100644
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
@@ -63,6 +64,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -133,6 +135,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
 	struct uart_8250_port *up = up_to_u8250p(p);
+	unsigned int tx_count = p->fifosize;
 	int retries;
 	u32 lsr;
 
@@ -150,6 +153,9 @@ static int dw8250_idle_enter(struct uart_port *p)
 		serial8250_rx_dma_flush(up);
 		if (serial8250_tx_dma_running(up))
 			serial8250_tx_dma_pause(up);
+	} else if (up->tx_loadsz) {
+		/* PIO refills an empty FIFO with at most one TX batch. */
+		tx_count = up->tx_loadsz;
 	}
 
 	/*
@@ -158,7 +164,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 	 *
 	 * FIXME: frame_time delay is too long with very low baudrates.
 	 */
-	serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
+	serial8250_fifo_wait_for_lsr_thre(up, NULL, tx_count);
 	ndelay(p->frame_time);
 
 	serial_port_out(p, UART_MCR, up->mcr | UART_MCR_LOOP);
@@ -657,6 +663,38 @@ static int dw8250_setup(struct uart_port *p)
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
@@ -882,6 +920,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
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
@@ -933,6 +978,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

