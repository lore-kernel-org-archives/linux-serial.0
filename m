Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391752;
	b=BfgOmBsiXoEqlpqdqM72NtZ2OcnE6E3RAwdiYgyUFwdkjzOBh6ir2ojNAH7MmLXVMsM9
	 lEbOG6mlytgXspvtsqWuE0SuyknEjYgFyV61QsCOs8lheYYdWPKww0gqo91j4uXM2g6h/
	 868gE5RzApQwCOjZ/kbyWjwokFmHVyM/gsASjoDl90fiY3cuRjiVHagrN4VeXIEPRlapK
	 DUL0UnT+n3BzGbH2cQqpGaaWI4qf7drq2pD8yADawkAiefBn8CUzlZD/c3ahtHBNRkv0l
	 l83xdACcD8vp0JAY7txq39DmBfHVmxY46gQIgOKQ8zR2fW6gc5ulzZUuj1DutUwO98Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
	b=DM6/qlLbYDHZsS8lxjdvlOJeHym9iJ1vebKr7G8LM5NkZGC31r+wsoXV4dQF3HKDt76f
	 1U3dxwCahuOQyB6CPpVKuDE1XJGjIJVq9ocRcRIevBFuplQDQU5TDX2cpvZmHad2juleh
	 BlIJvevIYR+8qkoFSzdtOAphWU+hDxdTdqjHZG8M4enc28IbIK5mweQYEaOphZULG/P/u
	 ds+lOSE6v/4bCaCgo1dT8+e0eqeuJVyTiiRCH20lwXrkRbYSp0EnE5dnoU/UBvy8cf+x4
	 Llu7fmIyocQtFzV1lJA424T7ZopJIzOUbhLUjEogAVYHaLA63r0+nNo99lEbMw8NSQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs348Dct;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4F2606A69F
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 03:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D4F2606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs348Dct
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8643e92736eso946421a34.1
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 19:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391751; x=1797996551; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
        b=rs348DctS5o4dIVkVoO6o0Ns/nn9hg1Z1muWM2D340ojH/l25J3YPs+iPtYJaC4bnr
         w1qPXt4JB9RwZDmmpwACodixO0AcoWGnW/yQXfQqOdJIlkkV45AqmvKVfLWr3b+UPeGr
         v/1Pl1vQeV49S9THyGv9IUtN0OuaGZAYv4AlDpJLXCu0aod796qQfm61fr0N3dAHewXT
         6PSJi7nR/zlG3AJQCp1SXjERIeFOok5TUfddjDUm9W2yL1gJdMLCUvznxMVXLHo0c5RO
         9FIQLpJVt7r2fXsK2Ui6S+IrTXbMSAAyTEaxnARw4sNivN8ZkFlS4o7ObElqs+tM7XiM
         VK6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391751; x=1797996551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
        b=ZRnTwDGSI2CuqqvFDCKr+JzHRhUSnMxl9f6Hh/GXO3Y7hCcT1r0JnPOAl6Ty0+Os2A
         Y2Nrrh1kaKmWoaKabijNJa8cJUaN2Te3VJDyp/zSToDlZReQdhbDJaER0UP+27ivRB0V
         HRI+STUN17/kSRClvq/x+FFtrS7AKyA8Jh/40AKX5jezEe7FPdDoAgGHYLiTfL0m9zBs
         YmAbaD+ySfN6ACkdmPU5RwTKcF5ej/4e+iHAchwBWwq24EhacxPdwqOueKChneJ+aJTW
         xzkOz0ac+fFkm6QJe9jj0yQZEHpsZehjV1c0hy2peOJq53BvHU7b4VJO6LcQ5K2XWIS2
         XkoQ==
X-Forwarded-Encrypted: i=1; AL+hErG5yuHUK/IEWcGFQFY6HhNaC9rReZ6QZvIo+00rVXyDfiKSf422W8wak2OogZ8NWqW3YX6LBc3re0ykU90=@vger.kernel.org
X-Gm-Message-State: AB4q+uHutKULLYiMJfkPP1jhMFPg/wocKa4YsFQ4W1omq//AypkK8A2N
	drDDLCArgFcwgT+gK9bM8Bn1QWBDo5xOPKIBIaF7GLH4MKdq8SEIhQ4O
X-Gm-Gg: AZFdTZdWU2XP34WveRcms3Q0fUzzn+3c0mg6G1ziwwheNgg2Cirb1u7pNDa4aYuDB5h
	C6UrTxY8YSGULgEfIhfice+gn1kGnVnT3q7cjcYKspyzv6TIEloI6ao1PVN0449FnQbR9YZGl++
	rvqGbxfvTe1gecDJfLF5HhHG1DEbBEB7yUZiDshpdwI1A6CWuVI4XdC4OGBytS30yNKw+WtB9mN
	S6L0st21f93sbabi2ZpT4H1ZllyzJlj4xLiAy7f4EBjbZn55hvylGGbKgnPZ3l2h7GqBH4av+M0
	7AChNT6TzNhAhwhOEJyJu1qxrLdXLMAclJRJQJYFVnq8vQYpAbc93LMxta8pW6g+qtpZCTlJWc1
	2bW9vTPBuZhUbq4lSO3YbaFvsTw8xzh/iZQFyJ2DNx7XQ+2ZkwlR2CWyNwNrh6Hd2NUlz1QgEf2
	kemGWhtCiMu25PJ1CJXCTdVqRO62H/WwNLHWtWOxlcwS40GRZPGtuztZniLnlHpm/VmpPP8Hldr
	Ozo8bq6yJhg9LIsX2pQKNEd6qZ24Kl0T8tORK+tiabizyl5E0IxcL2Ex+tF/8xzhfJMsJlyIFR4
	hOSsFagtiTlfDuL+jljzeaGUehUfzwQu8zjenyNP4GZYXRxVsv/9LJjZGndqveW7SEcdNmn6uJZ
	266TX7NXOGHAeky5/+Duedajo4176W4ZfosGXGUqtxDwEE+OC8PC24jj50+5RDZlqUOMdOyIVBy
	p5MIzwJeBHIEjUuxIqUK1sMtwGJ+bIJg+9Ramb+YwMuQgSIMeor9IYRMVELkW8/n0D2KK3AJpRJ
	Xuo
X-Received: by 2002:a05:6830:3496:b0:863:161f:266b with SMTP id 46e09a7af769-866196a3a47mr1698409a34.6.1797391751501;
        Tue, 15 Dec 2026 19:29:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:01 -0700
Subject: [PATCH v14 04/13] serial: 8250_dw: select port setup through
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-4-5236b215cfdb@gmail.com>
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
 drivers/tty/serial/8250/8250_dw.c | 48 ++++++++++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 13 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 06cb9dec0db6..581643698c89 100644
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
 
@@ -655,7 +655,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -666,7 +665,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->type = PORT_16550A;
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = 32;
-		data->skip_autocfg = true;
 	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
@@ -699,6 +697,34 @@ static void dw8250_shutdown(struct uart_port *port)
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
+	data->data.dma.pause_for_dlab = true;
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
@@ -833,22 +859,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
-		err = dw8250_setup_port(p);
+	if (data->pdata && data->pdata->setup)
+		err = data->pdata->setup(p);
+	else
+		err = dw8250_setup(p);
 	if (err)
 		return err;
 
 	/* Use the platform BUSY handling even when dwlib detected DLF. */
 	p->set_divisor = dw8250_set_divisor;
 
-	/* If we have a valid fifosize, try hooking up DMA */
-	if (p->fifosize) {
-		data->data.dma.pause_for_dlab = true;
-		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
-		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
-		up->dma = &data->data.dma;
-	}
-
 	data->data.uport = serial8250_register_8250_port(up);
 	if (IS_ERR(data->data.uport))
 		return PTR_ERR(data->data.uport);
@@ -931,6 +951,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
@@ -942,6 +963,7 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
 	.usr_reg = MSC313_UART_USR,
 	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {

-- 
2.53.0

