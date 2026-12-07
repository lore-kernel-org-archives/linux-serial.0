Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676393;
	b=to1Rzx65LVcVWrta08gReeQK3UeiGZ6baSE0n0aW/BFSBMCZ/49a/hJ+2Q5hgGkGLfmL
	 NEnHM+WfwJHFcWvsVP99Op52XMl1Jtd9xwVBjuBoqzbQPhOwM4q7Dvn+OtnpT3Ztwb+S/
	 gYcERdrSjmwN/5GgMoLJUPbykX2OH2Pf1Mn9d4QSMNCpTgnVR4vFqtWrrjNjr6XCt8Lwk
	 mXQ0ptvuZMjp/5mxIQnSxuNnHepDNBGkgXaVuD+Gl4MbL5Og9XjbFWCI26j/8GklZSnNx
	 y2eJwfKzIXNqOmiG58z3YJ0VfGvRuobUhsJOzo/gaI0kXR9p+1HYUMagH/gSpIZAXCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sLNs+GTGaCJ5FKzlZo2JLkR8rGNjbvSXbyP5lTJePk0=;
	b=U0qHRmYFogEimejD3LTkiYzYgsfgKDuFyOEeDRtyfIi4DMl46olOnKuABYo9ZJD7UCl+
	 4xH5kcQjNMZe3/b0am19l6t+5WqhzIwsMjecJF/6ImVeMwcHpATHcrZbAyZ+rWwe2UQ/h
	 frjsYevZ6RpGN1RQ0614BCHdM+gNWtIGo/qJuq5/+4E1vVmQ0tp9e6PBJ5/RyFbysjEFq
	 wCfwzZB2tBl8YJ728p5+PBJrULtfbLRAUqXTtUIQaq8M8/XSpYjjzXEVcjSMESiusLA5Q
	 PhzPjSUCmLBnCPc0XJNJLRQenEZDUFEYM+PvQKqpW+UyOdo2//jnBmlDO4DCLjZRZBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZPG+ELh2;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A277B606A688
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 20:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A277B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZPG+ELh2
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86288992de5so178639a34.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 12:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676391; x=1797281191; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sLNs+GTGaCJ5FKzlZo2JLkR8rGNjbvSXbyP5lTJePk0=;
        b=ZPG+ELh288+JMdpDDE81hqz9cjv3I0i+FNeDC+4FZZlebYeafX4ijOKjZ+uihNTV19
         iWscbHKWL3nyDCx3QzacHcOf7DW2UNZOcZgm3kxLS/trLNOYEO29Na8fI6RXYqeAHlJ6
         1FSUc1E+Vg/5HXUQC/+F9bhuJU5nsbb1Hv55NURPwo8cyyuCLo+C1uJjsutn5NMXAvrP
         MwqtP3+g3Oeq2ADn2oag2OWLGtlbiApGZdzeYYfU//kweL0OMqBjOSu1NhTBWqUxkDD8
         TA607K1hJnyPMgXlJRVwaZTwpzQEAaoFFdd+9u7bcuA1ki+J5vEkCl8866v7Sfs/lOr9
         q0gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676391; x=1797281191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sLNs+GTGaCJ5FKzlZo2JLkR8rGNjbvSXbyP5lTJePk0=;
        b=MctlxTC+alrIZ0HaQmlP+62Daxd4kKs+dlLAmdpZprc7V+hOvt6wrGjY4rdRaCEOG7
         Z5cW+uJqyLSPE2OWE8XG9K7Nics2rH9dBnL997kkpVo3wTMLk55gHovoTZ2lS87SsbGY
         gmTEp6Gb9NVDOoDYyBfc6HRzF+RuF3x6ZW0E5DPSBsDAnw6jJUHBXrwFtygxFv268gAR
         aMdtXQParCwXSKZGc192LU6Gur7X6j5h/EEsSRrtV7vxGwr+OWUl4e00s4Pn5Ruxm61e
         yWH8Zsq3lch6IAWTq1yKcNoU5NhLL0dFIgHpNKwWf/pChfA7i979hMZ8Zh2tGWKwkdWR
         wCRA==
X-Forwarded-Encrypted: i=1; AL+hErGuIvgrISKZ+2MXYOJY/krAMuWgB/S9afom0jPxxJbjHQyUUAl3bu+/c3p32uJYSXOcRDvb8zJ1xeuBYww=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zG51KMFiFFklPQWppY6tyLXULghvav++9s2O00d3RsFTDVndD
	EGvK2Q8URLd+iNYPTfR117okPgBfs2HsBMPMzFhKUICj8LvZ58GqqwoR
X-Gm-Gg: AZFdTZf6xhRv33fl0QHNbbyR9iI3OH+Crq/TjPzLky8zGtVWHOtejxjx956rQ2ff1qn
	1wj9CNlEAt1OZFaFMOtaKsLnOHPsBqjjpsZVVM77EntrmNuCoTvxYmGjKsaGC1pGQc50H/QdYg3
	9zsuFlBOJDJ5Y+RObETOP1VDdKhBVsMpRXbblMHq6I3kL9dTanasalVqvkiJRRCbLjMKkF6yPgg
	ynBPNif6UdS2hfrPG1zIRIe3mEGfz/VUTrNgmTYKq0kHXZAdY7qLzo+UTEWKdIezwCW0/e1iRhC
	ULxYKsDd8x6OZGw1+NbZ8Wdxt1Avc94EpUGjperIaAUL1R1tocj+2t32/VwsS661K1XClviD9XT
	Fy69oC09M5Iz4BoWe86HrsY/UvPfhQz80QwEZyWImjjbxrrCYuPjqmqJjAWbDSP30SXrNsh0Ffu
	i44XP5Uvc60GYYmZ8Ik9jRXEmAJwjSNuvGN0iOXAJcwftnSFAxvlCq/wJnYO1qbHxrKFWbn3+L9
	eAwWJz2MNx0NfWeI04u2C3+Mb7vHP/8XZces5joXtgES547zb2EvDlJgWKfjG3VpLFJ/BR6qMXY
	TDv1jVBVkqRprUPMxCnDiu237WDTeT504cqmXoLsRw4baRbmFczviq4pGxR9ICGtxtKxN/8c9mP
	T7ua2jZjPrWW9FXx0/jH5Bq0iEwBwBwbwKL7vPN3PXdUQZA+uraed0ReSXRqXPygoI7T3csUebn
	a5ctUqkXwDfbCcNgjlBHPkog9LN5uPD/D9zJdX/+wIa88qvsRXH3US8Q==
X-Received: by 2002:a05:6830:44a0:b0:862:a9cc:75cb with SMTP id 46e09a7af769-8642a2f19f1mr576180a34.34.1796676391551;
        Mon, 07 Dec 2026 12:46:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:17 -0700
Subject: [PATCH v15 8/8] serial: 8250: retain DMA resources when
 termination fails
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
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-8-89aa2d4c614c@gmail.com>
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

serial8250_release_dma() ignores the return from dmaengine_terminate_sync()
before freeing the coherent RX buffer, unmapping the TX FIFO and releasing
the channels. If the provider fails to stop a channel, the DMAengine
wrapper returns the error without synchronizing its callbacks. Hardware
or a detached callback can then access the released storage and state.

Checking the error and returning early would not preserve their lifetime:
serial core frees the TX FIFO after the driver's shutdown callback returns,
and port removal can then release the callback context as well.

Require successful synchronous termination of both channels before
releasing any DMA resources. Retry failed channels after a sleep outside
the port lock, leaving channels that have already stopped and drained
alone. Keep the shutdown gate and storage reservation in place throughout
the retries.

Start retries with a 1 ms sleep and double it up to one second. This
makes short-lived failures responsive while bounding sustained retry
activity; neither delay is a hardware timeout. Report the initial failure
and ongoing failures with the elapsed time and current RX/TX error codes.
Track the five-second progress-report interval separately for each
teardown, so failures on different ports are reported independently.
Report recovery once both channels have stopped and drained.

A permanently failed DMA engine blocks close or removal. This deliberately
retains the buffers, mappings, channels and callback context until the
provider can establish that they are no longer in use.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 48 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 768193845734..fad00d510652 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -577,6 +577,51 @@ int serial8250_request_dma(struct uart_8250_port *p)
 }
 EXPORT_SYMBOL_GPL(serial8250_request_dma);
 
+static void serial8250_terminate_dma(struct uart_8250_port *p)
+{
+	struct uart_8250_dma *dma = p->dma;
+	unsigned int delay_us = 1 * USEC_PER_MSEC;
+	ktime_t start = 0, last_report = 0;
+	bool first = true;
+	int rx_ret = 0, tx_ret = 0;
+
+	/*
+	 * Shutdown cannot return while DMA owns storage or callback state:
+	 * serial core frees the TX FIFO afterwards, and removal frees the port.
+	 * Retain both channels and retry outside the port lock. A permanently
+	 * failed DMA engine therefore prevents teardown from completing.
+	 */
+	do {
+		if (first || rx_ret)
+			rx_ret = dmaengine_terminate_sync(dma->rxchan);
+		if (first || tx_ret)
+			tx_ret = dmaengine_terminate_sync(dma->txchan);
+		if (rx_ret || tx_ret) {
+			ktime_t now = ktime_get();
+
+			if (first) {
+				start = now;
+				last_report = now;
+				first = false;
+				dev_err(p->port.dev,
+					"DMA termination failed: RX %d, TX %d; teardown blocked\n",
+					rx_ret, tx_ret);
+			} else if (ktime_ms_delta(now, last_report) >= 5 * MSEC_PER_SEC) {
+				dev_err(p->port.dev,
+					"DMA termination still failing after %lld ms: RX %d, TX %d\n",
+					ktime_ms_delta(now, start), rx_ret, tx_ret);
+				last_report = now;
+			}
+			fsleep(delay_us);
+			/* Retry promptly at first, then limit sustained retry activity. */
+			delay_us = min(delay_us * 2, 1 * USEC_PER_SEC);
+		}
+	} while (rx_ret || tx_ret);
+	if (!first)
+		dev_info(p->port.dev, "DMA termination recovered after %lld ms\n",
+			 ktime_ms_delta(ktime_get(), start));
+}
+
 void serial8250_release_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
@@ -586,9 +631,9 @@ void serial8250_release_dma(struct uart_8250_port *p)
 
 	cancel_work_sync(&dma->tx_flush_work);
 	cancel_work_sync(&dma->rx_flush_work);
+	serial8250_terminate_dma(p);
 
 	/* Release RX resources */
-	dmaengine_terminate_sync(dma->rxchan);
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		dma->rx_running = 0;
 		dma->rx_terminating = false;
@@ -600,7 +645,6 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	dma->rxchan = NULL;
 
 	/* Release TX resources */
-	dmaengine_terminate_sync(dma->txchan);
 	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);

-- 
2.53.0

