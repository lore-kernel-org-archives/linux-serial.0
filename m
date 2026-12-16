Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400222;
	b=PtgeEARlPkyLfcowPPgFD91YLFMihyFMBSWc0m3N41/IzOpL77EnY6jxU+DQg3g4Oz1+
	 R1mV1Q9Wxzn+Y54UfAkc7k9Zthx1Cgdl925uPz3hICDxCGibMhqybWozJFREjFeP/F+0+
	 e+QrEghpv3Dtk2gJ20202GfAW+GoPzbmQlahDeWv1Z5j69wmBPHu3bCKAyFBVXubNmQtJ
	 YpKk8g8TbQ22D+97LfiVnSjsjtrMrTqiBNhZfJHNDf4nUtCdZR5jxsluPQStupumWoG2d
	 +uGgP2BCrLSDtosYXEJueSESG3+wt382WtdMsoQumQ4I7SaGkS8kF+rJASny5gQYMUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=;
	b=lAfjflP5RZUz9LeDxp7oQputm6yNnIrfZ/hsV8D5apWbgokDPEgFkEz2IWp4WwOFxHFL
	 cGAq/B0Wo5bGmy6fsYIcSQqBUwaQH6dK3533aYYi9/EQRN7g9IXbIJPLH0TQnYtevJjR7
	 Sc0AVqU+/5lk6Z+T7a5pUWSQuT7HLuxdCA/2972yN73l5pmwoL8Nx1qJIyWg0KzxKv67e
	 SRoIPFyzrhFXCTCEUwY3rxuQ7liUl8JJxxxmS8PI7PhzmGcgEwQoAZINy40oZ7mb2n0b+
	 /S4NQpD3hSGJRvbPVr7fw7KQF5+dU1MsvRy3lc8+VubYj1U/Vmk8BzhkpN+IGw/OcAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oSJuU6/X";
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89724606A32E
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 05:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89724606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSJuU6/X
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4877837890fso871317fac.2
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 21:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400221; x=1798005021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=;
        b=oSJuU6/XBbUPRNm92sC7ipZVTVNz91zCfygBwgb4DAj6crCEdIDH4mcAkEYbob3n3K
         j7jGi/SiYFI94R3G4qPQtyA2u33WjjMWw4I7J5wMNhQMig2GlWzRcuP3kzmcLHpgKR/U
         d82qBu3AtWKJBml8ljblo9IgJVJInFOssJ0ZmDaZQXjOFyhiqtP2s1/W9WmWmYEjsyny
         hWVOkPoWvjfrOMigt6FzgORgNv8vpKAUmIKzJeUExr7/laP9J8MYWNdIvHRpYuIWnw90
         VuoFw3hWy2uT5KpXzVoAbIUN8RaaqM/d6zxPGhtTRGI5NSF1SB9xLpt4zETSzgPIhro9
         VT8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400221; x=1798005021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=;
        b=qCzYa+9U1rtGbTnBY2fVKt6oFygrwoFPhw4ZfAEIPnJxw/zMyJRHuBdzg6gLKwFaxu
         wrwvRPct0oxDuiIEdsFen7nBbrHqbk9+6tl/94iEQ0naMjfdI4VtMliWCotX1BnEh0sO
         JbxewxqgOfJeD5D5Xp4KT9CLBVl2cA62eHM8H4bEc5xCw3XtahXWFPZEWes7JgrlKBbt
         nFrMHH7/kCCVVjUIkNbisOM/UUsW9RoyEu5JOKz2of4C/INdEgfktLRSKfa6JCmMdsQ0
         gH6b+l6Tu5hidaHTC51kPNBsoQhmTYbNRjWpoHsYNT1zZoosAm8iPTBU6K1Cq/BBdbHQ
         5wnw==
X-Forwarded-Encrypted: i=1; AL+hErGp/0mrsP+ByWlJ3wydLUgSKDhWtFa2o/yCmIVqQ71nkia6HRWwU7oC9ZqlhE4YEcSj29hMHtpQL+IbPyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8DDaubPGeUZWLDl8rvhRJRLgdcTeK54IdpMFJaYaCpw3Vy9bV
	EWhpHZvnaAvhUekR9NLXh1JqWl79dmc+izaIHidTYz4rTO+3QyQL0plN
X-Gm-Gg: AZFdTZeYj6sS+MXN5CahCwQDtwaYGntMIB3uLMCWxi7Jas0YWNbtN2iVMdlRAIYcHJO
	+Lx9h5V+jZ1uzMh8g5F15VCesg+1FY4hPufLt8EfoEsiGeEGuI9M9WiSozNbCNEN14/YYrdNZy5
	vXMGLR1Scr6zqU7M8n7zqCsg1Ko3axIEsK+SYqHPhwPvS5pmr0GSRpOvweymjFfcA+1H0/GF8Y2
	0ialfl8aWCThljEooHzlCl7oSW/aIwInm+K5ik+LsRt4vATe5ZaP28I2+vpgCCGZPfuIDejCT5w
	pAKEDtjtLGplXDBAleFl24FKi/69shEBb2l7490GIqAH/Sr/Koc6B30qt0uL0GCBTJ2ZDIZmvIB
	YMTzhWUdVjfx+llY8qkRDC9Pswo68kUFiDD23EpiYkf2a06x+IKT392U9c45bdFb9eqMUcBGoxn
	3lXYW0tLVSjd3ct53N5Qe7MD6awUp3pGxgfLmEtit14QVBc3jH0Xes6IatTi+As5Kwv9J3cjuex
	I9pxSu/1WxPf6mlvrEoxsEY2YO5ZsJJThRlJdXe3+8bxfL4fQc50GGXGX07A+snwhk5iNzzs7ly
	fqgh/NRU8T9j0roCa+jXfAI3on7hQuPvJsVe55v+eJlT5lR97c+O0nVTlm3OHDNqYlmF5JKhO8D
	cKia+/yhTZs2ZscnSeznvGTRM8RaVgjdx06uityaqXkI/YL8ksf8pM7/Gq+wClaxVn0A5rgUM/5
	+/FpvBPqRaxabpkrYrP0C/2bCMbRaI5iOxU+UUFyeTxspfWVpoj1H9byIHXJxfjpFJoSeOluRDb
	pfaMejrJ6DzjOH2l+Jq6FjA
X-Received: by 2002:a05:6870:d108:b0:4d3:7a7b:e1ea with SMTP id 586e51a60fabf-508bd494c26mr1909644fac.5.1797400221449;
        Tue, 15 Dec 2026 21:50:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:10 -0700
Subject: [PATCH v17 1/9] serial: 8250: share TX DMA completion with OMAP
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-1-24b663105f8d@gmail.com>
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
index f8378c4b5195..38cd4613752b 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -381,6 +381,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
+void serial8250_tx_dma_callback(void *param);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 0ddcfc17b004..e3e99ea5307b 100644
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
 
 static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
 {
@@ -137,7 +134,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	}
 
 	dma->tx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -179,7 +176,7 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 
 	/*
 	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in __dma_tx_complete().
+	 * advancing and underflowing in serial8250_tx_dma_callback().
 	 */
 	dma->tx_size = 0;
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4fefe3e30b95..7a1cbdb58e92 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1113,30 +1113,6 @@ static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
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
@@ -1174,11 +1150,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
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
@@ -1217,7 +1193,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	dmaengine_desc_set_callback(desc, omap_8250_dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma->tx_cookie = dmaengine_submit(desc);
 

-- 
2.53.0

