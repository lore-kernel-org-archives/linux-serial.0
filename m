Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533931;
	b=s8gpBDTeTCboij8BSWrWjRnwfps/HBt4nFnZRXH3ELOHNmfM3RhBEwnceWdVGQNPQiPw
	 dYoSVNFgkjBiROzB3Z5CWNu2tdW4BWDgRcfwNSPb0aPt44V1JA/PwpajqpCGjo6gYWans
	 +FmTz15qfnEKbKUciQDCG6axcr8QUsPFO3MBa/9ykapd1szlrkLBz7nrZAgeMqD+XDdFT
	 pVysmKcMfMUOcu3xsGR5LFi3y7gIv5tiz6mwg31uSYYc04A2wVDtLjBCrpY4rAUKc0qBG
	 ySTe5nhWexkyffh/dVM4lEwNIxpZeKlMRtWeDTWAuKuwvczG9PXa9QbUj4CxGSqQrvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kKHPvVfUja8xTJcNzJUlSiY+UIlIbxkqThjQBLGJ5hg=;
	b=VmAQ3QpcyF2LObHlCH/EjTBbHIzEeEy/nO8JkQ01BFlEKYIMCh627w0+mEL/cH+DjHu6
	 Cvj1ZWLd0cm6Wf92XVq+t5gLDT0wbTJrmocTvbh6Zel2wDMqaaakLs30W4CVOcBAXBolF
	 Zbz2fozGrBsJjvuSJvHSjBlHLtrBt22Wxicrf5d8etU73BfetnlSJznfLlI5zZVGlUFBX
	 RHPFQm+MGc3i9kTJugpbDVeAdG5oS6CtB9LqCZ/GeX2ZMVrfsonN+XY5OsBVAnsfz9Ir+
	 lu9KBo2oHhBAKs7IxjS9cUVpBqGZkNbR0GdtUktAFGp5lIVgu9nEiAeVNHkky8tXYDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAYicwGP;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDF060A263C
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CDF060A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAYicwGP
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71ad099391dso604955eaf.3
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533930; x=1798138730; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kKHPvVfUja8xTJcNzJUlSiY+UIlIbxkqThjQBLGJ5hg=;
        b=cAYicwGPfsCAGXC1g4uZ+O0V2+kmEcMtE8p9/YH6+898cBSHo7rFdSGaJNtbGVpVUg
         CPc3ZlpQfXup2Pk7YCri5SelkPwHyF6rxHKm3S7PCu4ydbrMZFs7fUjg+q4Rs1iMo1jl
         wGwwFTI+HcSbWSMjJvvFqVkyGGJjSYFX5MGUsCKh7k0DKmR/ijOltF90Z6IFeiJCk5rh
         hX/OMhG1gMBaFuULDG5R2VXL+hhbTSpnB0YB2Lii822/eWfUUheFmVzIKaTzRWVlswT1
         7Qtb/a1n162IYl53X+s8PmEibini1TfhEzpTU/i0jhrNckl/dypsEMqAlBXzu8vrR+rK
         i3vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533930; x=1798138730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kKHPvVfUja8xTJcNzJUlSiY+UIlIbxkqThjQBLGJ5hg=;
        b=ri7EcrC5xfwc+4TqQGBgpjyUR0L9EnaqLyuo/cz1Q2AuWdWCP1LaVk2MJxSJjq+b1a
         MCQKwG8JAe9IPbwaAOHMG3LnC1BIzHt1Udu7IJpiORJQ+5b2TNKqs9L/k0tmGCthRka6
         cWsAaEzanVyxLzcCiXJadu809h/gwqk7uuek1G7I7afcHrkgi3n4kaxp8303+MT15H9t
         GVxEvGRcy7r7Q5j/YgWmLfRIxnnIxw0E63PNZon4kbYYo0UAauViJqf9ciTdMExZ1+Wt
         hGvIe/7LSOVgwWlSLeS4/kC4eu1oSUO3ULrGgcvOmKZgbN52cvtKZdqhBecJ7qxIdcMT
         CWXA==
X-Forwarded-Encrypted: i=1; AL+hErEz0ETnZXqd9y1UW5AU94L8T6S9H48HnTuC93+J6+LInGN0/j9wP9FteRCbdZsiNsmxzY4WbFiSmUWXg1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJnCYRdc+/8z7Gd2lH3FDynfvRoK+6RSRQrRVO3cpj5x4F/TZ9
	+n/yPLe6dW3wfVRd0Ng53cDmBC8en/UyilFoCb0WFhN5hk+wcF5NE58U
X-Gm-Gg: AZFdTZdO5Kw5hVzEQIG5rXoCLS2BoEw/eoMFwjYd8IUKwbbeAj1/xHrQ2NNn9Z7zJID
	bZrHyjRb3oBZbnKDbOkLsCzhGfrFqh7LdjMO4JHXCELHaIU9rafXSCegBexZpiE/25N+wnxGSqs
	IwWWeWVSPTPmCtrEzD1lHfnSVHOEWsuZ++ELmI2/rcm6jd5XhGVLTaYExO49YhIb4Za9aJN/Rs5
	KGtpsPvcDpsXJVzeEW1Ayx9hQwGbOtlXKVq9evGdC8TT2cbNoIX5e3eeiJ6LY0V+m3y6Bj53Lj4
	wxgwJEWwWGoUuJwUv+sT/wznx0eQOEnHlI9LVNogl8pJz4QJ/P1IUPwQUb+GWbGnM4WPFSuJbfJ
	4OcdM9zNNjlv5URKY8Kph5V6B/7e2jd/SoD7/Lx+iCGyTGSLErUaL8/9A4jVVcWby7AUv5hcIEL
	HR71TXa55rR3A4cr0wopvTRRnLebFn7WKy4O0DTejWGaUUzxA42ksobkYJoOOk6eIdFZ5lPf0c3
	uDxiFw5KIXkR5zTZ7HDipyAKLZ0+mljCd1xOavHai30lWkiAd/WGI0+KlEpnpjAlHq8a6Uf+syY
	f4bU5RPIGq3jQM9VsDQ+MDWCiCtSeXq6DUU2lK8g4pWVUfknGOkLBj81Je962wz2nKulFHgYUvq
	nEplU8wfj0GvZZ2VzG1OdWZpc6mbs8zvFNZH5sGrzBYP4SXoq21RxK2QKQKTwU91Q7qpZ6EhhoR
	Fgo/s6ZXyi4av1k9XFyEEgHhoiczEorPwpZoFa/kOcIqit5CrsQBOOXzIiwp9xMPE6VrRtYYx4T
	b4=
X-Received: by 2002:a05:6820:6ac1:b0:71b:50a:711e with SMTP id 006d021491bc7-725d510cd71mr2094726eaf.44.1797533930032;
        Thu, 17 Dec 2026 10:58:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:40 -0700
Subject: [PATCH v15 09/12] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-9-61903c94db4a@gmail.com>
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
index 3f57f582e6b3..b29a78fe7cc3 100644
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
@@ -705,7 +710,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -961,6 +974,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
 	.setup = dw8250_sunxi_setup,
 };
 
+static const struct dw8250_platform_data dw8250_sunxi_fcc_data = {
+	.usr_reg = DW_UART_USR,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -1026,6 +1045,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0

