Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996734;
	b=J2ZXhlBZ1MpYvFVDnKhPlJ/k3phf7uXhxET1SWHgz/i5bULpFARdkTF2cBbtKqjtrWpZ
	 hE8keWMs8CKWhvpfnvsa8/ipCr0nkpK33lZ4Ufawg4KZS/TD5KgoAEIBF6Nlkjm99TMH8
	 q3jfpG/6Ym7GbDZCsb2ax99wDj17lhT14yAbiHAyHKc6zRKCikAjVW/ZYW8k+G7QpQTd9
	 hcM++0xp2GcBB8en10vXFCVcQRso5nhPyhTcZxK/2aSjk19zGWWlKus+ESpjaV8kvhwZc
	 /LqBXY4amYKzrfCDPylG1T3aA93u84aVwXyl2Zb3ewrsnfYuJQfYO3ym46/DtLPIrcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=4JiP/adLCTBlz7iMRbgpkkn20+G0CZvl7dPi6V4rXx8=;
	b=POyvvzhTBP4wuI0cfu2afkaKuyIEFyZIsRdZgKTACC+kujODEKeqNtcHATui7P4K5zbA
	 gUnZp78evMapm6jHKoxTrrv6qjJDnC7M6NCj5wYnoi/C3Jf3HGlcvbtknRBVnW9rl9+x6
	 rZ21dO5cYGdKYZ0tgLaVd7/KnuQ4SFV3PyqJwi1rnU9FKYjkaENWnK+sjYCjeutVEoyyJ
	 rbeca3G3E4rwqk6eoLvZ9KImgERXl1KYa/n7VPHos9b4Ty7RwLM81YOEfM+L3PSsZ13QH
	 D4YC0YLJGZipCT9vzRnVeJ2GR1UqR4V9gqQCZfHUBE6zup8Z7cf8GonT3L/z7j+kwRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8YjYDGT;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528BE606A6A5
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528BE606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8YjYDGT
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86649c36fa0so1332762a34.0
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996732; x=1798601532; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4JiP/adLCTBlz7iMRbgpkkn20+G0CZvl7dPi6V4rXx8=;
        b=N8YjYDGTMAP9vGLUS7MB8JlpFFVasbHcl9fHin4US5Fho6yGqz5ZQGJHe2e4GXcHRy
         TfrfDLTIw9nNiVhNCPLVyRht5+NdrUqyYc1wqW3xpINLRqlAE5J2mtqJlMbjfB1W18wb
         gpSJZRxL6uqbGEYVJ0QhVo1MydN8vO7dGiouc+rd7ydzpk7X/6HQguzTdDxXBUMXFtUS
         MJlhM2VQs53cFPWPJfXeymDlJ/uw2JJT4wru/ezuIG+7JSmbOisE31AP/Xn1caRcMMCA
         DyYvKB0HN265MWKbiAZe8EJTZ4tJidNE4gVYIWh6GWlkCace3ud5EQsLwECxp033X456
         OZgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996732; x=1798601532;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4JiP/adLCTBlz7iMRbgpkkn20+G0CZvl7dPi6V4rXx8=;
        b=i4wLMPkz2CB2N/vS/4WqJkALsJLgCksHlG7PMkzwCwjqXeqZVtyV9YOOQr8NfpGTZs
         4LbYYhs/Feswg058FjdwHKN2j73a3uxqhGllsHIlJf9rPywxxXHdxzO7/ZvYB/FG9aDr
         Rp535yqtfzQaE4fvWxNFzHCgh0kpfKthy3PxGR9zXdCg5l8sYjbwgyQDaBbffun9sasy
         2xFPRZDoI9zImrLb4Juqm0bQJeRl3ujEecAEsgK5Rrp7flEPGOnOiJ7FFS+fVDhzQDxV
         tff4EV6UzPe5B9YvT2LnShe7w7M/ibuob11REAC2nXYQJUsFIWMAJTQgH4GQlMaEvkvz
         xCkQ==
X-Gm-Message-State: AB4q+uHuK/OK3Ye2dz+FQeZ5SxeaBGbtjieFK8fJt0ZrluyWwSNt0u51
	UbGdTl4y/8EHdZF4P8724sAd112AEUGwGUtLc55d37OlV4H2BkY4S1lP
X-Gm-Gg: AZFdTZdun69GU8ZFSb6bcsEZF9101rpKB6S1yeU6oG2FNprEK2Qh37n70GPOw7yRcHU
	uVgwP56fbbQkFABdJVxk7Rxm+jD0p/QoySUAMlzkFqQros56Eyl03w83afkHDtB4AF2v38F7BkE
	OReq/ootjvFz2e0c7v4dlXkLOANhQng+3ms+yzm3lTkEclhzUgK7kTN8/BsM3CgiSt42qElSLXp
	Oq+P3SiJRptD4Vp0TXzc7bQ9Xs74jNY17rwm0kGv7Mr1yhWxAdo85CI2qRi0HpRmhgCIMeh55gj
	kGNGSGpMwBLVQs2YAF+CpTF6c0D1ZDUmGT5ACjVczs+Ab24jrcQRAa2+SWdQtjJnqSK3iysarLJ
	QoEIqLzoUNHqq8xzfl3UsmYIw0GSXpX/nx4+zyJJg58gRHx5sOw7yT3pi6Gv7x6pZT0o+1o2a4q
	8i+BFIdC+rbXnhKQnLkEVTarayyZTLAuX0/lbc0NRNxVJlwdZm+iznuF6BjSVIJRL+J0Hop/soH
	4wQ4sE0aYwsZbf26aaweaJ6fYgwNPGLzZPA5Xn3xSzN4mp9ekSPcdaFhyyV1xRuns94pa6oTzWu
	TTLa8uQNOkDrx5SJ4GXm6K655JdWEZcpa7XhBF3ZZC4KtTYtJ0BoRQgVuGfKPUHY1/O9Q4s4DPU
	4HDysmemhXnQTiql5pytFVTh4zUWvODEsRwoXf1URjAI/1qtcFt5Q9SJhBNJ26pKQrvDBuw+8AZ
	yTzDfHy4qGposj52xWWPnDNetLPBk0icEztdcs3Ic5e+Mu452fTK9JsTWorGEOhyK5LybjjgVKM
	BD+
X-Received: by 2002:a05:6830:2304:b0:866:6de4:e98b with SMTP id 46e09a7af769-8667b641f7cmr3595215a34.31.1797996732188;
        Tue, 22 Dec 2026 19:32:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:44 -0700
Subject: [PATCH v19 02/26] serial: 8250: keep RS-485 direction through TX
 DMA completion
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-2-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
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

A flow stop can switch an RS-485 port to receive while TX DMA is still
refilling the UART. Conversely, DMA completion with an empty software
FIFO can leave the port in transmit mode if no interrupt finishes the
turnaround.

Wait for TX DMA to finish before checking the transmitter and arming
the post-send delay, and do not extend an active stop timer on
repeated stops. Route restarts through start_tx() so new data respects
direction and pre-send delay, and arrange a final THRE interrupt when
nothing remains to send.

On DesignWare, save and restore the live modem control register
(idle_mcr) across loopback isolation so an active RS-485 RTS level is
preserved. On OMAP, request that final interrupt for software RS-485
even without runtime PM, apply deferred register updates without
dropping RTS back to idle, let THRE send a pending x_char ahead of DMA
and drain the IRQ with disable_irq() while clearing delayed_restore on
shutdown.

Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
Cc: John Keeping <jkeeping@inmusicbrands.com>
Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 42 ++++++++++++++++++--
 drivers/tty/serial/8250/8250_dma.c  | 16 ++------
 drivers/tty/serial/8250/8250_dw.c   |  6 ++-
 drivers/tty/serial/8250/8250_omap.c | 79 +++++++++++++++++++------------------
 drivers/tty/serial/8250/8250_port.c | 20 +++++-----
 5 files changed, 98 insertions(+), 65 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index a41702db9701..c8d71543a898 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -19,6 +19,7 @@ struct uart_8250_dma {
 	int (*tx_dma)(struct uart_8250_port *p);
 	int (*rx_dma)(struct uart_8250_port *p);
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
+	void (*finish_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
 
 	/* Filter function */
@@ -223,16 +224,19 @@ static inline void serial_dl_write(struct uart_8250_port *up, u32 value)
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
@@ -418,6 +422,38 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 	return dma && dma->tx_running;
 }
 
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
+}
+
 static inline void serial8250_tx_dma_pause(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 0853f1fed038..615475c03997 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -17,7 +17,6 @@ static void __dma_tx_complete(void *param)
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
 	unsigned long	flags;
-	int		ret;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -31,14 +30,8 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	if (dma->shutting_down)
-		goto out;
-
-	ret = serial8250_tx_dma(p);
-	if (ret || !dma->tx_running)
-		serial8250_set_THRI(p);
+	serial8250_tx_dma_restart(p, true);
 
-out:
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
 
@@ -138,10 +131,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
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
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 0723f224aae6..e9a8251b0cfc 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -94,6 +94,7 @@ struct dw8250_data {
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
+	u8			idle_mcr;
 	u8			no_int_count;
 };
 
@@ -125,7 +126,7 @@ static void dw8250_idle_exit(struct uart_port *p)
 
 	if (up->capabilities & UART_CAP_FIFO)
 		serial_port_out(p, UART_FCR, up->fcr);
-	serial_port_out(p, UART_MCR, up->mcr);
+	serial_port_out(p, UART_MCR, d->idle_mcr);
 	serial_port_out(p, UART_IER, up->ier);
 
 	/* DMA Rx is restarted by IRQ handler as needed. */
@@ -157,6 +158,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 		return 0;
 
 	d->in_idle = 1;
+	d->idle_mcr = serial_port_in(p, UART_MCR);
 
 	/* Prevent triggering interrupt from RBR filling */
 	serial_port_out(p, UART_IER, 0);
@@ -179,7 +181,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 	serial8250_fifo_wait_for_lsr_thre(up, NULL, tx_count);
 	ndelay(p->frame_time);
 
-	serial_port_out(p, UART_MCR, up->mcr | UART_MCR_LOOP);
+	serial_port_out(p, UART_MCR, d->idle_mcr | UART_MCR_LOOP);
 
 	retries = 4;	/* Arbitrary limit, 2 was always enough in tests */
 	do {
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index a8f7b3751d35..2f69dbbaa7b8 100644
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
@@ -1088,13 +1097,21 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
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
@@ -1108,30 +1125,7 @@ static void omap_8250_dma_tx_complete(void *param)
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
@@ -1144,16 +1138,23 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->shutting_down || dma->tx_running)
+	if (dma->shutting_down || serial8250_tx_dma_running(p))
 		return 0;
-	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 
+	omap_8250_finish_tx_dma(p);
+
+	/* Let the THRE handler send XON/XOFF ahead of any queued data. */
+	if (p->port.x_char) {
+		ret = -EBUSY;
+		goto err;
+	}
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
@@ -1335,7 +1336,8 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 	}
 
 	serial8250_modem_status(up);
-	if (status & UART_LSR_THRE && up->dma->tx_err) {
+	/* RS-485 can leave THRI enabled until the shifter is empty. */
+	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
 		if (uart_tx_stopped(port) ||
 		    kfifo_is_empty(&port->state->port.xmit_fifo)) {
 			up->dma->tx_err = 0;
@@ -1579,6 +1581,7 @@ static int omap8250_probe(struct platform_device *pdev)
 
 		dma->fn = the_no_dma_filter_fn;
 		dma->tx_dma = omap_8250_tx_dma;
+		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
 		if (pdata)
 			dma_params = pdata->dma_params;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 3aa7973abc83..0e96302f5df7 100644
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

