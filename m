Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321662;
	b=D5b8aSB8iuI0J2G3AV+oVJMtMmNK7sfGJNZ1qwtrg0x43XUVczoVRSsb2EgasfIJByNA
	 eZ2jVvYIsocUmB69P12aM2S767/c9vaN+ZHcEw86NySL/8tJzOC98mCbGCQMpjehaGLUj
	 uZ6fLZv2I/APPcgAbRFOSXMYxsIY5fsklG/43fvAowLczdm7MzkillK+mOh/a8+krCXPQ
	 4qbKqnH/maWTmg3tQV9G66YGwaHB7LnNKzvN6zgd8WgFAMhnKE8PW6IQpeM+p3xRTydQ7
	 mSXYkxVYkYsA4KDdkbtALKHqm63yiwdHDaiASOHH6+bJUYEyvJE1ttsIn5PKw1BC8ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=2wY3FpYxIySBtahLYT6Yj62lII/6Yo47PzVfmBds6tc=;
	b=mTllg0TRccQR2mwU5VuFLloTEsFsHb99SezJZBcjt5/Y0fTobaoQ3ZxjSVjF4VShsdRr
	 NPU9984UfAGsrDHlGqwj1n9E0CRoB95sxBthSaO7KKHNZnAODlc0rFupFHewMpyVk+yO9
	 pmcyXNxoE8Zsr4Tco123bkwzSsW7/c848i240SUBWQw0ZccF4JvTthI3eioCCHbDKTCAk
	 DZERj4qWmiOa/zYPVxWHlO9QO5bm4+SgYaGjnC2DhxrjMqk9zkEgx6yPlB4jK72hv1/gj
	 XJhK6kjI4x9EfL5urFGIXW7a0Gv5Gqc8GzsLzterXledSVVDJuiQqBoB7ZE5A3J5P4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCmMlVLd;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2336560A383D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2336560A383D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCmMlVLd
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-702fd86d674so387849eaf.2
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 00:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321661; x=1797926461; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2wY3FpYxIySBtahLYT6Yj62lII/6Yo47PzVfmBds6tc=;
        b=XCmMlVLdXpedIhTpQx/wxIy/4gPtcybJFJkpAK9kJ9VActkY3yTOQEJIcxS5iNpMHY
         i9iurrMkaXU1G06Glx8EEpUj8rgP20PZREoKrnc6nBDI53FLhj6TsZmqyTXM5l0JJZ+P
         hSCi/FaqEg4RnWRTg4K0L0/50o95xIxdLZK0LQhoyqo4c360mWn9E9GxLwEAd3souOHF
         5omQcQ/5pGZA7Ig2JUnbHtwKGs1OOjvyz5y12kpArGEuiiS47pq6nM/wbM7b4cAoLX68
         wYbvGPEBqHjOrRenXWu6ARtYpzIyMvvU01WRMNoSAQ1vfIVsfx3qKzd/xmV3KYc/Ohtr
         FX2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321661; x=1797926461;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2wY3FpYxIySBtahLYT6Yj62lII/6Yo47PzVfmBds6tc=;
        b=Owj1scVHiCrjNhpnw4HHdMQSmJCsZEBkU+B5KW7M7lQ/tYYxUww8UbLOwfa01FwMMK
         PnhsAugIMf3CnaZAza/+51ICOK/xnX4grbA2tMASy+mT/JAx2jIOji8iWmBRf71Fbd3u
         kb2vm9nnZfwz3QeNZkdVljgDxO9XZt9wapyn5Ei2ujwh9aHMqefGavNigF3FCoLka+Ie
         3z0LksblD5F0sC5iu+x2EfzylIbpKFzmjXawcEefyxFv+rHgXn+P+yTP57EjqXowC1uS
         JW6mfNzDJZsKFKenLXpQ47yYj2Ky+AhYsm5xjbD2vkDypqAYX7c5sZk0DMserfcPLnmn
         e8RQ==
X-Gm-Message-State: APuU4Z8063VhoGIvYedeRDE+dwItKIDJAPoMZoze3j5YZXAhlYj8QJ5T
	4Y7qh15ndLzVz2z+khNpCjQIxfFBbWz5nINErduXdDfdEPhIAO8+pIrf
X-Gm-Gg: AZFdTZchc/1f1BPUdQpjZcarzoEMQ2Rlk8ueJz8hOKTJGBW40IGijfKhLDafp8Fz9NN
	PnMuSVwrlKO6KWAmhNOl9S/Gid7XUVhZ7YERJsYTG1HyG9qkpRrVC6OpfApAASzG7OEFkNodB8Q
	WlvcZEx+r7mmhO1QrUyFgGEURRYzuwNInVJiysRcKGAe7HvIxSJsPDjLyakDfUI2Rx3iBatXuKM
	1cdTiJtdKoxQExu1bgWFgoAoGFsif8gqzGydR4EiK+QqYV3Gqehb76yQvpk1irNbhNi9i0+B2iG
	0vcTFnRBI4lda4AN+D54+DrwZCGavvrTlC5vf1ufoEjHu/o7lchiRUkHVd5i1WWqkqQd12OBOe1
	z1UkjH/HVh/MbUwhXErHMC+Ksgz+h/zj7QpANaWAoP+oU8M8qQ2BZsXj1tjgwxfFGa3MQhTZ1+R
	AxX+6OIKKLg/Yg5kTr5GiIqYwwxPsIbf8n4gW4IQApQbf6kCWcCWFsU8V3fqLRMCsKrcmm7o9z/
	ST9gHZDrTtEJLpJvCY42G/aTA/dunQpeNOq0KE1LCWMlzZwZgjUx3rSvgV2lNv9RN9Kxbpo4kKb
	GAepEnOWI+cjQgVnfqBWFFsI4basStE2zP9ccCuEqv4M7lmKNKTOQMWAbN3qEDDZLVuBT0q0uHQ
	2eyuphxp2AZSX25mXlLez1QMb0qHfAYz7Bi1TopM22euipzaW+Lcqk950dLe7FXCn0aJtsL56Gw
	JopinqtB+zfklFNKH1hg6At4fWdxw63zdCfXOyGcV16Dn69vWJFQAZw3GBVNeRoEOk16Uds8Yge
	JSVggTOEtS5RI68JG5rfPzndg==
X-Received: by 2002:a05:6820:221a:b0:71a:fb4b:a99b with SMTP id 006d021491bc7-71c623d327dmr8432820eaf.45.1797321661060;
        Tue, 15 Dec 2026 00:01:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:01:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:40 -0700
Subject: [PATCH 15/16] serial: 8250: serialize live RS-485 changes with
 transmission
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-15-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
X-Mailer: b4 0.17-dev

Enabling software RS-485 during transmission can change RTS before
the last byte leaves the UART. A rejected TIOCSRS485 can also pulse
the termination or receive GPIO: serial core sets the pins before
asking the driver and restores them on error.

Reject live changes while DMA, a direction timer, a TX interrupt or
the transmitter is active. Hold a runtime PM reference when reading
the line status of an active device. Pair the lockless suspended
check with WRITE_ONCE() in serial core. Allow serial core to replay
the saved settings on resume, since a failure would clear them.

Check before changing MDR3 on OMAP and roll it back if switching to
emulation fails. When disabling emulation, return -EBUSY rather than
waiting under the port lock for a callback that may need that lock.

For ports with software direction control and RS-485 GPIOs, let the
driver accept the change before setting the pins. Defer TX starts
while the GPIO writes can sleep and retry pending output afterwards.
Console writes bypass start_tx(), so pause an enabled console before
the driver callback and resume it after rejection or after both pins
have been set.

Track a flushed DMA transfer until synchronization on every port
that can use software direction control. Even without optional GPIOs,
an ioctl could otherwise enable RS-485 while an earlier transfer can
still refill the FIFO. Retry queued data as before, but only force a
final idle interrupt for direction control or TX runtime PM.

Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
Cc: "Matwey V. Kornilov" <matwey@sai.msu.ru>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 33 ++++++++++++++++-
 drivers/tty/serial/8250/8250_core.c |  5 +++
 drivers/tty/serial/8250/8250_dma.c  |  9 +++--
 drivers/tty/serial/8250/8250_omap.c | 16 ++++++++-
 drivers/tty/serial/8250/8250_port.c | 19 ++++++++++
 drivers/tty/serial/serial_core.c    | 72 +++++++++++++++++++++++++++----------
 include/linux/serial_core.h         |  4 +++
 7 files changed, 135 insertions(+), 23 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 59b37f7ec6f8..09882bbc4cfa 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -8,9 +8,10 @@
  */
 
 #include <linux/bits.h>
+#include <linux/dmaengine.h>
+#include <linux/pm_runtime.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
-#include <linux/dmaengine.h>
 
 #include "../serial_mctrl_gpio.h"
 
@@ -430,6 +431,9 @@ static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
 		return;
 	}
 
+	if (port->rs485_configuring)
+		return;
+
 	if (p->dma->tx_dma(p) || (force_thri && !p->dma->tx_running))
 		serial8250_set_THRI(p);
 }
@@ -479,6 +483,33 @@ static inline void serial8250_tx_dma_pause(struct uart_8250_port *p) { }
 static inline void serial8250_tx_dma_resume(struct uart_8250_port *p) { }
 #endif
 
+static inline bool serial8250_em485_tx_busy(struct uart_8250_port *p)
+{
+	struct uart_port *port = &p->port;
+	int pm_ref = -EINVAL;
+	bool busy;
+
+	lockdep_assert_held_once(&port->lock);
+
+	if ((p->em485 && (!p->em485->tx_stopped || p->em485->active_timer)) ||
+	    serial8250_tx_dma_running(p) || (p->ier & UART_IER_THRI))
+		return true;
+
+	if (!port->state || !tty_port_initialized(&port->state->port) ||
+	    READ_ONCE(port->suspended))
+		return false;
+	if (port->dev) {
+		pm_ref = pm_runtime_get_if_active(port->dev);
+		if (!pm_ref)
+			return false;
+	}
+
+	busy = !(serial_lsr_in(p) & UART_LSR_TEMT);
+	if (pm_ref > 0)
+		pm_runtime_put_autosuspend(port->dev);
+	return busy;
+}
+
 static inline int ns16550a_goto_highspeed(struct uart_8250_port *up)
 {
 	unsigned char status;
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 78ce89668474..5da86c73d3f0 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -335,6 +335,11 @@ struct uart_8250_port *serial8250_get_port(int line)
 static inline void serial8250_apply_quirks(struct uart_8250_port *up)
 {
 	up->port.quirks |= skip_txen_test ? UPQ_NO_TXEN_TEST : 0;
+	if (up->rs485_start_tx &&
+	    (up->port.rs485_term_gpio || up->port.rs485_rx_during_tx_gpio))
+		up->port.quirks |= UPQ_RS485_GPIO_AFTER_CONFIG;
+	else
+		up->port.quirks &= ~UPQ_RS485_GPIO_AFTER_CONFIG;
 }
 
 struct uart_8250_port *serial8250_setup_port(int index)
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index b867ab1570de..a4e767e6f7f1 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -168,7 +168,8 @@ static void serial8250_tx_dma_flush_work(struct work_struct *work)
 	guard(serial8250_rpm)(p);
 	guard(uart_port_lock_irqsave)(&p->port);
 	dma->tx_terminating = false;
-	serial8250_tx_dma_restart(p, true);
+	/* Only direction control and TX runtime PM need a final idle IRQ. */
+	serial8250_tx_dma_restart(p, p->em485 || (p->capabilities & UART_CAP_RPM));
 }
 
 void serial8250_tx_dma_flush(struct uart_8250_port *p)
@@ -190,11 +191,13 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	 * holding the uart port spinlock.
 	 */
 	ret = dmaengine_terminate_async(dma->txchan);
-	if (p->em485 && !dma->shutting_down) {
+	if (p->rs485_start_tx && !dma->shutting_down) {
 		/*
 		 * Cancellation can suppress the callback that requests the
 		 * final TX interrupt. Don't change direction or submit more
-		 * data until DMA can no longer refill the FIFO.
+		 * data until DMA can no longer refill the FIFO. TIOCSRS485
+		 * can enable emulation after the flush even on a port
+		 * without RS-485 GPIOs.
 		 */
 		if (ret)
 			return;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 40c2193bfac2..9e6a7cf749c6 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -846,6 +846,10 @@ static int omap8250_rs485_config(struct uart_port *port,
 	u32 fixed_delay_rts_after_send = 0;
 	unsigned int baud;
 
+	/* Check live changes before touching MDR3; resume replays saved settings. */
+	if (termios && serial8250_em485_tx_busy(up))
+		return -EBUSY;
+
 	/*
 	 * There is a fixed delay of 3 bit clock cycles after the TX shift
 	 * register is going empty to allow time for the stop bit to transition
@@ -875,11 +879,21 @@ static int omap8250_rs485_config(struct uart_port *port,
 	    mctrl_gpio_to_gpiod(up->gpios, UART_GPIO_RTS) ||
 	    rs485->delay_rts_after_send  > fixed_delay_rts_after_send ||
 	    rs485->delay_rts_before_send > fixed_delay_rts_before_send) {
+		u8 old_mdr3 = priv->mdr3;
+		int ret;
+
 		priv->mdr3 &= ~UART_OMAP_MDR3_DIR_EN;
 		serial_out(up, UART_OMAP_MDR3, priv->mdr3);
 
+		ret = serial8250_em485_config(port, termios, rs485);
+		if (ret) {
+			priv->mdr3 = old_mdr3;
+			serial_out(up, UART_OMAP_MDR3, old_mdr3);
+			return ret;
+		}
+
 		port->rs485_config = serial8250_em485_config;
-		return serial8250_em485_config(port, termios, rs485);
+		return 0;
 	}
 
 	rs485->delay_rts_after_send  = fixed_delay_rts_after_send;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index aa96d08bc16f..763925627887 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -619,6 +619,10 @@ int serial8250_em485_config(struct uart_port *port, struct ktermios *termios,
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 
+	/* A live change cannot describe an earlier transfer; resume replays it. */
+	if (termios && serial8250_em485_tx_busy(up))
+		return -EBUSY;
+
 	/*
 	 * Both serial8250_em485_init() and serial8250_em485_destroy()
 	 * are idempotent.
@@ -626,6 +630,12 @@ int serial8250_em485_config(struct uart_port *port, struct ktermios *termios,
 	if (rs485->flags & SER_RS485_ENABLED)
 		return serial8250_em485_init(up);
 
+	/* A stale callback may be waiting for the port lock held by the caller. */
+	if (up->em485 &&
+	    (hrtimer_try_to_cancel(&up->em485->start_tx_timer) < 0 ||
+	     hrtimer_try_to_cancel(&up->em485->stop_tx_timer) < 0))
+		return -EBUSY;
+
 	serial8250_em485_destroy(up);
 	return 0;
 }
@@ -1548,6 +1558,11 @@ static void serial8250_start_tx(struct uart_port *port)
 	if (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo))
 		return;
 
+	if (port->rs485_configuring) {
+		port->rs485_tx_pending = true;
+		return;
+	}
+
 	serial8250_rpm_get_tx(up);
 
 	if (em485) {
@@ -1695,6 +1710,10 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 	struct tty_port *tport = &port->state->port;
 	int count;
 
+	/* A late or backup interrupt must not bypass RS-485 setup. */
+	if (port->rs485_configuring)
+		return;
+
 	if (port->x_char) {
 		uart_xchar_out(port, UART_TX);
 		return;
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 98c78e2c7e87..09e8678b351c 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -1427,22 +1427,14 @@ static void uart_sanitize_serial_rs485(struct uart_port *port, struct serial_rs4
 	memset(rs485->padding1, 0, sizeof(rs485->padding1));
 }
 
-static void uart_set_rs485_termination(struct uart_port *port,
-				       const struct serial_rs485 *rs485)
+static void uart_set_rs485_gpios(struct uart_port *port,
+				 const struct serial_rs485 *rs485)
 {
 	if (!(rs485->flags & SER_RS485_ENABLED))
 		return;
 
 	gpiod_set_value_cansleep(port->rs485_term_gpio,
 				 !!(rs485->flags & SER_RS485_TERMINATE_BUS));
-}
-
-static void uart_set_rs485_rx_during_tx(struct uart_port *port,
-					const struct serial_rs485 *rs485)
-{
-	if (!(rs485->flags & SER_RS485_ENABLED))
-		return;
-
 	gpiod_set_value_cansleep(port->rs485_rx_during_tx_gpio,
 				 !!(rs485->flags & SER_RS485_RX_DURING_TX));
 }
@@ -1456,8 +1448,7 @@ static int uart_rs485_config(struct uart_port *port)
 		return 0;
 
 	uart_sanitize_serial_rs485(port, rs485);
-	uart_set_rs485_termination(port, rs485);
-	uart_set_rs485_rx_during_tx(port, rs485);
+	uart_set_rs485_gpios(port, rs485);
 
 	scoped_guard(uart_port_lock_irqsave, port)
 		ret = port->rs485_config(port, NULL, rs485);
@@ -1485,10 +1476,29 @@ static int uart_get_rs485_config(struct uart_port *port,
 	return 0;
 }
 
+static void uart_finish_rs485_config(struct uart_port *port)
+{
+	guard(uart_port_lock_irqsave)(port);
+
+	/* CTS and runtime PM can request TX while the GPIOs sleep. */
+	port->rs485_configuring = false;
+	if (!port->rs485_tx_pending)
+		return;
+	port->rs485_tx_pending = false;
+
+	if (port->flags & UPF_DEAD)
+		return;
+	if (port->x_char || (!uart_tx_stopped(port) &&
+			     !kfifo_is_empty(&port->state->port.xmit_fifo)))
+		uart_port_start_tx(port);
+}
+
 static int uart_set_rs485_config(struct tty_struct *tty, struct uart_port *port,
 			 struct serial_rs485 __user *rs485_user)
 {
 	struct serial_rs485 rs485;
+	struct console *cons = NULL;
+	bool defer_gpios;
 	int ret;
 
 	if (!(port->rs485_supported.flags & SER_RS485_ENABLED))
@@ -1501,8 +1511,25 @@ static int uart_set_rs485_config(struct tty_struct *tty, struct uart_port *port,
 	if (ret)
 		return ret;
 	uart_sanitize_serial_rs485(port, &rs485);
-	uart_set_rs485_termination(port, &rs485);
-	uart_set_rs485_rx_during_tx(port, &rs485);
+
+	/* A busy rejection cannot undo a GPIO transition during TX. */
+	defer_gpios = port->quirks & UPQ_RS485_GPIO_AFTER_CONFIG;
+	if (!defer_gpios)
+		uart_set_rs485_gpios(port, &rs485);
+
+	/*
+	 * Console writes bypass start_tx(). Drain existing writers and
+	 * hold new records until both pins match the accepted settings.
+	 * The tty port mutex serializes console sysfs changes and suspend.
+	 */
+	if (defer_gpios && (rs485.flags & SER_RS485_ENABLED) && uart_console(port)) {
+		console_list_lock();
+		if (uart_console_registered_locked(port) && (port->cons->flags & CON_ENABLED))
+			cons = port->cons;
+		console_list_unlock();
+		if (cons)
+			console_suspend(cons);
+	}
 
 	scoped_guard(uart_port_lock_irqsave, port) {
 		ret = port->rs485_config(port, &tty->termios, &rs485);
@@ -1512,16 +1539,25 @@ static int uart_set_rs485_config(struct tty_struct *tty, struct uart_port *port,
 			/* Reset RTS and other mctrl lines when disabling RS485 */
 			if (!(rs485.flags & SER_RS485_ENABLED))
 				port->ops->set_mctrl(port, port->mctrl);
+			else if (defer_gpios)
+				port->rs485_configuring = true;
 		}
 	}
-	if (ret) {
+	if (ret && !defer_gpios) {
 		/* restore old GPIO settings */
 		gpiod_set_value_cansleep(port->rs485_term_gpio,
 			!!(port->rs485.flags & SER_RS485_TERMINATE_BUS));
 		gpiod_set_value_cansleep(port->rs485_rx_during_tx_gpio,
 			!!(port->rs485.flags & SER_RS485_RX_DURING_TX));
-		return ret;
 	}
+	if (!ret && defer_gpios && (rs485.flags & SER_RS485_ENABLED)) {
+		uart_set_rs485_gpios(port, &rs485);
+		uart_finish_rs485_config(port);
+	}
+	if (cons)
+		console_resume(cons);
+	if (ret)
+		return ret;
 
 	if (copy_to_user(rs485_user, &port->rs485, sizeof(port->rs485)))
 		return -EFAULT;
@@ -2394,7 +2430,7 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 		return 0;
 	}
 
-	uport->suspended = 1;
+	WRITE_ONCE(uport->suspended, 1);
 
 	if (tty_port_initialized(port)) {
 		const struct uart_ops *ops = uport->ops;
@@ -2457,7 +2493,7 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 		return 0;
 	}
 	put_device(tty_dev);
-	uport->suspended = 0;
+	WRITE_ONCE(uport->suspended, 0);
 
 	/*
 	 * Re-enable the console device after suspending.
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index ca8d009e5c36..a1095ca75513 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -488,6 +488,8 @@ struct uart_port {
 
 	/* internal quirks must be updated while holding port mutex */
 #define UPQ_NO_TXEN_TEST	BIT(0)
+/* Reject busy TX in rs485_config() and defer starts while GPIOs change. */
+#define UPQ_RS485_GPIO_AFTER_CONFIG	BIT(1)
 
 	enum uart_iotype	iotype;			/* io access style */
 
@@ -572,6 +574,8 @@ struct uart_port {
 
 	bool			hw_stopped;		/* sw-assisted CTS flow state */
 	bool			cons_flow;		/* user specified console flow control */
+	bool			rs485_configuring;	/* GPIO update, protected by port lock */
+	bool			rs485_tx_pending;	/* start requested during GPIO update */
 	unsigned int		mctrl;			/* current modem ctrl settings */
 	unsigned int		frame_time;		/* frame timing in ns */
 	unsigned int		type;			/* port type */

-- 
2.53.0

