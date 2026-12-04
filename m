Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380148;
	b=DNN0vfUkJa9ZQozb+KU5by75Qe6+QLZe63DjjbxjYnucfsisSuC9iAo6yYpC+Z42O+ow
	 7bFAWBIoj9MzIruQ8BE7bN3iAc3cc8pdmXa0RX6PBM7EHft8PBihvvK7XXTk+exLT58rS
	 NW9XFYjMIycfeYOFMJSVj5F79dOMJ1Zk3mnMvLEcWLUTMDdoq0VVCdvBi5NOI5Zy1Bigi
	 VZ/0GUlYkjVnpk/q08X6Z1ScEBnTMrxMQCW5EVREYqAvT6l28otix0eloyg7+eLbSqrtD
	 ez72hgJd6XXscUe1ZL6JmLPY7cvuvM7UIKksJ49dRPD1xzTl7lHR8m2eoMMxcDbuxNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
	b=Qpz1DBuF7aH4qfsBINoX0mWYrUHsQvE9JQYm8CiuB3mPoN12opwLe6DXmP6Kfyb5kkUW
	 8gZY5f5aMxNJLDKP6Zw52Z27QdwJcYD7bd01tg5AebmLL+SdxKg6jIWUFQodh0+DqLIZo
	 62El0swucCo5IAyDl7ijstyXt4JoEJkgPLufV/P9a/Mhj9VyiV3RyKKLBP/Du0moLH+7l
	 Kz4lave3CnqyxwXIVH/rxOVFInwpZqolMn0Vp7QiIH6dR16wUgS3HJLTvLmgQYPbBcB/1
	 FftARR6NmqQ6PZCxektXjBc4LZ8VqxdKs145AKAG/LxfOhbXHe76FCkcq6Nhit5CQsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FznohKwX;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AEF606A32C
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4AEF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FznohKwX
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-844a8bf7e25so506303a34.1
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380147; x=1796984947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=FznohKwXLe1t4o6ElO02DwVthO3f2+HoLLwW7kTXGL5TnQ+FV2GpavomMDnVFrdGSw
         8RWlRFoVM/hxSc9nSzvvRseoyDtRhYtDdbWAmtphUjMvuJk1zIen/ninFHxYU6VmEDzn
         FGa9ic7Q1huaETWlX4+Kh0/9+SvGLF9aCrxx6vVYG9O1qRj6Bxv1MMR+x4oGqr29y6+R
         8ze2CXC5RQO8g7qqK9M+CzuX+f1fkD/mbLpVlJXgl0bIpEct2kqb37Haf614Tbg51tvh
         tirOJgiMZdxcBoRzemOT3CSCUmgtopzx931upg1qZwsj1Z3Fbgc06dNYcZwAakp6OlGe
         FlKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380147; x=1796984947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=PtbYpsdqijiad+1GmALhMTSFbR3KRpM6qHyFJy+uqSWfZyc2mB3ZedvDW5CgD28XdQ
         yFuzAUoiInK/qleJWbNot0PlrfhM3SBEccRPwo8WAqHrmWSM7r+Ge1Qq00CP/v97lDZb
         4dDEkT/hzDa+O11qdkT/2/XskciPfPxgh+vE7yvo38lCYi0OTR5L84ekdIHrVDxrkkcC
         gOkY2NdBsZDjX4QzVN/OURo5b+2s6Xs347awqYXQS1iubz1hEDnRA9Ybr/ER92xcIWmz
         5CITs4MzEm5HFXPknwlBJ0BCjxIVrJu2mTERGERoDF1Uso52bnxL/WnObVh/jCBvEpMJ
         ho1Q==
X-Forwarded-Encrypted: i=1; AL+hErFvO6RFYXiTnz1LQk+iOpaxPzgaeuOOvF4d0FdZ8hli1uh9PDShWKBfsh6G7JAGN3agLxZjEP/BAyc81oI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZIt9+1ODeTNcAU4bWEx/NAqHKmNXBkNr0t7wYoSdy47kjF/9P
	vOKEQoXt8mOgvcSQSdSDtbP6GLxLbMzQkWzbWzdr6wEGnz5YcUofFygF
X-Gm-Gg: AZFdTZcd9cz1hxO7Lw+qxvbT+1a+/vo3sWaZAhbbd5GlJKteIAhL6o3YAltyY6nG7kI
	1qTcMGdYFCS+Dy7c9fVQ+6jH0kIE1tK7OazAmW7qsJ5MDr10g8uVcNX1P3EWqbPApXxWpZpIe8+
	CZesF+70M4hFpbkuVDWlu+5NV9+RsHeyT+0muKFRwTy9k/9b+FGDkLyIkqqy0bEhbbYZsrgaSRA
	Qh28V9/YqbB9iBlnwoLAv2on241XmNlmtrjDnN+ZI3sw35CFJoAJhCtnKaV9u3nOpozCyc2EAd3
	lU9O0YsQA3Q4GBEb9PTsl0VraU+NsUfvOXAmiLb11IXp+06ZRQThlg93yALVkL/GJm3qdv8m8HL
	bo9xsWXRaWO+8nin0KKH6wwZiMCxBGA5UjGFrjP2OmjVbsxQZ0OOyBtSuznup3yDYcycb/AFQVl
	vtDRQV85fCJVHrNLXMeltXDLv48zoNAVm5tdKi6loW7ARqlmke5zD1Km8wvyA5OAc3MXS9AktXm
	ask5M95kFUgRUEpq5GbfLsftu4bwmIMg150LyAVgTBilRAdHXlmlpOJKVyInyjQQ9/4wp39RZ0R
	9HRVIq189gZRaVUzE5j5jVAc5qNRyaqfjBjsVu6iJYvwl9w666fsmzw1Qo812dHE2MCTWPAomzu
	5m213NZYMdDwzy67PYNVQeoN/50D87ku7rvSGOeHsHbtGGttIQMdjLLq0JE4h10ZIYZ0ejMSaaS
	FVklh7rtqWtJ1sZFJ1il+0n5UMyBJ/zMIch6kdEkr7STdnNtBTcfIl/w==
X-Received: by 2002:a05:6820:611:b0:71b:e2a8:38c2 with SMTP id 006d021491bc7-71bf21b3af0mr1190727eaf.80.1796380146709;
        Fri, 04 Dec 2026 02:29:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:46 -0700
Subject: [PATCH v10 01/11] serial: 8250_dw: allow port setup to report
 errors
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-1-1a9fb4f79635@gmail.com>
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

Return a status from dw8250_setup_port() and propagate failures through
the DW and LPSS probe paths before registering the UART. Use the existing
LPSS cleanup path to release board resources and IRQ vectors on failure.

Keep the current setup behavior by returning zero on both successful
paths. This separates error propagation from the configuration validation
that will use it.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 4 +++-
 drivers/tty/serial/8250/8250_dwlib.c | 6 ++++--
 drivers/tty/serial/8250/8250_dwlib.h | 2 +-
 drivers/tty/serial/8250/8250_lpss.c  | 4 +++-
 4 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index e9bb1df45e33..7d2920106f58 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -766,7 +766,9 @@ static int dw8250_probe(struct platform_device *pdev)
 	dw8250_setup_dma_filter(p, data);
 
 	if (!data->skip_autocfg)
-		dw8250_setup_port(p);
+		err = dw8250_setup_port(p);
+	if (err)
+		return err;
 
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 91b3607b64e6..4a06dec6e263 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -208,7 +208,7 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
-void dw8250_setup_port(struct uart_port *p)
+int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
@@ -250,7 +250,7 @@ void dw8250_setup_port(struct uart_port *p)
 		dev_dbg(p->dev, "CPR is not available, using 0x%08x instead\n", reg);
 	}
 	if (!reg)
-		return;
+		return 0;
 
 	/* Select the type based on FIFO */
 	if (reg & DW_UART_CPR_FIFO_MODE) {
@@ -270,5 +270,7 @@ void dw8250_setup_port(struct uart_port *p)
 		pd->srbr = DW_UART_SRBR_0;
 	else
 		pd->srbr = UART_RX;
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(dw8250_setup_port);
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 7191cabfb086..4d32651956ab 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -100,7 +100,7 @@ struct dw8250_port_data {
 unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud, unsigned int *frac);
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
-void dw8250_setup_port(struct uart_port *p);
+int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)
 {
diff --git a/drivers/tty/serial/8250/8250_lpss.c b/drivers/tty/serial/8250/8250_lpss.c
index fc9ac24340e6..db8b685b77db 100644
--- a/drivers/tty/serial/8250/8250_lpss.c
+++ b/drivers/tty/serial/8250/8250_lpss.c
@@ -353,7 +353,9 @@ static int lpss8250_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		return ret;
 
-	dw8250_setup_port(&uart.port);
+	ret = dw8250_setup_port(&uart.port);
+	if (ret)
+		goto err_exit;
 
 	ret = lpss8250_dma_setup(lpss, &uart);
 	if (ret)

-- 
2.53.0

