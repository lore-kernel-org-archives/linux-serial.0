Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378606;
	b=wFsV9ZXVBA55/4Y0Dt/VQx/D2codXvMNSEAKgOJGGEFBS+9Y5893L7Oce3BCTaFlvzxq
	 zVX9WcreFeIddMB8yRhD+0YBtB9/YbTXBMrEw3YAJj9L9RUX5ZVUZQgnYfEd+8qP6whEx
	 /WSaJPa4BnQLetHE1d1EHXyIPUeHQJDgqqxdhEXMVL1E40pnjYAzJZVcU++z0h+NE2Iay
	 ZxZljmGfqjKWyMcPpayKxhHgQXb/LTpGZ7jfwrpE8g/aNVuTeokp8gGIHc7QnpjQkMq38
	 Qau/nMJk53B6qeMyiaiMEgIEDCvus40gdhqvgWsBfU79qmS614ARCLwx7PuYPpar8aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
	b=KGBB/PMDobI7ZzOCQg6xrVRFo7UGhkB9YJZc5R00oA8DvNdlM0Lk6T9yeTm+ar5FEUyX
	 shU7F11F6/3lFlMejWex3KtnuJmIHP/3bIjd8YO0zHNtNIbuQEKljw+8v9JVSX4xEfD9u
	 7n/twywEpRrAEPYvPE8WZtJjeMA3uXoOW8Dmg7EKVr4bJYwva4dHWwtOIIimcwOaNNPlp
	 D9pkYRSoSgk0QR0BlB3mOKLmRmVKfDQXlhATAvsVph2Xio8TjC5Jgtxew1d9/9C60JVRn
	 W30jEKOfZbgiVeRwONKh4RGX7YpzEItL0rJ7zG0JqdpIljKL3DA2Ecb2oZfgyICGV8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObuYWfOY;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2F8606A698
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F2F8606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObuYWfOY
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57e49de1d8bso412258b6e.2
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378605; x=1796983405; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
        b=ObuYWfOY9qymAgA/TMprtEl7Sgt213yjfEWu6O1IX/OIuxqaM7A6kR0aGotCM37C61
         v3m0FQFxoXtrwEz2xvJDM1UaqWyaEZenJoxIpUineTyoY6O2MdjocvRKl66rpiH7cuM3
         gK3epoiR3+r/93MlitDHbE3G+dNgpRHyYG5lnW18ecbSeJsHMQvCzZfvta2scvvXxo9Q
         sPV70XUV6IeHtydggdlY1IFSDnJJ0uXPtzuj89xImV2LzgDt8mr8k0Xu/vngR6u+eqtu
         AKUhrF4qDq1r13taYDrv9Ry9F3c4oiwXqe834Dc9JMru717bQa8mHmmm7RLBPc45CRSE
         1fuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378605; x=1796983405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
        b=hn5klXNCacjT0XdB2uGt4UYjnK9ldQxxe56eKP/V0zIsmUu9L4TZRtAyWOPxmulw/k
         VzYcdsSolwc3v6qz/XOsurzWVZ+tVa7vWyPAkzunG8zD4JYEUgNr4UkVF4dOR6v1Eh3p
         fRPL21boDth8Hr+jM2XGRNgScowdVcxR7fM0cJUqjvdRzYe6loZrFHDsyrNuSfwwZsuE
         deJXui1+1UfmiHy8d0qw6WoFBd9xa9cZYM6fSXkr1FBZyMRDy8oTlqVpag5+1leU9xn1
         1ayEMo/rByF8b8/2De1YscN9sZ+yFCsk/1KfapNoLbkA+Ma9wwYb8TpGcmvvKpAyrw/O
         dLnA==
X-Forwarded-Encrypted: i=1; AL+hErFIw3ETd1zim6SF/95a8h0leC2OgLyrGUb0m/Scf3wQjarUTIUKUjklaGcrLDNoRLsKStbl0N7NZTRmVjE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9w9lYuUcw3ANz2RpGdPAZRS2SySm5d1W5Z9Guc09DTVml7DS/4
	17TvgryKt94EdnObEcaAUfH9KEoQJvd8rXQBrKYoteehVrxuliJrozbL
X-Gm-Gg: AZFdTZcmTB+DlJjleMfcluInC5ZCQshiWJaFI4evQEKvqPq9wqnsMwWYOom/2dDo3aK
	Jg/9CbbbU5wFsrNC5Clim4RI/w8iYodb+WHMnxW7TsFTPFWFmx2sxfqCcENbin+WgKp1I6Texia
	rdiAnnXy4vOxjX1C4JOnMV706aHL6lyyhzCk28g3omWvDliYuRHB3dEg9pdnplKPK3ifPQVfDdP
	B1bmn1OfaIA1C+vn/RqFQT2Zu+jjGBzhU6J7iLpkSn36ZMrD2U2kcxA8SxBYiOm/gert6LZOZ5z
	LvqQdy2/j3uzRmKvveA8dH4xsUZdzWwmq8EnPRAL3lefHrjuIZh3Wb12eR1hXWukWcECIwXDCrr
	m2ptDoj9rY/QiO9IyAkRnWwJCBiX36oMDuWb5vULvzvJxHydh5ODfb7BjbYi3kb+hYq7tGPmxxu
	puajXzd/5X8j5+tJ3DgM6Iu39AnjmgHsntcvi9DjUQlzVxc1ScfJfdi6IhYrJmkIbVoa7xjIoQt
	WSwISEl4wJGjxH7k5p6Zahc79V5y+6SU1+f2qZsuPIkODktc+ZbtxEOXi4PwlkVHaf3KwjOLm/8
	Y4TkpQY9uBzZRB6yVBQiMRoPM7usHSEnYtegt2Wk6HJkY9xqf3GZEZzEKOYaY5Bnd76K8Cx+IEK
	avI5qe14c6gUHojn+f3gWSGEEGsGNmPxY+BJBrWcxVx+mGd70C/PSmO+MWoo44EeBNRy6bvZ1ZB
	oOll23YHFkYAHb9AR04Uw+Z5mDUIGeDtUiwfzG0/c3ME5eFBZ9ef9QJfA=
X-Received: by 2002:a05:6808:4481:b0:572:8f69:6b0b with SMTP id 5614622812f47-57f206020a4mr1321728b6e.25.1796378605313;
        Fri, 04 Dec 2026 02:03:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:12 -0700
Subject: [PATCH v14 3/8] serial: 8250_omap: serialize RX DMA completion and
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-3-b691fec8097d@gmail.com>
References: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
In-Reply-To: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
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

Moving RX DMA locking out of __dma_rx_do_complete() left the DMA
completion callback calling it without rx_dma_lock. Shutdown and runtime
suspend flush RX under rx_dma_lock but without the port lock, allowing
these paths to overlap the callback's buffer accounting and flip-buffer
insertion. RX submission and UART interrupt handling also require the
port lock.

Take rx_dma_lock inside the port lock in the completion callback. Hold
the port lock around the shutdown and runtime-suspend flushes, matching
the existing interrupt-path lock order. Assert both locks in the common
completion helper and the port lock at the flush entry point.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index d18dca27a4c2..5e8a5aafdb6d 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -771,8 +771,10 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irq)(port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -898,7 +900,7 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
+/* Context: port lock and priv->rx_dma_lock held. */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -911,6 +913,9 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+	lockdep_assert_held_once(&priv->rx_dma_lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -977,7 +982,8 @@ static void __dma_rx_complete(void *param)
 	if (dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state) != DMA_COMPLETE)
 		return;
 
-	__dma_rx_do_complete(p);
+	scoped_guard(spinlock, &priv->rx_dma_lock)
+		__dma_rx_do_complete(p);
 	if (priv->throttled)
 		return;
 
@@ -995,6 +1001,8 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 	unsigned long		flags;
 	int ret;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	spin_lock_irqsave(&priv->rx_dma_lock, flags);
 
 	if (!dma->rx_running) {
@@ -1811,8 +1819,10 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-	if (up && up->dma && up->dma->rxchan)
+	if (up && up->dma && up->dma->rxchan) {
+		guard(uart_port_lock_irqsave)(&up->port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	priv->latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	schedule_work(&priv->qos_work);

-- 
2.53.0

