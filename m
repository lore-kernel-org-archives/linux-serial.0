Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654794;
	b=ejDeF4wNa9ZKUgP+YzutkISdHzwb5V2LWw2hEYn/IxtcPCdJt9L8UPHwTE7gcDlkaaEI
	 qXI7scz6aza0g4RlIN3UZNeWy+MfEV3ZllQerGEFkdeMThoxte5HmvVCtIFbBKt4Wo6qu
	 CLDi6VXWYLPer2zc5z8nC2jHrQ0nQa7rG+xDuzdSvThzSYo61Hs5bot+pfiRUxmrSofdF
	 Xtgz0sZ4DV5GHf27xwtXNcLFA5gw8NN3hL1LNn03MlaKbWdCeF2RfZV6m9s1vVZg94Vs9
	 qoEHbiUqLDOA5CDprKFMF6SH0UCzhuM1f2SBa/ciwkxcuXJPWkd61oJ5ipPytxIAe/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LfdAcRd+GWS7WF2Zkqp0RXyqYNWzlSHQdBAu69tvvOY=;
	b=iHqJ6A9IVoFvgSgVWZMuVkVSYD//Cb8Cak4f2lqMXOE3ZtKGw/+QlcWVYWnbXtEIo3O2
	 yqQdSwc4ZSLnqPpTnUKz0JZkrtXOAGtIfHF0xRFkQTuITdJbBJ2nLzn9r973P7RIJYIBl
	 H1cjBbDeTg5s8YITiVf1Oxlfoiv63rIatEzFkqfT9IW9JLA/6AJzSV/svAmcSYMIaflIQ
	 mmKqHPd7cdNBHY8ilULuHAvYFqMvuBFTjtcnm+kOcve1+BqUbzP/uAfstbEcltPo3t/oe
	 n8PUbnhkn+LVUu/r2PbE1YpnXGfep5tIEGEAwoB7U43S7c6SbmUqZ/6kJqE1nPpfs8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMuNHbYl;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0C9606A683
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 04:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0C9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMuNHbYl
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-483d290f398so1311956fac.2
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654793; x=1798259593; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LfdAcRd+GWS7WF2Zkqp0RXyqYNWzlSHQdBAu69tvvOY=;
        b=mMuNHbYlN1X5CJHYnIgGZRFrR+W+2wvqBrhfeGZwYNntjr6X/qMsBdMiyHGFohyGSH
         nmRKhGfXKKMuaOXjrhgrjDWUp0MzpYDTtu4fUMrFM59I1sZWUlDlhqbULGMLzaiHWeiz
         CLmTI4r8vbOuI4RsI3fU/LG9Gzd1dTzAhNRAPbTyTiBr3+JoxrQsOy4Eh5+rNU6qBZvp
         VeEVh2ejgdbv3VqX0GJF8LpwN7Wl5KzfeIW3AlgjM/gluua2ICTyJkdlp13qVIGrY+/G
         lObMcVICQrdvMcBEl8AoCc6vuuyGnsJ2OLxrIL/0Nl8DnK5TdvsDDHm91GwWy10WrnyG
         v3AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654793; x=1798259593;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfdAcRd+GWS7WF2Zkqp0RXyqYNWzlSHQdBAu69tvvOY=;
        b=wn2n/t0S2YCZHepAAxx0OxjUq05kf5/CUXrlbN3O5ZvARClFafEQFBvIcrjm0nX3yn
         Zze+ckAaQ2OoCgFoqzlHY4RIAPm5i2rkKXkunstKKyCsdc8c1US8huyq9Grdd/hJk7wH
         KjEHVfjNxkP9/KD2b9+ecZGDjLKqjIMUOR9lZ21nAglum3euLpdtQttOFrMH4+MHmYeY
         Fz5wUp5xkrWum3dteooOnzl+8lmxHnbEJh6iw3KWXwrlPoCaac+JdPnjzEeexv9u1M4r
         rSRlnRXwbxyrI4DfEMnwNY9SaakI8SaQrld2n1RGX/BjaNgeE4qppBU0BCR6NOQxZL58
         r0aA==
X-Forwarded-Encrypted: i=1; AL+hErFjc5+pUxHTD4jTJBS8rqd5blSzjg0JzcmQ1iYHauUmFFmarv/yrynji3icvemJOMVMu5qA0DlpZuQ3U18=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGnDvZsu1EbWoMymEFcn2CqtNfw9hL/wZ4i5hIzNk9FTgLLFDS
	67sjyr3tUKlF9TpVDWBiQRq33ZFqlPZuu8xZ8E1o5kRrEUpScORpu3oP
X-Gm-Gg: AZFdTZdy1hYvTuUJA2bzCYx/bNEgmTkyjbSYne8i+WYRSeH8rm1BaMM5gP9U+MsC1n0
	KRp3hyYeiTVWJxzn47OmMA56WJGv5tTNly07p3TnW2q5I+d6TBtSSb5EfMmWrZjcaC3/3m5zQ1B
	fe7B5PswQ9wkh4GOzafhslhiC9bj3GvoQzSZRi21hLNmZUs6+CE6O0xUFj9f+Rr93hgtMUooRAk
	yxRyzwH9y1hFsHDhfoi0V2es6TQtgZaSau4+3jLXFHfeasJFETH92/mC0X42l/zD12K9jknByki
	i+zTeN7dwOvc+TJYhCMJb8J9Ufu4RLiWMSHLK7cFD1DUaATVQkKhI3c96QPGDMU6SD8BYGNPKI1
	pdv58svd9O3vI3B1KHjxUfjAlnheyPwgis8xTCBW2v5rF0aNlT1l9W6oKfUYwjgVvCYC8lDH1rT
	d5Wimi5Dnr40d/6Hnkz1RstXj0B4U6XLYaGsvOTWGKxxA3+CQ+JLqUczR4jyMdUfSxYgRiH33a7
	g3tzQIXpgtQLDRxJJoJtrGUN8l6uCXOx8MW0OGPTKQ3Y/RUDFPCXu0/PFVetjPlUvxi8+pdh7jh
	dVn6NqwKSK+gLR5LexBaulu/RogQSv1avkN4TL8XrgLdUTkSRPbU2LD2zYqBexgim3Z+LtrIJoJ
	gI75ilHbUFawki1PH/CpwcZ5rBl0pKC/L2q1f8Uf5/bG7O8zpe3iD1nyCvN86oStDFcEZCLYmvN
	0EYbRfc87ZS88exF7aaef2z+D3kMbpNKhTZzAPCQchsycPbCIdfwSfMM0tj6a7x59spMLGM7s3z
	6U4
X-Received: by 2002:a05:6870:8086:b0:4f3:4881:9d1 with SMTP id 586e51a60fabf-5121f3e3cc3mr457321fac.25.1797654792804;
        Fri, 18 Dec 2026 20:33:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:54 -0700
Subject: [PATCH v18 04/15] serial: 8250: keep RS-485 direction through TX
 DMA completion and flush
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-4-02f62c3f636f@gmail.com>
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

A flow stop can switch an RS-485 port to receive while DMA can still
refill the UART. Conversely, flushing the transmit queue can leave
the port in transmit mode indefinitely if cancellation suppresses
the callback that requests the final TX interrupt. On DesignWare
ports, a termios change after a flush can accept a new baud rate
without programming its divisor if TX DMA could not be paused.

Wait for DMA to finish before checking the transmitter and starting
the post-send delay. Do not extend an existing delay on repeated
stops. After an asynchronous flush, synchronize the cancelled transfer
in a worker outside the port lock. Block new DMA until then and drain
the worker before releasing the channel.

Pause TX DMA before cancelling it when supported. On DesignWare ports,
this keeps DMA off THR while DLAB selects the divisor registers. If
pausing fails, retain the old termios settings while the transfer
can still write to THR. Check under the port lock before programming
the divisor so that set_termios() need not wait for the worker.
Break control cannot wait with the port locked. Remember an LCR write
rejected during cancellation and replay the current shadow when the
channel drains.

Route restarts through the port's start_tx() callback so new data
respects the current RS-485 direction and pre-send delay. If there is
nothing to send, arrange a final TX interrupt to finish the transfer.
Apply the TXEN workaround when enabling that interrupt, including
after a flush or a delayed start that has nothing left to send.

On OMAP, request that interrupt for software RS-485 even without
runtime PM. Keep servicing it while the shift register drains. Apply
deferred register changes without dropping RTS back to its idle level
and wait for running IRQ handlers before releasing DMA.

Fixes: a26503092c75 ("serial: 8250_dma: terminate correct DMA in tx_dma_flush()")
Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
Cc: John Keeping <jkeeping@inmusicbrands.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 47 +++++++++++++++++++++--
 drivers/tty/serial/8250/8250_dma.c  | 63 +++++++++++++++++++++++-------
 drivers/tty/serial/8250/8250_dw.c   | 27 ++++++++++++-
 drivers/tty/serial/8250/8250_omap.c | 76 ++++++++++++++++++-------------------
 drivers/tty/serial/8250/8250_port.c | 47 +++++++++++++++++------
 5 files changed, 193 insertions(+), 67 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index ab38aa540f8a..b879d7fa5c1e 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -20,6 +20,7 @@ struct uart_8250_dma {
 	int (*rx_dma)(struct uart_8250_port *p);
 	bool (*use_rx_pio)(struct uart_8250_port *p);
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
+	void (*finish_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
 
 	/* Filter function */
@@ -52,11 +53,14 @@ struct uart_8250_dma {
 	size_t			tx_size;
 
 	struct uart_8250_port	*port;
+	struct work_struct	tx_flush_work;
 
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
 	/* Protected by the UART port lock. */
+	bool			tx_terminating;
+	bool			tx_paused_for_flush;
 	bool			shutting_down;
 };
 
@@ -231,16 +235,19 @@ static inline void serial_dl_write(struct uart_8250_port *up, u32 value)
 	up->dl_write(up, value);
 }
 
-static inline bool serial8250_set_THRI(struct uart_8250_port *up)
+static inline void serial8250_set_THRI(struct uart_8250_port *up)
 {
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&up->port.lock);
 
 	if (up->ier & UART_IER_THRI)
-		return false;
+		return;
 	up->ier |= UART_IER_THRI;
 	serial_out(up, UART_IER, up->ier);
-	return true;
+
+	/* Some UARTs miss the interrupt if THRE is already asserted. */
+	if ((up->bugs & UART_BUG_TXEN) && (serial_lsr_in(up) & UART_LSR_THRE))
+		serial8250_tx_chars(up);
 }
 
 static inline bool serial8250_clear_THRI(struct uart_8250_port *up)
@@ -423,7 +430,39 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
 
-	return dma && dma->tx_running;
+	return dma && (dma->tx_running || dma->tx_terminating);
+}
+
+/* Called with the port locked after DMA completion or cancellation. */
+static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
+					     bool force_thri)
+{
+	struct uart_8250_em485 *em485 = p->em485;
+	struct uart_port *port = &p->port;
+
+	if (p->dma->shutting_down)
+		return;
+
+	/* Apply deferred register changes even if TX stays idle. */
+	if (p->dma->finish_tx_dma)
+		p->dma->finish_tx_dma(p);
+
+	/*
+	 * RS-485 may have been reconfigured since the previous transfer.
+	 * Leave a pending start to the timer, otherwise use the current
+	 * direction and pre-send delay for any new data.
+	 */
+	if (em485 && em485->active_timer == &em485->start_tx_timer)
+		return;
+
+	if (port->x_char || (!uart_tx_stopped(port) &&
+			     !kfifo_is_empty(&port->state->port.xmit_fifo))) {
+		port->ops->start_tx(port);
+		return;
+	}
+
+	if (p->dma->tx_dma(p) || (force_thri && !p->dma->tx_running))
+		serial8250_set_THRI(p);
 }
 
 static inline void serial8250_tx_dma_pause(struct uart_8250_port *p)
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 88e531cd5f05..c0820bf2ed29 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -17,13 +17,15 @@ static void __dma_tx_complete(void *param)
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
 	unsigned long	flags;
-	int		ret;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
 	uart_port_lock_irqsave(&p->port, &flags);
 
+	if (dma->tx_terminating)
+		goto out;
+
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -31,12 +33,7 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	if (dma->shutting_down)
-		goto out;
-
-	ret = serial8250_tx_dma(p);
-	if (ret || !dma->tx_running)
-		serial8250_set_THRI(p);
+	serial8250_tx_dma_restart(p, true);
 
 out:
 	uart_port_unlock_irqrestore(&p->port, flags);
@@ -123,7 +120,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	int i;
 	int ret;
 
-	if (dma->shutting_down)
+	if (dma->shutting_down || dma->tx_terminating)
 		return 0;
 
 	if (dma->tx_running) {
@@ -137,10 +134,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		uart_xchar_out(up, UART_TX);
 	}
 
-	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
-		/* We have been called from __dma_tx_complete() */
-		return 0;
-	}
+	/* A delayed start can expire after TX is stopped or emptied. */
+	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo))
+		return p->em485 ? -EBUSY : 0;
 
 	/* The RZ/N1 UART signals the end of one DMA block at a time. */
 	nents = dma->txconf.device_fc ? 1 : ARRAY_SIZE(sgl);
@@ -179,9 +175,25 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	return ret;
 }
 
+static void serial8250_tx_dma_flush_work(struct work_struct *work)
+{
+	struct uart_8250_dma *dma = container_of(work, struct uart_8250_dma, tx_flush_work);
+	struct uart_8250_port *p = dma->port;
+
+	dmaengine_synchronize(dma->txchan);
+
+	guard(serial8250_rpm)(p);
+	guard(uart_port_lock_irqsave)(&p->port);
+	dma->tx_terminating = false;
+	dma->tx_paused_for_flush = false;
+	serial8250_tx_dma_restart(p, true);
+}
+
 void serial8250_tx_dma_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
+	bool paused;
+	int ret;
 
 	if (!dma->tx_running)
 		return;
@@ -196,6 +208,28 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
 	 * holding the uart port spinlock.
 	 */
+	if (p->em485 && !dma->shutting_down) {
+		/* A paused channel cannot write THR while DLAB selects DLL. */
+		paused = !dmaengine_pause(dma->txchan);
+
+		/*
+		 * Cancellation can suppress the callback that requests the
+		 * final TX interrupt. Don't change direction or submit more
+		 * data until DMA can no longer refill the FIFO.
+		 */
+		ret = dmaengine_terminate_async(dma->txchan);
+		if (ret) {
+			if (paused)
+				dmaengine_resume(dma->txchan);
+			return;
+		}
+		dma->tx_running = 0;
+		dma->tx_paused_for_flush = paused;
+		dma->tx_terminating = true;
+		schedule_work(&dma->tx_flush_work);
+		return;
+	}
+
 	dmaengine_terminate_async(dma->txchan);
 
 	/*
@@ -343,9 +377,10 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	dma->port = p;
+	INIT_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
 	scoped_guard(uart_port_lock_irqsave, &p->port)
 		dma->shutting_down = false;
-	dma->port = p;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
@@ -364,6 +399,8 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	if (!dma)
 		return;
 
+	flush_work(&dma->tx_flush_work);
+
 	/* Release RX resources */
 	dmaengine_terminate_sync(dma->rxchan);
 	dma->rx_running = 0;
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 0723f224aae6..d795a8f0bebe 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -93,6 +93,7 @@ struct dw8250_data {
 
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
+	unsigned int		lcr_pending:1;
 
 	u8			no_int_count;
 };
@@ -153,6 +154,11 @@ static int dw8250_idle_enter(struct uart_port *p)
 
 	lockdep_assert_held_once(&p->lock);
 
+	/* An unpaused cancelled transfer can still write to THR. */
+	if (up->dma && up->dma->tx_terminating &&
+	    !up->dma->tx_paused_for_flush)
+		return -EBUSY;
+
 	if (d->uart_16550_compatible)
 		return 0;
 
@@ -227,6 +233,18 @@ static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 	dw8250_idle_exit(p);
 }
 
+static void dw8250_restore_pending(struct uart_8250_port *up)
+{
+	struct uart_port *p = &up->port;
+	struct dw8250_data *d = to_dw8250_data(p->private_data);
+
+	if (d->lcr_pending) {
+		serial_port_out(p, UART_LCR, up->lcr);
+		if (!((serial_port_in(p, UART_LCR) ^ up->lcr) & ~UART_LCR_SPAR))
+			d->lcr_pending = false;
+	}
+}
+
 /*
  * This function is being called as part of the uart_port::serial_out()
  * routine. Hence, special care must be taken when serial_port_out() or
@@ -252,8 +270,14 @@ static void dw8250_check_lcr(struct uart_port *p, unsigned int offset, u32 value
 		goto write_err;
 
 	ret = dw8250_idle_enter(p);
-	if (ret < 0)
+	if (ret < 0) {
+		struct uart_8250_port *up = up_to_u8250p(p);
+
+		/* Break control cannot wait for an unpaused TX cancellation. */
+		if (value == up->lcr && up->dma && up->dma->tx_terminating)
+			d->lcr_pending = true;
 		goto write_err;
+	}
 
 	serial_port_out(p, UART_LCR, value);
 	dw8250_idle_exit(p);
@@ -896,6 +920,7 @@ static int dw8250_probe(struct platform_device *pdev)
 		p->shutdown = dw8250_shutdown;
 	}
 
+	data->data.dma.finish_tx_dma = dw8250_restore_pending;
 	dw8250_setup_dma_filter(p, data);
 
 	if (data->pdata && data->pdata->setup)
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index a8f7b3751d35..019bf0346c8a 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -297,13 +297,14 @@ static void omap8250_restore_regs(struct uart_8250_port *up)
 {
 	struct uart_port *port = &up->port;
 	struct omap8250_priv *priv = port->private_data;
-	struct uart_8250_dma	*dma = up->dma;
+	unsigned int mctrl = port->mctrl;
+	bool transmitting = up->em485 && !up->em485->tx_stopped;
 	u8 mcr = serial8250_in_MCR(up);
 
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (dma && dma->tx_running) {
+	if (serial8250_tx_dma_running(up)) {
 		/*
 		 * TCSANOW requests the change to occur immediately however if
 		 * we have a TX-DMA operation in progress then it has been
@@ -352,11 +353,18 @@ static void omap8250_restore_regs(struct uart_8250_port *up)
 
 	omap8250_update_mdr1(up, priv);
 
-	__omap8250_set_mctrl(port, port->mctrl);
+	/* A deferred restore can precede the final RS-485 stop. */
+	if (transmitting) {
+		if (port->rs485.flags & SER_RS485_RTS_ON_SEND)
+			mctrl |= TIOCM_RTS;
+		else
+			mctrl &= ~TIOCM_RTS;
+	}
+	__omap8250_set_mctrl(port, mctrl);
 
 	serial_out(up, UART_OMAP_MDR3, priv->mdr3);
 
-	if (port->rs485.flags & SER_RS485_ENABLED &&
+	if (!transmitting && (port->rs485.flags & SER_RS485_ENABLED) &&
 	    port->rs485_config == serial8250_em485_config)
 		serial8250_em485_stop_tx(up, true);
 }
@@ -782,6 +790,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 		if (up->dma) {
 			/* Prevent a completion from rearming RX after the flush. */
 			up->dma->shutting_down = true;
+			priv->delayed_restore = 0;
 			if (keep_rx)
 				omap_8250_rx_dma_flush(up);
 			else
@@ -791,7 +800,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	disable_irq(port->irq);
 
 	/* Discarding RX bypasses the normal end-of-transfer unmask. */
 	if (priv->habit & UART_HAS_RHR_IT_DIS)
@@ -1088,19 +1097,30 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
 
+static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
+{
+	struct omap8250_priv *priv = p->port.private_data;
+
+	if (priv->delayed_restore) {
+		priv->delayed_restore = 0;
+		omap8250_restore_regs(p);
+	}
+}
+
 static void omap_8250_dma_tx_complete(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
-	bool			en_thri = false;
-	struct omap8250_priv	*priv = p->port.private_data;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
+	if (dma->tx_terminating)
+		return;
+
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -1108,30 +1128,7 @@ static void omap_8250_dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	if (dma->shutting_down) {
-		priv->delayed_restore = 0;
-		return;
-	}
-
-	if (priv->delayed_restore) {
-		priv->delayed_restore = 0;
-		omap8250_restore_regs(p);
-	}
-
-	if (!kfifo_is_empty(&tport->xmit_fifo) && !uart_tx_stopped(&p->port)) {
-		int ret;
-
-		ret = omap_8250_tx_dma(p);
-		if (ret)
-			en_thri = true;
-	} else if (p->capabilities & UART_CAP_RPM) {
-		en_thri = true;
-	}
-
-	if (en_thri) {
-		dma->tx_err = 1;
-		serial8250_set_THRI(p);
-	}
+	serial8250_tx_dma_restart(p, false);
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p)
@@ -1144,16 +1141,17 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->shutting_down || dma->tx_running)
+	if (dma->shutting_down || serial8250_tx_dma_running(p))
 		return 0;
-	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 
+	omap_8250_finish_tx_dma(p);
+
+	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 		/*
-		 * Even if no data, we need to return an error for the two cases
-		 * below so serial8250_tx_chars() is invoked and properly clears
-		 * THRI and/or runtime suspend.
+		 * Let serial8250_tx_chars() finish a PIO retry, switch
+		 * RS-485 direction or release the TX runtime PM reference.
 		 */
-		if (dma->tx_err || p->capabilities & UART_CAP_RPM) {
+		if (dma->tx_err || p->em485 || (p->capabilities & UART_CAP_RPM)) {
 			ret = -EBUSY;
 			goto err;
 		}
@@ -1335,7 +1333,8 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 	}
 
 	serial8250_modem_status(up);
-	if (status & UART_LSR_THRE && up->dma->tx_err) {
+	/* RS-485 can leave THRI enabled until the shifter is empty. */
+	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
 		if (uart_tx_stopped(port) ||
 		    kfifo_is_empty(&port->state->port.xmit_fifo)) {
 			up->dma->tx_err = 0;
@@ -1579,6 +1578,7 @@ static int omap8250_probe(struct platform_device *pdev)
 
 		dma->fn = the_no_dma_filter_fn;
 		dma->tx_dma = omap_8250_tx_dma;
+		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
 		if (pdata)
 			dma_params = pdata->dma_params;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index c53ac35d9e15..32935123aac9 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1382,10 +1382,17 @@ static inline void __stop_tx(struct uart_8250_port *p)
 {
 	struct uart_8250_em485 *em485 = p->em485;
 
-	if (em485) {
-		u16 lsr = serial_lsr_in(p);
+	/* A repeated stop must not start or extend a post-send delay. */
+	if (em485 && !em485->tx_stopped &&
+	    em485->active_timer != &em485->stop_tx_timer) {
 		u64 stop_delay = 0;
+		u16 lsr;
+
+		/* DMA can still refill an empty transmitter. */
+		if (serial8250_tx_dma_running(p))
+			return;
 
+		lsr = serial_lsr_in(p);
 		if (!(lsr & UART_LSR_THRE))
 			return;
 		/*
@@ -1439,14 +1446,7 @@ static inline void __start_tx(struct uart_port *port)
 	if (up->dma && !up->dma->tx_dma(up))
 		return;
 
-	if (serial8250_set_THRI(up)) {
-		if (up->bugs & UART_BUG_TXEN) {
-			u16 lsr = serial_lsr_in(up);
-
-			if (lsr & UART_LSR_THRE)
-				serial8250_tx_chars(up);
-		}
-	}
+	serial8250_set_THRI(up);
 
 	/*
 	 * Re-enable the transmitter if we disabled it.
@@ -2833,12 +2833,30 @@ static void serial8250_set_fcr(struct uart_port *port, struct ktermios *termios)
 	serial_port_out(port, UART_FCR, up->fcr);
 }
 
+/* Keep the settings still used by the UART when DMA prevents a change. */
+static void serial8250_restore_termios(struct ktermios *termios,
+				       const struct ktermios *old)
+{
+	tcflag_t mask = IGNBRK | BRKINT | IGNPAR | PARMRK | INPCK | IXON | IXOFF | IXANY;
+
+	if (!old)
+		return;
+
+	tty_termios_copy_hw(termios, old);
+	termios->c_cflag = (termios->c_cflag & HUPCL) | (old->c_cflag & ~HUPCL);
+	termios->c_iflag = (termios->c_iflag & ~mask) | (old->c_iflag & mask);
+	termios->c_cc[VSTART] = old->c_cc[VSTART];
+	termios->c_cc[VSTOP] = old->c_cc[VSTOP];
+}
+
 void
 serial8250_do_set_termios(struct uart_port *port, struct ktermios *termios,
 		          const struct ktermios *old)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_dma *dma;
 	unsigned int baud, quot, frac = 0;
+	unsigned long flags;
 	u8 lcr;
 
 	serial8250_set_mini(port, termios);
@@ -2852,7 +2870,13 @@ serial8250_do_set_termios(struct uart_port *port, struct ktermios *termios,
 	 * Synchronize UART_IER access against the console.
 	 */
 	scoped_guard(serial8250_rpm, up) {
-		guard(uart_port_lock_irqsave)(port);
+		uart_port_lock_irqsave(port, &flags);
+		dma = up->dma;
+		if (dma && dma->tx_terminating && !dma->tx_paused_for_flush) {
+			uart_port_unlock_irqrestore(port, flags);
+			serial8250_restore_termios(termios, old);
+			return;
+		}
 
 		up->lcr = lcr;
 		serial8250_set_trigger_for_slow_speed(port, termios, baud);
@@ -2870,6 +2894,7 @@ serial8250_do_set_termios(struct uart_port *port, struct ktermios *termios,
 			port->mctrl |= TIOCM_RTS;
 		}
 		serial8250_set_mctrl(port, port->mctrl);
+		uart_port_unlock_irqrestore(port, flags);
 	}
 
 	/* Don't rewrite B0 */

-- 
2.53.0

