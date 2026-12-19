Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654802;
	b=ZkdANQQplU2JiMFAYbQq0GV4/FzIdEvzp5HpJYfMwyWwEzgFr4W0xpP6LE86+IlgJPQ3
	 Oo1GentiLMXmu55a1cOQBKIvj7r8akw2XvXOLAT14OVYB5q/rEWtkQw500TfxprXXAXib
	 RJMplWKEZaqOrG3aDi1mfsoq392W8J1Ao8f6HIKDHahWts+HMOBmwiFsEPA5WgeyByIJz
	 yxS4/q/cvZt8EJzPhX/ZMFrZfTy4E6u7ZRWqV6tSAfbTdJzJs+hKA+0+hf/QGL+YTFjr9
	 9WlHHOr+8UI3zYjksApWvcpB0MuwdI/gfkxHZAyovJT2mb8ppV6cMuD+QEa7l/5b6IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mphxQE4L5u/cyLfNJN5kSZGakQ9KKDMVm9jez7Zpmvk=;
	b=vphHfuVmItGi+2uAbjjDCfF+OxYhwFxJw2B0zARJTh2T2WdjykBO1uv70NFzi2mYamUW
	 omduU5XWCnYlzz+9rpQi5g16YZ09sjWfNDkp4m8K8YQyr3LPtNt+JPSmPq229BTF9uicM
	 2tnHGipfyrfvhfU/L1r8sZ8er/FPiUEwUK6r0zKp1btKCMygJ3B+GsPTUEyV+u07/mWtj
	 EgLHXVpPzXarhzsHS1wqk0y+dZ2rx6HEKasxOECNUmctng80Hh6/wtUMSu0j+TVzgknbb
	 MADCELDIfwkbZM/zPQsgGXdUBiMTskbgEOAtG8KeOPwHCv8YkzboBI5q9Bf/KEs4cRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rm/5UH1z";
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2824606A682
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 04:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2824606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rm/5UH1z
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71e022635e7so1448603eaf.2
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654800; x=1798259600; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mphxQE4L5u/cyLfNJN5kSZGakQ9KKDMVm9jez7Zpmvk=;
        b=rm/5UH1z//b01n0l7WTfBtgc9Tm1d3KoIK5jjNt/SeoEwd7xrCDE0wawdnOxFPM5yO
         Ks9IWntlL3WDtwmLDWa7rhRY1tMWxL+qDkl4u6DkcTKSur44lsKVNPYS7obzgH4iRpZv
         R5KSDF96ES/MMzB47a7DdmvTrybre9PF1uyhUfVhPXXUJt/vVA9IZeJjVP202T8IFT3h
         xIA7Vt6yfhr4ru0qDOl703fRlTXDsoR3UWEo+DCNk+vGTn3GCs2QWcmeVW24ZqfJh/My
         /GXuK4Pb2j4zWJzhlZ0tf3I8yXePBbsIJPcfnKtxpWujihi+mL5SdRr1irR44WA/OYHn
         5Fow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654800; x=1798259600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mphxQE4L5u/cyLfNJN5kSZGakQ9KKDMVm9jez7Zpmvk=;
        b=hKICqkKi4Yod8KC2IJto46p1N/GCw6JhLssleF9JXGfBmOzk9tD6LLOT9zBovE50Uz
         EsmzLQbSvCRp9HwXzrvL69qF4Vjj1bAhf6pbBQGRq8UjqCUMZJ/zwdFJNgD+IZb/XaqY
         7ptzJE7THxkFj0O3mcuQ9smPSh856JFEqlRWOMawiwQyytE+LTMGM7r6rWagNaBdz2LG
         rJJ2R5cM9vcclWGktB2rTw43RQ3Wg1FfzkzSVnRJT1qHumjblgNDnYjfss6LuzrnHEgv
         Xi1i85rzUs/o7cmBwms1oMe2pBiRpjCi3L3NQbqGMOz/mYeay0khcBTZv1WiaX4zaSrv
         /bcw==
X-Forwarded-Encrypted: i=1; AL+hErGxn+hhflz3UvITm3PG8rN/SuA10lq3AlDQjOtGBYOX9Qu/foytEdiTcHrlx4IDo+1RnYLRshBQVqijrug=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1lOY8L17fNP7apMY2DbJ779T6lRoI53sqMME71M7MbA8QcjI5
	AEeBsCEthkH4ZDCqfnOroAeiHw0nvizqt+8zCgU2AOM3Wl4VlxdAMeFc
X-Gm-Gg: AZFdTZfvFe588QBfRPXujtJ316h3yE5QUZiZ/hMIlMx5MRZvQjckosM24q6Q/Sadyjo
	NU8lZ3CXqR2ySR3yMptNSQi1gydcuIzR2RTfML732RqG0QcjA5yBomJAZqfyWH+MyKY3kncJ8uJ
	F9RFeBFWiIYjVzlNpWpy4if1ybLym9781K4IqXYD8RkwVjHSg231OeOBFArTyiQuQlxTZWJ6yNu
	wUAJE1HIpckpvv60o0Q7Q3V1meTrHzFCVCRvsAp0k0qi9GO59I6+2NoGMdVvu5WZ6U6RSQi3IcB
	4VIwNY2ezCFeI3Tl2gQBF/dILUn9s7JKV9IQNV7TjcXbl92o3zO1ZQFdbn+tpxF96/Om4/bx/ar
	P328tJU9HJkPasuNrjqFkfgsJF7hOmCAgf+BFF/viWvb3usQc5+hDCoH71XNtba0ht+z+a0u7yG
	GEi8t1Y+pRritXfe+Li9BnoWPzGs93ovFemXhroOSNqRxbMUceBn96hLfMEfgwtQH0DJbvP0dIo
	Op1RkNMlwO4K/wlf4EZKkO7TEwQ3ZlDyt57pjkAauSBxGoI5WCw/ttNqZYQQVvUhMRtuookHN8o
	lET7qWLapTsn/UWuvp2LJH9rukza91AHIlqgFJRNYNth6bWBZrBPfz4aI2Wn+CN4Wn1Z54wyVDp
	q/9wOvZi/PSRpmvpISxE/67v4rrHu536VXswXqOZy27335x/6JomyiBWtor22+7usgNeAty7RJF
	PqGfBhHyZBBuGAWm+7VJlOwwSJF3cVgT5jZzPaKRCDUP+Ao8BlHj4jqbxfIHbyzfmnI2231WrO+
	aGy
X-Received: by 2002:a05:6820:f012:b0:71b:bfc0:11e3 with SMTP id 006d021491bc7-72eca93e403mr295037eaf.45.1797654799680;
        Fri, 18 Dec 2026 20:33:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:57 -0700
Subject: [PATCH v18 07/15] serial: 8250: share TX DMA completion with OMAP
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-7-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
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
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Lino Sanfilippo <l.sanfilippo@kunbus.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 linux-rpi-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The generic and OMAP callbacks now use the same restart helper. They
differ only in whether to request a final transmit interrupt when the
channel stays idle. Share a callback in 8250_base so both paths account
for a flushed FIFO in the same place.

Keep the existing interrupt policy: request the final interrupt for the
generic TX implementation and let the OMAP implementation decide when
it needs one.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_dma.c  | 17 +++++++----------
 drivers/tty/serial/8250/8250_omap.c | 30 +++---------------------------
 3 files changed, 11 insertions(+), 37 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 2620f3408955..24e901a9a6e7 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -407,6 +407,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
+void serial8250_tx_dma_callback(void *param);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index accdd112bc19..f7117d89206f 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -11,20 +11,19 @@
 
 #include "8250.h"
 
-static void __dma_tx_complete(void *param)
+void serial8250_tx_dma_callback(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
-	unsigned long	flags;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	uart_port_lock_irqsave(&p->port, &flags);
+	guard(uart_port_lock_irqsave)(&p->port);
 
 	if (dma->tx_terminating)
-		goto out;
+		return;
 
 	dma->tx_running = 0;
 
@@ -33,11 +32,9 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	serial8250_tx_dma_restart(p, true);
-
-out:
-	uart_port_unlock_irqrestore(&p->port, flags);
+	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
 }
+EXPORT_SYMBOL_GPL(serial8250_tx_dma_callback);
 
 /*
  * Some controllers (notably classic DW DMA) can invoke the callback
@@ -158,7 +155,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	}
 
 	dma->tx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -201,7 +198,7 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 
 	/*
 	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in __dma_tx_complete().
+	 * advancing and underflowing in serial8250_tx_dma_callback().
 	 */
 	dma->tx_size = 0;
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 45ab1ea5f505..3039773b1b30 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1122,30 +1122,6 @@ static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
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
-	if (dma->tx_terminating)
-		return;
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
@@ -1183,11 +1159,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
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
@@ -1226,7 +1202,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	dmaengine_desc_set_callback(desc, omap_8250_dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma->tx_cookie = dmaengine_submit(desc);
 

-- 
2.53.0

