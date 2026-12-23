Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996739;
	b=FnFZTZ0nob1b48kAAdeRFKFYCB5anxWN+DDJcxoXfCFvIk1zYK1zQl6QThHdMkvq9UTe
	 NmDZqgyLQXLj4tiJ6Cusop3P23og8zaZevXxE8eX3/DXPVngfjLuxFOnub7aFWrivTu2q
	 LXWzC0Fj8Afk9kwBzjzqMUuWdXqJCIMeHLzaZtWhgEF6JiBmJ6XPtGwCvlvIH2rDFzS2w
	 NiOBRIcase4OqAfhGU/zy+1LIIO7eqDkvsmqA4BQYIe+0i+RSQrnWnOdL45ZSVf7kLdOY
	 1g+y2UX2W+B/yh13Av9YUwaNxs4LG5Z85VGkTVMyx+EoaMntqpJf93d/7z02ibUaKEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ymUNPb0VcNHlezv/JeJIL+MbBXXI7y3tVehxCow9vBA=;
	b=Zhr+XEAtvqmO/JtMw+fFCu8EyhA2XXGLGA5M/7dozokKOpl5IIod9nlsSRrCBSWMXrI8
	 ybHx29mRXKreta+0BqmhKaRjWYJuc51RsGTD1vjVQlKSsbd0fbCGp8RGrgMNdSZCi9DRN
	 8PdYaR5I76G7o3F7zwmgbpXsUxCmbMjS3IVy45AEVRhECfZQ5ikP3f8SuredkLxKBF6Ad
	 sGx3NUCyMkfbYNok6K+8gk2+vGy4S8VegzFkqUXJtGIa6NSdqPkHGXk4+Pgkkuq91GoJz
	 pIhztCdvjr0GkGBCFBcAKu5IYFD+tSY29fTFGrOnwUXRli8aaj6irsoUDF8dbEIQtNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdwfDGxO;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501B5606A685
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 501B5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdwfDGxO
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-866530caba5so943220a34.1
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996738; x=1798601538; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ymUNPb0VcNHlezv/JeJIL+MbBXXI7y3tVehxCow9vBA=;
        b=FdwfDGxOTJavwqF1znc8Uu0DkQoZnRHm+GLh7WoaSAez1D9/ypPf1/Dxc1Cl1OeJ2D
         WpuLU6HIAEhC7pXbLi8j3oszPzjXvw5GJOfOVmAvzUiYsJwgB2qlsmSpr8NWTbT2bJTk
         /FrGVE8Xzmzt4+PA6m4Dq+6ooc9E1gl0wyZ7Nawuu9rHG6X3X2/5edMdP8N+5Tojt97B
         d1lbq4Dk6Gz+HYsSSVZsTUQQA2C5eie294AnqoGsdqE9DaScVdmbDs1lL4gVYyll+4mu
         meoVhYC4/Wqp64GBDrA935WG+E7JwD56MC8cbPnk8uTwDws0f+9HvixWz1BaHP0BgCmZ
         Mj6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996738; x=1798601538;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ymUNPb0VcNHlezv/JeJIL+MbBXXI7y3tVehxCow9vBA=;
        b=tTtn/YbAg5IQ7HFJcGnVeKNE3/fsAMycq6ouZCygEi0zPu5uCljXuHD9bOGlcYWCqw
         nciOfVr+9fUws732ZRjvv7549Nu5Pw18ppwFzUpVzb1L+0RLd+NszGn+BxeOC94aswH8
         YTtPs2mVFbB31J8rjvliCDpT9zlyMplkAI8185u53FOTI7HZR6t1olqVvmVWncGZf1u4
         UKp6zyp85i4rfO/QkQTEbKIFAnnLe/8H8d/Q9nG73dfzzxykAC7DIOMTfRg6ywqmg7ry
         vsmlfl/2laVP6t8EBMRhA4DTadf1SdupNY5jLPrwk3mFYMuTNdXZBQBhYw7F10fgwHcP
         hJJQ==
X-Gm-Message-State: AB4q+uFoJzlq7svlK9hxQ3qS4xumQm20VtdeZfYia3JIriRsqsCJ5n8X
	F4eTQ9oUCywrwqSiA0/hMrvwjj6mza6Qi4ldql2n3tVzQL6813IkU1xg
X-Gm-Gg: AZFdTZeEt9C2jXGarCIGZuddDcdr4v19Zc/ZFqKbuhklC/WByHPHMroIYAX+Ur2RWBq
	81+YMz4JJfyIsIwcQWWK3wM9KQ0/P+OuRrRL0J0xqy9g7gIkyQF+ORpUHdz16HurZjtgmmzTZb/
	PPTR1/zMeXs/eVx7EEJwlF9NHKHHlEKupM34J/ImRxiZ/t3+rHwLH899lB6Fa9jlC4Cyzl9vuJ0
	oDvD6/Gn5B3KcfDA/dxhneHjDOkbio3Q4YJOsNIZIlDTQcbcHN5B6scw9/tSibzPLPkHiap6sRN
	oQQmPvtMW27A8YUUrD7vQusk4nGkqOvAFHmkhE98c98+z+/u2zxrK2eQz4RlUc8PZ2ODUW+H8n9
	jlFdR5UnB0niFIbBM0pte3WPnrHmSBjrDazESFvLbty28WwDaOEYuxwsH2VUggotnAuqArUVy79
	8wNIYiglq4aSuoybiN66q5q5aR3NT9s00UMIGvaIWSqyHctOBqClmLbY9VXdVmpZeWoAlS+d0IF
	qhkYmbPuzUrZDAaioTaDg4Z97ncYfAiks0L2/6PG8AHNFgY4oinbe+iD3XslfhT6Q9SNiKTL1T/
	bWMnEM2tAgOjR4Ai0Yua50SIsFbX64fVfZNAMS69bxZaz3TTRyRljNg8OdTwB0K5p5Rl6oEFQkr
	o9nYETcfQRrztNZZZz/dn4+rKdh3gWwUYJiZ9E0rbpa/2KOoHGaoxn5NiP++HBH9qs4nPeu5h6G
	dGcUIW6rXz/MUaQSE5qAe78rNg7eHL3Uo3/JEMd3eBoch1xbQG++TjGKr09oBDh+Vq7yxW4zXK8
	eY4UNuYep6gqjedNr8iQ4qd
X-Received: by 2002:a05:6830:4ac2:b0:863:43a6:244c with SMTP id 46e09a7af769-86683febc53mr3150251a34.6.1797996738166;
        Tue, 22 Dec 2026 19:32:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:49 -0700
Subject: [PATCH v19 07/26] serial: atmel: serialize modem status and bound
 interrupt work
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-7-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev

When CTS changes during a write or termios update, calling
uart_handle_cts_change() without the port lock can restart TX using
stale flow-control state. In addition, unbounded PIO loops in the
Atmel interrupt handler can hold the port lock under sustained traffic.

Serialize modem status sampling and updates with the port lock across
interrupts and suspend. Drain the full cyclic DMA snapshot, bound RX
and TX PIO work per interrupt while keeping TXRDY enabled when the TX
budget runs out, and drop the lock to run each prepared SysRq.

Fixes: 9205218e491d ("tty/serial: atmel: re-integrate status check in irq handler")
Cc: Richard Genoud <richard.genoud@bootlin.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/atmel_serial.c | 94 +++++++++++++++++++--------------------
 1 file changed, 47 insertions(+), 47 deletions(-)

diff --git a/drivers/tty/serial/atmel_serial.c b/drivers/tty/serial/atmel_serial.c
index 3888e59cfda9..e90a23991e8f 100644
--- a/drivers/tty/serial/atmel_serial.c
+++ b/drivers/tty/serial/atmel_serial.c
@@ -37,6 +37,7 @@
 #include <asm/ioctls.h>
 
 #define PDC_BUFFER_SIZE		512
+#define ATMEL_PIO_BUDGET	256
 /* Revisit: We should calculate this based on the actual port settings */
 #define PDC_RX_TIMEOUT		(3 * 10)		/* 3 bytes */
 
@@ -162,7 +163,6 @@ struct atmel_uart_port {
 	bool			suspended;
 	unsigned int		pending;
 	unsigned int		pending_status;
-	spinlock_t		lock_suspended;
 
 	bool			hd_start_rx;	/* can start RX during half-duplex operation */
 
@@ -782,10 +782,11 @@ static void atmel_pdc_rxerr(struct uart_port *port, unsigned int status)
 static void atmel_rx_chars(struct uart_port *port)
 {
 	struct atmel_uart_port *atmel_port = to_atmel_uart_port(port);
+	unsigned int budget = ATMEL_PIO_BUDGET;
 	unsigned int status, ch;
 
 	status = atmel_uart_readl(port, ATMEL_US_CSR);
-	while (status & ATMEL_US_RXRDY) {
+	while ((status & ATMEL_US_RXRDY) && budget--) {
 		ch = atmel_uart_read_char(port);
 
 		/*
@@ -836,10 +837,10 @@ static void atmel_tx_chars(struct uart_port *port)
 	bool pending;
 	u8 ch;
 
-	pending = uart_port_tx(port, ch,
+	pending = uart_port_tx_limited(port, ch, ATMEL_PIO_BUDGET,
 		atmel_uart_readl(port, ATMEL_US_CSR) & ATMEL_US_TXRDY,
-		atmel_uart_write_char(port, ch));
-	if (pending) {
+		atmel_uart_write_char(port, ch), ({}));
+	if (pending && !uart_tx_stopped(port)) {
 		/* we still have characters to transmit, so we should continue
 		 * transmitting them when TX is ready, regardless of
 		 * mode or duplexity
@@ -849,7 +850,7 @@ static void atmel_tx_chars(struct uart_port *port)
 		/* Enable interrupts */
 		atmel_uart_writel(port, ATMEL_US_IER,
 				  atmel_port->tx_done_mask);
-	} else {
+	} else if (!pending) {
 		if (atmel_uart_is_half_duplex(port))
 			atmel_port->tx_done_mask &= ~ATMEL_US_TXRDY;
 	}
@@ -1120,10 +1121,6 @@ static void atmel_rx_from_dma(struct uart_port *port)
 		return;
 	}
 
-	/* CPU claims ownership of RX DMA buffer */
-	dma_sync_single_for_cpu(port->dev, atmel_port->rx_phys,
-				ATMEL_SERIAL_RX_SIZE, DMA_FROM_DEVICE);
-
 	/*
 	 * ring->head points to the end of data already written by the DMA.
 	 * ring->tail points to the beginning of data to be read by the
@@ -1133,6 +1130,13 @@ static void atmel_rx_from_dma(struct uart_port *port)
 	 */
 	ring->head = ATMEL_SERIAL_RX_SIZE - state.residue;
 	BUG_ON(ring->head > ATMEL_SERIAL_RX_SIZE);
+	if (ring->head == ring->tail)
+		goto rearm;
+
+	/* CPU claims ownership of RX DMA buffer only when data is available. */
+	dma_sync_single_for_cpu(port->dev, atmel_port->rx_phys,
+				ATMEL_SERIAL_RX_SIZE, DMA_FROM_DEVICE);
+
 	/*
 	 * At this point ring->head may point to the first byte right after the
 	 * last byte of the dma buffer:
@@ -1145,23 +1149,16 @@ static void atmel_rx_from_dma(struct uart_port *port)
 	 * where head is lower than tail. In such a case, we first read from
 	 * tail to the end of the buffer then reset tail.
 	 */
-	if (ring->head < ring->tail) {
-		count = ATMEL_SERIAL_RX_SIZE - ring->tail;
-
-		tty_insert_flip_string(tport, ring->buf + ring->tail, count);
-		ring->tail = 0;
-		port->icount.rx += count;
-	}
-
-	/* Finally we read data from tail to head */
-	if (ring->tail < ring->head) {
-		count = ring->head - ring->tail;
-
+	while (ring->head != ring->tail) {
+		count = ring->head < ring->tail ? ATMEL_SERIAL_RX_SIZE : ring->head;
+		count -= ring->tail;
 		tty_insert_flip_string(tport, ring->buf + ring->tail, count);
-		/* Wrap ring->head if needed */
-		if (ring->head >= ATMEL_SERIAL_RX_SIZE)
-			ring->head = 0;
-		ring->tail = ring->head;
+		ring->tail += count;
+		if (ring->tail == ATMEL_SERIAL_RX_SIZE) {
+			ring->tail = 0;
+			if (ring->head == ATMEL_SERIAL_RX_SIZE)
+				ring->head = 0;
+		}
 		port->icount.rx += count;
 	}
 
@@ -1171,6 +1168,7 @@ static void atmel_rx_from_dma(struct uart_port *port)
 
 	tty_flip_buffer_push(tport);
 
+rearm:
 	atmel_uart_writel(port, ATMEL_US_IER, ATMEL_US_TIMEOUT);
 }
 
@@ -1396,8 +1394,8 @@ static irqreturn_t atmel_interrupt(int irq, void *dev_id)
 	struct atmel_uart_port *atmel_port = to_atmel_uart_port(port);
 	unsigned int status, pending, mask, pass_counter = 0;
 
-	spin_lock(&atmel_port->lock_suspended);
-
+	/* Reading CSR clears modem change bits, so sample only under the lock. */
+	guard(uart_port_lock)(port);
 	do {
 		status = atmel_uart_readl(port, ATMEL_US_CSR);
 		mask = atmel_uart_readl(port, ATMEL_US_IMR);
@@ -1410,16 +1408,17 @@ static irqreturn_t atmel_interrupt(int irq, void *dev_id)
 			atmel_port->pending_status = status;
 			atmel_uart_writel(port, ATMEL_US_IDR, mask);
 			pm_system_wakeup();
-			break;
+			return IRQ_HANDLED;
 		}
 
 		atmel_handle_receive(port, pending);
 		atmel_handle_status(port, pending, status);
 		atmel_handle_transmit(port, pending);
+		/* RXRDY is level triggered. Leave any further bytes for the next IRQ. */
+		if (pending & ATMEL_US_RXRDY)
+			return IRQ_HANDLED;
 	} while (pass_counter++ < ATMEL_ISR_PASS_LIMIT);
 
-	spin_unlock(&atmel_port->lock_suspended);
-
 	return pass_counter ? IRQ_HANDLED : IRQ_NONE;
 }
 
@@ -1505,10 +1504,11 @@ static void atmel_rx_from_ring(struct uart_port *port)
 {
 	struct atmel_uart_port *atmel_port = to_atmel_uart_port(port);
 	struct circ_buf *ring = &atmel_port->rx_ring;
+	unsigned int budget = ATMEL_PIO_BUDGET;
 	unsigned int status;
 	u8 flg;
 
-	while (ring->head != ring->tail) {
+	while (budget-- && ring->head != ring->tail) {
 		struct atmel_uart_char c;
 
 		/* Make sure c is loaded after head. */
@@ -1553,14 +1553,16 @@ static void atmel_rx_from_ring(struct uart_port *port)
 				flg = TTY_FRAME;
 		}
 
-
-		if (uart_handle_sysrq_char(port, c.ch))
-			continue;
+		/* Unlock and dispatch before preparing another command. */
+		if (uart_prepare_sysrq_char(port, c.ch))
+			break;
 
 		uart_insert_char(port, status, ATMEL_US_OVRE, c.ch, flg);
 	}
 
 	tty_flip_buffer_push(&port->state->port);
+	if (ring->head != ring->tail)
+		atmel_tasklet_schedule(atmel_port, &atmel_port->tasklet_rx);
 }
 
 static void atmel_release_rx_pdc(struct uart_port *port)
@@ -1585,6 +1587,7 @@ static void atmel_rx_from_pdc(struct uart_port *port)
 	struct tty_port *tport = &port->state->port;
 	struct atmel_dma_buffer *pdc;
 	int rx_idx = atmel_port->pdc_rx_idx;
+	unsigned int budget = ARRAY_SIZE(atmel_port->pdc_rx);
 	unsigned int head;
 	unsigned int tail;
 	unsigned int count;
@@ -1643,10 +1646,12 @@ static void atmel_rx_from_pdc(struct uart_port *port)
 			rx_idx = !rx_idx;
 			atmel_port->pdc_rx_idx = rx_idx;
 		}
-	} while (head >= pdc->dma_size);
+	} while (head >= pdc->dma_size && --budget);
 
 	tty_flip_buffer_push(tport);
 
+	if (!budget)
+		atmel_tasklet_schedule(atmel_port, &atmel_port->tasklet_rx);
 	atmel_uart_writel(port, ATMEL_US_IER,
 			  ATMEL_US_ENDRX | ATMEL_US_TIMEOUT);
 }
@@ -1700,10 +1705,8 @@ static void atmel_tasklet_rx_func(struct tasklet_struct *t)
 							  tasklet_rx);
 	struct uart_port *port = &atmel_port->uart;
 
-	/* The interrupt handler does not take the lock */
-	uart_port_lock(port);
+	guard(uart_port_lock_check_sysrq_irqsave)(port);
 	atmel_port->schedule_rx(port);
-	uart_port_unlock(port);
 }
 
 static void atmel_tasklet_tx_func(struct tasklet_struct *t)
@@ -1712,10 +1715,8 @@ static void atmel_tasklet_tx_func(struct tasklet_struct *t)
 							  tasklet_tx);
 	struct uart_port *port = &atmel_port->uart;
 
-	/* The interrupt handler does not take the lock */
-	uart_port_lock(port);
+	guard(uart_port_lock_irqsave)(port);
 	atmel_port->schedule_tx(port);
-	uart_port_unlock(port);
 }
 
 static void atmel_init_property(struct atmel_uart_port *atmel_port,
@@ -2750,9 +2751,9 @@ static int atmel_serial_suspend(struct device *dev)
 	if (atmel_serial_clk_will_stop()) {
 		unsigned long flags;
 
-		spin_lock_irqsave(&atmel_port->lock_suspended, flags);
+		uart_port_lock_irqsave(port, &flags);
 		atmel_port->suspended = true;
-		spin_unlock_irqrestore(&atmel_port->lock_suspended, flags);
+		uart_port_unlock_irqrestore(port, flags);
 		device_set_wakeup_enable(dev, 0);
 	}
 
@@ -2786,7 +2787,7 @@ static int atmel_serial_resume(struct device *dev)
 		atmel_start_rx(port);
 	}
 
-	spin_lock_irqsave(&atmel_port->lock_suspended, flags);
+	uart_port_lock_irqsave(port, &flags);
 	if (atmel_port->pending) {
 		atmel_handle_receive(port, atmel_port->pending);
 		atmel_handle_status(port, atmel_port->pending,
@@ -2795,7 +2796,7 @@ static int atmel_serial_resume(struct device *dev)
 		atmel_port->pending = 0;
 	}
 	atmel_port->suspended = false;
-	spin_unlock_irqrestore(&atmel_port->lock_suspended, flags);
+	uart_port_unlock_irqrestore(port, flags);
 
 	uart_resume_port(&atmel_uart, port);
 	device_set_wakeup_enable(dev, atmel_port->may_wakeup);
@@ -2888,7 +2889,6 @@ static int atmel_serial_probe(struct platform_device *pdev)
 	atmel_serial_probe_fifos(atmel_port, pdev);
 
 	atomic_set(&atmel_port->tasklet_shutdown, 0);
-	spin_lock_init(&atmel_port->lock_suspended);
 
 	atmel_port->clk = devm_clk_get(&pdev->dev, "usart");
 	if (IS_ERR(atmel_port->clk)) {

-- 
2.53.0

