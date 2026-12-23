Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996738;
	b=zZjBNL1yjXAC9o2LlGQJapziZYZbpjSTu3yhSm/iiZv8rCtGHboOsqNdlDT3cNOaLJM4
	 EOft0hJ9tLXsyIHwL/yJy43gxMp0ISKWpUAKt3rupqxOB3yM2ZnnbrDOJV800V7i5w00j
	 f3Skq92+sw3sctVIsrNvnPZrzod9ZaaWE0BsnORojA8F7q4olA2ApY3Yc2MDfMi0qjmVx
	 C702GCfjLaGZH0KfPw1TIkToywAIy+akOLO6VPKcFM+uNKNsTPVz5d/gfZ7gxE2P7i8w6
	 z0+cBOYGRDIvIbNPpGEfvrZr6qIZM+2hrFnREF5eo/WpNe1ZaWlrz7sldkzKKSNQcfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Pq2RTg87HwACDj69JpMTLIkwQbVwDmniavhNytakUpI=;
	b=cbyX8nlVN67hJxW7NK0r/81WSSyvzshkTUPKA2rKY+DGe6kKgEXLXntmAc4DAv8ArHlE
	 +jZLuUPGpficY84ZFSywMIJ9WUP6aCYUrxyCjYGp4uxrcKUp8DaqmgMpaHV41/KxW5Isg
	 RIfyJBF7aIwjSJnqW1pAQYBBG4XoOMFHGjqryFrBqK4l/nNgH4t/qD+jgIC6IqwzQhdZW
	 N0gjEIO6t6Ss/KL3uEXGvxnVXpxpltifO7YzTCANsSPEHzCMyjf9ZDlZ0CBYgDyVMkZKU
	 GdWlXnxzjX38DLTKLzacbnaWzHjFx5wQUHMISgA7J9Tl3tYBPgIzrMTxOLdR7dBQiCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl44N+0V;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB1B60A2630
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB1B60A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl44N+0V
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86652a70a63so895392a34.1
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996737; x=1798601537; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pq2RTg87HwACDj69JpMTLIkwQbVwDmniavhNytakUpI=;
        b=nl44N+0Vpz4dOUAgl83PyPgbzg43iY3KxID7/Jh3lnK8XyJQTh+SJhyAQ8uQG+qQok
         gMnapaW6k1Wq5S+cLsXiScM1xk6UHJy7OIED8dKhFughzgQhD2av0WSmbiCizUqfmYOP
         sAXV/GX1sKYf3oYjEn9WM0yMAToQDMHr1icqucmUkYec6S42gAM4a0D9Vjg34iFmfFYq
         9y9Tps2GlKvV3hSsZ0uDQ0N5b1iZc0OAhsegIF9zUlZ6JVFqaWCYHorgm+yvCxcopi40
         nzKuBEFajI2+PYbYNzNrbHyY9uUqEPm9z/fKw17Z8mCBMObyEOG1TIKxljEKBmOoGW3L
         lZmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996737; x=1798601537;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pq2RTg87HwACDj69JpMTLIkwQbVwDmniavhNytakUpI=;
        b=tAfIOm4TbiYerCxNA+pFvO+FmDEeVsMio0A3U2qkj2UjdyiS89blNvBT4eoWntqk1D
         f2nWSQtEguwsWwvt1wwfQu9cz6QbhxMYBhpTBop8jXmpc7gQ+6ABWCPoh5U33B6PHtI8
         XnDXiQvwpU1D3NNeK2yXXQvW3OS97iU6ftO9ioxHEFiwbCQIvddrrl4by/IvlfV0kWLc
         VhR48HsMVBeYKTL0ms73GTfTVhW1NLMvzNw2m6zKN/XBNi0ML5Hw5kTEguWcR4++OKPg
         hWCnFigpj2ljv5g5bctF2exSUn75sZFOoRHN7JT/OCTs8Eud3GQzC2rNUwDnhmunVAKE
         JaqQ==
X-Gm-Message-State: AB4q+uEGNQt/jvX3mqg1DSnDlXfGiXHyx9q7rHfPilwrfZXH1kx9kQVr
	iLFd30EieSGrMYs9nO+2Y9XP6zhxW0jGM/8PUUQ61WwEexJmmSDptOAo
X-Gm-Gg: AZFdTZezqhqrRiTLKDKKD7F6uPEIkp1oPY+eqUdK7w9D+2CMbamynD5N0D/D80UKe+r
	xqE6fwVdQJssdNQCyh21h3RP/Rr+TtkTeChyXrIQpLzDPAEhJOjMs8D+EIxiH5SDMM63GzD6sID
	v+l1M7QwXCDFNwoofVY1xFFvS/LRzun/CaCtilp+hHVoVEtiPtMkRVrXh2DKbGRPjWmtWDssatm
	+GIcqSKdfNePtJlK35whSjNk9zoEH9tozPN/efVQy4+AQz4Gcd2DfUye54SrIurRRGlS21L+bLw
	9Nh/sFvQNdTcrnFLAeeZrSJnKf1kjzHbxUphixpYDi2CleXJa60mAG231r1DuRmxwiRH27yg2a3
	B1yO23Z9SuRmxYQ07S2qNLxVE7gg32AjAFg4fydsCLAR/LuwXr0Es1X/xHMl6/9NGZMDD94N6ur
	uoX8G8sko8CnDNTAWtM57f7Oo4wVZEr0nRvR9niozjXlbXhqnONPhSud5QmwCUMoN9klQaPLVjg
	QoLdR3IOomizDzufdjF/QUD5iNLQI7lzWawJni9Qe9L8s6y4LjZ0b+UUjHnuW+dZum6TiS1DWS5
	WNYylKiNLTfk5odYGbNjv6sHSgV0NSJ8oSUiA2voG3zv2Elp2A5F83dM1zjluAf2hgUFyHNVhTv
	FLnhkioANqs2GWkrVwB7CVD7Lt50CZSRDB+MLJjNxvZCd1vVYISdRAlCX3XG2guHzthKl33AF7x
	nT6dwA3gZyUYyOfSSO3EL2q6h/bCuO97yV+THCeggAZ3ZnYWJU0myiMYHwIr1H1wEKNDsT8NvZW
	cQ=
X-Received: by 2002:a05:6830:411e:b0:864:9bdc:263 with SMTP id 46e09a7af769-86684041a26mr3890489a34.22.1797996736939;
        Tue, 22 Dec 2026 19:32:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:48 -0700
Subject: [PATCH v19 06/26] serial: 8250: share TX DMA submission and
 completion with OMAP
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-6-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
X-Mailer: b4 0.17-dev

OMAP duplicates generic TX DMA submission and completion with slightly
different FIFO accounting and restart behavior, and it syncs the TX
buffer after dmaengine_submit(), ignores dma_submit_error(), and falls
back to a full PIO burst immediately after writing a kick byte when
submission fails.

Extract serial8250_tx_dma_submit() and share
serial8250_tx_dma_callback() with OMAP while keeping OMAP's transfer
sizing and initial-byte kick. Sync the TX buffer for the device before
dmaengine_submit() and unwind on dma_submit_error(). When OMAP writes
a kick byte and submission fails, enable THRI to wait for a fresh
empty-FIFO interrupt before letting omap_8250_dma_handle_irq() service
one PIO refill via tx_err.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Fixes: 31a171328e87 ("tty: serial: 8250_omap: add custom DMA-TX callback")
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 +
 drivers/tty/serial/8250/8250_dma.c  | 84 ++++++++++++++++++++++---------------
 drivers/tty/serial/8250/8250_omap.c | 70 ++++++++-----------------------
 3 files changed, 69 insertions(+), 87 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index dc996461cd1d..cbd793e4c41b 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -396,6 +396,8 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
+int serial8250_tx_dma_submit(struct uart_8250_port *p, struct scatterlist *sgl,
+			      unsigned int nents, unsigned int count);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 615475c03997..ffca3dbcab2d 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -11,17 +11,16 @@
 
 #include "8250.h"
 
-static void __dma_tx_complete(void *param)
+static void serial8250_tx_dma_callback(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
-	unsigned long	flags;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	uart_port_lock_irqsave(&p->port, &flags);
+	guard(uart_port_lock_irqsave)(&p->port);
 
 	dma->tx_running = 0;
 
@@ -30,10 +29,53 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	serial8250_tx_dma_restart(p, true);
+	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
+}
 
-	uart_port_unlock_irqrestore(&p->port, flags);
+int serial8250_tx_dma_submit(struct uart_8250_port *p, struct scatterlist *sgl,
+			      unsigned int nents, unsigned int count)
+{
+	struct tty_port *tport = &p->port.state->port;
+	struct uart_8250_dma *dma = p->dma;
+	struct device *dev = dmaengine_get_dma_device(dma->txchan);
+	struct dma_async_tx_descriptor *desc;
+	struct scatterlist *sg;
+	unsigned int i;
+	int ret;
+
+	lockdep_assert_held_once(&p->port.lock);
+	sg_init_table(sgl, nents);
+	nents = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, nents, count, dma->tx_addr);
+	if (!nents)
+		return -EINVAL;
+
+	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, nents, DMA_MEM_TO_DEV,
+				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
+	if (!desc)
+		return -EBUSY;
+
+	dma->tx_size = 0;
+	for_each_sg(sgl, sg, nents, i)
+		dma->tx_size += sg_dma_len(sg);
+
+	/* A provider can start reading the FIFO as soon as we submit. */
+	dma_sync_single_for_device(dev, dma->tx_addr, UART_XMIT_SIZE, DMA_TO_DEVICE);
+	serial8250_do_prepare_tx_dma(p);
+
+	dma->tx_running = 1;
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
+	dma->tx_cookie = dmaengine_submit(desc);
+	ret = dma_submit_error(dma->tx_cookie);
+	if (ret) {
+		dma_sync_single_for_cpu(dev, dma->tx_addr, UART_XMIT_SIZE, DMA_TO_DEVICE);
+		dma->tx_running = 0;
+		return ret;
+	}
+
+	dma_async_issue_pending(dma->txchan);
+	return 0;
 }
+EXPORT_SYMBOL_GPL(serial8250_tx_dma_submit);
 
 /*
  * Some controllers (notably classic DW DMA) can invoke the callback
@@ -109,12 +151,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
 	struct tty_port			*tport = &p->port.state->port;
-	struct dma_async_tx_descriptor	*desc;
 	struct uart_port		*up = &p->port;
-	struct scatterlist		*sg;
 	struct scatterlist		sgl[2];
 	unsigned int			nents;
-	int i;
 	int ret;
 
 	if (dma->shutting_down)
@@ -137,32 +176,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 
 	/* The RZ/N1 UART signals the end of one DMA block at a time. */
 	nents = dma->txconf.device_fc ? 1 : ARRAY_SIZE(sgl);
-	sg_init_table(sgl, nents);
-	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, nents,
-					   UART_XMIT_SIZE, dma->tx_addr);
-
-	dma->tx_size = 0;
-
-	for_each_sg(sgl, sg, ret, i)
-		dma->tx_size += sg_dma_len(sg);
-
-	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
-				       DMA_MEM_TO_DEV,
-				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
-	if (!desc) {
-		ret = -EBUSY;
+	ret = serial8250_tx_dma_submit(p, sgl, nents, UART_XMIT_SIZE);
+	if (ret)
 		goto err;
-	}
-
-	dma->tx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
-
-	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				   UART_XMIT_SIZE, DMA_TO_DEVICE);
-	serial8250_do_prepare_tx_dma(p);
-
-	dma->tx_cookie = dmaengine_submit(desc);
-	dma_async_issue_pending(dma->txchan);
 	serial8250_clear_THRI(p);
 	dma->tx_err = 0;
 
@@ -181,7 +197,7 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 
 	/*
 	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in __dma_tx_complete().
+	 * advancing and underflowing in serial8250_tx_dma_callback().
 	 */
 	dma->tx_size = 0;
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 649db95daa9c..b88e0db5718a 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1108,33 +1108,11 @@ static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
 	}
 }
 
-static void omap_8250_dma_tx_complete(void *param)
-{
-	struct uart_8250_port	*p = param;
-	struct uart_8250_dma	*dma = p->dma;
-	struct tty_port		*tport = &p->port.state->port;
-
-	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				UART_XMIT_SIZE, DMA_TO_DEVICE);
-
-	guard(uart_port_lock_irqsave)(&p->port);
-
-	dma->tx_running = 0;
-
-	uart_xmit_advance(&p->port, dma->tx_size);
-
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
-
-	serial8250_tx_dma_restart(p, false);
-}
-
 static int omap_8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
 	struct omap8250_priv		*priv = p->port.private_data;
 	struct tty_port			*tport = &p->port.state->port;
-	struct dma_async_tx_descriptor	*desc;
 	struct scatterlist sg;
 	int skip_byte = -1;
 	int ret;
@@ -1172,11 +1150,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		 * the DMA transfer. For transfers smaller than four bytes we
 		 * don't bother doing DMA at all. It seem not matter if there
 		 * are still bytes in the FIFO from the last transfer (in case
-		 * we got here directly from omap_8250_dma_tx_complete()). Bytes
+		 * we got here directly from serial8250_tx_dma_callback()). Bytes
 		 * leaving the FIFO seem not to trigger the DMA transfer. It is
 		 * really the byte that we put into the FIFO.
 		 * If the FIFO is already full then we most likely got here from
-		 * omap_8250_dma_tx_complete(). And this means the DMA engine
+		 * serial8250_tx_dma_callback(). And this means the DMA engine
 		 * just completed its work. We don't have to wait the complete
 		 * 86us at 115200,8n1 but around 60us (not to mention lower
 		 * baudrates). So in that case we take the interrupt and try
@@ -1198,42 +1176,27 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		skip_byte = c;
 	}
 
-	sg_init_table(&sg, 1);
-	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, &sg, 1, UART_XMIT_SIZE, dma->tx_addr);
-	if (ret != 1) {
-		ret = -EINVAL;
-		goto err;
-	}
-
-	desc = dmaengine_prep_slave_sg(dma->txchan, &sg, 1, DMA_MEM_TO_DEV,
-			DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
-	if (!desc) {
-		ret = -EBUSY;
+	ret = serial8250_tx_dma_submit(p, &sg, 1, UART_XMIT_SIZE);
+	if (ret)
 		goto err;
-	}
-
-	dma->tx_size = sg_dma_len(&sg);
-	dma->tx_running = 1;
-
-	dmaengine_desc_set_callback(desc, omap_8250_dma_tx_complete, NULL, p);
-
-	dma->tx_cookie = dmaengine_submit(desc);
-
-	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				   UART_XMIT_SIZE, DMA_TO_DEVICE);
-
-	dma_async_issue_pending(dma->txchan);
-	if (dma->tx_err)
-		dma->tx_err = 0;
 
+	dma->tx_err = 0;
 	serial8250_clear_THRI(p);
-	ret = 0;
 	goto out_skip;
 err:
 	dma->tx_err = 1;
 out_skip:
-	if (skip_byte >= 0)
+	if (skip_byte >= 0) {
 		serial_out(p, UART_TX, skip_byte);
+		if (ret) {
+			/*
+			 * The kick consumed one slot. Wait for a fresh THRE
+			 * before allowing the IRQ handler a full PIO burst.
+			 */
+			serial8250_set_THRI(p);
+			return 0;
+		}
+	}
 	return ret;
 }
 
@@ -1339,7 +1302,8 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 	serial8250_modem_status(up);
 	/* RS-485 can leave THRI enabled until the shifter is empty. */
 	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
-		if (uart_tx_stopped(port) ||
+		/* Give a failed DMA submission one full PIO refill before retry. */
+		if (up->dma->tx_err || uart_tx_stopped(port) ||
 		    kfifo_is_empty(&port->state->port.xmit_fifo)) {
 			up->dma->tx_err = 0;
 			serial8250_tx_chars(up);

-- 
2.53.0

