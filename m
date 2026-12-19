Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654787;
	b=1SzHQ0nAd9k3NNZpNKZdSVowDibvcU0aOokW1U/3+Hx/dXV3R+1IQ6CXAwCbvhx0AaYh
	 gb11rrIiYpu8rAupjN8l4cTeCV/5K7p29fRnBB5G+nodJBIJI2WJ0OIDp0sbRaqopCQdj
	 BnVU+sZQmDlyULTi3Op6Fy7TrjOkIM0e0501G7pc+S05M1CfFBjj/i38qFX5O9N3ylpWZ
	 YMftgG3BCCJ6mYxa9epJuubOBa4KzB2keYa+GQoX/OaJbzLdSO/K4NLti7233PpjtzUQ0
	 6dz6Qs+XNlB3eDDnPhC14e9TmdcBbFj9TkqGsWs5sfUQ+dSvIV19BHAN6uCOZ26DV9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Gwa8Ld1/r8+0gsj42eguoq8U2cwgtaeX2y6gRDn4dEM=;
	b=bSAHRkQDCU/3tUnachAbXRy8z5APq5GFF5+rmtVPDDiygyp6iHpGjSn48rMiRbl+H3Ts
	 ZHm1zdOkHyunmeNf/vcotyUOY7edS9nBQhr4hRckO/IkYKcYmTgDxSHXTT3RagcKJLqvz
	 kuBjHBn/PI1NaG23Ms3uXBZCjOBk5wZqcLEk+n+cE4WQh6gKi/ZqtFNpwKfSt7AS6r7xg
	 1N/YHHwEy5N8YP6J1pRgtywHmnJO80jzBYi+dGFfze9Nw9y2p4njOnd2kCEd8XxHAeGLV
	 noZdQY6PDMTblQO2ZSscd+x9hysAKm2nZKdcZUh4c2u1z8WLhyjJc8BiGo7HpTh9GeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/T0WoqF";
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E676A606A33E
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 04:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E676A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/T0WoqF
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-5102fa0e0ddso721457fac.2
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654786; x=1798259586; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gwa8Ld1/r8+0gsj42eguoq8U2cwgtaeX2y6gRDn4dEM=;
        b=s/T0WoqFy3dkwAdURgksqtfUotBGZU0OLQspMEtuxaPVT7GfKYUWcLDZPJjRoXEemS
         orYD9S8oLsiNsMPjGiREKN8qs7JKkVGxua7PcKNvFJHJ582Md7Po2vTxj8qGlnIr2uxo
         UO05Z5t8hzPIvQaYKl4Imr97z2r9cEr/5FDvmQtLkQII4vWKpuuc6V+IgsLTXueOnlAN
         kXmj5npZepgMI9Bokpy+jBGSI7JoCtqwhgFLwRub5Ovhvp4wJlYU+REZzkdg4wUVSipQ
         k+ryAbO0VYeroPGDm08ZKa9gLZT4XVtKKPv6G1es6YvjwLUXOGINyDztpkHa5XsWtW8J
         yLpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654786; x=1798259586;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gwa8Ld1/r8+0gsj42eguoq8U2cwgtaeX2y6gRDn4dEM=;
        b=F8oTmaGOAg6LXiTVB7AGFc0oTX8HnCCREXUgiHZS+wA+rREPcy8atc817UzegFDMGD
         e+uC9ftf4si6jMi3qARwdxPO29jVrSuyDuZTnUi4RZa+zAUO6gNyPZ7jIbj9UXODllGo
         A9+Hr8h3mI78Z4dJnQ/BEnR1nb1OJ+SF59E9NsU33ADODyatOPqJGnIgSdiGrJVFFNbE
         PUvG3wHLzVUAmo+J+BXehtFBo2cO5UO8NYa1Dm/bGX7tmgEU+i/TAAiYCOtNt95dKAqT
         +wiQgSIt3yRvjBFAL/yd7V26s4a1ad6wiemfjB2wevpHy9IltOSbpNunC5u2zoVoxpm7
         3CXA==
X-Forwarded-Encrypted: i=1; AL+hErEGbYUDTMViwqUYHUG6Tyqx/JJB1czmNrduvsPMSVDIQ9lSMJpr2YA5QPSN8c7AOSHd2aeQvvWPx2yfbfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQcyQDm20iV/F3o458bW5thgkR543WEKRehwVu5rHESokYVYVY
	Aex5bzU1SnLqN94S5MZW9f+jB5fLpPqvWTaCIrnUz6Prz8Fy/WwiGvIq
X-Gm-Gg: AZFdTZckRnohFpr/SY1bk5kgiUuZvc+w116I097TP+P9CLPKJx+8ZSfTHMXlYiEKSq1
	ksDhhW4BYwxTGqRsW6WSrezUzzj9ZV+glfBT7MotFd+lfvgS0EKEHb1x/HU0NjQfTLV4GXrxTlo
	WxC5kH2tM6xt8GuhMpF1qA5xyGkNSg0YW7Lw/iVYA1cpMoBUPM/TUoFVQ24Z7mQ1wKPWlMymtQ0
	2aENtI0VUN7lAgLlIrC7W5fuojckA6ZWU8iUL4kN6AJhBO1fUkffTLRTf6mPfKVr+lXsqwK3HJ0
	tNpz4OT4XHWiNIL9U6hqv19ohngPkehjbs4TeuoDrOSlW6vlL6Op6dvbAow/KdU+QVPigCbM77R
	mwpg8uWBi3c38ZUedDFPimZ2gKIICBCn6KUgFQjUV48OGZoBuJS0tKMJpn4uv1ymqBvVwYjYuZ+
	WP3yXyPLVgyZ3QrcnLcJSlU4yt0rSGI6cT+1D1thUqXUfVAa9meXzDOFL+1arvvEySskdLtPWIy
	uZnpq5knq8485IzIuyScevuI73COSu2mrvucNxg9/9+Iyq3U3Vxt/Pnoj39pulGC6FwELKqnT9m
	nhANbp6ybNysLKZQzol9rlMCMlSRHjxna4p7JlaQZZJcf0Oa46zb2ZL8f01PkrjSL7/4jGzUdaZ
	KVjAAGEccBaNRm5pJOUnOoEiAJqUJk7aNwkOCHAOy0N7WYTvMwn+gUqXgv966cWcVXEsb2gAmsB
	gEdPrzlv5MKSidKv3AelDHQEcDL4WVr3f1NeK/fNc8hMQZcF2I/k4wnp5GXY1xs43RK1PfRhCHG
	JiUFv0GhRjzHO/tPwfTcJ7Y4g==
X-Received: by 2002:a05:6808:1a27:b0:54f:c850:fa53 with SMTP id 5614622812f47-5854195b4c0mr661658b6e.17.1797654785857;
        Fri, 18 Dec 2026 20:33:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:51 -0700
Subject: [PATCH v18 01/15] dmaengine: mediatek: report unread UART RX bytes
 before the interrupt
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-1-02f62c3f636f@gmail.com>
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

A UART switching from DMA to PIO can read newer FIFO bytes ahead of
older data in the APDMA ring. Until the RX interrupt runs, a status
query returns the previous transfer's residue even if the active
descriptor has already received data.

Read the hardware's valid byte count for the active RX cookie. Take
the channel lock across the cookie and residue checks so the caller
sees either the live count or the count saved when the interrupt
advanced the ring's read pointer. Keep an empty interrupt from
completing the descriptor with stale residue.

Clear the active descriptor when terminating the channel, before
freeing it, so a later status query cannot follow a stale pointer.

Fixes: 9135408c3ace ("dmaengine: mediatek: Add MediaTek UART APDMA support")
Fixes: 2537b40b0a4f ("dmaengine: mediatek: do not issue a new desc if one is still current")
Cc: Sean Wang <sean.wang@mediatek.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: dmaengine@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/mediatek/mtk-uart-apdma.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-uart-apdma.c b/drivers/dma/mediatek/mtk-uart-apdma.c
index bf242c4c262f..67666a067819 100644
--- a/drivers/dma/mediatek/mtk-uart-apdma.c
+++ b/drivers/dma/mediatek/mtk-uart-apdma.c
@@ -208,7 +208,7 @@ static void mtk_uart_apdma_tx_handler(struct mtk_chan *c)
 	mtk_uart_apdma_write(c, VFF_EN, VFF_EN_CLR_B);
 }
 
-static void mtk_uart_apdma_rx_handler(struct mtk_chan *c)
+static bool mtk_uart_apdma_rx_handler(struct mtk_chan *c)
 {
 	struct mtk_uart_apdma_desc *d = c->desc;
 	unsigned int len, wg, rg;
@@ -216,8 +216,9 @@ static void mtk_uart_apdma_rx_handler(struct mtk_chan *c)
 
 	mtk_uart_apdma_write(c, VFF_INT_FLAG, VFF_RX_INT_CLR_B);
 
-	if (!mtk_uart_apdma_read(c, VFF_VALID_SIZE))
-		return;
+	/* An empty interrupt must not complete with the previous residue. */
+	if (!d || !mtk_uart_apdma_read(c, VFF_VALID_SIZE))
+		return false;
 
 	mtk_uart_apdma_write(c, VFF_EN, VFF_EN_CLR_B);
 	mtk_uart_apdma_write(c, VFF_INT_EN, VFF_INT_EN_CLR_B);
@@ -236,6 +237,7 @@ static void mtk_uart_apdma_rx_handler(struct mtk_chan *c)
 
 	c->rx_status = d->avail_len - cnt;
 	mtk_uart_apdma_write(c, VFF_RPT, wg);
+	return true;
 }
 
 static void mtk_uart_apdma_chan_complete_handler(struct mtk_chan *c)
@@ -256,11 +258,13 @@ static irqreturn_t mtk_uart_apdma_irq_handler(int irq, void *dev_id)
 	unsigned long flags;
 
 	spin_lock_irqsave(&c->vc.lock, flags);
-	if (c->dir == DMA_DEV_TO_MEM)
-		mtk_uart_apdma_rx_handler(c);
-	else if (c->dir == DMA_MEM_TO_DEV)
+	if (c->dir == DMA_DEV_TO_MEM) {
+		if (mtk_uart_apdma_rx_handler(c))
+			mtk_uart_apdma_chan_complete_handler(c);
+	} else if (c->dir == DMA_MEM_TO_DEV) {
 		mtk_uart_apdma_tx_handler(c);
-	mtk_uart_apdma_chan_complete_handler(c);
+		mtk_uart_apdma_chan_complete_handler(c);
+	}
 	spin_unlock_irqrestore(&c->vc.lock, flags);
 
 	return IRQ_HANDLED;
@@ -324,13 +328,23 @@ static enum dma_status mtk_uart_apdma_tx_status(struct dma_chan *chan,
 					 struct dma_tx_state *txstate)
 {
 	struct mtk_chan *c = to_mtk_uart_apdma_chan(chan);
+	struct mtk_uart_apdma_desc *d;
 	enum dma_status ret;
 
+	guard(spinlock_irqsave)(&c->vc.lock);
 	ret = dma_cookie_status(chan, cookie, txstate);
-	if (!txstate)
+	if (!txstate || c->dir != DMA_DEV_TO_MEM)
 		return ret;
 
-	dma_set_residue(txstate, c->rx_status);
+	/* The IRQ advances RPT and saves the completed count under this lock. */
+	d = c->desc;
+	if (cookie == txstate->last) {
+		dma_set_residue(txstate, c->rx_status);
+	} else if (d && d->vd.tx.cookie == cookie) {
+		unsigned int valid = mtk_uart_apdma_read(c, VFF_VALID_SIZE);
+
+		dma_set_residue(txstate, d->avail_len - min(valid, d->avail_len));
+	}
 
 	return ret;
 }
@@ -432,6 +446,7 @@ static int mtk_uart_apdma_terminate_all(struct dma_chan *chan)
 	synchronize_irq(c->irq);
 
 	spin_lock_irqsave(&c->vc.lock, flags);
+	c->desc = NULL;
 	vchan_get_all_descriptors(&c->vc, &head);
 	spin_unlock_irqrestore(&c->vc.lock, flags);
 

-- 
2.53.0

