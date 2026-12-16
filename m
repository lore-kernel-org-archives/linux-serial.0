Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400226;
	b=MVCeteIePNjOdwFGTh0kuIXQsYdCbCKNJE3eXers6KlhE+hWsOpmucLAenrBQk4Eqs9I
	 nYv8NmUgfyWrEqj8kYQx09goo15fJ8dCITBUBAnQwdUm/AkSd95PgKcbZxFuU/VkkaDMB
	 6L1XdAEXEaNF9H4QVdW2udu6XUdhP2Mzyrs8YNjDv791mq77wWUlU6Tym8wVJ5NWqhf9V
	 wLkO2EBIa1AieGQIxx3BFic8owqV5/SiDH0pIebLd1kDEGG6O+IsqyJtNI1xWAAL5xrOj
	 hFUc9BQ6DgbirXfJ61EFdESHcofbK/hHj8SW428zgrL+bdHFWA995rl7I/3uL7rk1+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gT5L0LCZq+hE5v+Xygb6OQjqfZgyAnjsXUzOsqeb60A=;
	b=azlIRO7hvd/F8gUD4hyI3NuaAUWYoJQ4OtWsTCHv9abdI3BYhTdjxVQ4k9cyoQQlPot9
	 Now09oO4SfsAYdlJ9O8rYEnV/E1N65w0X/FIXk+CgKtAuN2YgOT94rX7MtWFjnyiKLciM
	 BM9VV7G/YK1+q4NC1pRwJZr+KJDZ5Q9SQZ4ENCb3AuMorXvJ0YiHYQmDF3hUnlcPVsgyr
	 liLiEWQWqTFxHldDqk7pPMlBJc1xQcUaiVFk/mB8ohsg4a1H0WHxwaodQfrjh6tjtB6Hl
	 QIIu07K16fxn3p9Z8Kj7JYlm4i8bxGpatqzSN4Wfzaq+GgQrDhdr37h/cqR2lSkhP3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1CR6mRm;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF59606A683
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 05:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF59606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1CR6mRm
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-57ed36fe509so863346b6e.3
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 21:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400225; x=1798005025; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gT5L0LCZq+hE5v+Xygb6OQjqfZgyAnjsXUzOsqeb60A=;
        b=Q1CR6mRmTYxUucKqnBxXbpFF7HZ/bWKT/Ac75NN+7toUtKJywQqVwnHs68l5LAlHjj
         ReHbIShv3G1IjuXFq8gHc0FjzkAk0Oj7xl0J5fUhzVlIV3O15oiuIZiS1v2Z9/qrYe/j
         H6WsTkJ0MnayWvjdp8jOMlWTE3v6JCw4th6fcC5AU+f1mI8Sr+Q21fYsq/yCxqMqXzzA
         kjy3vkZHYo4YDUx2HBb7NQsLjVYjuPPSklkNgyRkY+IZjgO0U8NaDX4mfcV0b/pJD1rv
         W3uwRbqHG0RkS+Setg/LGV7MeCBcx8nyZwzuk+IJENFKwPs5N9ZpdbnC1dhiMnb91X1r
         YWKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400225; x=1798005025;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gT5L0LCZq+hE5v+Xygb6OQjqfZgyAnjsXUzOsqeb60A=;
        b=sMMMyOVoILOTDGw7kauZJUNsDdmdLm5ETH3SKX38ZJPIvUQScqJPLJRj7vo7ZsZPr0
         Bpsb5XDDmK/qczOsyV+mMbm8LgAC01NfsxAot/3L/SC3plP6fjWiOFnUWQR9UZOCtQCR
         isYdpYdTBvbE78UMR9KvjLiOVTvrxtRDg9uY72ZT1LMCcuQAtAElKVkJXUeM7gez/b0N
         0bikFvyXgON996eCfqNWyRH3oyaWKM9ozaMSEalLLRI+wpEffZcklRF6VpST7xk+M5vu
         ryxkajNUVYJHOI5lJ50bheR+qb1goHXaOZ289Jc0jr1S8h0E65ewGWU9qcXWOEe4SQBR
         4rCA==
X-Forwarded-Encrypted: i=1; AL+hErHmTlZeoLzzdiIQjgOIWj848/f6MnvYXTKVbLHnKTT/t2fzzCSrw4I3T70sj9JWFfiDmoHvH/4ox/+ysuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKp4a39ugTcaH9VBsag55DuMj8MZM6LLP3i3D7rZcaejdBFnNv
	cF+97vsNenhieNNbzWvMC5mZHwYPYo51gPu7vj7vLNT5CiAInxn39+2O
X-Gm-Gg: AZFdTZdsZOjDkte3hcqZRbmhyz8G1tzVVsjJYkq4izkS7cmAdJsD6lXo8or5M4MG+Ea
	2A4xGJQVlbh9Yebt4A6k3qUx2s22GkzetXp99/E6CF3oNrqiLXzRASIyN+jwb2V8ojI7dUxNGSN
	UOk82Z73/gk+YZgjmRLu1FuLMAGJAxIYWDHomoG0JBLckRzgLi4YcmzD2Hxcan5g2Q4f7xgaSOx
	/LVdCYYqYRTt+W68zXaLT5Z+81Ih3UkXz4SsAQGsPf37y1Ih1IRDTV1nFm/deft8rmbap5go7Tc
	vrUMoUk64JqEvLI40ZLfET87nIHG7Bs93Ap8YPGdB5nmUij81WPnOudUjBciRUK3XELMkbiim0z
	hqebN3WeiCSx5HMCH9fDxQlt5P10D8JOqqaf/eiBa8mAgwwa2ESlw/GYUiAvFiCAN2irDQym1Fp
	8ozVmru7UBjs0NGVZnMjPiSxzl1HDSt62Bf9SDfKkWC5+7S1SzJKiTjw+fKvXhffIZl7GlaiZx/
	Tleu7DqrCQPR79sc2ScCblt8LxtwLJ4scKMx+ZraTcSzqQAhGyYNke9tXDsiBtcOVFKWCHLx4SJ
	Q+pnnIgl68hvgY7M072YIA3HBMQxz2SFIyCpi94Yw7txzLPRm4Cg1VM/Y0qYBAI/iSFqhEo+LcL
	vkpDL6SB9KQ7jKe0KkWrAyYpX8XuYoZbm+7WlTzPbp/G7floZEDCik0QyaOFFZs2V31GJydFenO
	Vt1DfxjZdnh0iFT9n+z9V+GPdXrxm2NlnTg3Tb7dVOUYzeXIqbkQWC9xETqysOCfoAbYKxICtE4
	jI=
X-Received: by 2002:a05:6808:518a:b0:573:3cbc:9775 with SMTP id 5614622812f47-5824266fb73mr1023619b6e.27.1797400225127;
        Tue, 15 Dec 2026 21:50:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:12 -0700
Subject: [PATCH v17 3/9] serial: 8250_omap: serialize RX DMA completion and
 flushing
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-3-24b663105f8d@gmail.com>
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

When runtime suspend flushes RX concurrently with the DMA callback,
both can account the same transfer and insert its bytes into the flip
buffer. The callback holds the port lock, while runtime suspend relies
on a private RX DMA lock that the callback no longer takes.

Use the port lock for completion, submission and all flushes, and remove
the now redundant RX DMA lock. During runtime suspend, try the lock
before resetting the UART or changing its wakeup state: a port-lock
holder may already be waiting for this PM transition. If the port is
busy, leave the hardware active and queue a delayed autosuspend attempt.
With a zero delay, returning -EBUSY alone does not schedule a retry.
Disable the retry work and drain it before unregistering the port.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 64 ++++++++++++++++++++++---------------
 1 file changed, 38 insertions(+), 26 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 7a1cbdb58e92..818524da0d7c 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -146,8 +146,8 @@ struct omap8250_priv {
 	u32 calc_latency;
 	struct pm_qos_request pm_qos_request;
 	struct work_struct qos_work;
+	struct delayed_work suspend_retry_work;
 	struct uart_8250_dma omap8250_dma;
-	spinlock_t rx_dma_lock;
 	bool rx_dma_broken;
 	bool throttled;
 
@@ -630,6 +630,14 @@ static void omap8250_uart_qos_work(struct work_struct *work)
 	cpu_latency_qos_update_request(&priv->pm_qos_request, priv->latency);
 }
 
+static void omap8250_retry_autosuspend(struct work_struct *work)
+{
+	struct omap8250_priv *priv;
+
+	priv = container_of(to_delayed_work(work), struct omap8250_priv, suspend_retry_work);
+	pm_runtime_autosuspend(priv->uport->port.dev);
+}
+
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_dma_handle_irq(struct uart_port *port);
 #endif
@@ -922,7 +930,6 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -935,6 +942,8 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -1016,15 +1025,12 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 	struct omap8250_priv	*priv = p->port.private_data;
 	struct uart_8250_dma	*dma = p->dma;
 	struct dma_tx_state     state;
-	unsigned long		flags;
 	int ret;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
+	lockdep_assert_held_once(&p->port.lock);
 
-	if (!dma->rx_running) {
-		spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
+	if (!dma->rx_running)
 		return;
-	}
 
 	ret = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	if (ret == DMA_IN_PROGRESS) {
@@ -1033,16 +1039,13 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 			priv->rx_dma_broken = true;
 	}
 	__dma_rx_do_complete(p);
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
 }
 
 static int omap_8250_rx_dma(struct uart_8250_port *p)
 {
 	struct omap8250_priv		*priv = p->port.private_data;
 	struct uart_8250_dma            *dma = p->dma;
-	int				err = 0;
 	struct dma_async_tx_descriptor  *desc;
-	unsigned long			flags;
 	u32				reg;
 
 	/* Port locked to synchronize UART_IER access against the console. */
@@ -1054,8 +1057,6 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
-
 	if (dma->rx_running) {
 		enum dma_status state;
 
@@ -1068,16 +1069,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 			p->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
 			serial_out(p, UART_IER, p->ier);
 		}
-		goto out;
+		return 0;
 	}
 
 	desc = dmaengine_prep_slave_single(dma->rxchan, dma->rx_addr,
 					   dma->rx_size, DMA_DEV_TO_MEM,
 					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
-	if (!desc) {
-		err = -EBUSY;
-		goto out;
-	}
+	if (!desc)
+		return -EBUSY;
 
 	dma->rx_running = 1;
 	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
@@ -1096,9 +1095,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	}
 
 	dma_async_issue_pending(dma->rxchan);
-out:
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
-	return err;
+	return 0;
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
@@ -1516,8 +1513,7 @@ static int omap8250_probe(struct platform_device *pdev)
 	priv->calc_latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	cpu_latency_qos_add_request(&priv->pm_qos_request, priv->latency);
 	INIT_WORK(&priv->qos_work, omap8250_uart_qos_work);
-
-	spin_lock_init(&priv->rx_dma_lock);
+	INIT_DELAYED_WORK(&priv->suspend_retry_work, omap8250_retry_autosuspend);
 
 	platform_set_drvdata(pdev, priv);
 
@@ -1609,6 +1605,7 @@ static int omap8250_probe(struct platform_device *pdev)
 
 	return 0;
 err:
+	disable_delayed_work_sync(&priv->suspend_retry_work);
 	dev_pm_clear_wake_irq(&pdev->dev);
 	pm_runtime_put_sync(&pdev->dev);
 	flush_work(&priv->qos_work);
@@ -1622,6 +1619,7 @@ static void omap8250_remove(struct platform_device *pdev)
 	struct omap8250_priv *priv = platform_get_drvdata(pdev);
 	int err;
 
+	disable_delayed_work_sync(&priv->suspend_retry_work);
 	err = pm_runtime_resume_and_get(&pdev->dev);
 	if (err)
 		dev_err(&pdev->dev, "Failed to resume hardware\n");
@@ -1775,13 +1773,22 @@ static int omap8250_runtime_suspend(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
+	bool flush_rx = up && up->dma && up->dma->rxchan;
+	unsigned long flags;
+	int ret = 0;
+
+	/* A port-lock holder may be waiting for this PM transition. */
+	if (flush_rx && !uart_port_trylock_irqsave(&up->port, &flags)) {
+		/* With zero autosuspend delay, -EBUSY alone does not arm a retry. */
+		if (pm_runtime_enabled(dev))
+			queue_delayed_work(system_freezable_wq, &priv->suspend_retry_work, 1);
+		return -EBUSY;
+	}
 
 	if (priv->habit & UART_ERRATA_CLOCK_DISABLE) {
-		int ret;
-
 		ret = omap8250_soft_reset(dev);
 		if (ret)
-			return ret;
+			goto out_unlock;
 
 		if (up) {
 			/* Restore to UART mode after reset (for wakeup) */
@@ -1791,8 +1798,13 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-	if (up && up->dma && up->dma->rxchan)
+	if (flush_rx)
 		omap_8250_rx_dma_flush(up);
+out_unlock:
+	if (flush_rx)
+		uart_port_unlock_irqrestore(&up->port, flags);
+	if (ret)
+		return ret;
 
 	priv->latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	schedule_work(&priv->qos_work);

-- 
2.53.0

