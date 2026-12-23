Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996737;
	b=cZRF+33sqNaUloD65yLzwxG1MMhgVSz+f2fkcorkp5gHFpep+YQvBNR768EIkPG4dUYp
	 aMJ0/kUBMmJmHP2EgbqgzXzvdxAXCyIsVDwg2u2pbztHYhxkjLN4lnJS5Xf+GcXbXk28f
	 0KFF07VB5VOFv4IDE1AHEg1sBWqiQdtEInzY11d+fxuQFmqMZKVxdvjZ6eA2M74W3QwVY
	 v63yXbkU/+YFplSLnKPZlDlPKXsS4rwn2LhK4b0Qu7W4PcxrgQNoN7RYvLNTwhIaIfRew
	 GxseVj9WFfMzozRJB7F8pFL197qn1vj+bhxlbYfWpGSkXgLOY+BxKIAf53i2DhWevww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=UXuELrJrGOibT6bET9FoYJ07wqX4FTxVDXn32HnfBRE=;
	b=xXfLLKnPYrhlP7ACMAPRxoVLMUlhQ7e5Jrzb72MOwuEVWSBfCqXPWMAdEyMcCXYWMjhS
	 4NK0PW9aW7r+ANsOLA6RGtwQcUgPnJdL/MBaR20uKmBLKJkySJQEpQNeKbOnPvcrqk4S1
	 dT6VAeRmvXZvQuRVbn2DMeaGgSjg9FGtl6ph3kkqy8V5dZphNtNSMPSXwyPuNAEW7uvzi
	 TUuYIYlCKcAloxfhYnUJhqa3t/lSXgQ7iYRHH1vHnvLNxat8luQXEObphglhJEyy/L6kw
	 aBnVLWPgTXdPz1ZnfSeNuskZgegkcbCcL5x6Sv5QuhALDTfzs5rJ9ElOp76d/HULr6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKvGK4ZQ;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49CB60A2625
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E49CB60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKvGK4ZQ
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86288992de5so1078276a34.1
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996736; x=1798601536; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UXuELrJrGOibT6bET9FoYJ07wqX4FTxVDXn32HnfBRE=;
        b=VKvGK4ZQ0iYDn4Yap0LB2eqJVJqIM98jIw7LjQmYxLxmzBBkiW+gVETzxme9f80ABb
         8AV2pWIroufO9aA9XY1ECZyjxSwhsiamS9YoKAbRbZ87LJoQr7yYNbQSmpqnQ4arxLko
         uhSoEzoC+O2ptrsHidGITHeTPppwrSjxpEeoycUDB+6sST7gthj6iJ5kqwLpnMDO56LT
         Wg9KSepF84v1yami8W1t+A3Lx9Jokm4pXhBeNfqUFVI6gAoMZKWg5/hO8ddh5nMRTufu
         ZrDoiNwLKSDMj+2QdlQdY8fSP5YIu/p/GWbwlNmr+IfI+WcPhXr2XZDZXoiJ3wyAkLgX
         vjMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996736; x=1798601536;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UXuELrJrGOibT6bET9FoYJ07wqX4FTxVDXn32HnfBRE=;
        b=ZBhKl8uDg6bOF3araF7lTWQIIr1h2DKztfRLWnggPYBgQjdGv1FLN8ccTBQV0F1dB0
         O8dcCweCQrteO43AUiKuBMqCNQcpUj75ka1jZGdcwrcFaXsNS9CVgj6w3G0XcxP4M217
         gQiPXKlYvwVTEBt8hmt///ZZKSF5MxGz3Z77xWBEx4J3OWJT1cNJGH6bWQ/oRRgCq4ft
         /ICRVYe/Ujv0Mtdb48aZ1zG5GoYZOKkDe2LvYLz9Ot56C/NElfbHTtL9SaXrAfiHk9OJ
         aGjAcz/LSkv6YKn9yxRcgHR9PROF5ILU8wkMiXAtz8nCik1DhX8yrmFcsvLx/TmSD43l
         TNFg==
X-Gm-Message-State: AB4q+uHHT6ieFi+nGnytIKgW2WeL/Agtc7rer4uAzIp29IA/CR5D9EEc
	6M5FHkStUg/gkvmQxTX9SUxo7eLmwReYYgMZpoHarvPM+7pIFxjAzs1F
X-Gm-Gg: AZFdTZeWrhJRbGYB3NseByaMQMtVm13Wlro+YFGkRLbj6kxS/JlSuDmTuJG+umUJYW/
	hBh2Htn4pTVnn4wQ02qr+atP3AiyvLmqLK9xsqfmPwK8M0dQauXIn1qjqNJy7z9Sps2BUUvji/L
	DQ80UNTWD5o91uY9efe+ldXRLRmtE9jBF9brqvGP33rHZ/xJ6ks0oHWrdN9yLebe0klDu2wYCTZ
	2NP+PkcvjUkTN5/OwQEMOoGtxlrDvOBrM8CxOYDDcrTtw7D/FPDLNdmJI/H03zQTi47hiCB8/gv
	O4FjAN9R65soNGWdTVL7ae/D873K+KEk3GqqfpTykWjYrCERe9iYwSHxDOFBmqE9FAUxc0AYKM3
	PDZU9cGm2DSAC0urWBbwc2MMvUXJqdlftFCoZW3JRjmKO/9PR0Vs5nU5oQxrgZpE9tygVc4t5NG
	0qDXNsc87ROhk3GmEU1S5A5j/gbT63c+ys3FVpJuWcTzq+iGkSPt348o3Wnk4UOjS+g1ktU3Amr
	hXGx6Z5UJu7O00nuXsQQiZPAcxhYCBiYBL9y2UQl8/SVPgXTuRwTyo2tVuHC7GxTHKFDL5+1g85
	QutSm0qkWzE4E3X1rZGCCHwz5WvdAUkObI+1rFcaX27Ei01K4b1FtRNKUKnsJalsT7DSaB2cjFf
	iHI8GcwT/V/0rAJ9boHYry1ETzWCqtTdEClUeAchACYikCynUyexAIQdLX+MeT9HU9PIQVSrGle
	/1xzZdZV1EKTl4BlDUNcHPwUm6TVMq0WoRNVqNt7SxBgGzXuL7CTMyobyXL7+mDbZXPEwZK3qdG
	Kc=
X-Received: by 2002:a05:6830:2709:b0:866:670a:c42d with SMTP id 46e09a7af769-8667b50e03fmr3629694a34.29.1797996735730;
        Tue, 22 Dec 2026 19:32:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:47 -0700
Subject: [PATCH v19 05/26] serial: 8250: release the transmit PM reference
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-5-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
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

Closing or suspending an 8250 port while TX is active can leave the
transmit runtime PM reference held, leak an armed RS-485 hrtimer or
allow a DMA completion to submit another transfer during the shutdown
drain.

Quiesce TX under the port lock on shutdown and suspend, masking THRI
and clearing any pending TX retry. Freeze RS-485 timer state under
the port lock, cancel both timers outside it and finish draining the
FIFO and shift register (bounded at one second plus the configured
post-send delay) after IRQ and DMA teardown before returning RS-485
to receive and resetting the FIFO under the port lock.

Give an RS-485 console writer bounded time to drain before dropping
RTS and refetch RS-485 state after reacquiring console ownership.
Refuse disabling software RS-485 while TX or a turnaround timer is
active, release any remaining TX runtime PM reference on shutdown and
hang up a port before freeing its RS-485 state on removal.

Fixes: d74d5d1b7288 ("tty: serial: 8250_core: add run time pm")
Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
Reported-by: Raul E Rangel <rrangel@chromium.org>
Closes: https://lore.kernel.org/r/20261022152019.1621716-1-rrangel@chromium.org
Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |   3 +-
 drivers/tty/serial/8250/8250_core.c |  13 +-
 drivers/tty/serial/8250/8250_omap.c |   8 +-
 drivers/tty/serial/8250/8250_port.c | 260 ++++++++++++++++++++++++++++--------
 include/linux/serial_8250.h         |   1 +
 include/linux/serial_core.h         |   9 +-
 6 files changed, 230 insertions(+), 64 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index bf3a537f0329..dc996461cd1d 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -260,6 +260,7 @@ int serial8250_em485_config(struct uart_port *port, struct ktermios *termios,
 void serial8250_em485_start_tx(struct uart_8250_port *p, bool toggle_ier);
 void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier);
 void serial8250_em485_destroy(struct uart_8250_port *p);
+void serial8250_em485_finish_shutdown(struct uart_8250_port *up);
 extern struct serial_rs485 serial8250_em485_supported;
 
 /* MCR <-> TIOCM conversion */
@@ -430,7 +431,7 @@ static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
 	struct uart_8250_em485 *em485 = p->em485;
 	struct uart_port *port = &p->port;
 
-	if (p->dma->shutting_down)
+	if (p->dma->shutting_down || p->tx_shutdown)
 		return;
 
 	/* Apply deferred register changes even if TX stays idle. */
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 0e477049ce3f..38835378d525 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -874,6 +874,7 @@ static void serial8250_reset_slot(struct uart_8250_port *uart)
 	WRITE_ONCE(uart->port.suspended, 0);
 	uart->rpm_tx_active = 0;
 	uart->console_suspending = false;
+	uart->tx_shutdown = false;
 	uart->port.console_pm_off = false;
 	uart->port.serial_in = NULL;
 	uart->port.serial_out = NULL;
@@ -940,6 +941,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->capabilities	= up->capabilities;
 	WRITE_ONCE(uart->port.suspended, 0);
 	uart->rpm_tx_active	= 0;
+	uart->tx_shutdown	= false;
 	uart->console_suspending = false;
 	uart->port.throttle	= up->port.throttle;
 	uart->port.unthrottle	= up->port.unthrottle;
@@ -1149,15 +1151,16 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 {
 	guard(mutex)(&serial_mutex);
 
-	if (uart->em485) {
-		guard(uart_port_lock_irqsave)(&uart->port);
-		serial8250_em485_destroy(uart);
-	}
-
+	/* Hang up the port before freeing timers used by its shutdown path. */
 	serial8250_console_list_lock();
 	serial8250_block_console(uart);
 	serial8250_console_list_unlock();
 	uart_remove_one_port(&serial8250_reg, &uart->port);
+
+	if (uart->em485) {
+		guard(uart_port_lock_irqsave)(&uart->port);
+		serial8250_em485_destroy(uart);
+	}
 	serial8250_reset_slot(uart);
 	if (uart->port.iotype != UPIO_PORT) {
 		uart->port.iotype = UPIO_PORT;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 2f69dbbaa7b8..649db95daa9c 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -810,9 +810,10 @@ static void omap_8250_shutdown(struct uart_port *port)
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
@@ -1910,3 +1911,4 @@ module_platform_driver(omap8250_platform_driver);
 MODULE_AUTHOR("Sebastian Andrzej Siewior");
 MODULE_DESCRIPTION("OMAP 8250 Driver");
 MODULE_LICENSE("GPL v2");
+MODULE_IMPORT_NS("SERIAL_8250");
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 608f4250bfbb..92df792a2f92 100644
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
@@ -630,6 +631,12 @@ int serial8250_em485_config(struct uart_port *port, struct ktermios *termios,
 	if (rs485->flags & SER_RS485_ENABLED)
 		return serial8250_em485_init(up);
 
+	/* The stop timer owns direction and the TX PM reference until idle. */
+	if (up->em485 && (!up->em485->tx_stopped ||
+			  hrtimer_active(&up->em485->start_tx_timer) ||
+			  hrtimer_active(&up->em485->stop_tx_timer)))
+		return -EBUSY;
+
 	serial8250_em485_destroy(up);
 	return 0;
 }
@@ -642,27 +649,23 @@ EXPORT_SYMBOL_GPL(serial8250_em485_config);
  */
 static void serial8250_rpm_get_tx(struct uart_8250_port *p)
 {
-	unsigned char rpm_active;
+	lockdep_assert_held_once(&p->port.lock);
 
-	if (!(p->capabilities & UART_CAP_RPM))
+	if (!(p->capabilities & UART_CAP_RPM) || p->rpm_tx_active)
 		return;
 
-	rpm_active = xchg(&p->rpm_tx_active, 1);
-	if (rpm_active)
-		return;
+	p->rpm_tx_active = 1;
 	pm_runtime_get_sync(p->port.dev);
 }
 
 static void serial8250_rpm_put_tx(struct uart_8250_port *p)
 {
-	unsigned char rpm_active;
+	lockdep_assert_held_once(&p->port.lock);
 
-	if (!(p->capabilities & UART_CAP_RPM))
+	if (!(p->capabilities & UART_CAP_RPM) || !p->rpm_tx_active)
 		return;
 
-	rpm_active = xchg(&p->rpm_tx_active, 0);
-	if (!rpm_active)
-		return;
+	p->rpm_tx_active = 0;
 	pm_runtime_put_autosuspend(p->port.dev);
 }
 
@@ -1335,7 +1338,8 @@ static bool serial8250_em485_consume_timer(struct uart_8250_em485 *em485,
 	lockdep_assert_held_once(&em485->port->port.lock);
 
 	/* The same timer may have been rearmed while we waited for the lock. */
-	if (em485->active_timer != timer || hrtimer_is_queued(timer))
+	if (em485->port->tx_shutdown || em485->active_timer != timer ||
+	    hrtimer_is_queued(timer))
 		return false;
 
 	em485->active_timer = NULL;
@@ -1364,6 +1368,27 @@ static void start_hrtimer_ms(struct hrtimer *hrt, unsigned long msec)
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
+	*delay += (u64)p->port.frame_time + DIV_ROUND_UP_ULL(p->port.frame_time, 7);
+	return true;
+}
+
 static void __stop_tx_rs485(struct uart_8250_port *p, u64 stop_delay)
 {
 	struct uart_8250_em485 *em485 = p->em485;
@@ -1371,8 +1396,6 @@ static void __stop_tx_rs485(struct uart_8250_port *p, u64 stop_delay)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
-	stop_delay += (u64)p->port.rs485.delay_rts_after_send * NSEC_PER_MSEC;
-
 	/*
 	 * rs485_stop_tx() is going to set RTS according to config
 	 * AND flush RX FIFO if required.
@@ -1392,38 +1415,33 @@ static inline void __stop_tx(struct uart_8250_port *p)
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
-			return;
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
+		if (em485->active_timer == &em485->start_tx_timer) {
+			/* Stopping ordinary TX must still let XON/XOFF go out. */
+			if (p->port.x_char)
 				return;
-			/*
-			 * RTS might get deasserted too early with the normal
-			 * frame timing formula. It seems to suggest THRE might
-			 * get asserted already during tx of the stop bit
-			 * rather than after it is fully sent.
-			 * Roughly estimate 1 extra bit here with / 7.
-			 */
-			stop_delay = p->port.frame_time + DIV_ROUND_UP(p->port.frame_time, 7);
+			/* A prior DMA transfer may still be draining the shifter. */
+			if (!serial8250_em485_stop_delay(p, &stop_delay)) {
+				hrtimer_try_to_cancel(&em485->start_tx_timer);
+				em485->active_timer = NULL;
+				serial8250_set_THRI(p);
+				return;
+			}
+			hrtimer_try_to_cancel(&em485->start_tx_timer);
+			__stop_tx_rs485(p, stop_delay);
+			if (!stop_delay)
+				serial8250_rpm_put_tx(p);
+			return;
 		}
+		if (!serial8250_em485_stop_delay(p, &stop_delay))
+			return;
 
 		__stop_tx_rs485(p, stop_delay);
 	}
@@ -1432,12 +1450,27 @@ static inline void __stop_tx(struct uart_8250_port *p)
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
@@ -1509,6 +1542,8 @@ static bool start_tx_rs485(struct uart_port *port)
 		up->rs485_start_tx(up, true);
 
 		if (up->port.rs485.delay_rts_before_send > 0) {
+			/* A previous transfer may still have a final TX IRQ armed. */
+			serial8250_clear_THRI(up);
 			em485->active_timer = &em485->start_tx_timer;
 			start_hrtimer_ms(&em485->start_tx_timer,
 					 up->port.rs485.delay_rts_before_send);
@@ -1542,7 +1577,8 @@ static void serial8250_start_tx(struct uart_port *port)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo))
+	if (up->tx_shutdown ||
+	    (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo)))
 		return;
 
 	serial8250_rpm_get_tx(up);
@@ -1692,6 +1728,11 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 	struct tty_port *tport = &port->state->port;
 	int count;
 
+	/* A late or backup interrupt must not bypass RS-485 setup. */
+	if (up->tx_shutdown ||
+	    (up->em485 && up->em485->active_timer == &up->em485->start_tx_timer))
+		return;
+
 	if (port->x_char) {
 		uart_xchar_out(port, UART_TX);
 		return;
@@ -2015,7 +2056,7 @@ static bool wait_for_lsr(struct uart_8250_port *up, int bits)
 	 * timeout value if @frame_time is not available.
 	 */
 	if (up->port.frame_time)
-		tmout = up->port.frame_time * 2 / NSEC_PER_USEC;
+		tmout = DIV_ROUND_UP_ULL((u64)up->port.frame_time * 2, NSEC_PER_USEC) + 1;
 	else
 		tmout = 10000;
 
@@ -2459,11 +2500,87 @@ static int serial8250_startup(struct uart_port *port)
 		ret = port->startup(port);
 	else
 		ret = serial8250_do_startup(port);
-	if (ret)
+	if (!ret) {
+		guard(uart_port_lock_irqsave)(port);
+		up->tx_shutdown = false;
+	} else {
 		serial8250_console_tty_busy(up, false);
+	}
 	return ret;
 }
 
+static ktime_t serial8250_em485_drain(struct uart_8250_port *up, ktime_t deadline)
+{
+	u32 interval = max_t(u32, READ_ONCE(up->port.frame_time) / 2, NSEC_PER_MSEC);
+	ktime_t now, next;
+	u32 timeout;
+	u64 delay;
+
+	/* Cap before doubling: userspace can override the FIFO size. */
+	timeout = min_t(u64, uart_fifo_timeout_ns(&up->port), NSEC_PER_SEC / 2);
+	deadline = min(deadline, ktime_add_ns(ktime_get(), 2 * timeout));
+
+	for (;;) {
+		scoped_guard(uart_port_lock_irqsave, &up->port) {
+			if (serial8250_em485_stop_delay(up, &delay))
+				return ktime_add_ns(ktime_get(), delay);
+		}
+		now = ktime_get();
+		if (!ktime_before(now, deadline))
+			return ktime_add_ns(now, delay);
+		next = min(deadline, ktime_add_ns(now, interval));
+		set_current_state(TASK_UNINTERRUPTIBLE);
+		schedule_hrtimeout(&next, HRTIMER_MODE_ABS);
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
+	 * uart_suspend_port() only polls for a short time on suspend, which
+	 * may not cover the remaining bytes at a low baud rate.
+	 */
+	deadline = ktime_add_ms(ktime_get(), MSEC_PER_SEC);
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
+}
+EXPORT_SYMBOL_NS_GPL(serial8250_em485_finish_shutdown, "SERIAL_8250");
+
 void serial8250_do_shutdown(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
@@ -2493,6 +2610,8 @@ void serial8250_do_shutdown(struct uart_port *port)
 	if (up->dma)
 		serial8250_release_dma(up);
 
+	serial8250_em485_finish_shutdown(up);
+
 	scoped_guard(uart_port_lock_irqsave, port) {
 		if (port->flags & UPF_FOURPORT) {
 			/* reset interrupts on the AST Fourport board */
@@ -2507,9 +2626,10 @@ void serial8250_do_shutdown(struct uart_port *port)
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
@@ -2531,12 +2651,26 @@ EXPORT_SYMBOL_GPL(serial8250_do_shutdown);
 static void serial8250_shutdown(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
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
 
 	if (port->shutdown)
 		port->shutdown(port);
 	else
 		serial8250_do_shutdown(port);
 
+	scoped_guard(uart_port_lock_irqsave, port)
+		serial8250_rpm_put_tx(up);
+	/* Console setup can resume the device only after shutdown is complete. */
 	serial8250_console_tty_busy(up, false);
 }
 
@@ -3303,9 +3437,9 @@ void serial8250_set_defaults(struct uart_8250_port *up)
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
 
@@ -3322,7 +3456,7 @@ void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 		if (wctxt && !nbcon_enter_unsafe(wctxt))
 			return;
 
-		tx_ready = wait_for_lsr(up, UART_LSR_THRE);
+		tx_ready = wait_for_lsr(up, bits);
 
 		if (wctxt)
 			nbcon_exit_unsafe(wctxt);
@@ -3331,6 +3465,13 @@ void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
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
@@ -3497,10 +3638,9 @@ void serial8250_console_write(struct uart_8250_port *up,
 			      struct nbcon_write_context *wctxt,
 			      bool is_atomic)
 {
-	struct uart_8250_em485 *em485 = up->em485;
 	struct uart_port *port = &up->port;
 	unsigned int ier;
-	bool use_fifo;
+	bool use_fifo, drain_mini;
 
 	if (!nbcon_enter_unsafe(wctxt))
 		return;
@@ -3520,8 +3660,8 @@ void serial8250_console_write(struct uart_8250_port *up,
 		up->canary = 0;
 	}
 
-	if (em485) {
-		if (em485->tx_stopped)
+	if (up->em485) {
+		if (up->em485->tx_stopped)
 			up->rs485_start_tx(up, false);
 		mdelay(port->rs485.delay_rts_before_send);
 	}
@@ -3546,10 +3686,26 @@ void serial8250_console_write(struct uart_8250_port *up,
 		 */
 		!uart_console_hwflow_active(&up->port);
 
+	/* Do not retain an em485 pointer across a loss of ownership. */
+	drain_mini = up->em485 && (up->capabilities & UART_CAP_MINI) &&
+		     (up->em485->tx_stopped || up->tx_shutdown || up->em485->active_timer);
 	nbcon_exit_unsafe(wctxt);
 
 	__serial8250_console_write(up, wctxt, use_fifo);
 
+	/*
+	 * A console write can run during shutdown's post-send delay.
+	 * Drain our own bytes before returning ownership, even if the
+	 * shutdown path owns RTS. On the mini UART, THRE means room
+	 * for another byte, so even the byte path can fill the FIFO.
+	 */
+	if (drain_mini) {
+		/* Ordinary active TTY output has its own drain before RTS drops. */
+		unsigned int polls = DIV_ROUND_UP(up->tx_loadsz, 2);
+
+		serial8250_fifo_wait_for_lsr(up, wctxt, polls, UART_LSR_BOTH_EMPTY);
+	}
+
 	/*
 	 * Re-enter an unsafe section in order to perform final actions
 	 * (such as re-enabling interrupts). If ownership was lost, this
@@ -3564,7 +3720,7 @@ void serial8250_console_write(struct uart_8250_port *up,
 	 */
 	serial8250_wait_for_xmitr(up, UART_LSR_BOTH_EMPTY);
 
-	if (em485) {
+	if (up->em485) {
 		mdelay(port->rs485.delay_rts_after_send);
 
 		/* Toggle unsafe after possibly long delay */
@@ -3572,7 +3728,7 @@ void serial8250_console_write(struct uart_8250_port *up,
 		while (!nbcon_enter_unsafe(wctxt))
 			nbcon_reacquire_nobuf(wctxt);
 
-		if (em485->tx_stopped)
+		if (up->em485 && up->em485->tx_stopped)
 			up->rs485_stop_tx(up, false);
 	}
 
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index e62bff8509da..e0094ffc6155 100644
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
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index bdebe62fc305..176a1c4262c9 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -1052,14 +1052,17 @@ unsigned int uart_get_divisor(struct uart_port *port, unsigned int baud);
 /*
  * Calculates FIFO drain time.
  */
-static inline unsigned long uart_fifo_timeout(struct uart_port *port)
+static inline u64 uart_fifo_timeout_ns(struct uart_port *port)
 {
 	u64 fifo_timeout = (u64)READ_ONCE(port->frame_time) * port->fifosize;
 
 	/* Add .02 seconds of slop */
-	fifo_timeout += 20 * NSEC_PER_MSEC;
+	return fifo_timeout + 20 * NSEC_PER_MSEC;
+}
 
-	return max(nsecs_to_jiffies(fifo_timeout), 1UL);
+static inline unsigned long uart_fifo_timeout(struct uart_port *port)
+{
+	return max(nsecs_to_jiffies(uart_fifo_timeout_ns(port)), 1UL);
 }
 
 /* Base timer interval for polling */

-- 
2.53.0

