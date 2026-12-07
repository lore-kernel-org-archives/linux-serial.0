Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676385;
	b=aDQUQDB35lTX+2J4NHOEGcJs81n8+mXAwrmOwTPj6BZoNcYpDkRMvvRly5W3I8SVx07x
	 zhiD/FO0INhW3S6e6TL7rc5oDvwrhJLsPMlyyJyfCQy0W1iw/T4q3UZGIm8drFIvr89wZ
	 LsUngRZ5GGMRKUc7ruEi24q2oWw5XyBUYR9aC1uOjPqRi1jUvvwrhN5KqcYC1tJsXiiWP
	 qfA1H5q3Rc+DafhIhVcTmtNJvl5dJ41KvbypzRj9KyJEsVVbkxzqW3XQu0/6mKyQQIllr
	 J71CP4WqMEXWCSzPnX5Mw5BzHRacElibTmRZ1sOvTA565uIgbcmvAOwgI81bjX/4PCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GY1V7kkIQ/MtJsYzajairsHIZxZm3okPi+bqkldrKSg=;
	b=jdDG5g8lUC3i4PaDN0gZlzBFHHp9bO2r5QiHGk+rMiO8KtqR+TcksB/RGTDnGED64C5K
	 2S6Vjb+MgTf/n3ahsvWUzac6weRQPbkDu3Hk00nBa7QLcez7buaXTpdxMBq50d04DOI10
	 SFQWkhp83jK9/ySuIBsjJWe94mxZJYmKpEXXDL/EtZOS5pfzb9Je8u/6pVlgQY8eNFvev
	 nhpxKZCELEUJiI2wKD6rIIkNHlEtUIAPt3UIQg02K4PqHEbICxmIZOszrhll1KWXX0wyY
	 DFn1OnTY+0G8C8h2hcRAEY8M4sBvDkqR2Nnmecer/Bd2Ge55+2uXnqnwN6LzK7kBvFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGrjuDLv;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1E7606A33E
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 20:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C1E7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGrjuDLv
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-703be215729so1619900eaf.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 12:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676384; x=1797281184; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GY1V7kkIQ/MtJsYzajairsHIZxZm3okPi+bqkldrKSg=;
        b=zGrjuDLvkNwNCQROWVDWHBbbVGoz51UOLyl2bJ1LYGOfmcaaQBUknMtFqx9/wSbxK8
         pejAdEHpsOGE0HU42RJgwpX8aqFTVrojLjyB6n0EYmfC+WI/QCKZzXLqkdA22307n3FR
         xBooRUsTMybz6wNgh7mAMbRTb6zm37Gk/o27ztIi25etyCdWPF3xtyUFX0Ed2vLD/Kux
         FRPCjYvC46N5LFEPfMvncMH6+UELJ0lZfUSXsChGPUJJ31D715p8dlwWRpHSd9ebGmpR
         IM0c+rwr0+ZE5cULZt6xek5CVaPHphQ7uZpuykYPxgPfVazNRG8xd0Ln7bb/lwiPGab6
         OF6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676384; x=1797281184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GY1V7kkIQ/MtJsYzajairsHIZxZm3okPi+bqkldrKSg=;
        b=UWzT+0HVt8631igVbFujLDMzVf3kkB77tofy0QVPwcQpbsFZscE5ZPglJiGC8eIX/R
         yLYWS3xLrFhVTf+nSS4bXRaqBr9Zler6DEkmA6bPmMXZ81R2Q0XakUuom9zxICccWdmC
         H8xhJlgtH114hdQgvYZLPtYP8BwDHNh+OVznGZpoU70UVf7ld0TC0AdZ+i45Ce2BidC1
         vCiv9bNLl6aoY5D+LoVsSreBAAehKdedJuXhVhPqBPZ3JyoCP9uVKQFQT11PJPutbdpJ
         4CK6MRYW2qG7DmMMgHUz0th/1EXN2OKEiu9WJpvUVAQyFxcr45ptYjx0ZG09H7co50kr
         phow==
X-Forwarded-Encrypted: i=1; AL+hErHuQQsOCARGhN+xetVOL87DQAdVyRNsKA9yRAHgJsGBL7roX48gUVtszcfhunoFZ9L+HVAjcss2px/MEpA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fQUM5f80NrDGYvHHieBNrOHJm1GqWkn69JatYOkkSW6LuVPOK
	59tFJYByPfUMFu4969NujJm/leN1dbCc8oc8TqxLQjfnOHkthSIcZxyb
X-Gm-Gg: AZFdTZfaeerC/gLz65eRJv6seVGYp3ndKAEJ0aE0q0xLT9e2thIUKhb2sQubp7HDGh1
	wX3ptGSETktp/z6Ql2JjNd4NDxdis2FMbBj99kNcpnzX5KKehmyPaDzIP0L7ci/EikpORjn+czZ
	DijcS++wApmgticebjgdv+eqez7RnvkOQV12CmrVSLdOFxGELWxCe0q+9NX8/8HRyT2UtroRkud
	oDVPDqD9mGrUpyx+m0SCjo/kNoMg1l0LZH2q1xEGjk6f3wAMLCI8zg7uPbnJJ/1jwgbpnCHTtmD
	ysW4SbZeisa15VwO+9ENveRGfyFdU3w98Q+M3Gss1tp8Fyv4yCJ0m3LtRvVIb/d13I9huP4FA/4
	+sM2YdhuzJpuGkuWGBuE6MSi185uqLO9g9qnW0BG2xWZGzwtfoWS/LxUDw9cNKQWhoIA8GvCaCE
	BPGaehpBbVAklhtVZVyHpTBto1rZd1oKILS5ObdQmfWUk4S9crGD2hacmYqq4mVwyEJ+m7X6ddh
	6pYtvtRpTX/T7QMjumFZwfqepaxBeZvIRgXcIwLuo8tERxG+PkRKbfRQCFgGnuyOPNYSUMhIE+v
	3vceljBhmPjFZrkPC0/v1OFjIhUb2AimLj69BTASrIWk+spIRK48x8kRi/DLtp5LL4Ca0zGi8js
	gcvZOsn3Ffu/+HyTTjIEBFNvEXdHdcLnPgA1MZl4EeCb7DtGLoeWYXmGfZPHgw99FEiVVlOlNvO
	WpKvJFVl6LYK0rCVUxz/dTOHkc+RlWTWnUoAs/zUeRIJSpYLZTeHxFwhg=
X-Received: by 2002:a05:6820:c751:b0:71b:7d6f:d400 with SMTP id 006d021491bc7-71bf2038cd2mr6061039eaf.22.1796676384293;
        Mon, 07 Dec 2026 12:46:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:12 -0700
Subject: [PATCH v15 3/8] serial: 8250_omap: serialize RX DMA completion and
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
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-3-89aa2d4c614c@gmail.com>
References: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
In-Reply-To: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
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

When shutdown or runtime suspend flushes RX concurrently with the DMA
callback, both can account the same transfer and insert its bytes into
the flip buffer. The callback holds the port lock, while the flush paths
relied on a private RX DMA lock that the callback no longer takes.

Use the port lock for completion, submission and all flushes, and remove
the now redundant RX DMA lock. During runtime suspend, try the lock
before resetting the UART or changing its wakeup state: a port-lock
holder may already be waiting for this PM transition. If the port is
busy, leave the hardware active and let autosuspend retry.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 53 +++++++++++++++++++------------------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index f89eaf9962e5..cb4b95bf7113 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -147,7 +147,6 @@ struct omap8250_priv {
 	struct pm_qos_request pm_qos_request;
 	struct work_struct qos_work;
 	struct uart_8250_dma omap8250_dma;
-	spinlock_t rx_dma_lock;
 	bool rx_dma_broken;
 	bool throttled;
 
@@ -771,8 +770,10 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irq)(port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -898,7 +899,6 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -911,6 +911,8 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -992,15 +994,12 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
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
@@ -1009,16 +1008,13 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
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
@@ -1030,8 +1026,6 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
-
 	if (dma->rx_running) {
 		enum dma_status state;
 
@@ -1044,16 +1038,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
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
 	desc->callback = __dma_rx_complete;
@@ -1073,9 +1065,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	}
 
 	dma_async_issue_pending(dma->rxchan);
-out:
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
-	return err;
+	return 0;
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
@@ -1535,7 +1525,6 @@ static int omap8250_probe(struct platform_device *pdev)
 	cpu_latency_qos_add_request(&priv->pm_qos_request, priv->latency);
 	INIT_WORK(&priv->qos_work, omap8250_uart_qos_work);
 
-	spin_lock_init(&priv->rx_dma_lock);
 
 	platform_set_drvdata(pdev, priv);
 
@@ -1795,13 +1784,20 @@ static int omap8250_runtime_suspend(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
+	bool flush_rx = up && up->dma && up->dma->rxchan;
+	unsigned long flags;
+	int ret = 0;
+
+	/* A port-lock holder may be waiting for this PM transition. */
+	if (flush_rx && !uart_port_trylock_irqsave(&up->port, &flags)) {
+		pm_runtime_mark_last_busy(dev);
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
@@ -1811,8 +1807,13 @@ static int omap8250_runtime_suspend(struct device *dev)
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

