Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400232;
	b=FKwkcbHInIgRlOovs0JSy+pGik5R3i2TM7qI9bPCOYDJOKkw7FxeSE2nqlMmBGg+xrE1
	 rCGiSkLsEQKVbUGcb+Qv4N0gRUF6Hyycy0qCZoJLHRUycJmu7i7Kp9csNKrJalU6wk58+
	 9uViVTqiBDtkXOSaEZuhruC15hMZZz2TdO52lRev4lJhVD2fbuVbCm5FFdzCQyegb7Ipb
	 2NNrs+U66M88+4dbNZL+s/ypvW4MiSTuZrNdSxn7tj4B77Ci4jHAGx8Z0rVhd4/5jyTmW
	 ZVAergB+Imj71zhXqzf5M+GJgmFwewpED1PL0MeesSEsTxYwyAc8u19AgRoVvqrW5bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=VQLdybSH25Jdx9l6O3WxL9H1xw7s8TPA8KbcQNSLGro=;
	b=MCp6P8Yosv8n47Pw1dfSh1I4RwX4L3JzNftisow/GMYI0HdmTyOOFgiQ6L6phzIgmitv
	 4wY39VjQyp7ssMjx3QLMS1EcRISrjfAGM9F2ANvNu38QnxOJSokAvUryYlb1/JSSMGAjb
	 iUzEajj5bXxNGABErQOZFTqLPx/tBb6JHNhDr32eRoWDxWyYUZjErFYieRZNZAGuI8lwD
	 mzAD9x6qNwj4ntpgM9rAHMEnUI75yNIXmFnf3kwYg1zp+NNzsfmC+FEBXL6yHmqX+FBAI
	 /4arVTcfrdvOQTbHConP71pv9+TrsefXOHtRRX3P5VRxxSMg740kbwvwSbUeGWyYozA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eppaizx0;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A44606A692
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 05:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A44606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eppaizx0
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4af81963f35so936284b6e.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 21:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400231; x=1798005031; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VQLdybSH25Jdx9l6O3WxL9H1xw7s8TPA8KbcQNSLGro=;
        b=Eppaizx0jHaUYryYKQOXZOHp5xvdduwHO0m0yXIKvKcxXfopmMJ9JrNs720dRnSHow
         ml3PAs+yRaa5OVMSrvNYRoQNeurO0/JAsgOY8SenU5awJ+MVKtdgx7xH6TtTRh5iyfIB
         xUfMYoBnXhoxDUSJGRxktquODBva1OsoOHJGGMpVoWOo6v0d0Y7Dhoue1aQGqSCSRlSm
         RHizMyqQx/BAvVm2Y1MQT5C4te/qASBhAwqo1Y8dCKC/9ZD327TX1IKT6FAg3TAltj+M
         HssbaewZvsdpReLQcGryX1VlmoKfCeRW2LF+3M6fPaCXeA9/08PzvJpSM4zxYmbGQvwO
         FBoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400231; x=1798005031;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VQLdybSH25Jdx9l6O3WxL9H1xw7s8TPA8KbcQNSLGro=;
        b=pkXAW5a+5pX8RlRaTkAkOec+mKXBkQ1IoXfX/HC7e//iIlTCrKMPk2l8VvyJsTH7Ob
         VKRqsSUpHZfA/FBH5ZIg9JTfuXBwZCUv/F/3qIWt7A+uQBhhS3T/Rq4wfqfC3zHRN3mL
         HA5SgCg2yqh295puDJhgAWTGgpft44izieto4dkW51HPzbm0biWIb4tR9kJXCTScT26t
         ZQDxMqQBvQjT8pYApsbXCN76Xd6XmY//Dc10VNprrKBMVfZr3zUWPGGsHQSIUMUbR2OM
         G/9HB6Fu6NxbchAEU7A3lvLYF6A/VNbOTXfKtXLjmYJi1ZQ/g2BDSeXTDOPUaXIhVNxB
         83Dw==
X-Forwarded-Encrypted: i=1; AL+hErHfs9VCa/s7Cj3FcuJDVD1n8Rca83k9hFFPPQ86spoQRhRfHYEwvuD/WFFCgCUm/64SylVXW/1aDc+3e5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uErPQOJQ+KdKAw/KJcfPFOXcR9J7bBuQzc5Jxwv29iYCqYlPTgL
	1pPIR7YeAZeJdVz+k1mXzJCUWEAo5p3X3Y6JB0AisEEiFZyVZBER/JJt
X-Gm-Gg: AZFdTZdnP2mQFNTo0KB6iZABVmZ7f4JpabNz+Zev63u4q3qAXM+X6vGBLnGra/lVg4d
	cWg7j15XAxFFvczmL6quEm0I5t1+S+F2Q9c+K261lN4Ax/5IUT8ZEoxpaOsaWoaomvNDDkWDg7N
	SbVzhjT184fm8UMKd8urZVGz18w3fslH8hIjQ/pcf+j9AZxBs/n/Pp0Ou7h3hWvzD8Oq8X2zZGj
	uZk3MrqCuNW8Ll1ktnX8V9D84Oj+YAANSh3172QeEdnuWUojeYi1iu57nWqZ+nWNKzWT9ZN0IOi
	Zi4QTZCMqo6U+R4GOU/As1LMDJukb9a5XmmlJemDWSMcgv+jWWWFdjZpm+pzdfWJHlq1ltlWxJs
	1Mj30rUemqxLQHN4muwgR+7lctKkcndlZ4gEhtRmiOoNZ2PzYm03JKU99hC0psO/XVYeprQBOtC
	Ft3JeKoNqDmIuTWObJDXvEDwmR7uwVT9buccQeqg/XKgk8Bjt8wge2wvJaDXNZqS8iGpWufraIC
	eYh3joJj33+u50eNbXVFO4qNXNHa6mlVDK04qTEraXk6Iw2a3XdwIx4HAYM6j2NgVdaFGhQVmKA
	0mtCjmLQS5I2SVSzrlB6I8J8De1dTIklXRcS0OT+JexM1EldsWPqeKPnUJRZ33IM63CX5yEmJuW
	rOE43egRsoMaS5eojOoTZttnBrfWDasJhoIF2+JTBxW7Ot/zigkWdY5BPZN8uXsWXfzBWPJlHE9
	KPgVe1ZytNHXF21+ggjiR5JsDyiZ1s+2TE6mM7d2g2emRzGra4fIEOUUfJFpogMY/kxp+YNqBlc
	j8K20C1H839h3a8qutFtMKo
X-Received: by 2002:a05:6808:1908:b0:572:75e6:1d0e with SMTP id 5614622812f47-581d978b126mr2219669b6e.5.1797400230893;
        Tue, 15 Dec 2026 21:50:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:15 -0700
Subject: [PATCH v17 6/9] serial: 8250: drain canceled TX DMA before reusing
 its buffer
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-6-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A write immediately after a flush can overwrite data still being read
by TX DMA. On ports that do not wait for cancellation, a late callback
can also consume bytes from the next transfer. uart_flush_buffer()
resets the FIFO before calling the driver, and stopping the channel
asynchronously does not drain its callbacks.

Reserve the flushed FIFO through serial core and use the existing flush
worker on all DMA ports. Keep tx_terminating set until the worker has
synchronized the channel. Return the mapping to CPU ownership before
releasing the reservation and waking writers. Reuse the existing restart
path for RS-485 direction control, runtime PM and OMAP register restore.

If termination fails, keep tx_running set and leave the reservation to
the normal callback. Account the completed bytes without advancing the
reset FIFO. During shutdown, drain the worker and release any remaining
reservation after unmapping the buffer.

Normal transfers still use the FIFO directly. Synchronize only the
occupied ranges after preparing the descriptor and before submitting
it, when the provider can first start the transfer.

The race was found by inspecting cancellation and restart while preparing
H616 UART DMA support.

Fixes: a424a34b8fad ("serial: 8250: Fix TX deadlock when using DMA")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |   4 ++
 drivers/tty/serial/8250/8250_dma.c  | 136 +++++++++++++++++++-----------------
 drivers/tty/serial/8250/8250_omap.c |   6 +-
 3 files changed, 79 insertions(+), 67 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 38cd4613752b..56b139bd43c5 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -12,6 +12,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
+#include <linux/workqueue.h>
 
 #include "../serial_mctrl_gpio.h"
 
@@ -61,6 +62,7 @@ struct uart_8250_dma {
 	bool			tx_terminating;
 	bool			tx_paused_for_flush;
 	bool			shutting_down;
+	bool			tx_flushed;
 };
 
 struct old_serial_port {
@@ -382,6 +384,8 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 void serial8250_tx_dma_callback(void *param);
+void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
+				   struct scatterlist *sgl, unsigned int nents);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index d031848f23ea..18c7f53eba65 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -13,27 +13,48 @@
 
 void serial8250_tx_dma_callback(void *param)
 {
-	struct uart_8250_port	*p = param;
-	struct uart_8250_dma	*dma = p->dma;
-
-	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				UART_XMIT_SIZE, DMA_TO_DEVICE);
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
-	if (dma->tx_terminating)
+	if (dma->tx_terminating || !dma->tx_running)
 		return;
 
+	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
+				UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma->tx_running = 0;
 
-	uart_xmit_advance(&p->port, dma->tx_size);
-
-	uart_write_wakeup_if_needed(&p->port);
+	if (dma->tx_flushed) {
+		p->port.icount.tx += dma->tx_size;
+		uart_xmit_unblock(&p->port);
+	} else {
+		uart_xmit_advance(&p->port, dma->tx_size);
+		uart_write_wakeup_if_needed(&p->port);
+	}
 
 	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
 }
 EXPORT_SYMBOL_GPL(serial8250_tx_dma_callback);
 
+void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
+				   struct scatterlist *sgl, unsigned int nents)
+{
+	struct uart_8250_dma *dma = p->dma;
+	struct device *dev = dmaengine_get_dma_device(dma->txchan);
+	struct scatterlist *sg;
+	unsigned int i;
+
+	/* DMA reads the FIFO directly; its occupied ranges remain reserved. */
+	for_each_sg(sgl, sg, nents, i) {
+		size_t offset = sg_dma_address(sg) - dma->tx_addr;
+
+		dma_sync_single_range_for_device(dev, dma->tx_addr, offset,
+						 sg_dma_len(sg), DMA_TO_DEVICE);
+	}
+}
+EXPORT_SYMBOL_GPL(serial8250_tx_dma_sync_buffer);
+
 static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
 {
 	struct uart_8250_dma	*dma = p->dma;
@@ -131,13 +152,14 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	/* The provider may start a queued transfer as soon as we submit it. */
+	serial8250_tx_dma_sync_buffer(p, sgl, ret);
+	serial8250_do_prepare_tx_dma(p);
+
 	dma->tx_running = 1;
+	dma->tx_flushed = false;
 	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
-	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				   UART_XMIT_SIZE, DMA_TO_DEVICE);
-	serial8250_do_prepare_tx_dma(p);
-
 	dma->tx_cookie = dmaengine_submit(desc);
 	dma_async_issue_pending(dma->txchan);
 	serial8250_clear_THRI(p);
@@ -155,11 +177,15 @@ static void serial8250_tx_dma_flush_work(struct work_struct *work)
 	struct uart_8250_port *p = dma->port;
 
 	dmaengine_synchronize(dma->txchan);
+	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
+				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
 	guard(serial8250_rpm)(p);
 	guard(uart_port_lock_irqsave)(&p->port);
 	dma->tx_terminating = false;
 	dma->tx_paused_for_flush = false;
+	uart_xmit_unblock(&p->port);
+
 	/* Only direction control and TX runtime PM need a final idle IRQ. */
 	serial8250_tx_dma_restart(p, p->em485 || (p->capabilities & UART_CAP_RPM));
 }
@@ -167,58 +193,31 @@ static void serial8250_tx_dma_flush_work(struct work_struct *work)
 void serial8250_tx_dma_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
-	int ret;
+	bool paused;
 
 	if (!dma->tx_running)
 		return;
 
-	/*
-	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in serial8250_tx_dma_callback().
-	 */
-	dma->tx_size = 0;
+	/* The core reset the FIFO indices, but DMA may still read its storage. */
+	dma->tx_flushed = true;
+	uart_xmit_block(&p->port);
+	if (dma->shutting_down || p->tx_shutdown)
+		return;
 
-	/*
-	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
-	 * holding the uart port spinlock.
-	 */
-	if ((p->rs485_start_tx || dma->pause_for_dlab) &&
-	    !dma->shutting_down && !p->tx_shutdown) {
-		/* Keep the divisor latch accessible while cancellation drains. */
-		bool paused = dma->pause_for_dlab && !dmaengine_pause(dma->txchan);
-
-		/*
-		 * Cancellation can suppress the callback that requests the
-		 * final TX interrupt. Don't change direction or submit more
-		 * data until DMA can no longer refill the FIFO. TIOCSRS485
-		 * can enable emulation after the flush even on a port
-		 * without RS-485 GPIOs.
-		 */
-		ret = dmaengine_terminate_async(dma->txchan);
-		if (ret) {
-			if (paused)
-				dmaengine_resume(dma->txchan);
-			return;
-		}
-		dma->tx_running = 0;
-		dma->tx_paused_for_flush = paused;
-		dma->tx_terminating = true;
-		schedule_work(&dma->tx_flush_work);
+	/* Keep the divisor latch accessible while cancellation drains. */
+	paused = dma->pause_for_dlab && !dmaengine_pause(dma->txchan);
+	if (dmaengine_terminate_async(dma->txchan)) {
+		/* Leave the reservation to the normal completion callback. */
+		if (paused)
+			dmaengine_resume(dma->txchan);
 		return;
 	}
 
-	dmaengine_terminate_async(dma->txchan);
-
-	/*
-	 * The callback might or might not run. If it doesn't run, we need to ensure
-	 * that `tx_running` is cleared so that we can schedule new transactions.
-	 * If it does run, then the zombie callback will clear `tx_running` again
-	 * and perform a no-op since `tx_size` was cleared above.
-	 *
-	 * In either case, we ASSUME the DMA transaction will terminate before we
-	 * issue a new `serial8250_tx_dma`.
-	 */
+	/* Synchronization can sleep, but the caller holds the port lock. */
 	dma->tx_running = 0;
+	dma->tx_paused_for_flush = paused;
+	dma->tx_terminating = true;
+	schedule_work(&dma->tx_flush_work);
 }
 
 int serial8250_rx_dma(struct uart_8250_port *p)
@@ -344,23 +343,29 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
-	/* TX buffer */
+	/* Normal TX uses serial core's FIFO; flush reserves it until retirement. */
 	dma->tx_addr = dma_map_single(tx_dev, p->port.state->port.xmit_buf,
 				      UART_XMIT_SIZE, DMA_TO_DEVICE);
 	if (dma_mapping_error(tx_dev, dma->tx_addr)) {
-		dma_free_coherent(rx_dev, dma->rx_size,
-				  dma->rx_buf, dma->rx_addr);
 		ret = -ENOMEM;
-		goto err;
+		goto free_rx;
 	}
+	dma_sync_single_for_cpu(tx_dev, dma->tx_addr, UART_XMIT_SIZE, DMA_TO_DEVICE);
 
 	dma->port = p;
 	INIT_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
-	scoped_guard(uart_port_lock_irqsave, &p->port)
+
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->tx_terminating = false;
+		dma->tx_paused_for_flush = false;
+		dma->tx_flushed = false;
 		dma->shutting_down = false;
+	}
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
+free_rx:
+	dma_free_coherent(rx_dev, dma->rx_size, dma->rx_buf, dma->rx_addr);
 err:
 	dma_release_channel(dma->txchan);
 release_rx:
@@ -376,7 +381,7 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	if (!dma)
 		return;
 
-	flush_work(&dma->tx_flush_work);
+	cancel_work_sync(&dma->tx_flush_work);
 
 	/* Release RX resources */
 	dmaengine_terminate_sync(dma->rxchan);
@@ -392,7 +397,12 @@ void serial8250_release_dma(struct uart_8250_port *p)
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);
 	dma->txchan = NULL;
-	dma->tx_running = 0;
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->tx_running = 0;
+		dma->tx_terminating = false;
+		dma->tx_paused_for_flush = false;
+		uart_xmit_unblock(&p->port);
+	}
 
 	dev_dbg_ratelimited(p->port.dev, "dma channels released\n");
 }
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 6bc147769682..a8b8ec7d4f06 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1189,16 +1189,14 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	serial8250_tx_dma_sync_buffer(p, &sg, 1);
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
+	dma->tx_flushed = false;
 
 	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma->tx_cookie = dmaengine_submit(desc);
-
-	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				   UART_XMIT_SIZE, DMA_TO_DEVICE);
-
 	dma_async_issue_pending(dma->txchan);
 	if (dma->tx_err)
 		dma->tx_err = 0;

-- 
2.53.0

