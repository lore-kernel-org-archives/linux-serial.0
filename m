Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012847;
	b=tAtpqHJzySk1qgRAw0rqbuyx8QaFCAzIO5vordLZtz9RsQ2NqRF9OBK2RAW0Tq+nU/+W
	 NH7qB5v/ZU1/TUM78YMLwFFceBFm7BGZSy3lvIFaQ/XGHKpxVfGtI+8Ds0994yrhmedjE
	 JKPwSWfFRmZkvvwPNMbKB7Qbt0RZ28BM6JzBl1R9GZ2PGqCDgeI6Dt1w4v61/RzrZXU67
	 OwKdx20av8dtOQqjtvEinaAEBdPdcREN14GuJsEjBGvzDPlJeadCL9ISL98ulbAO0B4ce
	 aT1Rp/4WmOD4UUaQhmMffZnFjnk5DNmfNGWh/i9Qc2COb70HooQu+Rr75PmAJOQ8A0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kYtvA0zV0wGEvORxeCSWL9wcogp813RrwR6pTMMe0s4=;
	b=p0qO/WDzHgfTcrlAYds6+6yE9dlAMuHlk+q+dZFeTIFNa9EmNNt/BFHwPsBN5DvUuPh9
	 rgScuZJa7HAja9jQ8quuoEGmEJDfRNaP/RpSeJsm+jRrlJ4PcGw5whO1ILIEYgGKvw/m7
	 cfVnf3o4xueWZnyUBXSQjuO82Tp2a4s3ZT2mxg9lNjWfuam3/dWUlhqpTwgl8cmNxk/q1
	 xrAx4Z5r46zUmuDBn8+/PJu2FjuTPip2RHWNgBLVRNvdhBqWS3FedfZcdv9QulfL9jAak
	 ttpCriDDByuejdmWCTuYTvLWp9vRXDJKTMKDT54hA7BuE85kctBYQpfwHbeALuvu37w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSoOIRFl;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86FE60A2608
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 18:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D86FE60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSoOIRFl
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8629ef48703so653783a34.3
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 10:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012846; x=1797617646; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kYtvA0zV0wGEvORxeCSWL9wcogp813RrwR6pTMMe0s4=;
        b=SSoOIRFlnWHn51hH2DTGyHICfUpucsIKONuJDulrqEm4GbzF8kNdJDuR+Ia1NdRlnh
         NVLbJm0aqvw/Jc2SVE+dMnMrqLZ/gneOmk4c13sQvUu9VbzKp5I6CqhR1dAhcOI7klAq
         pEz6X7qobUxO6v66uZZpPjJSK5DtskC692bBMSO24vBK00ynZgwNjUDHlVsgLtdSKuPd
         WxNJ+yzuEu/21Zya6qcr9EhsOTWA/3CMK6jm0WUFVUv2iG9y2QrXFAikWEV3rqT24lk6
         FgmMLNSatpjgwNuNkrmQcdUxdeh3PJCzO/3BelpLl7yOjLOnik2/ifdc8+EnJyzHsXrQ
         LcYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012846; x=1797617646;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kYtvA0zV0wGEvORxeCSWL9wcogp813RrwR6pTMMe0s4=;
        b=ZNdD7VhnoI2+xqxivSb3jQQBxV/pUwe4d7DZlanLzbUCMIveUQNTRjBLzWwPnFSBpN
         uqRI0nOtHmUeekX3QMJZAp7Ay5kKSYH7fpnkV0HllYeojWkNMRUV6+AjSwNdK0JRx422
         TQq/Yb7W3piPW7ieRzFaKtDdDH6czOsR+bEIBPtQTtW/00iLqQMxwaExe+4Gq+1wLXrv
         S7F6cszL2obFqAg++Dv4vx/22aVYSHoUmDEwSnwM6a0zQ7PQgN2TNwPEltvgkfIA+FRZ
         2G//JPX9VyblsqL1N4nFYiE/VqrZYNyIjRRdKtI6uXDLN+Yd6jibbHMrir5zsXHvsxux
         mTdg==
X-Forwarded-Encrypted: i=1; AL+hErHw9FBO1qwYPMC9d0GF9tDizaZyXiawb8uTAdavTAN7jBMI+7bvxThikAW0mGaCpaA94/3P9RUmLD+MuJE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dP7y634GyvDsrb6Co4N+3aMf760c738Bk3KiuDMuf15cgDsJt
	bmFbyjs4u6ZR5AkAsxaZ+ntiUFLrbPQ35A2LPE86bNFNofhONUqMipSh
X-Gm-Gg: AZFdTZfZVBQuWq5sTQnQOAijkxw5edntR4TXGf+yALvkJRsakQxAsVFxoGvZZkya0vf
	vzGUxzOMvMhOrK97GYaAKpMNRJ2S9OtArof/CD6OiaClnU/47dF9KYrBTUdLqS4kUzoNtp4mExg
	XFnr1p2nktCoiqM+r3KcfU+BCTh8rj16TMwfpKjvmsSXfaZhIElGjJTOlXBV4KxnokwTymuCl3Z
	j+TgjrpVfJvd3JGCEeLVR25hlXlR/qawAoJ49nX9r1d33KJpWdGwr36g7AfdqtT55m9QO3C7X2e
	KPlbIoJ9c47zhxrAsbkEsp1Vstq3VDjuZUnaasP63/Bof/K8mrlIYJpZCSBzOt48hTS8QrBg+EJ
	XSZCUawy83gNuCRjrQGQE5pdyk/3oNieBPjj+MTVMWWBCoJ/CA4tF10wcAMMzn0Bd48XcWnNT8m
	sW2LVW0WubvK6hsb0sORB2h8FkrY1g8PEvu0qK+hu6Ntu2zTMxWa0QDrsPHEIiWSZaZu7HbDZ6E
	w2cPTZqsGY9Zu2fSYdVoyEa1Y5VDtR+copb/kZWXycPt1iT7Mf0ONyl/JzJvCZiY5Vp3/ZtgJsJ
	HtSSdypYNSFc0iNL+nri/7dwWBwfqe0vmlNlZ9tc30T68gsHeFdcCVYvoS/Wi/VHWRpKXmXPLvZ
	OJKlaaDrnqZTiyFtWAN3pbCgc5pFoVZgG85jPR2I/wwiW5dFsAoo09qf4jFKboDl+UVD9JKQNWg
	ndP5wgjqeKk8j/DAh/yp8lqkN+jl0nLgE518QqmgskYM6I1SuzXQ9FrHYd6scvmulzpbbaDe2KI
	Wg=
X-Received: by 2002:a05:6830:25c1:b0:829:79df:f84a with SMTP id 46e09a7af769-8645beda456mr4369831a34.10.1797012845705;
        Fri, 11 Dec 2026 10:14:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:57 -0700
Subject: [PATCH v12 06/11] serial: 8250_dw: derive RX trigger thresholds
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-6-baf5da5c300f@gmail.com>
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

Check the current port type under the tty-port mutex: reconfiguration can
release the port while rx_trig_bytes is still present. Reject writes to
a PORT_UNKNOWN port before acquiring runtime PM or changing the FCR.
Serialize the register update with termios and propagate resume errors
without changing the shadow or hardware. Update only the trigger field
so changing the threshold preserves the FIFO contents.

Enable runtime PM before registering the platform port: registration
publishes rx_trig_bytes, and its first write must be able to acquire a
reference even before probe returns. Hold the UART active throughout
registration and disable runtime PM again if registration fails.

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 12 +++--
 drivers/tty/serial/8250/8250_dwlib.c | 90 ++++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |  2 +
 3 files changed, 99 insertions(+), 5 deletions(-)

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
index 4a06dec6e263..c7dee5e86213 100644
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
@@ -208,11 +217,88 @@ static const struct serial_rs485 dw8250_rs485_supported = {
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
+	if (p->type == PORT_UNKNOWN)
+		return -EOPNOTSUPP;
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
@@ -258,6 +344,10 @@ int dw8250_setup_port(struct uart_port *p)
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

