Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654816;
	b=LxO1fuP2/vAGphL3G9ds8TCRHNWPtp/Ks+NJEu4VOoODLnLfoRgQfMDsaZVGrkd3BdKc
	 mwidsdaiRSQvtRxshz3LEZ1I59lkIF5rltkDuHCZ68HAtivr3GdiSdSYBIGTqxopIl+Yx
	 q0w9O3R2/U4DbvRzyUU2gDAkjecxzVz6zuQXHKbvwkV2k3mOJslNrd3WNpEAGoVZCwJYJ
	 qaK32/m3LeLFp+eA1kjau8wR4VrsZ236BMZKHk9/+F2bt+SeEQL3U3uwJZAonTmxcPVxN
	 UFwnnKFX/YZ91AcdNPNCnbGIDb1e3fTM2cVe7CnakPaPw/vmkoaToMZ7Co4Isr7aUEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DENS6UXVJcnIWyEv8OtF7AOReOhrRASTXIxFrUB+/kg=;
	b=DJXD9y+TcjpmSo2hkbDqf2om268wJabt30LISBvPV8J6ixO4+rMVDrrOML+FkIzajwe3
	 cA7zp/pZsul9b/Piavr1v/MBwI38LBRJePBshOVqJc3Kw+4W+ZHVlLGqRsjr0ZZQ2XeSz
	 d2Kz/eucJ7FUJlXzzhdqCpQpFYLQPl5xEUhMEIL2nK/cohKAxM9L/vcRTPATHBqs7gP0U
	 em0A4KBO60TJ14FuOlMdbHbrnIeVudrfdJGcQ58G4cJWgdQqMlhKhjDpSN1sXFi5hs2jl
	 ZfejP4PHcrGm8pnwPIa28FX5aRcJwOJJr2v5cICcV9jm9Unp2iCC+qx6l+QemiFztQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2l39hk1;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5677606A32D
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 04:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5677606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2l39hk1
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-721201be263so1714397eaf.3
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654815; x=1798259615; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DENS6UXVJcnIWyEv8OtF7AOReOhrRASTXIxFrUB+/kg=;
        b=P2l39hk1vaxw0+bSdHIZkalP8NfhfTQDbgSD0aMkZ5hW4YGy/X1QILji0ywxSzHUhZ
         jAJl2sQ2OPybHnwGEObaIXtCUGhQp0PV5RxD6GIR8Y/hRXEQ8bAFMvS21PVy6nLDPrV6
         x60olJRWSSwTonoZNyccRoDVtt0HJXacEwJ0x/l6FIkRBxIl9BPzVjOSk1p91z7itRDH
         n83Itgo88hVpNEw8YLtJsRcHFVPdyjKOz5FbD9vx09aZ6ea20G6ssZ6j/CyDvsaIjR5e
         PqrUh/oyA2Jt/aSTZn4APcw3fOuTEYOtwZ9GXN7HqDzgX20C1Dm4lWKcEEq7cxHs0+q7
         xpXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654815; x=1798259615;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DENS6UXVJcnIWyEv8OtF7AOReOhrRASTXIxFrUB+/kg=;
        b=qyiIwvbGgh/90mMuap2Olha/Tg2c/kiAKiu8DPpdteky+wPya5OlSHtPbgMTm2Q1Hc
         i7+FA7jemzjiHt5a7d2mMOGPJPKN6a71WrVejfdurSLRDIMG0q6MSKkLVpjjsQ5vnIRj
         tvrRPc92jrG2PirTzIdaqU2zN/DnCuBWeYQEPABzKR7T4EwguKBeY+ZDMrYn+229mZa1
         ej2SUs1ckQRBqw0KvmOdHSsomRtO3/Zl7kWuhynT1xjMTQ1IWoZvvpkBfaffmECYcwTV
         E5OPxcMm6rDlpLGnJtmZlhWhNGUiq0gqM9+wgeAYiemGzUt0DL8Qcd6cHM2AyCQjfCcA
         W6Ig==
X-Forwarded-Encrypted: i=1; AL+hErHKk/y+K7mmfaY0/NtevC+4XACZpTXclelskiZYyXlBTLHSdaPL6CyiBGJywKr/kO+T/KHhoAmZxeg/9iI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDuHUzXE6jVWhq0jTyP2gauE8CMtisz9bRcMyI7d2XFmjNBJo1
	zIx5VCZfxSS9M/f/sYrjHMU6DX7DuqWtN34A1IALvKKV4uJx9c/Eo7yS
X-Gm-Gg: AZFdTZdRlGHKYZs9mhsKx+7NvxZHmPVdC7IZ8oiLJRWOltYbEuhL+f/yA3U4ZTb04KY
	jzqTtTb9iDBPr2FAKq2pdDjLsUSIe+xc8XxIf1sdKmLmCj4jSiysP6l+7Xwg4i3Gb5K8LdL2s2f
	p5KqgPhE3xiFo60eqTqdThYtEZpkTSns8U8+PP30/itPn29WJs3zVhusC+RAAA76fMIlmjZLCHf
	UIj8LcTdmBeefHfUSQOA3cXVYWqWtMlekHhSusETG1aE052hEQDOMYLHFOdVA7tZKSVtCaGVRsJ
	Wu6hcPW6suQVpo61CEJPmpH0m2ps1cJ2Et45Sua/Ix1F92QtCe6J0BR1QhCY+/v066Rev1fiqdm
	o91EK8rUsvqIJ/sFO2D2Zuzj8y3yEs4yLrqnkaPdHOzvtpLSG7gJMC4qVQuyi3tZsnifIexFFNg
	N8lXRIjyZb2nLMfCEKaRuuK3T3lO48w3Wi5/UC8SmSI4xS80ilo9TS6S6kN/Q6n9iTQ7LC4dl8z
	+fJevJh2gzejTi6bSho/4XEOjSQ6SlyhfJYGwMIJgdOR9yUEewwmhtxMTzMCEST1i0eFp7wHypS
	vk4Biv6KZ+z7PvmCJLzO5Of3sUQR6r1Bk5rxSt705pFBnbBpWHsUkIiqm99fXgvFw6ssPVZ8BEo
	/nNkZPrTSLluMIqHSWVc/7bFL4lCMraLJZQrvT+9DHTIxKxj/uN5ABVxVC3xxSpBFpqnCntOgRt
	eXE+E0YEQi5INh4ohmix8WarfF0vf5NS33fs7td2LRtBsxLiGkRkMvFqmDFef6iq0wFctyaupyS
	6h3hK1hNJvWZ5wbswpVz7Vk4w==
X-Received: by 2002:a05:6820:1385:b0:71b:78f0:73b2 with SMTP id 006d021491bc7-72ec6472685mr316020eaf.32.1797654814868;
        Fri, 18 Dec 2026 20:33:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:33:04 -0700
Subject: [PATCH v18 14/15] serial: 8250: centralize RX DMA callback entry
 in 8250_base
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-14-02f62c3f636f@gmail.com>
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

A DMA descriptor can outlive the low-level driver if channel termination
fails at shutdown. Prepare to disconnect callbacks in one place before
allowing the driver to go away.

Move the OMAP and MediaTek RX callback entry points into the same
module as the channel lifetime management. Take the port lock and
check for shutdown before dispatching to the driver. Keep the MediaTek
ring's private RX cookie and rearm logic under that lock. Handle any
pending SysRq after dropping the port lock. Descriptors
submitted by the generic receive path retain their own accounting.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  3 +++
 drivers/tty/serial/8250/8250_dma.c  | 12 ++++++++++++
 drivers/tty/serial/8250/8250_mtk.c  | 10 +++++-----
 drivers/tty/serial/8250/8250_omap.c | 11 +++++------
 4 files changed, 25 insertions(+), 11 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21cabb3109bc..a8317f0da451 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -27,6 +27,8 @@ struct uart_8250_dma {
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
 	void (*finish_rx_dma)(struct uart_8250_port *p);
 	void (*rx_recovered)(struct uart_8250_port *p);
+	/* Completion processing with the port lock held. */
+	void (*rx_complete)(struct uart_8250_port *p);
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -453,6 +455,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
+void serial8250_rx_dma_callback(void *param);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 int serial8250_tx_dma_submit(struct uart_8250_port *p, struct dma_async_tx_descriptor *desc);
 void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index d1db5a9d834a..3d4763c6c0f5 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -221,6 +221,18 @@ static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
 	return ret;
 }
 
+void serial8250_rx_dma_callback(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_check_sysrq_irqsave)(&p->port);
+
+	if (!dma->shutting_down)
+		dma->rx_complete(p);
+}
+EXPORT_SYMBOL_GPL(serial8250_rx_dma_callback);
+
 static void dma_rx_complete(void *param)
 {
 	struct uart_8250_port *p = param;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 6aab0ff59a7a..e8eea38e039e 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -173,13 +173,12 @@ static void mtk8250_rx_drain(struct uart_8250_port *up)
 	tty_flip_buffer_push(tty_port);
 }
 
-static void mtk8250_dma_rx_complete(void *param)
+static void mtk8250_dma_rx_complete(struct uart_8250_port *up)
 {
-	struct uart_8250_port *up = param;
 	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
 
-	guard(uart_port_lock_check_sysrq_irqsave)(&up->port);
+	lockdep_assert_held_once(&up->port.lock);
 
 	if (data->rx_status == DMA_RX_SHUTDOWN)
 		return;
@@ -187,7 +186,7 @@ static void mtk8250_dma_rx_complete(void *param)
 		mtk8250_rx_status(up);
 	mtk8250_rx_drain(up);
 	dma->rx_cookie = 0;
-	if (data->rx_status == DMA_RX_RUNNING && !dma->shutting_down)
+	if (data->rx_status == DMA_RX_RUNNING)
 		mtk8250_rx_dma(up);
 }
 
@@ -212,7 +211,7 @@ static void mtk8250_rx_dma(struct uart_8250_port *up)
 		goto retry;
 	}
 
-	dmaengine_desc_set_callback(desc, mtk8250_dma_rx_complete, NULL, up);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, up);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 	if (dma_submit_error(dma->rx_cookie))
@@ -704,6 +703,7 @@ static int mtk8250_probe_of(struct platform_device *pdev, struct uart_port *p,
 		data->dma->fn = mtk8250_dma_filter;
 		INIT_DELAYED_WORK(&data->rx_retry, mtk8250_rx_retry);
 		data->dma->use_rx_pio = mtk8250_use_rx_pio;
+		data->dma->rx_complete = mtk8250_dma_rx_complete;
 		data->dma->rx_size = MTK_UART_RX_SIZE;
 		data->dma->rxconf.src_maxburst = MTK_UART_RX_TRIGGER;
 		data->dma->txconf.dst_maxburst = MTK_UART_TX_TRIGGER;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 9381be0e39a7..7d4a28d3b171 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1022,16 +1022,14 @@ static void omap_8250_rx_dma_copy(struct uart_8250_port *p,
 	tty_flip_buffer_push(port);
 }
 
-static void __dma_rx_complete(void *param)
+static void omap_8250_rx_dma_complete(struct uart_8250_port *p)
 {
-	struct uart_8250_port *p = param;
 	struct omap8250_priv *priv = p->port.private_data;
 	struct uart_8250_dma *dma = p->dma;
 	struct dma_tx_state     state;
 
-	/* Synchronize UART_IER access against the console. */
-	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down || dma->rx_terminating || !dma->rx_running)
+	lockdep_assert_held_once(&p->port.lock);
+	if (dma->rx_terminating || !dma->rx_running)
 		return;
 
 	/*
@@ -1128,7 +1126,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (!desc)
 		return -EBUSY;
 
-	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, p);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 	if (dma_submit_error(dma->rx_cookie))
@@ -1630,6 +1628,7 @@ static int omap8250_probe(struct platform_device *pdev)
 		dma->rx_dma = omap_8250_rx_dma;
 		dma->flush_rx_dma = omap_8250_rx_dma_flush;
 		dma->rx_recovered = omap_8250_rx_recovered;
+		dma->rx_complete = omap_8250_rx_dma_complete;
 		if (pdata)
 			dma_params = pdata->dma_params;
 

-- 
2.53.0

