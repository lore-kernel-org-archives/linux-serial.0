Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378616;
	b=eB3FuxZm96NzfTjELk5pWYevU2HqOUIiEKdI5ZapLjYGxdPU3V3WcrWVbv+fP2+Hj1yz
	 KnYR6ryYk1s+v2x/SCS7HvnDEXprmj2oSH/zTNUXR04RpLXH/OGNeOLS4Ee4jYpzsTZJJ
	 xboPLti58Cpy52wT7UXf8HmtPKquVbThwd3BIb0u3MbzMi+OSv6RXDze1B4ce/5EtWZ9a
	 A5vHzlhPmVily91aqoY/PZC7DIcD6ELZw4nNkCTiSkehGdzBNxJuLlG6SxiocT4g8udgJ
	 tFZPT8tc8YsW1yXcrE8bznu7zulgT/zHtW+Ta6zfsw/8m9KAdBl2zRMoUtJKK6aut5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
	b=DXjWQoLjw+Ykb48P48AFxnKRu1FBfRA7v17Xeswjpaen0jhy1QThPfCal1nRqhnUDFHj
	 93YMv+IvCeXd/heyIbjh/QTcdL94a44+oinRUvLfAN6HF4E6b3ySiJ5/EApx7oFTuxLGV
	 haTAjZ0UamMhSPLC9BN0bBLvarivNHVfJnSnFXfLf7ssCb2LlP44Hc7OLvFwloSQZ5dib
	 Iae1dxmLRmNPXSMWUwVpfZ9jlJ+7dGV4bTxWEl/10iJVgqZPjC5UEDE3o/vVc8FjKGrea
	 xDACpZ/hvaiqmgN7raTISnMXjZFAIOqRPjTsqXeqricrcJb0/zvYHt6Q/UmLQZq2TZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D1Fwz/ff";
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D85606A6BB
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D85606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1Fwz/ff
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-57e4bd7fb1eso289264b6e.0
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378615; x=1796983415; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
        b=D1Fwz/ffAJBrq1D7o2LhNXUAs7h174rVm1XwTEaU03W2nUluipNLHceCNF/xPNzlos
         /vIHUPOZ4UTj6LjAVIeywwG2t8cyN2JZPzYxI+vafu4/SraGUShnVxxoDLA7r6aaP+j+
         WD40w6gy+FejVpyjnzUqYTc7ren+N3cDIptRvbofbSbN2XSr5puRWJRzlkWeSOPrPd4O
         m/JxwEqOow/7Zksnb691Pc5t+zgAEgaE2R9WyS7pqMI7IV+6nuIK0aAtt0tMP0ECn1sp
         K10RKjNc0hPI30iPHg5KCefV0xY2yQ3aBf31AN9kLnxLQYRFtjghGSmqCyAIMoYcWicf
         kfzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378615; x=1796983415;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
        b=MpCoT8Jqt6yNawWowp5TW7kShwWPZJozerjOAp25Poe3aiQZLXIKPmls7ZKP/NExNr
         JbOvvJ6VfaCeXZQjL3bAOgzgjVTbIUWzDOOfv+tIFCkyVsOF5IXtW9F/nEnTk45168LX
         Ukx2swxQqNZGr2lsBnsKCrrOlbMt+EYdsV3zd8qeRb1ZImgVH6luRDf0MHhhSqvIUSn3
         YzSAxQWCiLiaftvFnt8TZNiu12MvSj1hOkJucdQ/gFUudQZ649hGK2fhjQ8RIQLhXEOP
         W9RtUcT/urnM9QLof+x9nsTmT4yDATtUYQmYGZ0qAVorCNl4eiI3e78BJXI8wQ1kjzJO
         6cyw==
X-Forwarded-Encrypted: i=1; AL+hErHRwRL9u1bAXxCRIptXR+AzpDKXKDi8qKfvnBmNPs8+6pJtAbir8SlfIIACmyxeJsp520bLfmc6cbOcfe8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GTPtzsaWMLvxdR2qQ50he0t9osA6CVLuSteEyg5g5JPLaKJZj
	Rwne09D54+abaDT/NJuIrcIHsSSZOUNrHlhUxYZvnp/LP2z+Yutm1FpI
X-Gm-Gg: AZFdTZdhr6dfr5myc3qroJQ9uvP4DwoUZH7WM5Ji2FvobegUk9FtO+ww7kigfhwtZRR
	mJg0giMylyEiU1TXYNAh8z0zDpuW5BC4isvpzzTQqr50qM4KmDogHqpRGE9RzsIUQGvKHrlNaAw
	qLqOYBtsy1RmJjubWRFIHXOrxQEeQjmcb0pqBbEFJi+MU8Szq5j590rRGjz68WY9KsNU80vyg7P
	AGxZKdiTW5z475MRm4Hs4Ena3c6d1Y6kx4noTZ8lzfG4UuYp3MJZhC4nAoiuZeu/Vc84fnLVR/J
	aNMCyexSWTvKt6ZGU52WIBvGNSMQ89jRGL5/krEQ/Ksi/Z5kcPuiioueVd2NAiCk9qRjoZqkSyt
	9+SNuevHGkoWEOWRAblQZ7jlnjP2kRyRV46b5BSGXzdceK3FzaS6s+TAELI8f1qD5V6+mhMHmKp
	cUZXSJaSPu3cgHCZsUJ50L7fOdTgO115hjIg9Es/8Q/SsWtDFiF0ceH2+WOxfYWCpeyIpDfyAvv
	CRl7wBfAJb/UD+bz7UkzKE1b9ftV0dhFSBcteWG8ucTCodWs+zZeA1Z8h9Xzi7V4Zhx5FKRKq+f
	9ByEaXrzzAryXzTaC6ktvUhB6fYfmxB75g43JiwHxqfmK3yqxJ2zJxYRmBXitoD3jJFekPNKF65
	kfB7dAhPETvuu4/Cfl3xmR1Ernztmmdm/4y4XW0yUJk8GXTYt95fuqLUugioM8Ks8OcSTuYC4nG
	7qJVTlOKfYC3k6yag8PfVrjsg23T0M/Wu6rvUY5mbed57OrYeCu5BxolI=
X-Received: by 2002:a05:6808:124e:b0:4f5:7723:4c9c with SMTP id 5614622812f47-57f207134b3mr1303912b6e.30.1796378615302;
        Fri, 04 Dec 2026 02:03:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:17 -0700
Subject: [PATCH v14 8/8] serial: 8250: retain DMA resources when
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-8-b691fec8097d@gmail.com>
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
index 1d7c3c5b7564..0719fd4c3129 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -578,6 +578,51 @@ int serial8250_request_dma(struct uart_8250_port *p)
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
@@ -587,9 +632,9 @@ void serial8250_release_dma(struct uart_8250_port *p)
 
 	cancel_work_sync(&dma->tx_flush_work);
 	cancel_work_sync(&dma->rx_flush_work);
+	serial8250_terminate_dma(p);
 
 	/* Release RX resources */
-	dmaengine_terminate_sync(dma->rxchan);
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		dma->rx_running = 0;
 		dma->rx_terminating = false;
@@ -601,7 +646,6 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	dma->rxchan = NULL;
 
 	/* Release TX resources */
-	dmaengine_terminate_sync(dma->txchan);
 	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);

-- 
2.53.0

