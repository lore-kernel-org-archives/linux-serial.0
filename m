Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676387;
	b=ISzDj2187soXLp50Gm1qFLxTfpcGWc6YOvTy9Gciqr3ziUQoGL5LKP3t8P4usGv9oZ5k
	 3oViWQWJml+HMApxnl1R+MPcnqBaxzvrP+4oYuC4l2iQJmoo9JT/5Wttw1edTlYviyqHz
	 txNP1RWJCY52IHBDWdgSjROkMCH330S7kZ6ROWAIxWLeZeebV8JJZ9rnhHzExD3pOkCum
	 Ky4ZhqN/vYGOqmSIcAdL86YcMxvOQVesk+dXh9uNMvEdvru9q6R07e3rKppaMHjS9uv/G
	 jdlQnZqdi+HlzcNerMBOh0S51W9yo4S3kNE/HAsp8JM98jHoGbRgRjRik8Ojf1tN23g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
	b=lxrLxNPDgciXjR8STxFe7uqqNjTdeGHSDS9sB2NHS7XiRHG+cd8tC2i+8fRAN5iYPnPm
	 gx45AaN387/7MCwZeiyUlTnl7rHFCfLjtAHvJWpW5zGb46oIfcP7GHpIC7mnzH0Cfz2eH
	 9rdJowm8eFcWBPOsrrOTkmb2Sug1JBNEeYjc2ZAhhDW+b08RBB4XfZ/sBZgEcY+74Daa8
	 Fuz2SBtkObBioQLh8AP/mprMZyNW+LLSYrF4K/iSUjSK/dgD9+muDHR9dhpcWCeorN4mB
	 wIEb4EwVyZ2q/8NqnPx7hFq4gj0d9vjLu6wnLPVGvYRLOK9TvnRNZnrCJ4OmsxHvOhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHaqpG6V;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9943606A32F
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 20:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9943606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHaqpG6V
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8479f46ecd8so1615220a34.0
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 12:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676386; x=1797281186; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
        b=xHaqpG6Vo1ZnuYpiyZcWPpQB7Fr6mp3fbc0nTyOVjiJYmmI8HH9ADhuMkwAOlZVpU1
         5yxrK+HgESHJRXNwIC8qbxurr61wqQl2gR9fA6/D5LyAiBf7LrW6dED9opQ6wKm0zY5H
         2jp2SqoN5rnVEvuE9QYR6/i2LugRC2xREB/il+vio78pJ/+dBWEP+LAvwspG1tV5iKya
         asAlGnr1fnd/XIK8PNozc5K7OAs5Iy1cP+Jd48zYHGCToD4SnLOn0hvMCjcZzHGG7XBJ
         YTHASprvkNyHdiclshcuYsn7CqVyEaRzuTtxswF+B8IH6Qy5xqkC3zEiafYsnRmmBmnv
         PFLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676386; x=1797281186;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
        b=fD9gAGFR/7jTC9cY/kIUxG75sbNUdVNqednmms4XIm6Rv5D/JSVvjL39Z3W5S4FNSX
         74heKr5n6bNq5gaZQEJxPlh6dAzijpzEAGI8VYU8m6HGD/yb3cROr60z99lIgFzoGSe8
         iHq7O4XhElT1/9sJSVjzIYcW145hipj29qHKoKCU6iwXJ1YvXnz7Hll9nlr9eFsOhFo6
         lkekrSnYjzhBTNyPKz0hFThoDxf3rNzsr8xoXebkmbTReq6zCZ43c7zaITJ44LqIs4V7
         aYSYFpFZquBitoAQHQGJawW/iZZ+XbzouIMuhCltpYKQBVN5PSG4q+gY5UnAEm36Neaz
         0qtw==
X-Forwarded-Encrypted: i=1; AL+hErHetaJAcfliuZ2VvfIMSzXODmTu6Qv57YhQEGIu2zabznuTaLNf4lN6fX9A6pY/mkX2dzjelByFJWNsXeI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4xcWwb+KL8TzG7mWPxFogI4SnRT6+q7wybGAUkgcwVaN/IH7i
	rEraUwPFIHKvgzmdtspalFQYCNMAZCNoYenbo1d3YZXIwOQuDvqTf/8D
X-Gm-Gg: AZFdTZf5a1mrinLPJFkipYPR5L0KsCUboEsqk/oq2/q3ZZHpYmX888TTzEA52cAE82V
	5DqZvy6RceWxjGLD8DCRn34sLeX36/DzisdTyu+i6mzW9O/eJc9TXC70Qp51+q0E1f0Xx798Lr8
	yDhXDHwQAlbbz9M6MPWMKamqSTbxb1yLtHxnOvw4+7/0ULaVBljKOgI8DV0Xx1YsJgwbh24MEI+
	UrlL0zrLBXs5olPpjwH7bFe0qKePms9AEhM8LytpU0rTtpPurD2STLGu92HZGSXGuP3+2h1ujdM
	CMPbyJw7erljCLoQKDRnHF20R6q1K9Qb/1wzUc4wBdxyPfdwGwc4e7S5XWq+1XthCNUM/O0xO7z
	l7GmtUWpQ9O1m+ncMXlb8dBPbvRhgPwSNZnWDCZBR1arfiMM5jdLkzYnA4jL/qqpzKbmjXOrGeI
	RXJeAUyaMWkB+cWHUoInV4amc7SvLLuvUNn5M0LbVloBxQcDvK2Q1HGjS+DzFkGJWHYrpNgdDzI
	vjcuZ0Ta9u/ChCRW0+KGX12OqtlN8cXckE9BlDa3kVZxlEe7unsRTaZPT2W0xLy945NCPfxiWdF
	8eyTs0Km2nqF8jpuopufifOtl+kMqyQPQ845moomRiJKSGqkaIQrmf/SQnwfm8W8PeInwAG6b4f
	+7+PB2KO4mkPujkzcSLxWTvD/ltbLkqupd7tmvNXzAMplMs7PAyJwBUWcCpjjMT4YQ8o+JU8KxV
	N/csjExy7JVdVwmDJ4IdeIYlzaTKT/F+P6OajiM9NGDDjVa3qeSJqRyQ==
X-Received: by 2002:a05:6830:918:b0:829:8a9b:de79 with SMTP id 46e09a7af769-863f8911452mr13494726a34.4.1796676385877;
        Mon, 07 Dec 2026 12:46:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:13 -0700
Subject: [PATCH v15 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
 shutdown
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
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-4-89aa2d4c614c@gmail.com>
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

disable_irq_nosync() masks the UART interrupt without waiting for a
running handler. That handler can have observed up->dma and continue
using it while shutdown releases the DMA channels and clears the pointer.
Synchronizing the IRQ later in serial core does not protect those accesses.

Publish the DMA shutdown gate under the port lock before the final RX
flush and interrupt masking. Have DMA IRQ handling check the same gate
under the lock, so a queued interrupt cannot restart receive processing
after the final flush.

Drain the UART IRQ outside the port lock before releasing DMA state.
The lock excludes competing RX processing during the flush, while
disable_irq() also waits for a handler that observed up->dma before
acquiring the lock.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index cb4b95bf7113..66f277eeb438 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -770,24 +770,24 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma) {
-		guard(uart_port_lock_irq)(port);
-		omap_8250_rx_dma_flush(up);
-	}
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
-		if (up->dma)
+		if (up->dma) {
 			up->dma->shutting_down = true;
+			omap_8250_rx_dma_flush(up);
+		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	/* An in-flight handler may still be using up->dma. */
+	disable_irq(port->irq);
+
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	serial8250_release_dma(up);
 	up->dma = NULL;
@@ -1314,6 +1314,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
 	uart_port_lock(port);
 
+	if (up->dma->shutting_down) {
+		uart_port_unlock(port);
+		return IRQ_HANDLED;
+	}
+
 	status = serial_port_in(port, UART_LSR);
 
 	if ((iir & 0x3f) != UART_IIR_THRI) {

-- 
2.53.0

