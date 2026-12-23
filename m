Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996753;
	b=ZlmyvFLleftEcxpwndviPAvQ11kM4NsJ9PCoblg4el44Uk0q96R+Y+YmC0hhhkv+6aGR
	 zknGhtFzEhID8OqY7sv2pyU15cjJDRWf1rdQeqBV6ibdR5vZ70teqaF2dgOBXH2S0sm4P
	 xTDOt0p+2qbKCBN2hLuaokXryozWYm434yr1goleTNU4nwCJxTwiBV8+0zi4hFPSfX+Sr
	 zB2BY1uVqLw0oQ7JgVWcuCncHTkuqtcKxRs32JNE+2Vd0pDriCScbWdLCbeYuIaW6lKDR
	 g5/vmRLo/BP84pOKmS3JNOoiGgRQCod7czVOxsdeN3MHlh00WledjhfI0gMqOLPRF/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=4AWqk+qyl+kZbdSrf2SBt242Khv4nvmCrOQcdGW9FDI=;
	b=xmlKgSoW8nJc5jt1h5uj2syl4iT7JZLvOgy1WZj8lcTU/5OCyarIbbFuVzuX03JSWWmh
	 z3D4/4tHXFGp7YWjHEnGYlDv7fnTC7v9EMDEMkvGAehSHU+ZgLY+1qdEksy3cIqmtTndQ
	 aRRX8naph7bErAX8Jl54Hti86ie4htYepveLzqEsLGy7XvFOJVYRKtxWZkMBRtWhzs+0F
	 C85MXIxgBTBChDt7QgmFjKnC3eIWzB9C877mLEz9kw6ORF/pr2DqqyNp8kmXfu23hIGTQ
	 r7b+XTwzx1A3PEVTRz4SyDyB2316s3iyMIHYdtuU7S4hKgr/R+qVgjkkM8HCShfypaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJeJeUkt;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DCA60A260C
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76DCA60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJeJeUkt
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8654b652538so871068a34.2
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996751; x=1798601551; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4AWqk+qyl+kZbdSrf2SBt242Khv4nvmCrOQcdGW9FDI=;
        b=JJeJeUkt2VPThJDTkvucIyfrsPSqu0QCSSE027gSbjfxvNc90BZ1YA6u3XIoMYLy/V
         OzjyIXD+DKrjnR4mgwVwc9C1GyIcPTH2WYzkv6RLvN/Yfmy02pSanhKn/OH8ZzsEOKpJ
         dAiBUq+a0dDhDqvdrmDAm+l0Cz3YmO5ByOAZNxWiU5shZF/Pds2FUzB/9CtYoVndziAS
         lGJr+YtgkmiMHrgQZXEdaUXz6KyNNBfdiVebS7a1zXS0CwXgaC4TX6QB1adEKEt12Il1
         Ud04uHM7tF0pS6oV/hwsAohtLFZMwZqQu7BZv/bQw+0ciu4LIZsBXF3nUgsVd+5H1gCJ
         O3FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996751; x=1798601551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4AWqk+qyl+kZbdSrf2SBt242Khv4nvmCrOQcdGW9FDI=;
        b=jyn88G/35fOvt1dfxUM6zJ2fLK5EIKzg6969vXBPzItoLij9sQnvpXI0aI0aE3N08H
         M9aRlC4GmwYyGotcgEb78G/ABwKsSQN4IBIWTH8RftcMMzatV0Q31ZiC4V3CQoJ5tGaD
         myU+bVa/535xPXJGITkAzwBwTExL4rL0HI2jcSUTDLK6yY2P8zC/+G+LWhv7Wf5be7/s
         r8Gu0ZPxJPQrwG1DbZgBk+7Nxm6Q5PKnL7MVFFxZokuZ3j20F91fwBl2GrZ9/Zah08wy
         u+m//CIixmp62QoGtd2j5fvx6dke8jgduWcT//uYoKxbyrVZakAEiNeQ1etX3Otq899x
         zVZw==
X-Gm-Message-State: AB4q+uHfdrtBdFxW2Ehj8+QZ6P+HCiNBsp+Kyd3pJElGF7iNyQMERQj7
	os4mITqEmQK2kuVMiP6KQzIIfXqwgXyatPvt+I9O4Auq48y24aQksuK1
X-Gm-Gg: AZFdTZdFMl5tEEqYMOF8sZqxSzrlrEN3/6jBCxPVuAstK4N+YUO0KZVjKyIXmYztDyj
	WLML6YGOwpxdF44FmjjqjYNjis4WEakbDqpBQJ55GtwOdgHmTkrpKIlyHILrCLgTCIbqJsqpoX3
	MSQPAkmhbHSKd67jQGcXblX2ZmJ6vOT9Z3gZP/XPDzERIA/wHSttDodjnyQ5YgKkmHT/oRIZvwv
	Lam2xZB+31seQytdiYXB1AQgZ0I9UTbQABUCsH0L+6unrzepWWUz07g0dZOm+wvWYpEUeAO3wnU
	VhUmSDAzIkjX5UMuNCkuZqi98GW4RKql0ULiST9YJDwmXKRejulYG9fFndfMKWJVHDVOYAglpwI
	qjziDrS2C65kza9SzDXvPNp8DoZ8XyCKbLH5ZPor63vF3otBsjHHa3g4TfL+0Cl+b4trjzVXP1d
	gZtBgYlGybZqnvae/DF1dNS2QxIfbGe0ez+hN91JXLIl8rIdEf2LcG11PxmIFQ28jdQzJULaVRF
	37lFOHPtpNx1gQnybFtalRYg50S5QX2TFL3yT+wVAopLHn4JG15Mt8tXUMi/qtpnCEOTKgHQWES
	Ryb/Ijzk1oyUw/kbxQuqdfJVcMZIHQysV1TgvAtWvpw8ug0Nuv2lSUl0FkZEfewzLMQHGFbne44
	gQ0cit9nRVb0no2eS/IDRMgoKrhbNPt6UU5ru6OaBtYJqOTLya1Lehh9abnTHHroIOKziqpJyNK
	JqHlEk8ciHyminLoXEoba9iUU8aUkHnhkyGIrLE45CTV3rRScI0IbSZctaxxfF5xFbBq/B2YQkg
	1k=
X-Received: by 2002:a05:6830:270b:b0:863:afce:26ca with SMTP id 46e09a7af769-86683f47594mr3782927a34.1.1797996751409;
        Tue, 22 Dec 2026 19:32:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:32:02 -0700
Subject: [PATCH v19 20/26] serial: 8250_omap: retire canceled K3 and SDMA
 RX transfers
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-20-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev

When an OMAP K3 or SDMA receive transfer is flushed on timeout,
suspend or shutdown, reusing the receive buffer before the canceled
callback retires can corrupt incoming bytes, and on K3 reading the
buffer while DMA writes are still in flight can deliver stale memory.

Hook OMAP into the generic RX flush, retirement and recovery workers
via flush_rx_dma, rx_retired and rx_recovered. On K3, deliver new
bytes and resume the descriptor on timeout when no writes remain in
flight; during a full flush retain the committed prefix on timeout,
deliver the tail once counters settle and refuse runtime suspend while
failed-flush recovery owns the receiver.

Retire descriptors even if DMA_COMPLETE races before the callback,
restore RX interrupts and apply the K3 empty-timeout workaround on
PIO fallback, and rearm SDMA on active ports while leaving suspended
ports to resume.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Peter Ujfalusi <peter.ujfalusi@ti.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 338 ++++++++++++++++++++++++------------
 1 file changed, 230 insertions(+), 108 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4387a9fced38..54debccfe786 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -159,7 +159,7 @@ struct omap8250_priv {
 	struct delayed_work irq_resume_work;
 	struct delayed_work reset_work;
 	struct uart_8250_dma omap8250_dma;
-	bool rx_dma_broken;
+	size_t rx_copied;
 
 	struct pinctrl *pinctrl;
 	struct pinctrl_state *pinctrl_wakeup;
@@ -176,12 +176,6 @@ struct omap8250_platdata {
 	u8 habit;
 };
 
-#ifdef CONFIG_SERIAL_8250_DMA
-static void omap_8250_rx_dma_flush(struct uart_8250_port *p);
-#else
-static inline void omap_8250_rx_dma_flush(struct uart_8250_port *p) { }
-#endif
-
 static u32 uart_read(struct omap8250_priv *priv, u32 reg)
 {
 	return readl(priv->membase + (reg << OMAP_UART_REGSHIFT));
@@ -364,7 +358,7 @@ static void omap8250_restore_regs(struct uart_8250_port *up)
 	/* drop TCR + TLR access, we setup XON/XOFF later */
 	serial8250_out_MCR(up, mcr);
 
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 
 	serial_out(up, UART_LCR, UART_LCR_CONF_MODE_B);
 	serial_dl_write(up, priv->quot);
@@ -732,7 +726,7 @@ static int omap8250_handle_irq(struct omap8250_priv *priv)
 		up->ier = serial_port_in(port, UART_IER);
 		if (up->ier & (UART_IER_RLSI | UART_IER_RDI)) {
 			up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-			serial_out(up, UART_IER, up->ier);
+			serial8250_out_IER(up, up->ier);
 		}
 
 		delay = msecs_to_jiffies(up->overrun_backoff_time_ms);
@@ -856,7 +850,7 @@ static void omap_8250_enable_rx(struct uart_8250_port *up)
 	up->ier |= mask;
 	/* Unthrottle can race a failed reset. Resume replays the shadow. */
 	if (!up->rpm_suspended)
-		serial_out(up, UART_IER, up->ier);
+		serial8250_out_IER(up, up->ier);
 }
 
 static int omap_8250_startup(struct uart_port *port)
@@ -920,7 +914,7 @@ static int omap_8250_startup(struct uart_port *port)
 		else
 			port->status &= ~UPSTAT_SYNC_FIFO;
 		up->ier = omap_8250_rx_blocked(up) ? 0 : UART_IER_RLSI | UART_IER_RDI;
-		serial_out(up, UART_IER, up->ier);
+		serial8250_out_IER(up, up->ier);
 	}
 	tty_kref_put(tty);
 
@@ -959,14 +953,14 @@ static void omap_8250_shutdown(struct uart_port *port)
 		if (!accessible)
 			keep_rx = false;
 		if (up->dma) {
+			if (keep_rx)
+				serial8250_rx_dma_flush(up);
+			else
+				up->dma->rx_running = 0;
 			/* Prevent a completion from rearming RX after the flush. */
 			up->dma->shutting_down = true;
 			priv->delayed_restore = 0;
 			priv->efr_pending = false;
-			if (keep_rx)
-				omap_8250_rx_dma_flush(up);
-			else
-				up->dma->rx_running = 0;
 		}
 		up->ier = 0;
 		priv->irq_shutdown = true;
@@ -996,7 +990,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_OMAP_IER2, serial_in(up, UART_OMAP_IER2) &
 			   ~UART_OMAP_IER2_RHR_IT_DIS);
 
-	serial8250_release_dma(up, false);
+	serial8250_release_dma(up, keep_rx);
 	up->dma = NULL;
 	if (!accessible)
 		return;
@@ -1115,64 +1109,121 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-static void __dma_rx_do_complete(struct uart_8250_port *p)
+static void omap_8250_rx_fifo_irq(struct uart_8250_port *p)
 {
-	struct uart_8250_dma    *dma = p->dma;
-	struct tty_port         *tty_port = &p->port.state->port;
-	struct omap8250_priv	*priv = p->port.private_data;
-	struct dma_chan		*rxchan = dma->rxchan;
-	dma_cookie_t		cookie;
-	struct dma_tx_state     state;
-	int                     count;
-	int			ret;
-	u32			reg;
+	struct omap8250_priv *priv = p->port.private_data;
 
-	lockdep_assert_held_once(&p->port.lock);
+	if (priv->habit & UART_HAS_RHR_IT_DIS)
+		serial_out(p, UART_OMAP_IER2, serial_in(p, UART_OMAP_IER2) &
+			   ~UART_OMAP_IER2_RHR_IT_DIS);
+}
 
-	if (!dma->rx_running)
-		goto out;
+static void omap_8250_rx_retired(struct uart_8250_port *p)
+{
+	lockdep_assert_held_once(&p->port.lock);
+	if (!p->rpm_suspended && !READ_ONCE(p->port.suspended))
+		omap_8250_rx_dma(p);
+}
 
-	cookie = dma->rx_cookie;
+static void omap_8250_rx_recovered(struct uart_8250_port *p)
+{
+	struct omap8250_priv *priv = p->port.private_data;
 
-	/* Re-enable RX FIFO interrupt now that transfer is complete */
-	if (priv->habit & UART_HAS_RHR_IT_DIS) {
-		reg = serial_in(p, UART_OMAP_IER2);
-		reg &= ~UART_OMAP_IER2_RHR_IT_DIS;
-		serial_out(p, UART_OMAP_IER2, reg);
+	omap_8250_rx_fifo_irq(p);
+	if (priv->habit & UART_HAS_EFR2) {
+		serial_in(p, UART_IIR);
+		serial_out(p, UART_OMAP_EFR2, 0);
 	}
+	omap_8250_enable_rx(p);
+	if (!(priv->habit & UART_HAS_EFR2) && !p->dma->rx_err &&
+	    !p->dma->rx_tx_pending)
+		omap_8250_rx_dma(p);
+}
 
-	dmaengine_tx_status(rxchan, cookie, &state);
-
-	count = dma->rx_size - state.residue + state.in_flight_bytes;
-	if (count < dma->rx_size) {
-		dmaengine_terminate_async(rxchan);
+static bool omap_8250_rx_dma_deliver(struct uart_8250_port *p, size_t count)
+{
+	struct omap8250_priv *priv = p->port.private_data;
+	struct uart_8250_dma *dma = p->dma;
+	struct tty_port *port = &p->port.state->port;
+	size_t copied, new_bytes;
 
-		/*
-		 * Poll for teardown to complete which guarantees in
-		 * flight data is drained.
-		 */
-		if (state.in_flight_bytes) {
-			int poll_count = 25;
+	lockdep_assert_held_once(&p->port.lock);
+	if (WARN_ON_ONCE(count > dma->rx_size || count < priv->rx_copied))
+		return false;
 
-			while (dmaengine_tx_status(rxchan, cookie, NULL) &&
-			       poll_count--)
-				cpu_relax();
+	new_bytes = count - priv->rx_copied;
+	if (!new_bytes)
+		return true;
+	copied = tty_insert_flip_string(port, dma->rx_buf + priv->rx_copied,
+					new_bytes);
+	priv->rx_copied = count;
+	p->port.icount.rx += copied;
+	p->port.icount.buf_overrun += new_bytes - copied;
+	tty_flip_buffer_push(port);
+	return true;
+}
 
-			if (poll_count == -1)
-				dev_err(p->port.dev, "teardown incomplete\n");
-		}
-	}
+static void omap_8250_rx_dma_copy(struct uart_8250_port *p,
+				   const struct dma_tx_state *state)
+{
+	struct uart_8250_dma *dma = p->dma;
 
+	lockdep_assert_held_once(&p->port.lock);
+	if (!dma->rx_pause_pending)
+		omap_8250_rx_fifo_irq(p);
 	dma->rx_running = 0;
-	if (!count)
-		goto out;
-	ret = tty_insert_flip_string(tty_port, dma->rx_buf, count);
+	if (WARN_ON_ONCE(state->residue > dma->rx_size ||
+			 state->in_flight_bytes > state->residue))
+		return;
+	omap_8250_rx_dma_deliver(p, dma->rx_size - state->residue +
+				 state->in_flight_bytes);
+}
 
-	p->port.icount.rx += ret;
-	p->port.icount.buf_overrun += count - ret;
-out:
+static bool omap_8250_rx_dma_cookie_complete(struct uart_8250_dma *dma,
+					     const struct dma_tx_state *state)
+{
+	return dma_async_is_complete(dma->rx_cookie, state->last,
+				     state->used) == DMA_COMPLETE;
+}
+
+/* A K3 timeout is a receive checkpoint, not the end of a DMA descriptor. */
+static int omap_8250_rx_dma_checkpoint(struct uart_8250_port *p)
+{
+	struct uart_8250_dma *dma = p->dma;
+	struct dma_tx_state state;
+	enum dma_status status;
+	int ret;
 
-	tty_flip_buffer_push(tty_port);
+	lockdep_assert_held_once(&p->port.lock);
+	if (!dma->rx_running || dma->rx_terminating || dma->rx_pause_pending)
+		return serial8250_rx_dma_flush(p);
+
+	ret = dmaengine_pause(dma->rxchan);
+	status = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
+	/* The byte count read from the provider precedes coherent-buffer loads. */
+	dma_rmb();
+	if (status == DMA_COMPLETE) {
+		/* A successful pause must not strand the next descriptor. */
+		if (!ret && dmaengine_resume(dma->rxchan))
+			return serial8250_rx_dma_flush(p);
+		/* UDMA can report an idle channel before retiring its cookie. */
+		if (!omap_8250_rx_dma_cookie_complete(dma, &state))
+			return serial8250_rx_dma_flush(p);
+		omap_8250_rx_dma_copy(p, &state);
+		return 0;
+	}
+	/* No further timeout is guaranteed for a short, idle burst. */
+	if (ret || status == DMA_ERROR || !dma->rxchan->device->device_resume ||
+	    state.residue > dma->rx_size || state.in_flight_bytes)
+		return serial8250_rx_dma_flush(p);
+
+	if (!omap_8250_rx_dma_deliver(p, dma->rx_size - state.residue))
+		return serial8250_rx_dma_flush(p);
+
+	ret = dmaengine_resume(dma->rxchan);
+	if (ret)
+		return serial8250_rx_dma_flush(p);
+	return 0;
 }
 
 static void __dma_rx_complete(void *param)
@@ -1184,44 +1235,89 @@ static void __dma_rx_complete(void *param)
 
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down || !dma->rx_running)
+	if (dma->shutting_down || dma->rx_terminating || !dma->rx_running)
 		return;
+	if (dma->rx_pause_pending) {
+		/* The flush worker owns the copy after a pause race. */
+		mod_delayed_work(system_freezable_wq, &dma->rx_flush_work, 0);
+		return;
+	}
 
-	/*
-	 * If the tx status is not DMA_COMPLETE, then this is a delayed
-	 * completion callback. A previous RX timeout flush would have
-	 * already pushed the data, so exit.
-	 */
-	if (dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state) != DMA_COMPLETE)
+	/* A stale callback cannot complete the current descriptor early. */
+	if (dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state) != DMA_COMPLETE ||
+	    !omap_8250_rx_dma_cookie_complete(dma, &state))
 		return;
 
-	__dma_rx_do_complete(p);
+	omap_8250_rx_dma_copy(p, &state);
 	omap_8250_enable_rx(p);
 	if (!(priv->habit & UART_HAS_EFR2))
 		omap_8250_rx_dma(p);
 }
 
-static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
+static int omap_8250_rx_dma_flush(struct uart_8250_port *p)
 {
-	struct omap8250_priv	*priv = p->port.private_data;
-	struct uart_8250_dma	*dma = p->dma;
-	struct dma_tx_state     state;
+	struct omap8250_priv *priv = p->port.private_data;
+	struct uart_8250_dma *dma = p->dma;
+	struct dma_chan *chan = dma->rxchan;
+	struct dma_tx_state state;
+	enum dma_status status;
 	int ret;
 
 	lockdep_assert_held_once(&p->port.lock);
 
-	if (!dma->rx_running)
-		return;
-
-	ret = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
-	if (ret == DMA_IN_PROGRESS) {
-		ret = dmaengine_pause(dma->rxchan);
-		if (WARN_ON_ONCE(ret))
-			priv->rx_dma_broken = true;
+	status = dmaengine_tx_status(chan, dma->rx_cookie, &state);
+	if (status == DMA_IN_PROGRESS) {
+		ret = dmaengine_pause(chan);
+		status = dmaengine_tx_status(chan, dma->rx_cookie, &state);
+		if (ret && status != DMA_COMPLETE) {
+			/*
+			 * SDMA can clear the interrupt just as the final byte
+			 * disables the channel. No cookie update follows. Accept
+			 * only a full block and stop the channel before copying.
+			 */
+			if (ret == -ENOSYS || ret == -EOPNOTSUPP)
+				return ret;
+			if (ret != -EINVAL || (priv->habit & UART_HAS_EFR2) ||
+			    status != DMA_IN_PROGRESS || state.residue ||
+			    state.in_flight_bytes)
+				return -EAGAIN;
+		}
 	}
-	__dma_rx_do_complete(p);
-	if (!(priv->habit & UART_HAS_EFR2))
-		omap_8250_enable_rx(p);
+	if (status == DMA_ERROR)
+		return -EIO;
+	/* UDMA can report channel idleness before publishing completion. */
+	if (status == DMA_COMPLETE &&
+	    !omap_8250_rx_dma_cookie_complete(dma, &state))
+		return -EAGAIN;
+	/*
+	 * K3 pauses the peer, not the outstanding writes to memory. Keep
+	 * the descriptor and retry from work until the counters agree.
+	 */
+	if (state.in_flight_bytes) {
+		/*
+		 * K3 residue counts memory writes. Keep the committed prefix
+		 * even if outstanding peer bytes never drain before timeout.
+		 */
+		if ((priv->habit & UART_HAS_EFR2) && state.residue <= dma->rx_size) {
+			dma_rmb();
+			omap_8250_rx_dma_deliver(p, dma->rx_size - state.residue);
+		}
+		return -EAGAIN;
+	}
+	ret = dmaengine_terminate_async(chan);
+	if (ret)
+		return ret == -EAGAIN ? -EIO : ret;
+
+	/*
+	 * K3 teardown replaces the peer pause request. Account the stable
+	 * prefix, but let the flush worker release the FIFO after sync.
+	 */
+	if (priv->habit & UART_HAS_EFR2)
+		dma->rx_pause_pending = true;
+	dma_rmb();
+	omap_8250_rx_dma_copy(p, &state);
+	omap_8250_enable_rx(p);
+	return 0;
 }
 
 static int omap_8250_rx_dma(struct uart_8250_port *p)
@@ -1237,8 +1333,8 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (omap_8250_rx_blocked(p))
 		return 0;
 
-	if (priv->rx_dma_broken)
-		return -EINVAL;
+	if (dma->rx_err || dma->rx_terminating || dma->rx_tx_pending)
+		return -EIO;
 
 	if (dma->rx_running) {
 		enum dma_status state;
@@ -1250,7 +1346,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 			 * callback to run.
 			 */
 			p->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-			serial_out(p, UART_IER, p->ier);
+			serial8250_out_IER(p, p->ier);
 		}
 		return 0;
 	}
@@ -1261,10 +1357,13 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (!desc)
 		return -EBUSY;
 
-	dma->rx_running = 1;
 	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
 
 	dma->rx_cookie = dmaengine_submit(desc);
+	if (dma_submit_error(dma->rx_cookie))
+		return dma->rx_cookie;
+	priv->rx_copied = 0;
+	dma->rx_running = 1;
 
 	/*
 	 * Disable RX FIFO interrupt while RX DMA is enabled, else
@@ -1276,6 +1375,8 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 		reg |= UART_OMAP_IER2_RHR_IT_DIS;
 		serial_out(p, UART_OMAP_IER2, reg);
 	}
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(p, UART_OMAP_EFR2, UART_OMAP_EFR2_TIMEOUT_BEHAVE);
 
 	dma_async_issue_pending(dma->rxchan);
 	return 0;
@@ -1395,8 +1496,7 @@ static bool handle_rx_dma(struct uart_8250_port *up, unsigned int iir)
 	case UART_IIR_RLSI:
 	case UART_IIR_RX_TIMEOUT:
 	case UART_IIR_RDI:
-		omap_8250_rx_dma_flush(up);
-		return true;
+		return !serial8250_rx_dma_flush(up);
 	}
 	return omap_8250_rx_dma(up);
 }
@@ -1405,8 +1505,17 @@ static u16 omap_8250_handle_rx_dma(struct uart_8250_port *up, u8 iir, u16 status
 {
 	if ((status & (UART_LSR_DR | UART_LSR_BI)) &&
 	    (iir & UART_IIR_RDI)) {
+		bool running = serial8250_rx_dma_running(up);
+
 		if (handle_rx_dma(up, iir)) {
-			status = serial8250_rx_chars(up, status);
+			/*
+			 * DMA may have drained the last byte. Refresh DR, but
+			 * retain errors cleared by the IRQ handler's LSR read.
+			 */
+			if (running)
+				status = serial_lsr_in(up) | (status & UART_LSR_BRK_ERROR_BITS);
+			if (status & (UART_LSR_DR | UART_LSR_BI))
+				status = serial8250_rx_chars(up, status);
 			omap_8250_rx_dma(up);
 		}
 	}
@@ -1439,20 +1548,31 @@ static void am654_8250_handle_rx_dma(struct uart_8250_port *up, u8 iir,
 	 */
 	if ((status & (UART_LSR_DR | UART_LSR_BI)) &&
 	    (up->ier & UART_IER_RDI) && !(status & UART_LSR_OE)) {
+		if (up->dma->rx_err || up->dma->rx_terminating || up->dma->rx_tx_pending) {
+			serial8250_rx_chars(up, status);
+			return;
+		}
 		am654_8250_handle_uart_errors(up, iir, status);
-		omap_8250_rx_dma(up);
-		serial_out(up, UART_OMAP_EFR2, UART_OMAP_EFR2_TIMEOUT_BEHAVE);
+		if (omap_8250_rx_dma(up)) {
+			status = serial_lsr_in(up);
+			if (status & (UART_LSR_DR | UART_LSR_BI))
+				serial8250_rx_chars(up, status);
+			return;
+		}
 	} else if ((iir & 0x3f) == UART_IIR_RX_TIMEOUT) {
 		/*
-		 * Disable RX timeout, read IIR to clear
-		 * current timeout condition, clear EFR2 to
-		 * periodic timeouts, re-enable interrupts.
+		 * Acknowledge the timeout with RX interrupts masked. A
+		 * resumed descriptor still needs DMA timeouts for the next
+		 * short burst while RHR interrupts are suppressed.
 		 */
 		up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-		serial_out(up, UART_IER, up->ier);
-		omap_8250_rx_dma_flush(up);
+		serial8250_out_IER(up, up->ier);
+		if (omap_8250_rx_dma_checkpoint(up))
+			return;
 		serial_in(up, UART_IIR);
 		serial_out(up, UART_OMAP_EFR2, 0x0);
+		if (up->dma->rx_running)
+			serial_out(up, UART_OMAP_EFR2, UART_OMAP_EFR2_TIMEOUT_BEHAVE);
 		omap_8250_enable_rx(up);
 	} else {
 		am654_8250_handle_uart_errors(up, iir, status);
@@ -1482,12 +1602,14 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
 	status = serial_port_in(port, UART_LSR);
 
-	if ((iir & 0x3f) != UART_IIR_THRI) {
+	if ((iir & 0x3f) != UART_IIR_THRI && !omap_8250_rx_blocked(up)) {
 		if (priv->habit & UART_HAS_EFR2)
 			am654_8250_handle_rx_dma(up, iir, status);
 		else
 			status = omap_8250_handle_rx_dma(up, iir, status);
 	}
+	if (!serial8250_rx_dma_running(up) && !serial8250_rx_dma_recovering(up))
+		omap8250_rx_timeout_quirk(up, iir);
 
 	serial8250_modem_status(up);
 	/* A CTS restart may have filled the FIFO after the earlier LSR read. */
@@ -1746,6 +1868,10 @@ static int omap8250_probe(struct platform_device *pdev)
 		dma->live_termios = true;
 		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
+		dma->flush_rx_dma = omap_8250_rx_dma_flush;
+		dma->rx_recovered = omap_8250_rx_recovered;
+		if (!(priv->habit & UART_HAS_EFR2))
+			dma->rx_retired = omap_8250_rx_retired;
 		if (pdata)
 			dma_params = pdata->dma_params;
 
@@ -2009,11 +2135,11 @@ static void omap8250_irq_resume(struct omap8250_priv *priv, bool reset)
 		}
 		/* Publish register access in the same section as the last RX check. */
 		if (up->dma && up->dma->rxchan && !(priv->habit & UART_HAS_EFR2) &&
-		    !up->dma->rx_running)
+		    !up->dma->rx_running && !up->dma->rx_tx_pending)
 			omap_8250_rx_dma(up);
 
 		/* stop_rx() may have updated only the shadow, even if SCR survived. */
-		serial_out(up, UART_IER, up->ier);
+		serial8250_out_IER(up, up->ier);
 		up->rpm_suspended = false;
 		if (up->dma && !up->dma->shutting_down &&
 		    up->dma->tx_state == UART8250_TX_RESTART)
@@ -2104,13 +2230,10 @@ static int omap8250_runtime_suspend(struct device *dev)
 	}
 
 	/* Never reset the UART while RX DMA may still own the FIFO. */
-	if (flush_rx && up->dma->rx_running) {
-		omap_8250_rx_dma_flush(up);
-		/* The flush consumed the completion that would unmask RX. */
-		if (priv->habit & UART_HAS_EFR2) {
-			serial_in(up, UART_IIR);
-			serial_out(up, UART_OMAP_EFR2, 0);
-			omap_8250_enable_rx(up);
+	if (flush_rx && (up->dma->rx_running || serial8250_rx_dma_recovering(up))) {
+		if (serial8250_rx_dma_flush(up)) {
+			uart_port_unlock_irqrestore(&up->port, flags);
+			return -EBUSY;
 		}
 	}
 
@@ -2140,7 +2263,6 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-
 	cancel_delayed_work(&priv->suspend_retry_work);
 	priv->latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	schedule_work(&priv->qos_work);

-- 
2.53.0

