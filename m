Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894639;
	b=LT5f1x+GrDCCrVTvv4A8MszhNjCoH9Ck5wiFVeHgmVhd49oYnGUR9xX5VLJ+/uQed8uX
	 h9mfSQ+CG3PirrRqJfKKt9qr2+Rm2LPOSaasRnmHPcwGNwWn8o8vLLzJS+u5uJNYckQtN
	 hXt7XkOzAm2cD/CxGzh1etQ2JYs8a6q8XJdPwBR9uKnmTy+lLuliwqSm+AD7Xz8m8wplg
	 ZJWAvDifydrQhx6zggQcmHMIvUsoTmjnQyL5OyhtKja2LVIWtsIpmMnLzaMN/gvdUVmnm
	 XcrAQZRxdl7vtsG+m5cRb+In+117Z2LMEFp5XnFEE7cEDiWHxBP85YrOOPfupDqmTfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=C+yA1xc79K64Iu8Mjf0JA3NyUdz7xtrTW/xPFhqYemo=;
	b=W/Ca7uVOgpJ63mg9fOx8oe+6uLjtrt6Y27SaUuEkeonO1EetHT+p+MuJ7/i00/yjToVe
	 PHgA014aGmSCNS7hOoRq1sjGYL7bv4t0ph4+uib0MJ7aQ4LFYjndvGN2qQ4dYiVcuhkxl
	 kl3bFvNggu40OREAI+cF1V7kJMT6NG4MuILjRSumRj8tPA+jsDGF4mq7F1izg0H348rW2
	 I2nPCYz4Clkx1E0YHqhsmZBGn7oBHZ8MqjFfTe89Ehox3AWhLJCTt7bX5hgDQrT8acX7z
	 m9LCDNSiNL0E7BhdTxXMLXjPMqlQlBAgh3pEg8YTWq++Mmv2n3eyY28HeI41B87uQPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dwcc0UG/";
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F06606A6BC
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 09:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F06606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwcc0UG/
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-70059e4dab6so1054287eaf.3
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 01:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894637; x=1797499437; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+yA1xc79K64Iu8Mjf0JA3NyUdz7xtrTW/xPFhqYemo=;
        b=dwcc0UG/h6t2mjEsCCDsLeGhH2R8p5wzX/VVxcC6F4LLzNGV6HZViyr4SFUQlMnc65
         +9ZjiW6eMv9GZ5t2+TzbEA9kbiJOnRHcqquK4uv3Skce4dd34pFqWqCKYh2Ip2z1fWhH
         VWAvWgUX3qEv1IvErSXu60yKDHfiZ/mjdxDnj7IyS/LF8CIP7egx6EXaIVoYKZ/afmL+
         EcqRwKdEq+jn+r24RU8CD8zltecaTGj7VSgNWU5CjbvUXf4Hq5lMXvIhtGNWxuV0ebgh
         UXQRGfIW4nvadPY89EVk9lzZQg3j4M96kTxSVjxEVu31Ecupsifg9gyxnKm/WYma9WCX
         4TBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894637; x=1797499437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+yA1xc79K64Iu8Mjf0JA3NyUdz7xtrTW/xPFhqYemo=;
        b=ZQ2xBSNKnthWy53IphixUg9q08tsp11JHaMX08pnQ3G08fJ/yOSnTEzXlGbRljIaAz
         L+KdEOJhwHdgPFnCc4KnQ8jy1aBVKkoShMyQVc9QHiS9Ng3w5GWbU5ReWO5Fw5KnHSSZ
         8oyOnlnbcpjmuBvz2RZqmaE0jkytqHz7SVeZq4sv46MTsTyxhtB2xwTeN89vy1jgK+jg
         QWAKxW9YCHOxwkO9QfNXuLLyPAmBb+fAHwj2OMDUDt+ZIPIaqwlKK0Fx9dIXt8BT72Vg
         aEyga0dZmEubKNDruZnCYpFXup3t1XvET9nZuOmKMPeHDrqHk9nVR97ZKTtDDwiVRUh2
         TsAw==
X-Forwarded-Encrypted: i=1; AL+hErHUDbGnShffwFo16IAjzkkJ2h7TY8kychGQ07nHCGPhfO0q7jWFfRRR5+W0B8eUxfNz8DQtRHgVU5EUabI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eE4ADZ3IAauZe3PLvdx9sYI7E7Cwoa9ehNsgIWgGBUap5aa+Z
	T5LlzygZgSvjF0xWzOaqHs77wPJlMxISru3wpsDNA/XEigTpS9rYO0cL
X-Gm-Gg: AZFdTZdrkpRzA9z1Eg85qFtg/2Bxu/05tihhg8bYl3myn4M7Mc9P7olmzLuD2htwXbl
	7vE2le7Lvl3mkkygdvGkHsNysHUmla+OS//R2DlE2ZsJjyOkwPvIYPrJ+uBQq5oNkHwfYkfKpGu
	rheoVpc73H/09D4e8qPRK/ZqsPbve91emO13y7XQs4xpqdEM8k47Qf+liJLNtbxgWdhxkV2y2ir
	hucIHe5feSKROJKvojhDwvjDWFK26lxlV8EY4uXLZYdViNkVqw8n7E5XN/cEsSlAmLhwOJ0KKSz
	pVsOo6yc05FHmO5/zH9NxbYdZoePcj2raRYiEst9ORCkwMCwiMctWzZPfy0w7TzCXL/bIh/mCoC
	gWcUCeCrWjckhYP+kE6F7FPhIjwqSTiYvmzDjUEPKAaSnGH4kdnZyQy52hBjuj6I/ljZaX1/Atk
	rRC27Pz0t1ly6K29lHNHCLEWglOysm7BH34XPYew/ckvNUwo8VqJeOkEMRz1RkZOV3eWCsuUaoH
	nfr2hPJaigBMknKIsLGVeEFj5ggJ2xMyA1zcscn+ejmn+KcLKlneKluugSx6g5BK6Wo8fQGGIwX
	HoRHjm14auOYT+oezCdYSYZYPC6H4170WQgbr2z5Sb8Fw9v7za1BTsQ+MQlZkrFcfw02xvTJ6lm
	LtQc/zVFHFPPM3mZsBPmgQrsnqBOSXEvfQNPnEcSkgoFzlkCorJAk8a6jbslhESGRuiCU75cbjL
	zkaMr+mrnayU4/DMINGT+MykOYBkWZfbGWE+tXovAHfXX0MzQ+GNV42D88XOPnInwG3iQ+nbJee
	0MdiSFewJlbZuTOPESXJ4J3
X-Received: by 2002:a05:6820:859a:10b0:71b:3f51:48 with SMTP id 006d021491bc7-71c2954dc63mr3168341eaf.3.1796894637025;
        Thu, 10 Dec 2026 01:23:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:05 -0700
Subject: [PATCH v11 06/11] serial: 8250_dw: derive RX trigger thresholds
 from the FIFO depth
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-6-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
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

DW_apb_uart uses receive thresholds of one byte, one quarter full,
one half full and two bytes below full. The generic 16550A table describes
these encodings only for a 16-byte FIFO. For example, the half-full setting
on a 64-byte DW FIFO is reported as eight bytes instead of 32, and a sysfs
request for 32 bytes selects the 62-byte encoding.

Build a per-port threshold table from the discovered FIFO depth in dwlib
and install receive-trigger callbacks for CPR-described FIFOs, including
LPSS ports. Keep the setup helper available to integrations which obtain
the depth without probing the optional DW registers. Validate that each
threshold is positive and representable before constructing the table.

Serialize FCR updates with termios and the port lock, acquire a runtime PM
reference before accessing the device, and propagate resume errors without
changing the shadow or hardware. Update only the trigger field so changing
the threshold preserves the FIFO contents.

Enable runtime PM before registering the platform port: registration
publishes rx_trig_bytes, and its first write must be able to acquire a
reference even before probe returns. Hold the UART active throughout
registration and disable runtime PM again if registration fails.

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 12 ++---
 drivers/tty/serial/8250/8250_dwlib.c | 87 ++++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |  2 +
 3 files changed, 96 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a20adb38e046..8ff10063c7ca 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -801,15 +801,17 @@ static int dw8250_probe(struct platform_device *pdev)
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
 
-	data->data.uport = serial8250_register_8250_port(up);
-	if (IS_ERR(data->data.uport))
-		return PTR_ERR(data->data.uport);
-
 	platform_set_drvdata(pdev, data);
 
+	/* Keep the port active while registration publishes its attributes. */
+	guard(pm_runtime_noresume)(dev);
 	pm_runtime_enable(dev);
 
-	return 0;
+	data->data.uport = serial8250_register_8250_port(up);
+	if (IS_ERR(data->data.uport))
+		pm_runtime_disable(dev);
+
+	return PTR_ERR_OR_ZERO(data->data.uport);
 }
 
 static void dw8250_remove(struct platform_device *pdev)
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 4a06dec6e263..6cfb7674ac11 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -1,18 +1,27 @@
 // SPDX-License-Identifier: GPL-2.0+
 /* Synopsys DesignWare 8250 library. */
 
+#include <linux/array_size.h>
 #include <linux/bitops.h>
 #include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/limits.h>
 #include <linux/math.h>
+#include <linux/mutex.h>
+#include <linux/pm_runtime.h>
 #include <linux/property.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
 
 #include "8250_dwlib.h"
 
+/* DesignWare FIFO-relative receive thresholds */
+#define DW_UART_RXTRIG_QUARTER_DIV	4
+#define DW_UART_RXTRIG_HALF_DIV		2
+#define DW_UART_RXTRIG_FULL_MARGIN	2
+
 /*
  * divisor = div(I) + div(F)
  * "I" means integer, "F" means fractional
@@ -208,11 +217,85 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
+/* The trigger is the masked FCR receive trigger field, in register position */
+static unsigned int dw8250_rxtrig_bytes(struct uart_port *p, unsigned int trigger)
+{
+	switch (trigger) {
+	case UART_FCR_TRIGGER_1:
+		return 1;
+	case UART_FCR_TRIGGER_4:
+		return p->fifosize / DW_UART_RXTRIG_QUARTER_DIV;
+	case UART_FCR_TRIGGER_8:
+		return p->fifosize / DW_UART_RXTRIG_HALF_DIV;
+	default:
+		return p->fifosize - DW_UART_RXTRIG_FULL_MARGIN;
+	}
+}
+
+static int dw8250_get_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
+
+	guard(uart_port_lock_irqsave)(p);
+
+	return pd->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
+}
+
+static int dw8250_set_rxtrig(struct uart_port *p, u16 bytes)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int fcr, ret;
+
+	fcr = serial8250_bytes_to_fcr(pd->rxtrig_bytes, bytes);
+	if (fcr < 0)
+		return fcr;
+
+	guard(mutex)(&p->state->port.mutex);
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED(p->dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
+
+	guard(uart_port_lock_irqsave)(p);
+
+	FIELD_MODIFY(UART_FCR_TRIGGER_MASK, &up->fcr, UART_FCR_R_TRIG_BITS(fcr));
+	/* Changing the trigger alone preserves the FIFO contents */
+	serial_port_out(p, UART_FCR, up->fcr);
+
+	return 0;
+}
+
+int dw8250_setup_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+
+	/* Each FIFO-relative threshold must be positive and fit in the table */
+	if (p->fifosize < DW_UART_RXTRIG_QUARTER_DIV ||
+	    p->fifosize - DW_UART_RXTRIG_FULL_MARGIN > U16_MAX)
+		return dev_err_probe(p->dev, -EINVAL,
+				     "invalid FIFO size %u\n", p->fifosize);
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(pd->rxtrig_bytes); i++) {
+		unsigned int trigger = FIELD_PREP(UART_FCR_TRIGGER_MASK, i);
+
+		pd->rxtrig_bytes[i] = dw8250_rxtrig_bytes(p, trigger);
+	}
+	p->get_rxtrig = dw8250_get_rxtrig;
+	p->set_rxtrig = dw8250_set_rxtrig;
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(dw8250_setup_rxtrig, "SERIAL_8250");
+
 int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
 	u32 reg, old_dlf;
+	int ret;
 
 	pd->hw_rs485_support = dw8250_detect_rs485_hw(p);
 	if (pd->hw_rs485_support) {
@@ -258,6 +341,10 @@ int dw8250_setup_port(struct uart_port *p)
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = DW_UART_CPR_FIFO_SIZE(reg);
 		up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT;
+
+		ret = dw8250_setup_rxtrig(p);
+		if (ret)
+			return ret;
 	}
 
 	if (reg & DW_UART_CPR_AFCE_MODE)
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 4d32651956ab..b896dd9bebb7 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -86,6 +86,7 @@ struct dw8250_port_data {
 	struct uart_8250_dma	dma;
 
 	/* Hardware configuration */
+	u16			rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	u32			cpr_value;
 	u8			dlf_size;
 
@@ -100,6 +101,7 @@ struct dw8250_port_data {
 unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud, unsigned int *frac);
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
+int dw8250_setup_rxtrig(struct uart_port *p);
 int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)

-- 
2.53.0

