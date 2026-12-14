Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237749;
	b=OdMRoxrb9srZaWvQlmo9EISZnIZFjXC95hu/GVcD6qKjfdQDLdjBMxqeoeQuRUhjthu4
	 SNEVsRu+Ep7vK8NcX87ceODbOenXYLUDew0yo1ubxGnYb6fdvj4OFJwLjGjIt+opZmTDQ
	 DLY30+1coxf26lSEPLI77ArKWiQBFRjkaNYw3GUEm2cHONmrd3JSGUct0OrQ0fKgKm06v
	 5kcACmN1R1PXjCcYcLGohSv4KKGi4H/6Cr3l6+aiAS3GXDy9pZo9KWZzCnNMDMiLF7Uyu
	 0T1N2YmwLb4aqXdBA2Q122T5/RTyFxHLHAdWzca4NvMdxHqgdM0VHmiQJUX2SKnjJHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
	b=TOD+sSq18+mEtnzgK/Bw7bO2AoDCYiDnvP7aMgQts6eAMf58i94E/cdTfxu9MaIrBP/G
	 yW/k7s0Gi/sPDXzg7R6zykbUV7GFfhllKp0qNOxXMnpyvKbc3/VH4pVOY97+7ouI7KOFc
	 PRrWFSBLaba3mzRH1mctu1g/AH9vPu6C+k6OJdLxa1OEZ7ZKldikqjaHhgM4hTy0gWq6e
	 KWRKCi08QdIcR9JM1NmHSzs9DbtEgIb55EcIgSNHIoqaCebo+ulUC4blcr/i+8sZJwqlS
	 sIBerukNgAxP2YVFkDe/3I7K6BMF5PgW6b+qRouQVlJ2YYEYbsZ+VzjZgYNIu0izwXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myVetdJu;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF95606A696
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 08:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF95606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myVetdJu
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4a76f0cce5fso1218496fac.2
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 00:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237747; x=1797842547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=myVetdJuX3m6tKo79qCTGwjkA7zGyRHau5471Degdg4VKCcb/eVPxGgteGgteiY35H
         ZQS6jNL7nKSzZkpzhNE+t8kGqrKIGJY15w+8cylRqCIH6GaHroxbh8/Gi1rTbgacwOXk
         uHRIKuzHqbJmpA5O45U1q5eNgJFC6LKwUB79GD5Ifv0yXD4WwJzW043LRru6Hr15+9EW
         9QMCvwLRX2TjagP6dJY6l1oRXwDVAhBSsijX0DegZoDKGBWb7AE8IqwkV0bYDqm1IjT6
         1xnWod43m1q8XlZuAcyO2Gn7kt1WHeVwBy2zq2XKjlHtqdqQUAxaPRI12yd7j+G7BnjE
         LuLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237747; x=1797842547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=SZbl01BtmdRdGm/afRwWQUANLEDWPCuVFv4JfQDKke/APVmqQfz2ad6xchze8JmdIP
         lepndrgODMf26vTl6l39WQMHsgPU0eiwVjnI7WkRHT4OQ2CU+DKpeQYij40WcTT5Z+we
         FY4TlHMNAuU24UiyHz77lEFR83DEW0Ep3O3c4jYdEORbp8993KWEFe/Oi2tSaDDrJ8Zc
         KxKI4lQylNer2dHegcp+rXgvLW38a9o0Genk9FjbCO2swjf5JLTHRtv+7qeyVXw5Zs4L
         xjBe+4rIPjtluYMxS3Z7Mr19WQ+T65tbTTDRRqiY6e5LX2CbDQXxt1SR6pzrw7fgFT6h
         laYA==
X-Forwarded-Encrypted: i=1; AL+hErHSazGGlRP0/7Miimur0w8L/teYBgUGB+gXyKJn5xmjEX2PtKwOuWkr3RONlfbvumiUmN+YkDcr/t/nkHk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tmLS2T7Gdt833/8ls59ogGV24USQ+2jgug2M3E3mYAziAgLMA
	QhFqhymt4spASg5552PstzvxvworJ4nMhku3v3XLevSbNUSwj2icwZnb
X-Gm-Gg: AZFdTZdy284FF5CIBtCBgX9XJ36DHzAW6mKv6bdlRrUyxDnJtrKTh1NvUWKeQBzjeKS
	Qoomyn845X/EhHkAYxrGr//VQYzRwEb119EI3qCdEKWQv/ynf0WZHM276XGlmqoPm+kRPBg6dZI
	Vi1bl8NoVQVLW3a8Ejq+eez4B3lwcaoAoWBDIcQQouZ/gsl2r6DMy+MoCmqTShy91kxtbqey8/G
	LPGklAKQf0ou4bgSH1kFyNbe4hPr7axTbOZ+bIuvJkeZRZtk3eX09f0akvks4T/WeAgh+4u8MYL
	XvP8cIZe40EqlL49Z47tTfvfzydhT00FT+n40GgKHDu3QEksRn3Rp9RVYTietbBJ7P4TfTyZfSn
	qiToRFtfs+Vb8fxjn67/Vyn0K6WoGGK0wVcX1LwCr95w8/3iwVaegd0M4V1TTeaQeWH1Y6396mH
	BTRu2wai5yiHKoD9W7uVzuns1W/TcoufcF5w7YaML2bdiirhzZjztJo1PceYWhslVXr7eIq+8BC
	OyINeWTL5hgXFvJVOPIft+DtxTTKu1bp2nypJL1dAQ00Mc7YsRyEkHcTMVxPwvEtAUoqykF8el8
	5mdNsLPstyXoqPqO/ZevgkPmccZqf329ddyAQfhn5j/hwgaHleh5ofX+F+St3c8PZFUj322WtiJ
	iyvkISGy72WYKHudNGTvKtxOzhIb/BvdpfOOpk1oDuS5cfHRpvzc0UaYT0o9wMM0o+5yLsTwoOU
	ZHi6dGUTx9Pxxa1ENedDXptMQY5IBp+l5ul/cXNdCp0FxEoJ//QMfPcXkwHuowujNg4rKIq+20q
	+Wm
X-Received: by 2002:a05:6820:1341:b0:716:c870:7eeb with SMTP id 006d021491bc7-71c5fcbf44dmr6496073eaf.82.1797237747468;
        Mon, 14 Dec 2026 00:42:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:18 -0700
Subject: [PATCH v13 03/12] serial: 8250_dw: select port setup through
 platform data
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-3-e5ffcdff34d8@gmail.com>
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

Select feature discovery and DMA attachment through a platform-data setup
callback. The generic callback probes the optional registers and attaches
DMA when a FIFO size is available. Integrations with a fixed configuration
can supply their own setup before the port is registered. Allow setup to
return an error so integrations can reject invalid configuration before
registration.

Replace skip_autocfg with the Octeon setup selection. Octeon is a 64-bit
platform and continues to skip optional-register probing while preserving
its existing conditional DMA attachment. Select the DMA setup helper
directly for this integration. Keep generic setup for devices without
matched platform data as well.

Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 44 +++++++++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 7d2920106f58..a20adb38e046 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -64,6 +64,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
 	unsigned int quirks;
+	int (*setup)(struct uart_port *p);
 };
 
 struct dw8250_data {
@@ -76,7 +77,6 @@ struct dw8250_data {
 	struct clk		*pclk;
 	struct reset_control	*rst;
 
-	unsigned int		skip_autocfg:1;
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
@@ -596,7 +596,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -631,6 +630,33 @@ static void dw8250_shutdown(struct uart_port *port)
 	d->no_int_count = 0;
 }
 
+static int dw8250_setup_dma(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+
+	/* DMA setup requires a FIFO */
+	if (!p->fifosize)
+		return 0;
+
+	data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
+	data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
+	up->dma = &data->data.dma;
+
+	return 0;
+}
+
+static int dw8250_setup(struct uart_port *p)
+{
+	int ret;
+
+	ret = dw8250_setup_port(p);
+	if (ret)
+		return ret;
+
+	return dw8250_setup_dma(p);
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -765,21 +791,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
-		err = dw8250_setup_port(p);
+	if (data->pdata && data->pdata->setup)
+		err = data->pdata->setup(p);
+	else
+		err = dw8250_setup(p);
 	if (err)
 		return err;
 
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
 
-	/* If we have a valid fifosize, try hooking up DMA */
-	if (p->fifosize) {
-		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
-		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
-		up->dma = &data->data.dma;
-	}
-
 	data->data.uport = serial8250_register_8250_port(up);
 	if (IS_ERR(data->data.uport))
 		return PTR_ERR(data->data.uport);
@@ -862,6 +883,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

