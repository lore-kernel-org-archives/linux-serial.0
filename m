Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752586;
	b=F1rDIkHvTBWW4eO3KwDOPxpXOOwPDF2mcz9ucyU7v2PnluXmWK62pJBxlU0QcDpkyEsn
	 7QDX6QUc3VJRvzvILD621o7XRjxOE3GnkBommBXJks8Bq3um/UPzV246j4/TIsxzzU79N
	 19nNqaaAb4mwuWBof4gpNlorZOUezmxSdXYQJNvKQgnboeHScI439ZXjgevIJ2et96Z4Q
	 wlfHxNA5bKa9zGyAcyIIAqxZeldNELiWpuzLsBktsRW2nRxzwqjfYpYQJmz3j0rflQlAF
	 kJsDiv/xeJfpNQy8kvvPzWBIIR/Ayy02lXSe2uZyyDDGQTJzVJNgIX/9jx2cQRnG+Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jEut2o9GOGMFEW4rYwrCh+1yZ78ixOLn5Lsvcjm9Fbw=;
	b=LytRLAqtLCEueScommKQYYjDYehquGTl96w7Pbeojfailk91d/mdSm0tbu9D72h80U02
	 3vjLSME59tludits9XNA71GYMu+XdN6gs4hUHl2B18qMh1FKcwgiaZC6PRjWyIOMl0p3A
	 Pot3Oo/B0WYIgOodgeT+VfNj2vVT5MviVA0phKrvNhvhqAT9CLWSX+jOnL3EkH3B4oKWT
	 AZ5dglTxuyM6mSEp8gGzO/m39+IqWNWp7+8beuI+2RhTv+DURZom/sdzvtpEPcnK5QOGV
	 ogN7twize8cl6VZADXyzVbUGpFdLAxOSyePiSI2/s8RJE0cGfHDfAg3mlS68GZs5ylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJN1yV9o;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8266E60A2606
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 17:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8266E60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJN1yV9o
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-702dedeb70dso1066eaf.1
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 09:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752585; x=1797357385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jEut2o9GOGMFEW4rYwrCh+1yZ78ixOLn5Lsvcjm9Fbw=;
        b=HJN1yV9og/VYKVbrP7e1AZEnzeMg4WrQeRWDoWUIv36+Ig025lKi25Kmv31u4Vnos7
         +hXFrEwSY6z9+FQ573jLpPyTIKnrhOW9z9ygjYCoreHsx8rcToxuctaz4GWLmSVHtsm9
         /sKR/tYnR8Qyqz6iE4b79ILxGb8DMycI0H1XC+mm8cuJgKd+d9iVzvrrPeCip9+vauy/
         /oScEKOVLpWc3fgnl1Q7hiR0gpm47Ztr4QDkCxmsgSShErs1JhUBmXdpaL7cARpBsi+K
         A3nwpbrUBcJyN+193PBZwc0LCCKtNqTLP107V5z3aGtHqPXZdNrYP+2m5kdu10ier5nI
         aCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752585; x=1797357385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEut2o9GOGMFEW4rYwrCh+1yZ78ixOLn5Lsvcjm9Fbw=;
        b=eXDR9H2iENNF2DJJJRJDwFA4Fv6Om9eIgT4lwbF9QartlRmCjOmdFcyqRYhxRSghWN
         kYReRtyCRRjWItn56kNUyWiu4Uo8nQuahf0G+aTZk3hrq8xL4qxDFCV6fNCtV/AbLJxa
         Zh3WwF6eWItZgAUWEv9+IzocqsFWeRIuUmmpBknqnr+jBQ8whHThM0kV5Twch6pCaNrL
         y5Icvq3j+OR/WSWhh44RSDyT3pLiGKdvamrvkF6CabBs7EOrp0TPsb/a9bleDPoZPhRc
         sAhVs+dMUxnaN7LcKtZwVq7Li/7fGuh7obQJYaVd6cUqb9VeA1RZjcrWPP0Sb8BsSz1g
         1Uew==
X-Forwarded-Encrypted: i=1; AL+hErGByrNLZG8Lb9rcha+L9V7z/34AkSHNp5S6q9NpFI2LQEIWMcgK1QtA/L8+X270SJkeoP0XSUtZxdE9P64=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z8yCPnOOQTAEDFN70iAW7lmmNqUl2sXWBEGpTLiVcJx0DC2yn
	VICsTIOxih+d+7dUD7hxSQaHJwKwM0mGHhcBU0CLR2Abb272OKTA+o3z2XpzLz0hDc4=
X-Gm-Gg: AZFdTZdkOkqcbNW32pMjg3GmTVLiWnoZ3PJSiGsYm06Mgz9K+GB+YxnTnVcYHG++AJL
	+ug43FM6C/ZNHsBI4hAp2qq1h6lD3Vw2ejMUsy8iW2GgSlm1kPETBzcDHWuIOhfl7u0Xr2mxFL+
	G8Rk0nNPOooKHVVPktXrKOcZCrEdN+sqcSSdXtC5l3Y1Yj5y+cYpCDI7BZfsUofCJ0P8nO3xQMr
	+K5t23tIOsDlcyb1Ok16M4k7s6NSzcWD/89Qm0ncRhCJzM7qCKykpc5y6Dba6q/ie7pMlxEkZuK
	1JX6Lq+ylpRaGPO/Cme4DfQQMx3J0oQ6FBPhzw7rIbP4rYPpuO7KikPBKIN6GPa9hwMhPdH/8hI
	UZOyNWVjvkrhnJbVvO9dJUdEdz1cyulWPMr2LzDgQhTkhQJNg/yeDs01MF84kwWItseitUnEwyF
	6E/pG7IwpT3WwMGuXKdYwRsuVKZEuG3eKezhd+We7XKuB15APdniRz6ao27EErcETvIADVDU9E2
	8qn4Qei5ZjPi250eYBeEcnblWjjtgYoVyOV76JE+S9r4k+KEa/WYfGhLKuUAOUpL5h4O/16eE2H
	nbc61BH1MdclzoaF23vsMYofK88kukBmtIqD7nz8We2byH4OzYoTOq4xpoZYQPA+tMwPYpj+7F9
	0OZvBXSzZ7uxBiTFUP3d8TbaEOsz1RaSSV4TthfQXoSuEx5wy6pPrRoGszs7/gO+FosyAtpSNH8
	68ghtfRkw2ioNl6UW6e9Q2YmaEqpxA+KDFBu1iYjo6xO+N7gxJefHUm50=
X-Received: by 2002:a05:6820:83d1:20b0:71b:7fd0:cb39 with SMTP id 006d021491bc7-71c29b89bb8mr201562eaf.17.1796752585365;
        Tue, 08 Dec 2026 09:56:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:11 -0700
Subject: [PATCH 5/7] serial: 8250: transmit complete frames with DMA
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
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-5-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

FIFO prefill limits framed transmission to the FIFO depth. DMA-capable
ports can preserve the same no-refill guarantee for larger frames when one
DMA transaction covers the complete transfer.

Allocate a dedicated coherent frame buffer when a front end opts in to
framed transmission and generic 8250 DMA starts successfully. Do not use
the ordinary TTY transmit ring because writers may fill it while a framed
message owns the hardware.

Submit each frame with one dmaengine_prep_slave_single() descriptor. Its
completion callback only retires the DMA state; it cannot advance or
restart ordinary output. Do not report TEMT while that transfer remains
active.

DMAengine does not expose when the first byte reaches the UART after
issue_pending(). Leave the frame-start reference unset on this path, so
serial core conservatively measures minimum intervals from observed TEMT
instead of allowing DMA setup latency to shorten them.

Raise the runtime frame limit to the smaller of UART_XMIT_SIZE and the DMA
segment limit, and restore the FIFO/PIO limit when DMA is released. Frames
which the DMA buffer cannot take, including every frame when the optional
allocation fails, still use the FIFO-sized PIO path.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 13 +++++
 drivers/tty/serial/8250/8250_dma.c  | 95 ++++++++++++++++++++++++++++++++++++-
 drivers/tty/serial/8250/8250_port.c | 10 +++-
 3 files changed, 115 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..91098e891c7f 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -39,14 +39,18 @@ struct uart_8250_dma {
 	/* DMA address of the buffer in memory */
 	dma_addr_t		rx_addr;
 	dma_addr_t		tx_addr;
+	dma_addr_t		framed_tx_addr;
 
 	dma_cookie_t		rx_cookie;
 	dma_cookie_t		tx_cookie;
 
 	void			*rx_buf;
+	void			*framed_tx_buf;
 
 	size_t			rx_size;
 	size_t			tx_size;
+	size_t			framed_tx_size;
+	unsigned int		framed_tx_pio_max;
 
 	unsigned char		tx_running;
 	unsigned char		tx_err;
@@ -366,6 +370,8 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
+int serial8250_tx_dma_frame(struct uart_8250_port *p, const u8 *buf,
+			    size_t len, ktime_t *start);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
@@ -419,6 +425,13 @@ static inline int serial8250_tx_dma(struct uart_8250_port *p)
 {
 	return -1;
 }
+
+static inline int serial8250_tx_dma_frame(struct uart_8250_port *p,
+					  const u8 *buf, size_t len,
+					  ktime_t *start)
+{
+	return -EOPNOTSUPP;
+}
 static inline void serial8250_tx_dma_flush(struct uart_8250_port *p) { }
 static inline int serial8250_rx_dma(struct uart_8250_port *p)
 {
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..9b652a63943d 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -4,13 +4,26 @@
  *
  * Copyright (C) 2013 Intel Corporation
  */
+#include <linux/dma-mapping.h>
+#include <linux/serial_reg.h>
+#include <linux/string.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
-#include <linux/serial_reg.h>
-#include <linux/dma-mapping.h>
 
 #include "8250.h"
 
+static void __dma_tx_frame_complete(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+	unsigned long flags;
+
+	uart_port_lock_irqsave(&p->port, &flags);
+	dma->tx_size = 0;
+	dma->tx_running = 0;
+	uart_port_unlock_irqrestore(&p->port, flags);
+}
+
 static void __dma_tx_complete(void *param)
 {
 	struct uart_8250_port	*p = param;
@@ -149,6 +162,54 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	return ret;
 }
 
+int serial8250_tx_dma_frame(struct uart_8250_port *p, const u8 *buf,
+			    size_t len, ktime_t *start)
+{
+	struct uart_8250_dma *dma = p->dma;
+	struct dma_async_tx_descriptor *desc;
+	dma_cookie_t cookie;
+
+	lockdep_assert_held_once(&p->port.lock);
+
+	if (!dma || !dma->txchan || !dma->framed_tx_buf ||
+	    len > dma->framed_tx_size)
+		return -EOPNOTSUPP;
+	if (dma->tx_running)
+		return -EBUSY;
+
+	memcpy(dma->framed_tx_buf, buf, len);
+	dma->tx_size = len;
+	serial8250_do_prepare_tx_dma(p);
+
+	/* One descriptor owns the complete frame; no callback refills it. */
+	desc = dmaengine_prep_slave_single(dma->txchan, dma->framed_tx_addr,
+					   len, DMA_MEM_TO_DEV,
+					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
+	if (!desc)
+		goto err;
+
+	desc->callback = __dma_tx_frame_complete;
+	desc->callback_param = p;
+	cookie = dmaengine_submit(desc);
+	if (dma_submit_error(cookie))
+		goto err;
+
+	dma->tx_cookie = cookie;
+	dma->tx_running = 1;
+	dma->tx_err = 0;
+	p->port.icount.tx += len;
+	dma_async_issue_pending(dma->txchan);
+	/* DMAengine does not report when the first byte reaches the UART. */
+	*start = 0;
+
+	return 0;
+
+err:
+	dma->tx_size = 0;
+	dma->tx_err = 1;
+	return -EBUSY;
+}
+
 void serial8250_tx_dma_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
@@ -308,6 +369,27 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	/*
+	 * Ordinary writers may fill xmit_fifo while a framed message owns the
+	 * transmitter, so a framed DMA transfer cannot borrow the xmit buffer.
+	 * Allocate independent storage only for front ends which opted in to
+	 * framed transmission. Failure leaves their FIFO-sized PIO path intact.
+	 */
+	if (p->port.framed_tx_max) {
+		size_t size = min_t(size_t, UART_XMIT_SIZE,
+				    dma_get_max_seg_size(tx_dev));
+
+		dma->framed_tx_buf = dma_alloc_coherent(tx_dev, size,
+							&dma->framed_tx_addr,
+							GFP_KERNEL);
+		if (dma->framed_tx_buf) {
+			dma->framed_tx_size = size;
+			dma->framed_tx_pio_max = p->port.framed_tx_max;
+			p->port.framed_tx_max =
+				max_t(unsigned int, p->port.framed_tx_max, size);
+		}
+	}
+
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
@@ -336,6 +418,15 @@ void serial8250_release_dma(struct uart_8250_port *p)
 
 	/* Release TX resources */
 	dmaengine_terminate_sync(dma->txchan);
+	if (dma->framed_tx_buf) {
+		p->port.framed_tx_max = dma->framed_tx_pio_max;
+		dma_free_coherent(dmaengine_get_dma_device(dma->txchan),
+				  dma->framed_tx_size, dma->framed_tx_buf,
+				  dma->framed_tx_addr);
+		dma->framed_tx_buf = NULL;
+		dma->framed_tx_size = 0;
+		dma->framed_tx_pio_max = 0;
+	}
 	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 0f7b0637d4b9..058042893d53 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1914,6 +1914,7 @@ static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
 	struct uart_8250_port *up = up_to_u8250p(port);
 	u16 lsr;
 	size_t i;
+	int ret;
 
 	lockdep_assert_held_once(&port->lock);
 
@@ -1924,7 +1925,7 @@ static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
 	    (up->bugs & UART_BUG_TXRACE) ||
 	    (up->lcr & UART_LCR_SBC))
 		return -EOPNOTSUPP;
-	if (!len || len > port->framed_tx_max || len > up->tx_loadsz)
+	if (!len || len > port->framed_tx_max)
 		return -EMSGSIZE;
 	/* A configured TX DMA channel is safe only after its transfer drains. */
 	if (serial8250_tx_dma_running(up) || port->x_char)
@@ -1938,6 +1939,13 @@ static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
 	if (!uart_lsr_tx_empty(lsr))
 		return -EBUSY;
 
+	/* Prefer DMA; frames that it cannot take are written to the FIFO. */
+	ret = serial8250_tx_dma_frame(up, buf, len, start);
+	if (ret != -EOPNOTSUPP)
+		return ret;
+	if (len > up->tx_loadsz)
+		return -EMSGSIZE;
+
 	serial_out(up, UART_TX, buf[0]);
 	*start = ktime_get();
 	for (i = 1; i < len; i++)

-- 
2.53.0

