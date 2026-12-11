Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012843;
	b=qx9jKywvwNGbOkRrdL0RGLlIFgzAmXkHtry3Yth8ya1Swq0M9lxgsZQHoVf0tcY2C3Ef
	 2ItCDTf5/dowV9mHT2Buwy9yaCEKZlcUTYIKG5SS0xn8mNmuAbG/rX9jOPrV2jefY6Apd
	 pzzhxKpfW84NqB38Gh3jqA7nvryqVU8Dx9P//ZFY0H3+YFO691ZfQb9AFiEN9EhOaVW7H
	 frcKD7bRYyueCR+ugmqHsRHZrZiLUrpGut4WVE88MqfYYWWDuwGewzFOsuVuggJjnvI5T
	 DdqXBrwmOcYtY0q8lOqzpHXU+hA+M1HzXMygE86GKouNV6CgUvy/1QpZ9j/VHtoMnNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
	b=0sk8uLJmfUcV+p+A5kybDDEzXeVpA6hX/iyzR0oBN6jnXURhLyk6bPHwXyhKK8zRl8GD
	 gKHkS+1oifZy5FIdLD1bn4XTTKbRKK1UgUe1gYztr+nXXZ171dmr2EW8d2T8aVjVV0okF
	 zONqmnIqIi26MDaKTQqGlVBL5D+9Ef78UXETy/BIUs5npiOawZ3Cm9890da+bhS/UbNDF
	 dGgU7649ZMLNeVjeFUijXiq1gNPgivxYjEo/qZ0kGes+46QjpKals9OJjm9O/kYBSTyeU
	 PsJP8h9QVdbfwfA9r0WRoM93wrjXwd/V9NIGwyVbDWRw4RY/C5eF48FN797o25NsNmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtjcUhsK;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEBE606A31D
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 18:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtjcUhsK
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71ac9e15640so1450537eaf.3
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 10:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012842; x=1797617642; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=jtjcUhsKmw3H3RXmM1vBOgWEn+t6puxcbGewKmaNxhE4kBDzl7OBPoCXtgxBseOdMZ
         75at2UGlEzv24iNM+eLximWkIbgURPnXCTIJ4kZaDiityD/3LpmPWU2Caqd1BNjZpg3X
         pW2qAxmGMBh5lpUN1oeweCKfy+g8GtLMIxKkiFdGozBx4cOLWmIjjHEoGR8rIh/7rLzp
         TAQQCTSN7wgpYFMK7G/RM2bvgsxwaMixEASu2f8pdDo6YqozjFgXQldys/W5YNkXN7q0
         k9eFVhvJiSt3l5ahZbP5MX8GVO4GiNY16BzOQW3n4pQHndJSnjUntZjtNQ/Fux8bkG5T
         StkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012842; x=1797617642;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=TmBOmTqCo/N4ucrytXO4yMemDydL0SC3AmokAYrOqG/2kqi2FjUjpfIaXtS7XO9JDP
         9DBDS8bX/mkJJdNVXPbbeRLBSsNX7fz+MS4RBwkzoIBb12dLnYzx6XCN0kNvQbbTlxZE
         H9bpjEkPSSBfHew1ACNXlQxxqK8oWlAfdj56qNasy1VnCLPw2a2wdLDrgFMOZtgAn2bH
         yYRf3kKbSBohGm2e/zFEFy0QMkjngaDRF85dJBieb0L7mh3GlpXYgMUNbyo80XItXhdA
         RGLU+sGyHDr4Xu1GqUDiGC9dqqAEAdI2345KDDJ+t2ZHuqyD+ASz66sgiBq9aB6pUWkq
         37pQ==
X-Forwarded-Encrypted: i=1; AL+hErEydDa2S7bveV8GMH00P7rK6IS9iUNPU5Gr2CX63zcIWR5b1RWJIY6ai8wc1qyWSXYdJzh5c/fSItN+lZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Sd7B9cSJQ1vTyBFUYTtKDhD2fQ59AmPD1dNeFpqVzRlqGO3Ot
	FJjYjtnh0TRdAL9mgzPGMVK4yHYInLbum46gPXC8s+e/nHT1fMKz7C79
X-Gm-Gg: AZFdTZcdxLN2ohk99L/NmO15aueZDlAva6nA+Z3Jvg3k5UfCyKzR6zhrewN+HtyAymN
	UYDHbiIJlw7hKfoOv3IzNl8ry5V6PUqgfKmqxTAPj0QC+0mAFi6RaFLUXK2+ye0A3N5r8OYYXvo
	QT2VqszT8vzNB7j/ioONPpFrhhe9H58J17uqZLnZr1rdJw+l39LxpbWWBebsIMLp+eNekEVHhBd
	S/o2VP8CIlwT8Pn0U04nncxlYF4bDGbUACOZ449kkvjofcbIOjOLw6PrsgnNQhYrReq/wZPghaF
	ddcUkUHREwrG5t0jf4y63wfx4vXD+HCiPHjOAfc/4Oyea+D6RLiRtM7/+xAPDrQvGmnTQOvaSyd
	03xmopFbMhvK75e0X2AOMbJw5h6nwJbd/eMhFMr7Jnvq9wKQH7cIzUaJuJB//GfequwS/Hn+ama
	O/PrXLHnAF4+wpIH2Uck8plv3t5TV2T61BdSVmAaZ3X0hbx3U5G2YtIFnkUjrZdoLOATQEBspUD
	8LCzLdbTH6VeYn8TZZg2aKXpXf1mVExcC2HqB5/rRbnMGd3NSvGlJdrLMHgc9QDIkfVUU5T62tc
	7g66ZpcE1raqzHtNeeP4vLwBlvi22eJ2ahB7pZke4tO0gQwhzzJ9BUuxN5KWBRjh4gERgsLIVJ3
	zFGwbC6s5vERb03LPqcJ6D1CV1rD9+2eOOb2dcZGiVvtkB4rHp8COT1a4S/or/HIYX6rPio+6OP
	AIe4Dmx6i7GPCnNlB9csFe9WGZDPxiAEWgragZg4vOhbDov1HrtQxplKl0nhndBgBR6epH5qIG2
	/s=
X-Received: by 2002:a05:6820:610:b0:6da:29e4:35a6 with SMTP id 006d021491bc7-71c4cf77949mr3067994eaf.52.1797012841668;
        Fri, 11 Dec 2026 10:14:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:53 -0700
Subject: [PATCH v12 02/11] serial: 8250_dw: select port setup through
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-2-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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

