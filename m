Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533923;
	b=SPZhSmn1hN2cTAz6PPG9uQByZjIEkj5dssf7tP0QQCKc7u2HWyVFmBj28uJ4EN4DQwJi
	 QpJQsJlStM30/k5Uw56QUHk6v7ZyybfTr3CtU2kSktkQ15iwnBRni1TrZ7GDUFRlOIfuT
	 yk5YhGGELR28eKrJ2/XezBKd9fb2RBmvPV6St7uI9HnD7Ul9VUA1n2M+NUO3Lxi7s6OWQ
	 AOwlQpiW46Mnk2toEH86SiQ0Tz0eLuW7re7bo63bpmsk0RYvZDw4muc/SfaDMrN87C7+K
	 2XcO6EYt7yT9mnsKrXmB9DKoHbnP+xu1IhcG+Wb1oSFl0YZ2eRsRvSc8dcXhXRs6+aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
	b=CK7KArBlS/weuRjpCTrA5lbHInVULk6xgBrUiqxBVbviSp//IpEZ46QHeqduMzaVzU4/
	 RfPJilqUpy4uztv42UQEfZXhFYZMkCsx8Y0HV6AqKJ5PasgH7T5cZrszQv9ZonQxOcdfA
	 O9CaRmy9gJiLN/N+ffVuqJRU9WnbQI0DvPlxtQqmGTecmqLL8S/8gUb5+Epfx2T46pkAJ
	 lMdPm6pRXyC45SbZpu9rJ45C4l4IrjxyJu6K8eF/bgvSl5Fdcv6VOBAua4J1ZVvU98RR0
	 i2Y3s56VOMo4x5YIS9nqu7TO/KUMaDioICMEF2eMti8c4wzvIwf9/2KE7eUH1CkMhkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q/dWu7mH";
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA3E606A31D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q/dWu7mH
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-720bbdbdbfbso760292eaf.3
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533921; x=1798138721; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
        b=Q/dWu7mHp1asUgVYJ1CjoG1N63qsoiA7aBfs7J3bir4dT0sECA5H7KQV4gey9jWNRb
         cDY8UQ2PU6+rZA6m+An2jgYMnqZIm8rKmgPdwBLELLXfAnmx9BPeZivuBaYd1bcgV8HZ
         tOOy/m3DAtEBgUj5Ety6JQV/quYXG/Ul9WXbK0TOCxnAE5yFKpzVJ8vpYIjg57lCwgZh
         aI+nMsBW659Vvng6zz8GMQ3HC/ahSGKxmqDQ4pUR6YK3HEQYnQbVKp+cSgLlNfx3InoV
         3I8/mg/YZN9ML/kGe8Gol6QL7z3OmzKzXD4HD+UFlV6kcBIV6rF1u/ygqDFE0L9MMF7O
         W40Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533921; x=1798138721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
        b=VVAW+rZBy77QoUcfOG9Daj5rDFDtOe6wJgW1fxl/k0YR03iBCB5EynRNRgtcSYwHdQ
         MR0PlY2OWQXfG/BSKIroOCi2EmfDGg2h4dX5h6H0j5oVUjzXFWpfTXnmzWA6iwaK4nmU
         dylewasHM7VyElfrrrqwDTmwin42eDTLiFXVtsHAFIfyD4RPGm4HEvqnRDsy8FdBoorf
         RMxtVQ3uLuSPYHaSrC06904DiaY7Q4LsckQI+qeI36UByK9HU9BoCWJ/jx8w0cdA4O7b
         nAerzBzfI1XSxfrdAKDXGcjpe6hXWTGE2B/WYrN/poFIrnD62qDThFMYipGxl1JzVhc8
         xIsw==
X-Forwarded-Encrypted: i=1; AL+hErH6fvE5loYomi76Tp5wBDHamZU8eyR2blAqtXfTPo9yEjHQH/40HuJfHNnQSYxhp/CFmiNuYXvK2NTwllQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYVmsdwDOYM2VkaOn3SsSkS9QWjNsVlaETOyW4hPBD8INKbEJZ
	h0wQr7j1DKscF0QDtjPONhfGId9P+yGH2iQ5x4Uj0oaT8PbCOlic+84WL8UDaqGbKzo=
X-Gm-Gg: AZFdTZdRPxEmZJONQTNZAQSoHK5DhTIgcQJ7ztZR+22ulb3MsXCNuk9WdoNcCS1EQi0
	xFtC7GuoaqwTVwRUoP2iwsoGbv9tqM6sjUJABlyIXSkKz1XisInUS0i4/ONFyI7LTD00v8POp5f
	dfLuLDJC/OkzYFBJ2689OHpY+EjVmCjF4VOeW1U9hUAlnjdujqn2iNnwYBA2RGyM1wuIEzQdeP9
	7NMnxGobCGIjT1o43pEW7O4Rr2fyJDTqF3d6uLXLbkPDHIWnyXZ+ueyyJeiscLGEhwkmQzv21Kl
	AmBhkVCg3DAYAZPDdcgpeWmRDosZmCKEy7Z+5waaxcw+YpfVYiLwr5PdRMzZeSwKKppoa9w/PoA
	wV1zptJ+pcJPILquY1CmeXHkYNYMPB6/Lljx1LQCva9M46MH5oSAcqBzfbivH/aSse3hHdbbFru
	fpgWFVZ0OymUGBKM/GmEtrRBbXg3Uvp6r/gAeBrr+1hdOI/LVCD4n4zycPp1DEcPRi+RQIBwBXF
	QHbLVJMprO6HHbNWThm3RE7NUG51HkxIHrxu2nOL6U4B9sc/HNNW0/rfFGD3WEmyy4wFYjSwB8s
	3mtsh5AulxTOlHW5EEJ7ViP90BosoybL6Gv1dOAtRO1UCn650oJV7JgE4laioVHFFZ7zotNOVSH
	7tU6/Lt7NKWW+ogNDzEaTbMcHfaqvM6YVVtRMcBf1rVhoc38frIa9QptYxyQXLB2pdHa44HZzjS
	gie0MDSBzdPVDyTRNaUwj35CbxYUq3lqOe9gKWEipbBD6AyRRewmAVuOdcWwYIIrJm2H+Sru+fE
	OY=
X-Received: by 2002:a05:6820:1393:b0:729:a3d3:96cf with SMTP id 006d021491bc7-729a3d39dbdmr3418eaf.62.1797533921187;
        Thu, 17 Dec 2026 10:58:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:32 -0700
Subject: [PATCH v15 01/12] serial: 8250_dw: select port setup through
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-1-61903c94db4a@gmail.com>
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

Select feature discovery and DMA attachment through a platform-data setup
callback. The generic callback probes the optional registers and attaches
DMA when a FIFO size is available. Integrations with a fixed configuration
can supply their own setup before the port is registered. Allow setup to
return an error so integrations can reject invalid configuration before
registration.

Select the DMA setup helper directly for Octeon and MStar MSC313.
Both skip optional-register probing and attach DMA only when a FIFO
size is available. Keep generic setup for devices without matched
platform data.

Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 46 +++++++++++++++++++++++++++++----------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index e4c46d976d7c..eba531b84802 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -71,6 +71,7 @@ struct dw8250_platform_data {
 	u8 ier_mask;
 	u32 cpr_value;
 	unsigned int quirks;
+	int (*setup)(struct uart_port *p);
 };
 
 struct dw8250_data {
@@ -83,7 +84,6 @@ struct dw8250_data {
 	struct clk		*pclk;
 	struct reset_control	*rst;
 
-	unsigned int		skip_autocfg:1;
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
@@ -622,7 +622,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -633,7 +632,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->type = PORT_16550A;
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = 32;
-		data->skip_autocfg = true;
 	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
@@ -666,6 +664,33 @@ static void dw8250_shutdown(struct uart_port *port)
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
@@ -800,21 +825,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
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
@@ -897,6 +917,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
@@ -908,6 +929,7 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
 	.usr_reg = MSC313_UART_USR,
 	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {

-- 
2.53.0

