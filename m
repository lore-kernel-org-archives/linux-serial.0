Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388012;
	b=gPc4/MR89KmMKdHnKwL8PSoKrw7LL5tVC1oopds0L77LhMF8ktADD9yJDjF32wf2rSJ7
	 28ER1yqL9FFfxpNPa7CWQx5Ga1ecSwHTlLnuW9dJlcqXOiv2PnzHV603jNfjRNaDXeN7P
	 /Zw7xjsSS7ShkFsmLEzx7wu2pzWt0WGyIsrPc0Igw2G8kdZKS2+wPL5qYFclMaI3d638o
	 aBljLrHvSAzFuMUsSAXxnkN1rr2IBoJwyFmIGlDK2LDld4rDz1lM1QzPuzjIwvwVZ8s6q
	 FYJm6aW16sERmn2E8HuAclqhDn43dr8QYmWbn2qA2GQOvSSdFaEmKqW2UlTXGsjS6zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7PlN5dxT5w7NKeKfoUzorW777Aedi9SxtWhkRhS6qiE=;
	b=IKTNaQZ0YmlxnpdSvbmHbUjVrottGzhiZsJYvX0aZwi93xuA4MUg5gQjtpE8CFlh7aZY
	 No/6fHCVVEmAio9EClC7iF4lbYWbP48IrzH35HvGpLuYzqrWSl7YMGULZG5r49qd+Wc06
	 c4AzmLCG2N3pGVWxKapyTb6eUy6QUHsVgSLeRmqMxfthEx9D1fWq/UUnH0fu2PRJDsQyd
	 YIFmB5w1wF1vp8C4HhUGziOj8qwoF9Gkr8pq/Fq28aNNv8qpST/2ILP+TPqb7+cZilJ3b
	 kaZ0nwnSJmQpggDB4EnoCyPWIJRqJCRKgrD4hkOev9r/Hr9xhlH3Ui2nP0YCDoewaMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTXTwtBl;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52161606A680
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52161606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTXTwtBl
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8649a16b503so775886a34.1
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388011; x=1797992811; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7PlN5dxT5w7NKeKfoUzorW777Aedi9SxtWhkRhS6qiE=;
        b=BTXTwtBlnJOl9M27Wkwxet32EO0doQl9MDKv6BxX3KRAPjXycCHPQ3R/8ruUSwOt1c
         f8AbKDlxjW5L4qUdB2kNXJcLXFv8FDEngbe7atLn8Utawpu2Z7SkSRrWO95slI/JNELq
         kUDksLgzdxNLx/IqXGGTLdlA9P+1NLKLxQzOK3IToS9LabuukVP5zg5ZRsUQoNITG02g
         wU5fAbGE+Sm72/bIYc9IFsorXPcs01Ac205hCdjCnnQiiP9yjvSo+cfak6sq/1gxb+X2
         iqivm8QhnoL9i+Q9SAKo9J6aAHS7S2rTpUTHLdxkoixDEhp02fp1DjrRTiydzoNUzjp6
         hhLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388011; x=1797992811;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7PlN5dxT5w7NKeKfoUzorW777Aedi9SxtWhkRhS6qiE=;
        b=GuqBXS4+inetX5Wfe/gIhgtD+Pm0AJh47U19y0v5V+a1SPQ7t8wLk0rWAzah15Dw7e
         H3ZWG57pNRgUj2xnNPgvxMJebCt9NHLTSQg32p1frjI7nzUXSueSwuHS1HbznvOC0cKx
         ++oRuseQordaHfLhgO6y5eiNp35ctooH7Zbf0OPmLBrIFfsa97YdFrqW6dNfaWhsudln
         ymb5bCwDQW3I63Ya7b2SBZfNh2+x8Crt4VVSIxwdNgDnOqJkj6W+NcRpu9mRBtXl7qmT
         UO843ygmZzQI2p+OH+B1KlIfVkP1LrTBJNMSpFNW4/sviA9SLR6mOC9kQz/qny2LFb0Y
         T64A==
X-Gm-Message-State: AB4q+uGZMPZ191qzxtXU/j3KaXB9Y2/DVz8ffXA86pszllbEIx7VA4o8
	+L5z0/ZHNcchZ6SX47x2mPZyKViFGElF5ncLg3Qr9Ht0s7lKq0DrzLxo
X-Gm-Gg: AZFdTZeJWCuKdC17C3nwFXU70LVbsPKIULLP/KaEbE49hf0iPelTNrP2R+jmAYfmvaH
	A/H9KwVgGUEbRPcykdXB9mxq18AOsADH6PwafxoLKuEJ4mpgVpL+639gsjZxUXnXqn95v2d8wr7
	iiBG/xfRCYBByyfBIpjzRHaV8i4AxT6mbsP9MM59irShIu+nWtaoIx5n/XWf+tqu0pbZy9JvubZ
	oMMqePsc6OcDLOqgzo51MjfcaHmIZonOTpL54Z1DIcEcEhFpacuMtawKFHnAQyqp3JUbNvX4d65
	BG6cGsXEpjNdrsGMwmLGvlm7f/auCBE5TIXDqHy/fAJ2aZobokB9llhSmceSrTD02VbDUH9jxlq
	Cf/jeeO5kbzxvtPE6BFuyzjl0M6i+LNaHxttKRlIFgjBwFjf7Ih7/Bovwphxp9MUqjlILm8SGkH
	BIfs/rjmjTld2vluJlpt5FjiczVOhq34SBple14EMogqGPYmcoAMQG5fFFwHH9z3ig6Q0uF90LR
	yC+Wa0LBntfhzS2SKJI0Ur7luh4Z6cm6eD+FtBiFtnYPPxzuv0F40CvTKiQrI8w/yaUeAOEJHwA
	J7EMU5TxTtTn0DqeF/iUnYw6ZyZ2wFzx9TTHP34lhTMJxujmnMqFCDNIgSyOAMntROyG7kTEe67
	3Nz2Jj1jQ9AWi/PbxtW3foW4TbPHKvqDd8A5R+JvYQ72ST545k/dRzQc//8zwo5aHqDEZuKxz6m
	WqjzcA0wdH51P6LcrJDy7a3LrkJRA2DFtRhXtCbC8EeHIKKwxMQsz8R8cTuwsewt2pMiP359n5/
	T0=
X-Received: by 2002:a05:6830:2b13:b0:862:b2c2:9abb with SMTP id 46e09a7af769-8661cc4a762mr629248a34.15.1797388011246;
        Tue, 15 Dec 2026 18:26:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:40 -0700
Subject: [PATCH v2 03/16] serial: 8250_dw: preserve BUSY-safe fractional
 divisor programming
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-3-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Leo Yu-Chi Liang <leo.liang@sifive.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

On DesignWare UARTs with a fractional divisor, changing the baud rate
while the UART is busy can write divisor bytes to TX and IER instead
of DLL and DLH if the LCR write fails to set DLAB.

dw8250_setup_port() replaces the platform divisor setter when it finds
a fractional divisor latch. Checking DLAB alone would not suffice:
incoming data can assert BUSY again before either divisor byte or
the write restoring LCR. DMA also accesses the data registers without
taking the port lock, and these alias DLL while DLAB is set.

Install the platform setter after probing DLF. Write the fractional
and integer parts together after checking DLAB and restore LCR while
still in loopback. Wait for TX only if it is active and only clear the
FIFOs if BUSY persists in loopback. Preserve the live MCR and interrupt
mask, which a console write may have changed temporarily. Avoid IER
and RX accesses if DLAB is already set.

Pause both active DMA channels before switching banks, including on
16550-compatible ports. Unwind a partial pause and leave the divisor
alone if either pause fails. Require pause and resume support when
requesting DMA for these ports so startup can fall back to PIO.

Fixes: a7b9ce39fbe4 ("serial: 8250_dw: Ensure BUSY is deasserted")
Cc: stable@vger.kernel.org
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Tested-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Raul E Rangel <rrangel@chromium.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h       |  24 +------
 drivers/tty/serial/8250/8250_dma.c   |   4 +-
 drivers/tty/serial/8250/8250_dw.c    | 133 ++++++++++++++++++++++-------------
 drivers/tty/serial/8250/8250_dwlib.c |  13 +++-
 drivers/tty/serial/8250/8250_dwlib.h |   1 +
 5 files changed, 102 insertions(+), 73 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..7c337a03ef4b 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -26,6 +26,7 @@ struct uart_8250_dma {
 	void			*rx_param;
 	void			*tx_param;
 
+	bool			pause_for_dlab;
 	struct dma_slave_config	rxconf;
 	struct dma_slave_config	txconf;
 
@@ -394,26 +395,6 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 
 	return dma && dma->tx_running;
 }
-
-static inline void serial8250_tx_dma_pause(struct uart_8250_port *p)
-{
-	struct uart_8250_dma *dma = p->dma;
-
-	if (!dma->tx_running)
-		return;
-
-	dmaengine_pause(dma->txchan);
-}
-
-static inline void serial8250_tx_dma_resume(struct uart_8250_port *p)
-{
-	struct uart_8250_dma *dma = p->dma;
-
-	if (!dma->tx_running)
-		return;
-
-	dmaengine_resume(dma->txchan);
-}
 #else
 static inline int serial8250_tx_dma(struct uart_8250_port *p)
 {
@@ -435,9 +416,6 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 {
 	return false;
 }
-
-static inline void serial8250_tx_dma_pause(struct uart_8250_port *p) { }
-static inline void serial8250_tx_dma_resume(struct uart_8250_port *p) { }
 #endif
 
 static inline int ns16550a_goto_highspeed(struct uart_8250_port *up)
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 7d42afe1ce33..783ba6d5a985 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -255,6 +255,7 @@ int serial8250_request_dma(struct uart_8250_port *p)
 	if (ret)
 		goto release_rx;
 	if (!caps.cmd_pause || !caps.cmd_terminate ||
+	    (dma->pause_for_dlab && !caps.cmd_resume) ||
 	    caps.residue_granularity == DMA_RESIDUE_GRANULARITY_DESCRIPTOR) {
 		ret = -EINVAL;
 		goto release_rx;
@@ -275,7 +276,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
 	ret = dma_get_slave_caps(dma->txchan, &caps);
 	if (ret)
 		goto err;
-	if (!caps.cmd_terminate) {
+	if (!caps.cmd_terminate ||
+	    (dma->pause_for_dlab && (!caps.cmd_pause || !caps.cmd_resume))) {
 		ret = -EINVAL;
 		goto err;
 	}
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 38130521534f..5414ba6ecb36 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -87,6 +87,7 @@ struct dw8250_data {
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
+	u8			saved_mcr;
 	u8			no_int_count;
 };
 
@@ -108,24 +109,46 @@ static inline u32 dw8250_modify_msr(struct uart_port *p, unsigned int offset, u3
 	return value;
 }
 
-static void dw8250_idle_exit(struct uart_port *p)
+/* The port lock serializes DMA callbacks, but not accesses to RBR/THR. */
+static int dw8250_pause_dma(struct uart_8250_dma *dma)
 {
-	struct dw8250_data *d = to_dw8250_data(p->private_data);
-	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
 
-	if (d->uart_16550_compatible)
-		return;
+	if (!dma)
+		return 0;
 
-	if (up->capabilities & UART_CAP_FIFO)
-		serial_port_out(p, UART_FCR, up->fcr);
-	serial_port_out(p, UART_MCR, up->mcr);
-	serial_port_out(p, UART_IER, up->ier);
+	if (dma->rx_running) {
+		ret = dmaengine_pause(dma->rxchan);
+		if (ret)
+			return ret;
+	}
+
+	if (dma->tx_running) {
+		ret = dmaengine_pause(dma->txchan);
+		if (ret) {
+			if (dma->rx_running)
+				dmaengine_resume(dma->rxchan);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static void dw8250_idle_exit(struct uart_port *p)
+{
+	struct dw8250_data *d = to_dw8250_data(p->private_data);
+	struct uart_8250_dma *dma = up_to_u8250p(p)->dma;
 
-	/* DMA Rx is restarted by IRQ handler as needed. */
-	if (up->dma)
-		serial8250_tx_dma_resume(up);
+	if (!d->uart_16550_compatible) {
+		serial_port_out(p, UART_MCR, d->saved_mcr);
+		d->in_idle = 0;
+	}
 
-	d->in_idle = 0;
+	if (dma && dma->tx_running)
+		dmaengine_resume(dma->txchan);
+	if (dma && dma->rx_running)
+		dmaengine_resume(dma->rxchan);
 }
 
 /*
@@ -133,58 +156,68 @@ static void dw8250_idle_exit(struct uart_port *p)
  * !uart_16550_compatible, the writes to LCR, DLL, and DLH fail while
  * BUSY is asserted.
  *
- * Context: port's lock must be held
+ * Context: port lock held or console owned for atomic console restore
  */
 static int dw8250_idle_enter(struct uart_port *p)
 {
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
 	struct uart_8250_port *up = up_to_u8250p(p);
-	int retries;
-	u32 lsr;
+	unsigned int ier = 0;
+	int retries, ret;
 
-	lockdep_assert_held_once(&p->lock);
+	/* Atomic console restore relies on console ownership instead. */
+	if (!uart_console(p))
+		lockdep_assert_held_once(&p->lock);
 
-	if (d->uart_16550_compatible)
-		return 0;
+	/* DLAB aliases the data registers even on 16550-compatible ports. */
+	ret = dw8250_pause_dma(up->dma);
+	if (ret || d->uart_16550_compatible)
+		return ret;
 
 	d->in_idle = 1;
 
-	/* Prevent triggering interrupt from RBR filling */
-	serial_port_out(p, UART_IER, 0);
-
-	if (up->dma) {
-		serial8250_rx_dma_flush(up);
-		if (serial8250_tx_dma_running(up))
-			serial8250_tx_dma_pause(up);
-	}
-
 	/*
-	 * Wait until Tx becomes empty + one extra frame time to ensure all bits
-	 * have been sent on the wire.
-	 *
-	 * FIXME: frame_time delay is too long with very low baudrates.
+	 * Mask interrupts while draining the UART. The console may have
+	 * masked them already, and with DLAB set this offset selects DLH.
 	 */
-	serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
-	ndelay(p->frame_time);
-
-	serial_port_out(p, UART_MCR, up->mcr | UART_MCR_LOOP);
+	if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB)) {
+		ier = serial_port_in(p, UART_IER);
+		serial_port_out(p, UART_IER, 0);
+	}
 
-	retries = 4;	/* Arbitrary limit, 2 was always enough in tests */
-	do {
-		serial8250_clear_fifos(up);
-		if (!(serial_port_in(p, usr_reg) & DW_UART_USR_BUSY))
-			break;
-		/* FIXME: frame_time delay is too long with very low baudrates. */
+	/* Drain any outstanding TX before redirecting it to the receiver. */
+	if (!uart_lsr_tx_empty(serial_lsr_in(up))) {
+		serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
 		ndelay(p->frame_time);
-	} while (--retries);
+	}
 
-	lsr = serial_lsr_in(up);
-	if (lsr & UART_LSR_DR) {
-		serial_port_in(p, UART_RX);
-		up->lsr_saved_flags = 0;
+	d->saved_mcr = serial_port_in(p, UART_MCR);
+	serial_port_out(p, UART_MCR, d->saved_mcr | UART_MCR_LOOP);
+
+	/* Keep pending RX data intact if the UART is already idle. */
+	if (serial_port_in(p, usr_reg) & DW_UART_USR_BUSY) {
+		retries = 4;	/* Arbitrary limit, 2 was always enough in tests */
+		do {
+			serial8250_clear_fifos(up);
+			if (!(serial_port_in(p, usr_reg) & DW_UART_USR_BUSY))
+				break;
+			ndelay(p->frame_time);
+		} while (--retries);
+
+		if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB) &&
+		    (serial_lsr_in(up) & UART_LSR_DR)) {
+			serial_port_in(p, UART_RX);
+			up->lsr_saved_flags = 0;
+		}
+		if (up->capabilities & UART_CAP_FIFO)
+			serial_port_out(p, UART_FCR, up->fcr);
 	}
 
+	/* Restore the live mask in loopback, before changing register banks. */
+	if (ier)
+		serial_port_out(p, UART_IER, ier);
+
 	/* Now guaranteed to have BUSY deasserted? Just sanity check */
 	if (serial_port_in(p, usr_reg) & DW_UART_USR_BUSY) {
 		dw8250_idle_exit(p);
@@ -208,6 +241,7 @@ static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 	if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB))
 		goto idle_failed;
 
+	dw8250_set_divisor_dlf(p, quot_frac);
 	serial_dl_write(up, quot);
 	serial_port_out(p, UART_LCR, up->lcr);
 
@@ -686,7 +720,6 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	p->set_ldisc	= dw8250_set_ldisc;
 	p->set_termios	= dw8250_set_termios;
-	p->set_divisor	= dw8250_set_divisor;
 
 	data = devm_kzalloc_obj(dev, *data);
 	if (!data)
@@ -803,8 +836,12 @@ static int dw8250_probe(struct platform_device *pdev)
 	if (!data->skip_autocfg)
 		dw8250_setup_port(p);
 
+	/* Use the platform BUSY handling even when dwlib detected DLF. */
+	p->set_divisor = dw8250_set_divisor;
+
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {
+		data->data.dma.pause_for_dlab = true;
 		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
 		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
 		up->dma = &data->data.dma;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 3e80749db26f..0a2bc8a3c91f 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -55,10 +55,21 @@ static unsigned int dw8250_get_divisor(struct uart_port *p, unsigned int baud,
 	return quot;
 }
 
+void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac)
+{
+	struct dw8250_port_data *pd = p->private_data;
+
+	if (!pd->dlf_size)
+		return;
+
+	dw8250_writel_ext(p, DW_UART_DLF, quot_frac);
+}
+EXPORT_SYMBOL_GPL(dw8250_set_divisor_dlf);
+
 static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 			       unsigned int quot, unsigned int quot_frac)
 {
-	dw8250_writel_ext(p, DW_UART_DLF, quot_frac);
+	dw8250_set_divisor_dlf(p, quot_frac);
 	serial8250_do_set_divisor(p, baud, quot);
 }
 
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 39fcb1b323ad..ec3043cad899 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -97,6 +97,7 @@ struct dw8250_port_data {
 	int		srbr;
 };
 
+void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
 void dw8250_setup_port(struct uart_port *p);
 

-- 
2.53.0

