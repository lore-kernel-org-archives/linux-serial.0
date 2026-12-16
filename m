Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388023;
	b=wXVhFDSunU0+2RhYERdPSvgKnb3CJeKqRYhuTw6kyXT3eyL11TwLP77h2JKa1shj9sod
	 7P4OQy72UrlkhTzQPV+a+ynxcE8rg3ooUTCAKiKFiiPI72BaoH0XVJcgdNUSpEMwJvIWN
	 rMC/zljp/0r78vXL0kP1HtS9AUyYXtkPXue/5emhvLWvtkiMW28JNZy7h74Ub1gZ+jnn9
	 G5gkXpZVLm36iioQqZSbB5WxR1cAZPUCzYX/VVfW14qr47Q3xiCKr5BAEcsNjNercOO2G
	 HTcNfif/z7jEqusFK2Q22VCQnivJaOAZ+w1yZpxYoqPKrnWtmmy7GxKMOHDjMU3coAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ibNVgn5Rz3GqRn2aeuX0AgO09HxREBrwjBv8VOlTKbE=;
	b=qXC3Gl66WyUauDRbtiRXSLdGOW/OYlI6NmPHM6mpQv80fnW6aqyHZ+6Hv3VcldJRyeFA
	 5kC5JnVxKvPtJ2EKmdqirhavxnB3zOgwsUeCmx9336P29/iX0wBhGZR3dbSV9z5UoGkxh
	 7BXfwkgugKlmb6v6uufpkMC2j9mazeF5Ts/lU5HARxkJ7gmT59zi7/5n+2w9bYdLAdbLI
	 oQ9I4tkZcZtk+2mmcDHOpL+AjTiYgkw1ibdJ/qfO4brjufdi8A7PJgnRMvThaUXVYPe80
	 Nmw0xWpTGATJJ1KkfKmlifragGw/nEnwh3RgFKrofowx0y0cdbXlR4aj/LZljU7mrEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZ1PdNZG;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EE360A261E
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92EE360A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZ1PdNZG
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71b47eede22so1163386eaf.2
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388021; x=1797992821; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ibNVgn5Rz3GqRn2aeuX0AgO09HxREBrwjBv8VOlTKbE=;
        b=IZ1PdNZGIXDFvg9a/12YZLMDIZ6GMVt8lOL6d1pHKJ8SzsX9Pa5TEMwcPZFjdIGVk9
         L0VU+EUlipMQwsp6ml6vDGNVsrZdc/b4coRyXFJoukaGVJ8a4KpSvtFeuQSid4FXBdUM
         eQHoADkzIfOIdGZDP2e5fmPFu1jN8mLszOqBjM0JhuDqB7CZHcMvEPsOhclB7qxKHHJu
         dDSXAIm/rOvZr5FwrZREyU3+2WBGqMTiTDpwVx432bOWo/x0RzGjVbS/xr2ZiGdMTzlY
         r8S9j1ZHwYN3i/GeLHLsy4cuowEOZ2BMAzJ7ZDEgfDRj/0SNy92SLRgmWy4ex8VEbt26
         ZSXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388021; x=1797992821;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ibNVgn5Rz3GqRn2aeuX0AgO09HxREBrwjBv8VOlTKbE=;
        b=RZPqkQtBS03pd2bJ+nMQ/WIiixXOgGoGlEIukdl2KsqWroGpAsAj3zM/VOxvklr9Qo
         GtH5GMIwwIPVWhZzKEcbx5BNI2eaECQKubBiAy8THCxbo76mM/CZmfFn6hNoMHFU+I2T
         lTNx+XNIIzqun/KBRVqTHKhypAfWhP8uHUDxz8gY9ZHh/2JwVeku6lq+6nLc+sJNqouS
         XsCvTmru6lp4GdGSyHEgWkg6/znyWuDd7mplun1HlEMREgFJGF5MXEWHoQ8CYXEZ7Sue
         4aY3NBvMeD7vvq6UEsVXgpc7GIl3gRqrBX2b/rR8vYLD8ifqp96xdp2h+BviCf0E9pvb
         XF3A==
X-Gm-Message-State: AB4q+uFiRJC/XCGKQOumlVtV7qTMviptHh9pJZ3G9k4R5yVpsvHrUox3
	wQ2ZU88MI5bj2MrT83GuTHOTGcRY03CMEEOwX7IS7JyKSFtYoiPthA1A
X-Gm-Gg: AZFdTZcgKNIBQJuIaYBrKuBeKcoL/OodLk5cE3Xul67fTLQaXcY9N2wvzW+dc41uXHh
	V2hY/I+pUsrwgkkJDoYJWfFSCBgew+wq71qfxUYaBc2wnAMq68Gllplee6SBPYHJhMOQRl4q+g8
	1ogNuchGnFzLxuO7tJhPniI5gF4+szyhwSk61dUIs/w6nlfy6A9VKKU3AEfXBbPy361YtrRx/v0
	v/PHBi61BMcA3djDKoRhmTWndzHPiRKa6ub0OWbqyTtDRe0qs8Xm+9X6BCRbhRKrgX32QT+xxit
	m0BnwHwDbjBMUbDKkoj/oXY3a4oLWul06UOuBNV3brRevVrjyFi3aJE+I2WXFRGy889TN42TeWE
	R8ggTu3/UFibku2OWiGtfYLfWlba/zkqVPIflcs2s26kTLwNVYpLB8ytdT//NcT6XiXe/C5a4eJ
	msnAcw2VQuAwVVFZz5D81mht+3UAMGGEzKdvuePfT8ej0C/iJDR1guvjZbwgYe8isT6jk67+sK0
	RoXrEpEltzm2aPdDmiMhGHOM4xWUdmLHI0Z4ioJvTCtH8DQTocj0bJaU4LKdYe1xuopHFC0eG+U
	e7IMbdvIZ8AjH5Ny+GsgBNKvGPac+togDzq6lHSNoonuA8Zp5uwCptwu0LB13iNuEfyNHy2nDl1
	tGmQmP01+1xWLJXXhOwHrbn99M3b9TM53JXa/wRq126e1vcbJI4qRbl7aizSTRcTioRDO+5FY5f
	cvnbz1DGNn1CGeGpYeLLTVZaDb1ybYwmW0wdpfMHylazfwD5VNtnamlYuze/wduF1DDkrZPPXhz
	S0=
X-Received: by 2002:a05:6820:1381:b0:716:d70f:1c09 with SMTP id 006d021491bc7-71ff8590d95mr695417eaf.79.1797388021363;
        Tue, 15 Dec 2026 18:27:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:27:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:51 -0700
Subject: [PATCH v2 14/16] serial: 8250: keep RS-485 direction through TX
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-14-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
X-Mailer: b4 0.17-dev

A flow stop can switch an RS-485 port to receive while DMA can still
refill the UART. Conversely, flushing the transmit queue can leave
the port in transmit mode indefinitely if cancellation suppresses
the callback that requests the final TX interrupt.

Wait for DMA to finish before checking the transmitter and starting
the post-send delay. Do not extend an existing delay on repeated
stops. After an asynchronous flush, synchronize the cancelled transfer
in a worker outside the port lock. Block new DMA until then and drain
the worker before releasing the channel.

On DesignWare ports, pause TX before cancelling it so a baud change
can still switch register banks while the flush completes. If the
pause fails, keep the divisor latch closed until synchronization.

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
Cc: John Keeping <jkeeping@inmusicbrands.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 49 ++++++++++++++++++++++--
 drivers/tty/serial/8250/8250_dma.c  | 61 +++++++++++++++++++++++------
 drivers/tty/serial/8250/8250_dw.c   |  4 ++
 drivers/tty/serial/8250/8250_omap.c | 76 ++++++++++++++++++-------------------
 drivers/tty/serial/8250/8250_port.c | 20 +++++-----
 5 files changed, 146 insertions(+), 64 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index fd4d10526b54..ec532eda4617 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -18,6 +18,7 @@ struct uart_8250_dma {
 	int (*tx_dma)(struct uart_8250_port *p);
 	int (*rx_dma)(struct uart_8250_port *p);
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
+	void (*finish_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
 
 	/* Filter function */
@@ -49,10 +50,15 @@ struct uart_8250_dma {
 	size_t			rx_size;
 	size_t			tx_size;
 
+	struct uart_8250_port	*port;
+	struct work_struct	tx_flush_work;
+
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
 	/* Protected by the UART port lock. */
+	bool			tx_terminating;
+	bool			tx_paused_for_flush;
 	bool			shutting_down;
 };
 
@@ -203,16 +209,19 @@ static inline void serial_dl_write(struct uart_8250_port *up, u32 value)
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
@@ -395,7 +404,39 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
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
 #else
 static inline int serial8250_tx_dma(struct uart_8250_port *p)
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index ad0cab1ddc36..fd9153fe5dca 100644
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
@@ -102,7 +99,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	int i;
 	int ret;
 
-	if (dma->shutting_down)
+	if (dma->shutting_down || dma->tx_terminating)
 		return 0;
 
 	if (dma->tx_running) {
@@ -116,10 +113,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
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
@@ -158,9 +154,24 @@ int serial8250_tx_dma(struct uart_8250_port *p)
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
+	int ret;
 
 	if (!dma->tx_running)
 		return;
@@ -175,6 +186,28 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
 	 * holding the uart port spinlock.
 	 */
+	if ((p->em485 || dma->pause_for_dlab) && !dma->shutting_down) {
+		/* Keep the divisor latch accessible while cancellation drains. */
+		bool paused = dma->pause_for_dlab && !dmaengine_pause(dma->txchan);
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
@@ -322,6 +355,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	dma->port = p;
+	INIT_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
 	scoped_guard(uart_port_lock_irqsave, &p->port)
 		dma->shutting_down = false;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
@@ -342,6 +377,8 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	if (!dma)
 		return;
 
+	flush_work(&dma->tx_flush_work);
+
 	/* Release RX resources */
 	dmaengine_terminate_sync(dma->rxchan);
 	dma->rx_running = 0;
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 5414ba6ecb36..76fdb1d9272f 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -117,6 +117,10 @@ static int dw8250_pause_dma(struct uart_8250_dma *dma)
 	if (!dma)
 		return 0;
 
+	/* A cancelled transfer may still write to THR until synchronized. */
+	if (dma->tx_terminating && !dma->tx_paused_for_flush)
+		return -EBUSY;
+
 	if (dma->rx_running) {
 		ret = dmaengine_pause(dma->rxchan);
 		if (ret)
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index b9321cc3af61..bf9582468654 100644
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
@@ -781,13 +789,14 @@ static void omap_8250_shutdown(struct uart_port *port)
 		if (up->dma) {
 			/* Prevent a completion from rearming RX after the flush. */
 			up->dma->shutting_down = true;
+			priv->delayed_restore = 0;
 			omap_8250_rx_dma_flush(up);
 		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	disable_irq(port->irq);
 
 	serial8250_release_dma(up);
 	up->dma = NULL;
@@ -1079,19 +1088,30 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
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
@@ -1099,30 +1119,7 @@ static void omap_8250_dma_tx_complete(void *param)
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
@@ -1135,16 +1132,17 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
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
@@ -1326,7 +1324,8 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 	}
 
 	serial8250_modem_status(up);
-	if (status & UART_LSR_THRE && up->dma->tx_err) {
+	/* RS-485 can leave THRI enabled until the shifter is empty. */
+	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
 		if (uart_tx_stopped(port) ||
 		    kfifo_is_empty(&port->state->port.xmit_fifo)) {
 			up->dma->tx_err = 0;
@@ -1570,6 +1569,7 @@ static int omap8250_probe(struct platform_device *pdev)
 
 		dma->fn = the_no_dma_filter_fn;
 		dma->tx_dma = omap_8250_tx_dma;
+		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
 		if (pdata)
 			dma_params = pdata->dma_params;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 0cbeb417acb6..a1c43ccbab62 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1387,10 +1387,17 @@ static inline void __stop_tx(struct uart_8250_port *p)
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
@@ -1444,14 +1451,7 @@ static inline void __start_tx(struct uart_port *port)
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

-- 
2.53.0

