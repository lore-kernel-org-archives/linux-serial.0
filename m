Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321664;
	b=BpMd/eeM2pqgPL8BGy0J/m6VSXXoUroc9IX/snAxnTBTppk0dpcTZ6PqLY8g55h+V+8j
	 nV8jWJHXihAUnmBtl+EZMF+UmT5rezXEvk0EYnYBGi+EkEquJT0Z8VLxHnfm1leBav867
	 YAHdh6KfWkHM7+EpAY5VXdX4ViwiJ10wcMB4bF7bQ1eDqwrT/7rQVq+Ist6DB76l98gnN
	 KC6f1RlAGyNfwznq7SgL7oUzAkAMdEAZNZpqarLfm1H9Xnqsv9WdzWpnhDspymwgic6qx
	 Cg5brMlwWYS7tU//xH1O0N/R+K7mUu40kIoM++9HyvHr63gMI+5B3XROGOuiJwxIjkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=4Js9D3/RR0uw3lNiZM1nsLHxCvFcjEDJrIq2o1Pb1hg=;
	b=l49ySCtnRv82Prrxla5/mwhx4HkusAgL/mGhlymjS4jZPF6qOOtDh9xtaqcS9OZTVi9w
	 cDnhmRO3SzCXBmrPh65KTfMx1J+rMO+nfpd21vRyUZKydwaIiBZtzf77NCIkUbiUeTaaR
	 3g2sjPPLGOQgf0XVkfwiomyAoCcUz8P0LaL4697OtfB1UMpCpZeZInzqTPnzGnPAsCpPA
	 0crlj5gh1Jlo969Iz8t7GkOl6CtxH24Gd/JB4eCLT7vUZPiLkFmfB7r4UF32tHe8pwVeF
	 dzGpnqDgwaDlRVVZylrxrf1xwkknXMwtZGPe6K03L/SU9KvwJOJVGJ5Eynh+f3uF5hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6tDPa9U;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88ED60A5BD0
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88ED60A5BD0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6tDPa9U
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4a76f0cce5fso177714fac.2
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 00:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321662; x=1797926462; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Js9D3/RR0uw3lNiZM1nsLHxCvFcjEDJrIq2o1Pb1hg=;
        b=s6tDPa9UmX2BpCacaekCx+4MQbig+E7XPgPwyJt/5s4Pa59G7bsMoCMJH1B1yKOCVo
         8Rs82yz5+VhFOHkPByQbop4gCptIltX3ZgMOrPI0wTnHTu3iEX26rZuoKdfoTcsuWgIc
         SaEAfpJjDMvSAQMt2fsg4fcrwlh4DPkFcGExrNsh4xWlMyVOuZR1pGFFj+Fvcch8khpc
         XRUItsYqCYw6iXPQ9x1FTJ1f8EK0zGb+gpaSIpQkiboI1zaPuVU4sCupaqEVgHNVBE/l
         t9ouYWFJh9ODFvSGN1JAdrruwUoVdKacoU6UQTpq8vUAOP6IxOdvJW8ejh8GWUMQ1rdX
         XZmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321662; x=1797926462;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Js9D3/RR0uw3lNiZM1nsLHxCvFcjEDJrIq2o1Pb1hg=;
        b=ctYNvpzLt6+QCI/dKJO4/5fJJOC+zLxt9mnkEXDwkOz8Ct7NUibZ3EYk6HHhqz3mAv
         PA35KX0UGhVJfuKpJephwJKoiPfj1WshTlRJqjr3o5clmyzFTz3odVRqFmFgfvEA8yMm
         ciCcGMjb5tPSV3AYDJzG627lNoAVjPZ9w9PbBL+e3TDnIp8H5p4up2n5EyzkBxJ+N8Un
         ltj3ve0f1kO7HVtHK+RnMrpDU1u+J0YrYMzYtXQwEez52IxotUyLIjtcB6Ud7+oMdEj7
         Ivegte1s8hBUbNArL+ROVBV7oubWejDlTHROe+jxIBHDn7r+yLhiHDMWyb0nRj99gSCd
         9Gzw==
X-Gm-Message-State: APuU4Z+r2KFIMHTJAGLXQnjlK25qfpMaYW/q5MYgaAopkM7tAw0ki+i8
	zZtmWmXZP7kXnr49mvBcvaGgNV0HrbGEBwXQIPpGaSOelmEgqPAf/nlX
X-Gm-Gg: AZFdTZe9dwBfSmthAdAFYO3dr1dkmcN8x+HhM8290kqIAOu/HjN9V2v60eEZUhBjJuq
	B3dCZMn5Tpd0ip/aAHJYXsmpusaxG5ZCUJ9rlgXNRfJJX6N5L1ScliB+jzbS81kMMYGHA7KgvPh
	Kq9f4xpQidXLcoA5QI7/ywnXAlZA4FIwD7Fo+SK2GL1dmz1soxM2Joezq81BcZAQjyQg+6j4ICm
	wFOkP4stS1CnlF5f3m14caKfuHISdsKGci9R4+y3EXjWepxZZFzOg02wdCdAObcoIq5/GUcwpVU
	1tAPgQYUH8lVpWtu5PGfb0tMxW6l5JnlqiQcbOcxPmnXLTuJDh0333ekUwB5Zapg3w93MRRpt68
	GMRiSTh6IMt9mtS1BR90j5gmGx9p4gadSuy2xGdbm47NtxYBSZSpjiCWLmAhv4HKj5YytI85MKU
	Shvy1URv0gbw6X9FlEZ06hgbJGK+i3vfNEcmytLk651PidcOr5PSLOnu2sinwjfasNizka2CS2z
	JkMcIVfhzQQXGfIlNrCfiHJUYq9svLd75PNr5f4A/AaEMiZA/H/kIOfeBOVAKwEUd0mLLfcmkax
	fEdlrB0+hOhGeeadrJSWsZMaGIO8Jvs0D4eEEOkEvWtnczOWIFvlVZupFztjCavAf9Q2TzwWbX/
	7iAj0NJb7rNGBA/i0dIdu2SUxPcydVjc+w2ZF/m3oH/Oef+i8jh8ZNT9j5h8699LzWGJCGf1ior
	SNYg6RuGmuBmX/A43SeNDsB+68Z/PLBGZgmYtaT6c4Oks9qX5a+xgF/Gkv5TRH/Dajf22gKatBm
	Nzd
X-Received: by 2002:a4a:dc04:0:b0:716:c1ed:fbd1 with SMTP id 006d021491bc7-71dfa16686cmr803387eaf.47.1797321662295;
        Tue, 15 Dec 2026 00:01:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:01:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:41 -0700
Subject: [PATCH 16/16] serial: 8250: release the transmit PM reference on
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-16-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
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
outside it. Keep the original deadline if the stop timer was armed.
If shutdown masked the last interrupt before the timer was armed,
wait for IRQs and DMA to quiesce and allow up to two FIFO timeouts
for the UART to drain. Apply the normal post-send delay, including
the extra frame time on UARTs without a transmitter-empty interrupt.
Skip the wait for an idle port or a cancelled start.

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
 drivers/tty/serial/8250/8250_dma.c  |   2 +-
 drivers/tty/serial/8250/8250_omap.c |   8 +-
 drivers/tty/serial/8250/8250_port.c | 197 +++++++++++++++++++++++++++++-------
 include/linux/serial_8250.h         |   1 +
 6 files changed, 172 insertions(+), 43 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 09882bbc4cfa..2fea0d15387f 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -240,6 +240,7 @@ int serial8250_em485_config(struct uart_port *port, struct ktermios *termios,
 void serial8250_em485_start_tx(struct uart_8250_port *p, bool toggle_ier);
 void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier);
 void serial8250_em485_destroy(struct uart_8250_port *p);
+void serial8250_em485_finish_shutdown(struct uart_8250_port *up);
 extern struct serial_rs485 serial8250_em485_supported;
 
 /* MCR <-> TIOCM conversion */
@@ -410,7 +411,7 @@ static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
 	struct uart_8250_em485 *em485 = p->em485;
 	struct uart_port *port = &p->port;
 
-	if (p->dma->shutting_down)
+	if (p->dma->shutting_down || p->tx_shutdown)
 		return;
 
 	/* Apply deferred register changes even if TX stays idle. */
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 5da86c73d3f0..f86deb87eaf9 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -942,12 +942,14 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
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
index a4e767e6f7f1..64ee286b06ca 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -191,7 +191,7 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	 * holding the uart port spinlock.
 	 */
 	ret = dmaengine_terminate_async(dma->txchan);
-	if (p->rs485_start_tx && !dma->shutting_down) {
+	if (p->rs485_start_tx && !dma->shutting_down && !p->tx_shutdown) {
 		/*
 		 * Cancellation can suppress the callback that requests the
 		 * final TX interrupt. Don't change direction or submit more
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 9e6a7cf749c6..b289c508168f 100644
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
@@ -1914,3 +1915,4 @@ module_platform_driver(omap8250_platform_driver);
 MODULE_AUTHOR("Sebastian Andrzej Siewior");
 MODULE_DESCRIPTION("OMAP 8250 Driver");
 MODULE_LICENSE("GPL v2");
+MODULE_IMPORT_NS("SERIAL_8250");
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 763925627887..5b1def7f7285 100644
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
@@ -1522,6 +1544,8 @@ static bool start_tx_rs485(struct uart_port *port)
 		up->rs485_start_tx(up, true);
 
 		if (up->port.rs485.delay_rts_before_send > 0) {
+			/* A previous transfer may still have a final TX IRQ armed. */
+			serial8250_clear_THRI(up);
 			em485->active_timer = &em485->start_tx_timer;
 			start_hrtimer_ms(&em485->start_tx_timer,
 					 up->port.rs485.delay_rts_before_send);
@@ -1555,7 +1579,8 @@ static void serial8250_start_tx(struct uart_port *port)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo))
+	if (up->tx_shutdown ||
+	    (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo)))
 		return;
 
 	if (port->rs485_configuring) {
@@ -1711,7 +1736,8 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 	int count;
 
 	/* A late or backup interrupt must not bypass RS-485 setup. */
-	if (port->rs485_configuring)
+	if (up->tx_shutdown || port->rs485_configuring ||
+	    (up->em485 && up->em485->active_timer == &up->em485->start_tx_timer))
 		return;
 
 	if (port->x_char) {
@@ -2428,11 +2454,73 @@ EXPORT_SYMBOL_GPL(serial8250_do_startup);
 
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
+static ktime_t serial8250_em485_drain(struct uart_8250_port *up)
+{
+	unsigned long timeout = jiffies + 2 * uart_fifo_timeout(&up->port);
+	u64 delay;
+
+	/* As in uart_wait_until_sent(), bound the wait for a stuck UART. */
+	for (;;) {
+		scoped_guard(uart_port_lock_irqsave, &up->port) {
+			if (serial8250_em485_stop_delay(up, &delay) ||
+			    time_after_eq(jiffies, timeout))
+				return ktime_add_ns(ktime_get(), delay);
+		}
+		usleep_range(1000, 2000);
+	}
 }
 
+/* Call after stopping TX IRQ and DMA, before disabling the FIFOs. */
+void serial8250_em485_finish_shutdown(struct uart_8250_port *up)
+{
+	struct uart_8250_em485 *em485;
+	ktime_t stop_time = 0;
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
+	if (drain)
+		stop_time = serial8250_em485_drain(up);
+
+	while (ktime_before(ktime_get(), stop_time)) {
+		set_current_state(TASK_UNINTERRUPTIBLE);
+		schedule_hrtimeout(&stop_time, HRTIMER_MODE_ABS);
+	}
+
+	guard(uart_port_lock_irqsave)(&up->port);
+	up->rs485_stop_tx(up, false);
+	em485->tx_stopped = true;
+}
+EXPORT_SYMBOL_NS_GPL(serial8250_em485_finish_shutdown, "SERIAL_8250");
+
 void serial8250_do_shutdown(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
@@ -2456,6 +2544,8 @@ void serial8250_do_shutdown(struct uart_port *port)
 	if (up->dma)
 		serial8250_release_dma(up);
 
+	serial8250_em485_finish_shutdown(up);
+
 	scoped_guard(uart_port_lock_irqsave, port) {
 		if (port->flags & UPF_FOURPORT) {
 			/* reset interrupts on the AST Fourport board */
@@ -2470,9 +2560,10 @@ void serial8250_do_shutdown(struct uart_port *port)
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
@@ -2493,10 +2584,26 @@ EXPORT_SYMBOL_GPL(serial8250_do_shutdown);
 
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
@@ -3271,9 +3378,9 @@ void serial8250_set_defaults(struct uart_8250_port *up)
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
 
@@ -3290,7 +3397,7 @@ void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 		if (wctxt && !nbcon_enter_unsafe(wctxt))
 			return;
 
-		tx_ready = wait_for_lsr(up, UART_LSR_THRE);
+		tx_ready = wait_for_lsr(up, bits);
 
 		if (wctxt)
 			nbcon_exit_unsafe(wctxt);
@@ -3299,6 +3406,13 @@ void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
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
@@ -3518,6 +3632,15 @@ void serial8250_console_write(struct uart_8250_port *up,
 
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

