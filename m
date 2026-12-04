Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380149;
	b=k4n070Tw/YEp3IaT+BXNVjSgKKByxDeoZRFfdBIOLHbVfWj7mYpMHEyX2SCJhLTCDRQK
	 uFc+QbJ+sLMhYfhdwJtuaEsqxy28Sqq6bH+QTnHYU9AzU91zxlWldAmZun+2Eruo9QrYQ
	 jUT5wJlsOCFAYu5o389crXgF6oWZqYEfP9ds6nQnyQLYGSmUCvLgyx0fuCIc5cYK7ZwNo
	 lzdvouAjKzu9qlLJoouN96RQKh8MkWEeUC4T803F/PZ9gLLKLHODwE+j9x5tlzAboOXW6
	 IOnPheHiBrkvtpvLoD+VyyocEZmEUZcDizYZ4IuW/KPnxhIUZGLAWqwQJXjcvvgik0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
	b=wfZe90ZtHSQHKS9yKnPn8xfJYxmScDOA8lxuwzEyOMz2jZWkvSL2EcO96CYWu5Lzcu9W
	 Vv8M623KycJ/0fF8R/jhpK1sO79DbLrASQOsI2HValLILPj6mJ570zVD1lVckLwiJqJ6P
	 qAC+6KqddNRTHs2fZUeHHwet+3gXPB3mUcEMkfsvM/MYaX8jnS/mR6gtUgR4f2xMmgERM
	 ovQ7eXe6IHbEz/SFO5vVlfkNRWLXZvOTj/9jhRdXPA3xg3RB8sxahz8wjbx8oSXfyD4G7
	 FCimKzLzKqxUbivebZCkh0nbHnXnAyhxJnmwsCNI7tlxmI1pYt+pa/JAJ1stbrroleg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgK7DFGt;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE49606A686
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE49606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgK7DFGt
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso341856fac.2
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380148; x=1796984948; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=DgK7DFGtWctHN0WIehBszVQRHIXOAD4I1ra+VcHDHMj68SzbcMa8wAtID97cADcdO6
         QknxZeWtfizO52tCveX44ycvoT0vaTNHva0nL+Ehg0pDDuLJ4t9F70Z57yRpzoSAOgZS
         KTIO3C7KwcHGY27NWh/d0R1Nqo4miGiRxRHdbxAgxKwiwUCS5kHBQcbPC0GnjjEYRoJE
         yDdle0MAsUeDHy5hlDacg50wshl95yH7p7YRg7XztcyXrpKjkTgBdOZyGtz2f517/dds
         9LgMWAdECoVU4j11U890Z4XmLGS1HNpZ7QiD4Tn4DMbdMxMXblr0ghM4wbRNreEAiFgy
         WTmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380148; x=1796984948;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=MEOa8hDXRjjdjuWWG60ec6sDoHVWnmxsLtexE4leQ1xJGKQxhGuIzkhYEs0s1Vmikk
         HtEOLqO2+gPWzZSzfpM/xNSVC1YTDE1VhCm33Xzs+gvhI0xKdY/D/2xflZwuFph5LqOO
         WbKa5k0EUD1JbvcSk7lsjo4emFePtlft0J/5DzW1jMnlMK0XjIOdoSltAV6uVC7L0ksE
         fj1jvB8XFRCqDF7//l9SrkTI/zQ2SFpuavbduj7Q0LdEXS9VOKdtyxbG5T6z+0ApuBxr
         ntLKaq65dAvvAYxXcoHWe+N/GETi1GkRYU08AuTWm9CtQsBr+2NWgwInfj/XtcV91kU+
         lQ+g==
X-Forwarded-Encrypted: i=1; AL+hErFOo8A3zj3ZmyczBwxUTSxL09PUu5XpmUvD4gm3hNEyvrbti4FUYv2wdqcxpSrtAmSeXZbedQ9vo75S/a0=@vger.kernel.org
X-Gm-Message-State: APuU4Z83GDzH7u9U5rtByd8uMkc5bpDGs9j0CDgkeaVlMUJaVcdvIqKE
	axgQOUlDj07KE5qtcN6n6AnSZ3D3Qrty7H3MiVUEujItWnUssIofjwIr
X-Gm-Gg: AZFdTZd4dY3a5i03HbhKnyA2QgQBOi4r1aKoXYH8gSr8YGyddLDh9KVyLXvfwdqefU7
	ASCiMg5LbF8ZmXXt12MR2TpUl/ZKjRIPm9ecP98QQIzJt2tnFYsAlpCspjsNE847qjtuGjqSKhN
	8cj0+LCtvaAxqH7/Ow5UBgxJcFovpYXWDHWOM3UkTSmcSQpSfPvBgZhvaSevXEnvH6FiRaZezsC
	sazy8/aBMyU48WOaGU85numO9+O7ao7OoKCw3vWpbJRY4LtkMqxMInhTs1DzU71XFsFUs9hhQ2b
	Ngj6XWqFhOtPd5mumAKAtciuPI7DMXgE+Gf+uxwf+e6nX1LaDiCwNSGNtRhQs1bAcnoqFUEbupG
	V9czl0vKC0opBiaH3/DSiWNt+AaOJM7QmredkkKGlsalt8uM1KzybOGXA8F2CmIDUtMZ2DG8PLW
	YEkWdh4SuboTLioNwVXmXDudHAyWoXW6JqAxrGWGSvtiCre9UMgrAuq4vfvno5On6A52d21/HeV
	NesYLcv+fnX4w7Zt51zJkHuhCvHavzko3QBC7d82fadM8QVYYqj94/pKAUMBpWykHd9zloqUMta
	+B5xpKrE+QHqLcXWpjGOHaxq1v2EKu7QN0b9LoSvK4IdHwK57IZ46vyQjfrVo4KY68SLU3udNC/
	JnpE0z4+x/e+2eFMycHziBvYQ6TMnSlSwFEB726cJdmEmu2MgLSPS6M2hps25Un4PC/ZlnSLU72
	TBJ0xzW9J/VC2lgM6zb25ry9tMcCENw9JGqoEWU+OK+ueoBfxQy47Ayg==
X-Received: by 2002:a05:6820:a65d:20b0:71b:187f:1d05 with SMTP id 006d021491bc7-71bf2092728mr816118eaf.68.1796380148193;
        Fri, 04 Dec 2026 02:29:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:47 -0700
Subject: [PATCH v10 02/11] serial: 8250_dw: select port setup through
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-2-1a9fb4f79635@gmail.com>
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

