Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388025;
	b=ERHs0gy1pLYrvu4lN6lEYHgqqOF5Mu3tqEixkBz73gWEi5wjFtEzz6TRbrVkJdv76RtP
	 DIMzOzMM5aUodLR0o+Iy0XTRAWKYXxEekHcxYQ2wFrukqFTX88mZDSWOUdqeMg1kWlTUm
	 CJZ3EUYLnZqAloPCbRyigdb8QrwWmzoi5m16taPi3Za44tXl1zR0m8Q/se+d8PcP5PFi1
	 PdIn73VAg+TfApg7Pd8WOXJR+iJaUOlz0yIYCrDec+SrALsE/w0DMjw9Ge5PQOGyMfPU2
	 1pTmL3v9DuoyQe2YqUkBkK5E5FLzA+raDKl6gt2pXpIV+R/c/axHbsBf0wrDL1Oxewg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mS4x2gxTFBxImffhloCdTf/6BYBOpUYYpxKDzUe+BzM=;
	b=uN55LHmWlNt1gvERfaSE5Ppx2hww5lysHNlqDMP68bGquP8bW6Dw/CyjVcqpKV03kB15
	 oGP8SZUmNA+1mlCjrPGSQyPMOVYzhUQ+nEWF5clKPRT9U+i3RX6nEKo9Klr6iZ58x6ThM
	 b0fiqR4SugthsBO9ByyoR7Fj/ueVOuvE9+B480TKOF2rEdMZv38fdsTqK8b3LhHEDrMe8
	 7c/zOadB11cjECQH3L3W/2sj3grjg6+Qi4fp28sQ6UdIndGVBWv98V5CQo7Qoa7QKjGIA
	 5y50amBYdija0jVe6GsiigHnqM8lm1Q8V2DiW8U2dyDXInZe/BN+bCtRA9Va8N7SKiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FX8o7YmU;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4337860A262D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4337860A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FX8o7YmU
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-865799869e1so985801a34.3
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:27:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388023; x=1797992823; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mS4x2gxTFBxImffhloCdTf/6BYBOpUYYpxKDzUe+BzM=;
        b=FX8o7YmU1YzGIiFNAD13ni30kYgXi4H7CXFUC5p1tH8WfcDnS8uFtNFM0oc9BPTuOR
         tUo0sjgrDvIAzsDSjfrnBblILiZit0bgGtFnRN8ZlOo+9jgLl1CadB/Mw/sOBUnkekiW
         IE9VGmdm6n6i50ci0jiFfO31Yqausa1MrCUrN9xhKHdULyF/1Xk/LMyEdYuu1K5ChxAJ
         rCuByrjAEYOym/cUxbcKMlwbLFnPI6JjKBsCsBaUk7GQ2szEIbhf8Wfyqrkfy9ToJfi9
         OsDmZszKhXQqRXMAzKwB8AhcK3TMa8B7KeMv3XmyfpVZVFx6P9+1Cu8OgOL2N12F+1Uc
         lY/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388023; x=1797992823;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mS4x2gxTFBxImffhloCdTf/6BYBOpUYYpxKDzUe+BzM=;
        b=YpqnvqDKy6M0bkKsu5jJVkVnZnkYWc5xcw+x+HcDLURPfysw7MxFYzJ1O8JxpFCON2
         4nG2rNIwHFWJpKa9ZyPNG/V5+6YIP47Gpo9SHpAOf4sdy6GsbZikc+2jUM5LJv7pf4cZ
         DUi7q876LvCH6y5gRqWcCIJ4F6RvvmthEYZBeSRuNfKVf5lA1Eb3mSURHVWss1qxA77t
         S20SMGzqAYPCmNCsZa4zuhLoozDX6HVsaGbb4DTjcygxleqnT5FN/sM6TExfgklEizLP
         wZqAiFMrkdK61OZkJt43PsmhlRB3iB4/4MXXG9YrWhY9WOXnn9aYSpWLWKbABfAsbRoX
         zTzQ==
X-Gm-Message-State: AB4q+uF8a0gA8+8et2xPKl+Y8Nq+h2imt0u3hcsIh7usJD31s7by0j05
	zpw2kRzH8qbXQ7pXxD2P15AgG4co72PJUI/AF6Bf7UsoSh67xfNKpfrr
X-Gm-Gg: AZFdTZe7NTlA4/8pZxoRNF+eTat9MOj7wFdF3JS40eAzGkYvTKEEY8mMQii2lRslPl9
	DJRSV4H6HJoyVnithsVuTmG0V/P+e29Nn3ZuKHNOzGgA4c73PrblcKExjV1t7wyfw3mzek0CQcl
	lHFJBiB9pX8ckiY04BAp1y6Ir6qcBquP8SNNVTdf39ivIPiQznNgN6pu7sP/n6QA/KgPZhMSCk5
	O/p4ftQAGKd3Ktm/AHHX8oHFfDyGIdbxRkvyvfjteNgmttCdPv/34lo56PnYSM+dKrdEQ9Wprvv
	91pVpwnmyMiw3o3BMQ2+bmV0GuCAQPZPDlUjqHfE7p6P8wBWsqUJXoJOQZKzSmrsCgUF5EXDqC1
	JHZRGKQjFl0J6z7wt2brqP09RNAGmUudYQiw8bSDaNXQ1vKjnYYGa9BargXG3nQDl5Ta5vEmUP9
	V5XR9NZ0+NxyQlBer5saKzGUR0i0KOVjquFknqvMl3uTPyI2wyPfW52rlzWQqQDh+wMArvBUQp+
	nfNl/Y/TwErQOBaVWIjvuKUHAoH63UgVc8KgVHUTbWSdEkSPMFFi9Uuh13HYIvJcUQ6xYtHONM7
	OBmkr0YQMLQ2Hfwr8694sLGn1mlmHMDqhdjUKVjYtUdaYUNZM4SITezXNBvrkdaBVnNOb1vmSKj
	uhFaV+JlolsTQspL0y4ljwgostxnUeOrY80Ne/qvSc3ChSfEjGu5m06FsO1+v4lW5AGHbRveG6/
	T1dvb6GxxggP7RfH0x5vuPMSC4qnPALxlvPzuaMGZEDz0ZOrdXJNWsVToZgna7puHtUBsjrqw9T
	nQ=
X-Received: by 2002:a05:6820:1d8a:b0:71b:ea67:e110 with SMTP id 006d021491bc7-71ff71312f1mr510806eaf.79.1797388023215;
        Tue, 15 Dec 2026 18:27:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.27.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:27:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:53 -0700
Subject: [PATCH v2 16/16] serial: 8250: release the transmit PM reference
 on shutdown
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-16-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
X-Mailer: b4 0.17-dev

A hangup can disable TX interrupts before the transmitter-empty path
releases its runtime PM reference. The UART then stays powered after
close. If software RS-485 is waiting for the pre-send delay, the timer
can also start TX after shutdown.

Block new tty TX under the port lock. On suspend, do this in stop_tx()
before serial core drops the lock to wait for the transmitter to
drain. Otherwise a DMA completion or flush worker can start another
transfer during that wait, consuming bytes queued for resume.

Mask THRI in the same critical section so a level-triggered interrupt
cannot keep firing while the handler skips TX. Clear any pending DMA
retry as well. Let a late DMA completion account for the completed
block without submitting another or re-enabling THRI.

Mask any residual TX interrupt when arming the pre-send timer and
keep late or backup interrupts from bypassing it. A live mode change
cannot overlap TX, so a cancelled start has sent no tty data.
Return to idle and release the TX PM reference immediately in that
case.

Freeze the timer state under the port lock, then cancel both timers
outside it. Reuse an armed stop deadline. If shutdown masked the last
interrupt before the timer was armed, wait for IRQs and DMA to quiesce
and poll for up to two FIFO timeouts. At low baud rates this can take
minutes, so cap the drain, including any remaining shifter time, at
one second. Skip the extra drain on suspend since serial core already
waited for TX. Allow the configured post-send delay even on timeout.
An idle port or a cancelled start needs no wait.

Return an active RS-485 transmitter to its idle direction after masking
interrupts and releasing DMA, but before the final FIFO reset: the stop
callback can clear and re-enable the FIFOs.

Console output can run while shutdown waits to drop RTS. On the mini
UART, THRE means space is available, so even a byte-at-a-time write
can leave a full FIFO. Give the RS-485 console writer time to drain
the FIFO before its own post-send delay, even when the tty owns RTS.
Take the port lock for the final FIFO reset so it cannot discard
output from a later console write.

Release any remaining TX runtime PM reference under the port lock and
allow TX again on successful startup. On removal, hang up the port
before freeing its RS-485 state.

Fixes: d74d5d1b7288 ("tty: serial: 8250_core: add run time pm")
Reported-by: Raul E Rangel <rrangel@chromium.org>
Closes: https://lore.kernel.org/r/20261022152019.1621716-1-rrangel@chromium.org
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |   3 +-
 drivers/tty/serial/8250/8250_core.c |   4 +-
 drivers/tty/serial/8250/8250_dma.c  |   3 +-
 drivers/tty/serial/8250/8250_omap.c |   8 +-
 drivers/tty/serial/8250/8250_port.c | 207 +++++++++++++++++++++++++++++-------
 include/linux/serial_8250.h         |   1 +
 6 files changed, 183 insertions(+), 43 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 13f358c68a1b..f8378c4b5195 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -245,6 +245,7 @@ int serial8250_em485_config(struct uart_port *port, struct ktermios *termios,
 void serial8250_em485_start_tx(struct uart_8250_port *p, bool toggle_ier);
 void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier);
 void serial8250_em485_destroy(struct uart_8250_port *p);
+void serial8250_em485_finish_shutdown(struct uart_8250_port *up);
 extern struct serial_rs485 serial8250_em485_supported;
 
 /* MCR <-> TIOCM conversion */
@@ -415,7 +416,7 @@ static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
 	struct uart_8250_em485 *em485 = p->em485;
 	struct uart_port *port = &p->port;
 
-	if (p->dma->shutting_down)
+	if (p->dma->shutting_down || p->tx_shutdown)
 		return;
 
 	/* Apply deferred register changes even if TX stays idle. */
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index dc00023387ec..e985a36ade79 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -954,12 +954,14 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 {
 	guard(mutex)(&serial_mutex);
 
+	/* Hang up the port before freeing timers used by its shutdown path. */
+	uart_remove_one_port(&serial8250_reg, &uart->port);
+
 	if (uart->em485) {
 		guard(uart_port_lock_irqsave)(&uart->port);
 		serial8250_em485_destroy(uart);
 	}
 
-	uart_remove_one_port(&serial8250_reg, &uart->port);
 	uart->gpios = NULL;
 	uart->port.get_divisor = NULL;
 	uart->port.set_divisor = NULL;
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index ec20ffa5f0ea..0ddcfc17b004 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -187,7 +187,8 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
 	 * holding the uart port spinlock.
 	 */
-	if ((p->rs485_start_tx || dma->pause_for_dlab) && !dma->shutting_down) {
+	if ((p->rs485_start_tx || dma->pause_for_dlab) &&
+	    !dma->shutting_down && !p->tx_shutdown) {
 		/* Keep the divisor latch accessible while cancellation drains. */
 		bool paused = dma->pause_for_dlab && !dmaengine_pause(dma->txchan);
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 5d2dc3c47bfa..4fefe3e30b95 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -801,9 +801,10 @@ static void omap_8250_shutdown(struct uart_port *port)
 	serial8250_release_dma(up);
 	up->dma = NULL;
 
-	/*
-	 * Disable break condition and FIFOs
-	 */
+	serial8250_em485_finish_shutdown(up);
+
+	/* Serialize the final FIFO reset with console writes. */
+	guard(uart_port_lock_irqsave)(port);
 	if (up->lcr & UART_LCR_SBC)
 		serial_out(up, UART_LCR, up->lcr & ~UART_LCR_SBC);
 	serial_out(up, UART_FCR, UART_FCR_CLEAR_RCVR | UART_FCR_CLEAR_XMIT);
@@ -1912,3 +1913,4 @@ module_platform_driver(omap8250_platform_driver);
 MODULE_AUTHOR("Sebastian Andrzej Siewior");
 MODULE_DESCRIPTION("OMAP 8250 Driver");
 MODULE_LICENSE("GPL v2");
+MODULE_IMPORT_NS("SERIAL_8250");
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 13dd45921513..8a6ebde2ca02 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -24,6 +24,7 @@
 #include <linux/platform_device.h>
 #include <linux/tty.h>
 #include <linux/ratelimit.h>
+#include <linux/sched.h>
 #include <linux/tty_flip.h>
 #include <linux/serial.h>
 #include <linux/serial_8250.h>
@@ -663,6 +664,8 @@ static void serial8250_rpm_put_tx(struct uart_8250_port *p)
 {
 	unsigned char rpm_active;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!(p->capabilities & UART_CAP_RPM))
 		return;
 
@@ -1341,7 +1344,8 @@ static bool serial8250_em485_consume_timer(struct uart_8250_em485 *em485,
 	lockdep_assert_held_once(&em485->port->port.lock);
 
 	/* The same timer may have been rearmed while we waited for the lock. */
-	if (em485->active_timer != timer || hrtimer_is_queued(timer))
+	if (em485->port->tx_shutdown || em485->active_timer != timer ||
+	    hrtimer_is_queued(timer))
 		return false;
 
 	em485->active_timer = NULL;
@@ -1370,6 +1374,27 @@ static void start_hrtimer_ms(struct hrtimer *hrt, unsigned long msec)
 	hrtimer_start(hrt, ms_to_ktime(msec), HRTIMER_MODE_REL);
 }
 
+/* Always supply the post-send delay, even if the shutdown drain times out. */
+static bool serial8250_em485_stop_delay(struct uart_8250_port *p, u64 *delay)
+{
+	u16 lsr = serial_lsr_in(p);
+
+	*delay = (u64)p->port.rs485.delay_rts_after_send * NSEC_PER_MSEC;
+	if (!(lsr & UART_LSR_THRE))
+		return false;
+	if (lsr & UART_LSR_TEMT)
+		return true;
+	if (!(p->capabilities & UART_CAP_NOTEMT))
+		return false;
+
+	/*
+	 * Without a TEMT interrupt allow one more frame for the shifter.
+	 * THRE can precede the end of the stop bit, so add roughly one bit.
+	 */
+	*delay += p->port.frame_time + DIV_ROUND_UP(p->port.frame_time, 7);
+	return true;
+}
+
 static void __stop_tx_rs485(struct uart_8250_port *p, u64 stop_delay)
 {
 	struct uart_8250_em485 *em485 = p->em485;
@@ -1377,8 +1402,6 @@ static void __stop_tx_rs485(struct uart_8250_port *p, u64 stop_delay)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
-	stop_delay += (u64)p->port.rs485.delay_rts_after_send * NSEC_PER_MSEC;
-
 	/*
 	 * rs485_stop_tx() is going to set RTS according to config
 	 * AND flush RX FIFO if required.
@@ -1398,38 +1421,22 @@ static inline void __stop_tx(struct uart_8250_port *p)
 	struct uart_8250_em485 *em485 = p->em485;
 
 	/* A repeated stop must not start or extend a post-send delay. */
-	if (em485 && !em485->tx_stopped &&
+	if (em485 && !p->tx_shutdown && !em485->tx_stopped &&
 	    em485->active_timer != &em485->stop_tx_timer) {
 		u64 stop_delay = 0;
-		u16 lsr;
 
 		/* DMA can still refill an empty transmitter. */
 		if (serial8250_tx_dma_running(p))
 			return;
 
-		lsr = serial_lsr_in(p);
-		if (!(lsr & UART_LSR_THRE))
+		/* Reconfiguration cannot overlap TX, so a cancelled start is idle. */
+		if (em485->active_timer == &em485->start_tx_timer) {
+			__stop_tx_rs485(p, 0);
+			serial8250_rpm_put_tx(p);
 			return;
-		/*
-		 * To provide required timing and allow FIFO transfer,
-		 * __stop_tx_rs485() must be called only when both FIFO and
-		 * shift register are empty. The device driver should either
-		 * enable interrupt on TEMT or set UART_CAP_NOTEMT that will
-		 * enlarge stop_tx_timer by the tx time of one frame to cover
-		 * for emptying of the shift register.
-		 */
-		if (!(lsr & UART_LSR_TEMT)) {
-			if (!(p->capabilities & UART_CAP_NOTEMT))
-				return;
-			/*
-			 * RTS might get deasserted too early with the normal
-			 * frame timing formula. It seems to suggest THRE might
-			 * get asserted already during tx of the stop bit
-			 * rather than after it is fully sent.
-			 * Roughly estimate 1 extra bit here with / 7.
-			 */
-			stop_delay = p->port.frame_time + DIV_ROUND_UP(p->port.frame_time, 7);
 		}
+		if (!serial8250_em485_stop_delay(p, &stop_delay))
+			return;
 
 		__stop_tx_rs485(p, stop_delay);
 	}
@@ -1438,12 +1445,27 @@ static inline void __stop_tx(struct uart_8250_port *p)
 		serial8250_rpm_put_tx(p);
 }
 
+static void serial8250_quiesce_tx(struct uart_8250_port *up)
+{
+	lockdep_assert_held_once(&up->port.lock);
+
+	up->tx_shutdown = true;
+	/* Mask level-triggered THRE interrupts while TX is blocked. */
+	serial8250_clear_THRI(up);
+	if (up->dma)
+		up->dma->tx_err = 0;
+}
+
 static void serial8250_stop_tx(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 
 	guard(serial8250_rpm)(up);
-	__stop_tx(up);
+	/* Suspend drops the port lock to drain TX before calling shutdown. */
+	if (READ_ONCE(port->suspended))
+		serial8250_quiesce_tx(up);
+	else
+		__stop_tx(up);
 
 	/*
 	 * We really want to stop the transmitter from sending.
@@ -1515,6 +1537,8 @@ static bool start_tx_rs485(struct uart_port *port)
 		up->rs485_start_tx(up, true);
 
 		if (up->port.rs485.delay_rts_before_send > 0) {
+			/* A previous transfer may still have a final TX IRQ armed. */
+			serial8250_clear_THRI(up);
 			em485->active_timer = &em485->start_tx_timer;
 			start_hrtimer_ms(&em485->start_tx_timer,
 					 up->port.rs485.delay_rts_before_send);
@@ -1548,7 +1572,8 @@ static void serial8250_start_tx(struct uart_port *port)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo))
+	if (up->tx_shutdown ||
+	    (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo)))
 		return;
 
 	if (port->rs485_configuring) {
@@ -1704,7 +1729,8 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 	int count;
 
 	/* A late or backup interrupt must not bypass RS-485 setup. */
-	if (port->rs485_configuring)
+	if (up->tx_shutdown || port->rs485_configuring ||
+	    (up->em485 && up->em485->active_timer == &up->em485->start_tx_timer))
 		return;
 
 	if (port->x_char) {
@@ -2421,10 +2447,82 @@ EXPORT_SYMBOL_GPL(serial8250_do_startup);
 
 static int serial8250_startup(struct uart_port *port)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+	int ret;
+
 	if (port->startup)
-		return port->startup(port);
-	return serial8250_do_startup(port);
+		ret = port->startup(port);
+	else
+		ret = serial8250_do_startup(port);
+	if (!ret) {
+		guard(uart_port_lock_irqsave)(port);
+		up->tx_shutdown = false;
+	}
+	return ret;
+}
+
+static ktime_t serial8250_em485_drain(struct uart_8250_port *up, ktime_t deadline)
+{
+	unsigned long timeout = jiffies + 2 * uart_fifo_timeout(&up->port);
+	u64 delay;
+
+	for (;;) {
+		scoped_guard(uart_port_lock_irqsave, &up->port) {
+			if (serial8250_em485_stop_delay(up, &delay) ||
+			    time_after_eq(jiffies, timeout) || !ktime_before(ktime_get(), deadline))
+				return ktime_add_ns(ktime_get(), delay);
+		}
+		usleep_range(1000, 2000);
+	}
+}
+
+/* Call after stopping TX IRQ and DMA, before disabling the FIFOs. */
+void serial8250_em485_finish_shutdown(struct uart_8250_port *up)
+{
+	struct uart_8250_em485 *em485;
+	ktime_t stop_time = 0, deadline;
+	bool drain;
+
+	scoped_guard(uart_port_lock_irqsave, &up->port) {
+		em485 = up->em485;
+		if (!up->tx_shutdown || !em485 || em485->tx_stopped)
+			return;
+
+		/*
+		 * Keep the original stop deadline. With neither timer active
+		 * shutdown beat the last TX interrupt. Reconfiguration cannot
+		 * overlap TX, so a cancelled start has sent nothing.
+		 */
+		if (em485->active_timer == &em485->stop_tx_timer)
+			stop_time = hrtimer_get_expires(&em485->stop_tx_timer);
+		drain = !em485->active_timer;
+		em485->active_timer = NULL;
+	}
+
+	/*
+	 * Two FIFO timeouts can be minutes at low baud rates. Limit the
+	 * drain, including any remaining shifter time, to one second.
+	 * uart_suspend_port() has already waited for TX on suspend.
+	 */
+	deadline = ktime_get();
+	if (!READ_ONCE(up->port.suspended))
+		deadline = ktime_add_ms(deadline, MSEC_PER_SEC);
+	if (drain)
+		stop_time = serial8250_em485_drain(up, deadline);
+
+	/* Allow the configured post-send delay even on timeout. */
+	stop_time = min(stop_time, ktime_add_ms(deadline, up->port.rs485.delay_rts_after_send));
+
+	while (ktime_before(ktime_get(), stop_time)) {
+		set_current_state(TASK_UNINTERRUPTIBLE);
+		schedule_hrtimeout(&stop_time, HRTIMER_MODE_ABS);
+	}
+
+	guard(uart_port_lock_irqsave)(&up->port);
+	up->rs485_stop_tx(up, false);
+	em485->tx_stopped = true;
 }
+EXPORT_SYMBOL_NS_GPL(serial8250_em485_finish_shutdown, "SERIAL_8250");
 
 void serial8250_do_shutdown(struct uart_port *port)
 {
@@ -2449,6 +2547,8 @@ void serial8250_do_shutdown(struct uart_port *port)
 	if (up->dma)
 		serial8250_release_dma(up);
 
+	serial8250_em485_finish_shutdown(up);
+
 	scoped_guard(uart_port_lock_irqsave, port) {
 		if (port->flags & UPF_FOURPORT) {
 			/* reset interrupts on the AST Fourport board */
@@ -2463,9 +2563,10 @@ void serial8250_do_shutdown(struct uart_port *port)
 		lcr = serial_port_in(port, UART_LCR);
 		lcr &= ~UART_LCR_SBC;
 		serial_port_out(port, UART_LCR, lcr);
-	}
 
-	serial8250_clear_fifos(up);
+		/* A console write can still start after the RS-485 drain. */
+		serial8250_clear_fifos(up);
+	}
 
 	/*
 	 * Read data port to reset things, and then unlink from
@@ -2486,10 +2587,26 @@ EXPORT_SYMBOL_GPL(serial8250_do_shutdown);
 
 static void serial8250_shutdown(struct uart_port *port)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485 = up->em485;
+
+	guard(serial8250_rpm)(up);
+	scoped_guard(uart_port_lock_irqsave, port)
+		serial8250_quiesce_tx(up);
+
+	if (em485) {
+		/* tx_shutdown freezes active_timer until the final drain. */
+		hrtimer_cancel(&em485->start_tx_timer);
+		hrtimer_cancel(&em485->stop_tx_timer);
+	}
+
 	if (port->shutdown)
 		port->shutdown(port);
 	else
 		serial8250_do_shutdown(port);
+
+	guard(uart_port_lock_irqsave)(port);
+	serial8250_rpm_put_tx(up);
 }
 
 static void serial8250_flush_buffer(struct uart_port *port)
@@ -3264,9 +3381,9 @@ void serial8250_set_defaults(struct uart_8250_port *up)
 }
 EXPORT_SYMBOL_GPL(serial8250_set_defaults);
 
-void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
-				       struct nbcon_write_context *wctxt,
-				       unsigned int count)
+static void serial8250_fifo_wait_for_lsr(struct uart_8250_port *up,
+					 struct nbcon_write_context *wctxt,
+					 unsigned int count, int bits)
 {
 	unsigned int i;
 
@@ -3283,7 +3400,7 @@ void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 		if (wctxt && !nbcon_enter_unsafe(wctxt))
 			return;
 
-		tx_ready = wait_for_lsr(up, UART_LSR_THRE);
+		tx_ready = wait_for_lsr(up, bits);
 
 		if (wctxt)
 			nbcon_exit_unsafe(wctxt);
@@ -3292,6 +3409,13 @@ void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 			break;
 	}
 }
+
+void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
+				       struct nbcon_write_context *wctxt,
+				       unsigned int count)
+{
+	serial8250_fifo_wait_for_lsr(up, wctxt, count, UART_LSR_THRE);
+}
 EXPORT_SYMBOL_NS_GPL(serial8250_fifo_wait_for_lsr_thre, "SERIAL_8250");
 
 #ifdef CONFIG_SERIAL_8250_CONSOLE
@@ -3511,6 +3635,15 @@ void serial8250_console_write(struct uart_8250_port *up,
 
 	__serial8250_console_write(up, wctxt, use_fifo);
 
+	/*
+	 * A console write can run during shutdown's post-send delay.
+	 * Drain our own bytes before returning ownership, even if the
+	 * shutdown path owns RTS. On the mini UART, THRE means room
+	 * for another byte, so even the byte path can fill the FIFO.
+	 */
+	if (em485 && !use_fifo)
+		serial8250_fifo_wait_for_lsr(up, wctxt, port->fifosize, UART_LSR_BOTH_EMPTY);
+
 	/*
 	 * Re-enter an unsafe section in order to perform final actions
 	 * (such as re-enabling interrupts). If ownership was lost, this
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index d55bce4d4709..5583c9b47e9d 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -133,6 +133,7 @@ struct uart_8250_port {
 	unsigned char		mcr;
 	unsigned char		cur_iotype;	/* Running I/O type */
 	unsigned int		rpm_tx_active;
+	bool			tx_shutdown;	/* TX stopped across shutdown */
 	unsigned char		canary;		/* non-zero during system sleep
 						 *   if no_console_suspend
 						 */

-- 
2.53.0

