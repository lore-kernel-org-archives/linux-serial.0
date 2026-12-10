Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938595;
	b=bhCyuWMDNnjWrHIY9lJruwWeAvQSx9mFj6hdUt4wb2JCJxaj8LAaybFfXLjtXf3rcV+d
	 uWzboMAo7wibyuJ8WYDLrqpYxf0OvLkRrcIaGpe66lk5/0H+eymcih59k6TM1gR0wKSx7
	 keIJ26j7xJivyRVVPpDygY5SqZbZfkIc2XXreeUwlYFMYDrKhccV7btAF761mt2fM+16E
	 qTEFXCUPNG6yMNMDBN/K31Avedvw6cl/VRktnK4aYbdY0HLEDF/h7p4aXqg3pYCqOWOQL
	 cpaF3WjxmviCLi5Nn/fQe/3SqcrY5rkLdbuvbH4KJYJAEZ2rW73yR0DouZHgjv9JMgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
	b=oxL4wniqo2qhMXsksYSZKxi5IE20spKY00i1e1A37fgYuaIS4xus7YL6unRYzZ3nJhty
	 uEwqOGoEfAS/Y9GK03dsy/0BY4WOuVVi1bYvNzYMsa0XX4pZ/7fPbYHQYm4H3lJmcYx71
	 gvJnjHC4U2g9QROCNk6iRnv/4zkFIHR9xKWHiCTNVgV2w0uVG70qYu1t4qkEihj2MXXu7
	 kDcYLGgXrA6R0HIX+CTu5LuJyGYBk1od6ONC7/Ce83tB9xTm2dYxUBbcaJ12WVgGevmOL
	 RVGrlHuZwwdo/1WRW+RkwrX6zuI9c6BRkAz42sZqj1/eCOWNK8ASQ9vGIiiY6sVxMVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la47OxPx;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D68606A335
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 21:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D68606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la47OxPx
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71c3e90bf4cso234629eaf.1
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 13:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938594; x=1797543394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=la47OxPxW2CcvnEGn+75SxNfhYu+sP1/jdpurA5P8MESPwmBxCo7Dm0Cb4tO832g95
         Z5nl1jhPJ0k5v3F0Hgb+BWLh5oCh+Hq0T4OUMXzHQMClHoBMwrozb6thqB8O9cQ6ArON
         x5MkaVqL0+DIj0+iZibE2yZGS3LCPO+VuY0Mw/9f57+kCthF5zNNiOsdkzkdoRhlMcfB
         RWmTM2iYD/Osrox6XpMtRt3xSbVJJDe8coXmHfPKtioTCpTV4nTWAaS1TCszb4EjTwYk
         lARt2PXq2G0R4ypEO3K9ICsumQOH0OMsXgrDzSyl9hgFrXaZKwVZ4JRWl9l6MEgIRrvJ
         Ymjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938594; x=1797543394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=nirRSQIk+E7jLGYjLCRgdTDqaS/RcaccFtf8UzS+wEJJhdf/nJZnB/UMj8q+9fD3/L
         D4BpL1g/nvSPJN6jtVgygapvt2DSuuM40Uu1l/xW6c9WrjYYlSPaH5SdUdMD6VxIwOwl
         gO4Bu+/FLR+wgFHN5JJ+YH3CvPlgs+wlVNAMXC8P9eLR1r378T8JghcXFpg4Oq0h4wNj
         E0kyAauDdthgruh3mFcBJjiKPdbtXSOrn3YaTJSoahW0IMmnqbamX29rqUJZZtyjj2MH
         LZ5Cje1nJT49j140XXnB/w1+wWMeSrP3PuluEAW/NYVY366P8bGFcmTSmxzUIXi8Fz+/
         fTTQ==
X-Forwarded-Encrypted: i=1; AL+hErGw0LYTcHG1SF2bjNogM1jpalC1U7eu+bMmPlaWb8iTuekAFD+2PwQNKjGxVCJSOv+CAFAVnarNkfV/KC0=@vger.kernel.org
X-Gm-Message-State: APuU4Z++1CrLDbXKNfwfP54R1yrQQQsXF7IQZCD7khFRTW6wAceh+WLD
	uB1O99ZVVimtoY7zKuEXT26yJRmzcNJCgJlOMRc7iQZOskn9mXN6XBhE/3Y25OYD4+o=
X-Gm-Gg: AZFdTZdSDRadCvmc8Yb7WRd5SrT0/leAZhW/qljVwDuKR7EMFXuCh8XzgyymuQXDcXx
	Tg6FEBGUfQ1662tEgxfd4ndqY25iJjw2jCSSdEjCXL3BLJz7Rleih2lmEobXW/5dJdOVpY7Amo8
	ZjWBeeXsjBHyEoxzbCv/4o+sLuoVHeyB12uyAw32ZsFDuzyNWSFJSaGypTAqoiCpCQmwpuiiPjJ
	ghEWdsMbVfXAE4Wk6QD5vWsgGsaCIG++MRxi2Izk/FGiIWVzpUs+EGJZSPgYAXiR0xvz4bTxayO
	uvYSOpPthNYJDt+y7jGvRKuCH2n60f7jZuNY34lYk7wzzQnKKEBbU11GoquvkuoBVIhsyFwpxXv
	z+zv7mkgMoBZan8kwnfvhYP1XnMj3z9+rsKIlpKWeYKAIbLNh21ARK0E6520Za/iFdxDibqSyhY
	lCY8r4L2HLufuyqLAKNFhIKwx4DO5qCn9FTwh3Nm9WJ7ia8xYdR+j094BjRrjWqPYGpyVkh80ar
	ex9Dq0VandOVnHXV3M1wNHxfhzk2mJnyzwV2UI1hu7vVJM5d586or+obi1QagdFD7acGQzPpIJS
	5Jd/KVTj/g4//LOENl7+2rR3/YUIVknWttSbAnP+rARL1mCZo6MX7qs2QX+wjGiCxnkcFjXS+X9
	sulsWSZaBGU2FttYMFizVNsl6R6BoUnFLhcTAsJPNTA6nwitM4/b2BTWEvHoDBuJOJydLcfIFn6
	X0mE8YSIsnkM0p+ABERlafNdxP+MeBp31E44FtC0RJ/CC44eJJ5YNqZ3ZDF+WB4cIQRX8e7vABw
	2Oa5Z2L1Uo0eWGVSizWXMSGEg==
X-Received: by 2002:a05:6820:290a:b0:71a:ed81:a2e4 with SMTP id 006d021491bc7-71c4cd5986fmr355956eaf.12.1796938594127;
        Thu, 10 Dec 2026 13:36:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:24 -0700
Subject: [PATCH v16 1/8] serial: 8250_omap: separate locked TX DMA
 completion processing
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
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-1-1c9fbfa68c5e@gmail.com>
References: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
In-Reply-To: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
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
 Timur Tabi <timur@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

TX cancellation will need to finish a flushed transfer from process
context with the port lock already held. Calling the DMA callback
there would acquire the same lock a second time.

Move FIFO accounting, delayed register restore and THRI handling to a
typed helper and assert that the caller holds the port lock. Keep the
lock acquisition and shutdown check in the DMA callback.

Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4484bc25df66..f89eaf9962e5 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1080,17 +1080,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
 
-static void omap_8250_dma_tx_complete(void *param)
+static void omap_8250_tx_dma_complete(struct uart_8250_port *p)
 {
-	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
 	bool			en_thri = false;
 	struct omap8250_priv	*priv = p->port.private_data;
 
-	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down)
-		return;
+	lockdep_assert_held_once(&p->port.lock);
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -1123,6 +1120,18 @@ static void omap_8250_dma_tx_complete(void *param)
 	}
 }
 
+static void omap_8250_tx_dma_complete_cb(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	if (dma->shutting_down)
+		return;
+	omap_8250_tx_dma_complete(p);
+}
+
 static int omap_8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
@@ -1159,11 +1168,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		 * the DMA transfer. For transfers smaller than four bytes we
 		 * don't bother doing DMA at all. It seem not matter if there
 		 * are still bytes in the FIFO from the last transfer (in case
-		 * we got here directly from omap_8250_dma_tx_complete()). Bytes
+		 * we got here directly from omap_8250_tx_dma_complete()). Bytes
 		 * leaving the FIFO seem not to trigger the DMA transfer. It is
 		 * really the byte that we put into the FIFO.
 		 * If the FIFO is already full then we most likely got here from
-		 * omap_8250_dma_tx_complete(). And this means the DMA engine
+		 * omap_8250_tx_dma_complete(). And this means the DMA engine
 		 * just completed its work. We don't have to wait the complete
 		 * 86us at 115200,8n1 but around 60us (not to mention lower
 		 * baudrates). So in that case we take the interrupt and try
@@ -1202,7 +1211,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	desc->callback = omap_8250_dma_tx_complete;
+	desc->callback = omap_8250_tx_dma_complete_cb;
 	desc->callback_param = p;
 
 	dma->tx_cookie = dmaengine_submit(desc);

-- 
2.53.0

