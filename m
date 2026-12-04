Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380158;
	b=bb1vxQVhLiUChcrXFtJuqoMBHHqqW3k5VFNnKR5IyLUJsy3cRRoelXFgJ+nbSuERjC2Y
	 4ZxeJ1ieVHZBHbvEP1NevQI+ED79MEREnB+FXYFY02+gSgNU89CZTtgaPo6FZU5XlM8qI
	 UcqPfF5pb9QDHOzhTR6oBi8kK3TIS1JfOKVgZiOz/MDI+Ow2V60sDlIpoheYNVrJmlq3Z
	 htwiPgBI93fyPT23nGtTfjlv0vDF/haTE4LI4TBnO6cNGLRiaubz/Zy+w7F+KiyuHWaC+
	 up8AyNAsmpyYQ3Zuh8qGPHALNxojYYOCLUzV60hY7y0AO+mAW6aPfA0drv2ZSp9Ue1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=upZ2j45AcpwdTeeKdimzffbqVWCWhiPa0UMrt/+R8i4=;
	b=OQf6WH7AzEha6S2e2PbTzD6HHI/SEgdQu96tQjRL7mTqKF03uwPQ+t8yi93m9ni78Qh3
	 snriggo4s5hw0vlWCLXns9XkvufyYaS9bl5wXM2ayX8UMufz+hpD0nbPKQyGhtqhyeotK
	 hHfalOuh4uuTykRt8q+JYwcUxbZAq7HchMcpny3VROOHSVqvaudXzP0ZyM1K2HVP3SVwX
	 gbqr9luaLF8WGSlLAJ8CJ5mazYb122EfhWF0F7ksbjZRr5QLmVi0tU0sKvJ6zihLBz2pA
	 PY/G0H1pmt6OsiFxl1+g1+c989EW5PP7tXOCz1NQgfNGhA+0alR4Q8HFg8Mv8DLvSgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9jbeJbc;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F99606A333
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F99606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9jbeJbc
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8629c7cc36eso499883a34.3
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380157; x=1796984957; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upZ2j45AcpwdTeeKdimzffbqVWCWhiPa0UMrt/+R8i4=;
        b=I9jbeJbcRlL4T5winQbZwJd3YmGSxlNX0LuWkDR3hjt+iYaennDVDuEsiiEgbcpL/C
         4l9AbnlLtFLPVxV0HIRh/pV0Jekr5HsnOkUA3ktS5s+y0rGotqYBoBuHpN088n49WKoQ
         XwUqdhhefAtm+PVwqpuf90iZVxSZCcsuuGIe3LwYjQzSiLHhJGLfa+hf8FuXkZuppGph
         r/EE/x1lxmwsc1EowL81/a4cqXe20QC0HLpscpo0NvIMiYTXZuaGhnVm2YoEBBP+EK7u
         u2l9T/qdj/bUFgIMWkrLq/kkZdRZYw3sVL7cQFT1wOqA7Qa6VhaKAeBOMDjA+vqk9Ttd
         bJaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380157; x=1796984957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upZ2j45AcpwdTeeKdimzffbqVWCWhiPa0UMrt/+R8i4=;
        b=NfS7y+/PPXVYY/ag6vQQw/mWEXgjLbOiYC1hkqA8/KGhq3QMAXPNeDE/wEsNPpUGEA
         GbwpebO50WFHJPm21Uqf8elfDHVYZORHOsctvk4t9mvxbcICooAlG113+dnPn5tZuOje
         7pLRqHeBiVcNvPhdncMOHqEhvUx981A1agNYNeLLgxpQ+4IXllTQj1NUOhOn2SRMQ5Vl
         GA0aGePx7UjjfpH9SUZrhct0iQk82yLGdgGPBkeYMmsmZ+8JSktkchAlr4WIeU44PCOV
         UWBbUnl20bHZV5IaHl4IBfiR02ECtF9cWRM+w1Z888Xs6u+8ZPKdLi/Zh43gVLnbYD4a
         Om3w==
X-Forwarded-Encrypted: i=1; AL+hErGR6Xnr0c3ZWh+3CvTeKsAT1MZeE68cVC+jcI1jZBv1XIQPY9PJRL24VBlUVxZTxsbkWyGaTDZsHFDZHLQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dPV7CZrrkfgMvH94RgY1Pnq8SPYG2j/ovRy1q9uxfaLzeTpG8
	rUoLYAbwxYBd6Vy5DerG+Bj9WgWlSV4W76alPZuK7V9az8dw5vSzaFQG
X-Gm-Gg: AZFdTZeWvDZCi+gLM9vDXvoq8PyvRbiexioCMAGHMSi3K22LP+yEdbr+PdAAl7gqauT
	K8BtMpjUQ8nQjtc/Nxrb8qcgZeKB9QwJHUMw0Fi082WV9lER0m22ED3gSs6XhROD8SohOEmjrMx
	q7owhvaIYalR/igfkvIf1/IRplLnzoWuh8dOUxQU89c8KSwnFUDLhpOdQeBqcsU/jt1xK/5uWbd
	RjOKCGN7+jSPfnrexm4KYhTgOHXXdgtXYM/pE7scLic904MxkdhQNSg2PLZmLkW54zyg6kQ7Emj
	xXOzi6IdzXtDpPqXIEcAqmaGED6sYsTfnRsirUwg8PekVqkqxl3K5K+HTWVXwZhgZbxiLiCDwrT
	kr+xqOs9RwFnLEq27iK+ljYNHI+4d/VRdwCM8rsInUoRhrE7a+P2BmKT2lfb/CbQhkWFM81e3bg
	jq7mqDqBzpZh8RHfYg7smuziTsPh3K2CgnhclN6Xr4R3m51bjh6pUifl3oZklODqLjG71YehAGT
	HE12Bpn63DFHvq14jhGIPB5uTcuKDI8sT6GebKrDHBNDJ+8l6xKlKt8c2281STfJalaa1eiuDrS
	CeoeVK+1DvqAzaIBcwMWm/8oY+Q2y/mtI195eXgz+TNzIzUPsjUthGLBIh0WXN58nZxTJdpZpPr
	oFGGICfxQsTqhk9mRRDwIFdmc+q/kTnZnPqjpnENubhXWQ3pVPJdEEn5n//G07r6kCk2oO94w62
	+SIDCWGxUtz5E675U1lSCgOr6JntnAGPIqYqPJmaf04mQVLiZtxLRw3A==
X-Received: by 2002:a05:6830:2b08:b0:862:bda5:b876 with SMTP id 46e09a7af769-863f89eb9a8mr1790074a34.12.1796380157227;
        Fri, 04 Dec 2026 02:29:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:53 -0700
Subject: [PATCH v10 08/11] serial: 8250_dw: configure the Allwinner H616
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-8-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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

Keep the UART clock enabled during termios changes with SKIP_SET_RATE.
Its clock is a gate on the shared APB2 source rather than an independent
baud-rate generator.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a20adb38e046..7695755666bc 100644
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
@@ -880,6 +906,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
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
@@ -931,6 +964,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

