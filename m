Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237747;
	b=bzSng90Xx3RMohb+t5uiOvZTIQwXIqgDG9HhRsbAtXy9G7gGuDU1UuW8eyCstf7x4iyx
	 JOuPXTrg3V+0nOik5jp28jOJMotrYr6W3YH8ho06mfRjT7fvH4Vd34n80EYuzOQOlRjNd
	 aMDdd4NxpagLKZ5R+pk/JtWWrfDfmdHbqxsik7tYshgn0XPhfv2Sm+5P7UOXqGEQXVjOv
	 Gd8hLcBTTR6quQ1eaA2Wb6tvB8PN8ZQem3eh3ecbNZlEA+lloGcHcWIdDRjJznt42X7PJ
	 03HRyxdPJCU2pc8A4xlKSu6sjHcs5IcoRMWDrYIvwGlR7QSlak3hEObcg+6H5F0DUSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
	b=lqrHqjfZrcC7Jw13vxnjOZxasCYozrGVJV8pjZIEnPwiboNzpUJjaHIsEFdFSVYbT7Hl
	 xO7+HFopB7vG6pb2evbidvIhkX6TBfXUSH5vtp6De3/5bwCxqivqal8dpxTwrz31l3T4w
	 CHeTbXxlOHzJkeOQ4bB0PlB7mNsSEKbrc0+2/XcQChYxXxDbs6BQUfhSJn+7nXQFWoWVS
	 BxtkUlgDOEYvIhCUjqTCfdXXmHlibIdDFbwp7NMLrdqVO6Mp+JGEJGIUDEcVRVPL2PoRp
	 +KUDjGY0PZoAy2bwWrAcEz5btA9Po6/NYOafXc4Vp4BMuZ8DSZe/8jYNGxuG6b18hwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfGuzcvd;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F85606A689
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 08:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F85606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfGuzcvd
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4af173320f9so1816830b6e.2
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 00:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237746; x=1797842546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=rfGuzcvd8Ekk7FcUXUsGoBAuYmixoKESXbQWVEmEKHiOnzVppljlSRRgdVUV2sD6SL
         kRnT5tnpcXw/JkiMsGzjfUP4ri9sIB/Jdh4fLTnwt53azd6G0lZxNfXXBNAMYbqeU049
         8hTEy5EMlLy+onvcAXuTgUUSMm11rOh7KeC2AIhDJaYdwSc25Aj2+OVNWZ9CPIFCbvtY
         9GHn2QWUggieaH/MLmKEMbAu6jx7y8ekLtpohnVj2o5gRKUaUjSIahNmKS0gSm0SpZNC
         50tB9cwGjZE11WvaES/OHPFCT3bQ+786YnI+0ZkKLdQ3sRJeFLnYBa4umDvwk6zr8K6N
         ENlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237746; x=1797842546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=Q+oOQhX7bHtSPgpUWzqVKo5CkEJHqGbqaALBSKebbqmTHhA2aXPP0e8IXtlSL4MMuW
         agreK3At7BA6gknRxesbrc9NXDwUlM5TZyCS1SJt2iLrLzQ+wlzRP+eKwFZ/pPRJuymz
         Gd1xcv6HhgIm1mGOMDHfO80IqffaAcjTIFT5tHWVdNIoaL7iGrQ2/DIb2KbQ2x0imaYY
         eX03Ihey5jh7n+1qM9il/r/+kYGNw7c/zRa38QcCqhqTUA2lh4DiHNk+zCJFVojqGdzI
         wnvO45KWX4DJLx+j1vZfZG4AEjSkyUGkyHP0M3fNoHT8T5G8s9dROKyX/U9EQwB1wA50
         wrxA==
X-Forwarded-Encrypted: i=1; AL+hErHdlMkcfR55APLO9X7WkX7gejiyl7sqw7IqwkFAqSBeufHy0kd7+nCigZiEd3RMxmSTPsMNAp114jQI8d4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LosVOBQbeb1U9eo4xUyDGL/HOJMvCquxDHqA1RS3sxqJxdoea
	3KHKBaZSldmZMTmy/L5R3jTILoHRr/PcYxpd4C6VFYJ6lKS5XA/1PsDb
X-Gm-Gg: AZFdTZfinvg5dL+QUWger2mIjoAV80XC1kHF4okKrTA0Uk71B7mL4ZQw6mT/7WO+tBz
	NYAt3H/6WfGU6fAYTEnP9nch/Rjii6UxGZYmyiK7taDx54r3BxS/527q96sMbL6vXWUIg8Wtfkt
	jXDfu8XL8uNeYfYs8lCoJ6CaAVYOtQjI98OHsfFFi6EFF4ugYZuIv96eThUl0ZLBz1yfSGLAXio
	pKyl5nZMH0jDua/IvP4SieHfD+sBzKhB78hY6Of0k5jCGloQP2Uxfvt/UMZN8p7+LzABhJ9nxwx
	6ouPLZTiL6ErmBAQGkaq0v0tJnCeCVrGSAXnesosPkljGjHW3++/5EO2G7Hu3SLJPOzmuX8HbZi
	Aprp6rPKXCLrc1lIYOOP1rd6Zl79196jPSA3BNCm3Cydw+frJdzeJATawSASvC6B9GQpPfVQ+Ee
	8SVFFyd4JdPCPDtt6VTFpAsZa1ShwGGuAjQW0Ah+mThg77FPo2oFQPloIqfVhIxjV49ziRAb41Y
	1NCt1osaYoWXZBnRy9L7YTuPlhnLxKNI2wPuNeoHfwK4CeoIKZlqY17FGEVoDLdMxFl6Ro68PG5
	/t9tkvTk71llU3Ofv/yLqGSDxbUDMvAvlUQlttuP/u01Cn5a0anRawgTYVyZi71kv85UmjN3/jS
	r0c0v+uIFIEC8LPL0byDbppiylT2TfEWY4MOQU2xGKsN/fZ+2kg93r0qqC5GFDhhqivCsmdj84u
	SJf9sW9SxI+giBrifEZRsnRHxqYC+ubLCa+lzQwmV60FVZm4WxJHu4FiQiBQNHHzpXfKKaQb/pB
	sAT
X-Received: by 2002:a05:6820:150b:b0:71a:fb0f:810c with SMTP id 006d021491bc7-71c623d19d4mr5821446eaf.63.1797237746331;
        Mon, 14 Dec 2026 00:42:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:17 -0700
Subject: [PATCH v13 02/12] serial: 8250_dw: allow port setup to report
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-2-e5ffcdff34d8@gmail.com>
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

