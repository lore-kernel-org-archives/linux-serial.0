Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388024;
	b=Idg+ZcEiBaXJv/YdpJvztwOZo9/b0wWBfF1MZHYvKnUKmEup+cHfNnsNr0SP8w1ujkg7
	 WdlwCFLL2wERIhmZLK+SsiXEX7klCcE2NqYQb6vZ3bq780VK4EHZlK+C1TtPuXY4BTw59
	 YgaGao7b6MN06flyIGebwsSB/9wQQhxzGHedwaSNJ8RgEMNd71HDLy26RMfJ9/t+AA6nj
	 6BVebZ7V0lCrtdSPdpWxRNSZvACIic/MEbPuX416hKxvBX6S05atFoWin75aETvEOsh6w
	 obkBuwpJXWlkMwQ7oZweBWTTDKOKzBrBjhi9PiBXsBhhsaYNkTKfzVg+92Qc2u1FBpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=OE0DVUarypk2h0vgPmZ3IMhmcUDSRXR7f6rQheqvkrQ=;
	b=AN0domdjVPnvlUO5x9V2hzHc2Iy8Yp8C+HZEB/oWKaFq/sUVZtHWtTCMwH8+B5eZZ0Ao
	 qAUxmohJL1/yJ0P9O+E7krBGc9aBXjGmd47jYvF+UiAn25siDDKchKfaxQ3x0H1se3e0v
	 WEoE1OdMXBpwprA56o2lWckGhPje3Fll6LjLfaUZr6s2r1qaq+n0iwP/FUwPz93DUt/Fu
	 IbGh3H0Q58VgDFOIbIoMrO5IMCdP/W3/QBIzilTu5YuMlRDumW5SXGpcyBRV52Y3xWMxZ
	 LEnw1AJmzK4CaO6fPQFBDuN8uh0WcnRB/wYhRB2/jEpAAx22Em1XBN61se6DZJu41TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oC7+S8aL;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1AB606A6AC
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C1AB606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oC7+S8aL
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71b47eede22so1163400eaf.2
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388022; x=1797992822; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OE0DVUarypk2h0vgPmZ3IMhmcUDSRXR7f6rQheqvkrQ=;
        b=oC7+S8aLu0GsZYrGj5mawv/57bBXeuQxxwP60xB9yetg8hfzmyFegGHreDmVX6EOvH
         l7xTRcQtwMw/Y5r0oBVRIJuBAl6tLkj36Gk3BrmqxJWiEC+9YpZnGjG51ZkIDpgNdhos
         914MbwbHNSn64Nx94fMn6FoSo7lkMF5iioOrbX5Sz5noDw1cFU8VrWJ9POb6i1V6SPQS
         7v6l9r3l/wJeQGyK4est1g/L6Ng4O064xurlmppiG+Myiv4Sx77aQqLEm2iHlxRWgRQ2
         Pf/eOj44pskDnc2gyXllBq2KosfvROnExRjiHdoSfcOiaHcLK+jFsTGBNKSrh9VYZ6fR
         Zz5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388022; x=1797992822;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE0DVUarypk2h0vgPmZ3IMhmcUDSRXR7f6rQheqvkrQ=;
        b=mC/3Wh6FDGo6grzNfV6vn2DTaaiiMCHfBGIXeXTq9p0Jw31Gr4JjJy8DiLR5+xayWl
         Py3u25SKQYsXmMNa1M632mbbmMgkYc1m4Q/4u+migl3AHuD9OM9BKHWgufvxJze1Ubiv
         kvhjlnXLsHpu5ZDpgrWodCqgbDtcWaLYDKKsBRwMo6j9g/z067iapHDhg4fLcBEqRmqN
         4xkTqmE+zfXW6wH970WnRMedwmXqoQlsyIRlonkc0hr0qdAY2FYtGDz/jnNyWuk5sm3A
         3UltKi0ES6XhhfWVBoS8rHvR80x4X/aaQWYecegr3iaH/ibfpkv8sa3EH/Y0oCNAMDaL
         BybA==
X-Gm-Message-State: AB4q+uFMWNmXm4mmStbJcVguLPtvPXrJOS1ESy1sAc9DNs9zYf54//kp
	iXXk9xSr8JAxZDq+/sbwWvi9ter98hUl/5+Pily1SQIGQTu2x8zZpGIb
X-Gm-Gg: AZFdTZeFwZwz6MUaJ1R9kx2WrnHeF9L+u2RLuj6+aSUXtzGN7751q/ljMlx0BCGb9Kl
	j7hcqZW6yT5royc5Ds0Y/GiFaM0MilDgTM8S2AT0oWrPlTyAwPYM8JutGQZiMY9GfnnNe7xWxvc
	vtzzinUJxK4hosPlbuzZUK03KlItZKKTWMELn88oK/34PyLk3lD6Pr10IKhtXiTARAxACQpF/+y
	OsRqtOsBayjXBd/GWEsw0FxTTy2C110Pfp9eJYlcLIznGlcRQ2R4pf3d7py4nVEEPFKbbPlea8x
	WYwTDku93PcohmhVmwvyVnYabO3EcDb1oZ+oXoKVz4HTbsW0d9ai5os2QHL6+tpcPansN7fP0Wt
	svZUe07cdrzyktB3y8x2YNEau0vhFRmspYocHc8dRi/ETKGrBUj0XRoQKpe62REtPKTX+k9IYxM
	btxkDj+B2MLq+xdkJb/ohbfYjQNVODcQAJCdNxAQZZCfzNeKMvxUMLxtMvQiEdcnyx2ESzv9svU
	lHYD8QismCQojbzBXU6InkMjA5D9fjFvCAjM+/r4gadndWyGmCvuEmxjb5xUWt78YFk8ZXTc27D
	h1saKFG6le8hTF6FANX+D0IhkBkYCvxv6u697Uom28zFngBLQx9Wlp94BHo+3/LRKuFHUuiT6L+
	9QGhndcFrs5Eed9MwA+6tw2zwIJnAWilHsR28b78EhFwrtWy3/Ps9VEl/psyOyRVVmCK8HsLZD5
	lQ7CzzsKknQlwxNyyIvMPzAabmIkLQyl1QU7sdWkd5BmPtrtPyu6U4QYz6ejJnMwgwj3ICisYem
	sCPXD711OwvXfLJaeBPGnXw
X-Received: by 2002:a05:6820:1381:b0:71a:d76b:fb3a with SMTP id 006d021491bc7-71fe7188fa3mr685902eaf.1.1797388022295;
        Tue, 15 Dec 2026 18:27:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.27.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:27:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:52 -0700
Subject: [PATCH v2 15/16] serial: 8250: serialize live RS-485 changes with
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-15-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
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
the transmitter is active. Check both the FIFO and the shifter with
a runtime PM reference on an active device. Pair the lockless
suspended check with WRITE_ONCE() in serial core. Allow serial core
to replay the saved settings on resume, since a failure would clear
them.

Check before changing MDR3 on OMAP and roll it back if switching to
emulation fails. When disabling emulation, return -EBUSY rather than
waiting under the port lock for a callback that may need that lock.

For ports with software direction control and RS-485 GPIOs, let the
driver accept the change before setting the pins. If all required
writes are atomic, update only the affected pins under the port lock.
Otherwise defer TX starts while applying the GPIO settings and retry
pending output afterwards. Console writers bypass start_tx(), so
reject changes that require sleeping GPIO writes on a console before
modifying the port.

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
 drivers/tty/serial/8250/8250.h      | 33 ++++++++++++++-
 drivers/tty/serial/8250/8250_core.c |  5 +++
 drivers/tty/serial/8250/8250_dma.c  |  9 ++--
 drivers/tty/serial/8250/8250_omap.c | 16 ++++++-
 drivers/tty/serial/8250/8250_port.c | 19 +++++++++
 drivers/tty/serial/serial_core.c    | 84 ++++++++++++++++++++++++++++---------
 include/linux/serial_core.h         |  4 ++
 7 files changed, 146 insertions(+), 24 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index ec532eda4617..13f358c68a1b 100644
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
 
@@ -435,6 +436,9 @@ static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
 		return;
 	}
 
+	if (port->rs485_configuring)
+		return;
+
 	if (p->dma->tx_dma(p) || (force_thri && !p->dma->tx_running))
 		serial8250_set_THRI(p);
 }
@@ -461,6 +465,33 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 }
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
+	busy = !uart_lsr_tx_empty(serial_lsr_in(p));
+	if (pm_ref > 0)
+		pm_runtime_put_autosuspend(port->dev);
+	return busy;
+}
+
 static inline int ns16550a_goto_highspeed(struct uart_8250_port *up)
 {
 	unsigned char status;
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 2b221cfed8e0..dc00023387ec 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -347,6 +347,11 @@ struct uart_8250_port *serial8250_get_port(int line)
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
index fd9153fe5dca..ec20ffa5f0ea 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -165,7 +165,8 @@ static void serial8250_tx_dma_flush_work(struct work_struct *work)
 	guard(uart_port_lock_irqsave)(&p->port);
 	dma->tx_terminating = false;
 	dma->tx_paused_for_flush = false;
-	serial8250_tx_dma_restart(p, true);
+	/* Only direction control and TX runtime PM need a final idle IRQ. */
+	serial8250_tx_dma_restart(p, p->em485 || (p->capabilities & UART_CAP_RPM));
 }
 
 void serial8250_tx_dma_flush(struct uart_8250_port *p)
@@ -186,14 +187,16 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
 	 * holding the uart port spinlock.
 	 */
-	if ((p->em485 || dma->pause_for_dlab) && !dma->shutting_down) {
+	if ((p->rs485_start_tx || dma->pause_for_dlab) && !dma->shutting_down) {
 		/* Keep the divisor latch accessible while cancellation drains. */
 		bool paused = dma->pause_for_dlab && !dmaengine_pause(dma->txchan);
 
 		/*
 		 * Cancellation can suppress the callback that requests the
 		 * final TX interrupt. Don't change direction or submit more
-		 * data until DMA can no longer refill the FIFO.
+		 * data until DMA can no longer refill the FIFO. TIOCSRS485
+		 * can enable emulation after the flush even on a port
+		 * without RS-485 GPIOs.
 		 */
 		ret = dmaengine_terminate_async(dma->txchan);
 		if (ret) {
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index bf9582468654..5d2dc3c47bfa 100644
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
index a1c43ccbab62..13dd45921513 100644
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
@@ -1541,6 +1551,11 @@ static void serial8250_start_tx(struct uart_port *port)
 	if (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo))
 		return;
 
+	if (port->rs485_configuring) {
+		port->rs485_tx_pending = true;
+		return;
+	}
+
 	serial8250_rpm_get_tx(up);
 
 	if (em485) {
@@ -1688,6 +1703,10 @@ void serial8250_tx_chars(struct uart_8250_port *up)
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
index 0b588273f947..86dcb66e64ad 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -1444,22 +1444,14 @@ static void uart_sanitize_serial_rs485(struct uart_port *port, struct serial_rs4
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
@@ -1473,8 +1465,7 @@ static int uart_rs485_config(struct uart_port *port)
 		return 0;
 
 	uart_sanitize_serial_rs485(port, rs485);
-	uart_set_rs485_termination(port, rs485);
-	uart_set_rs485_rx_during_tx(port, rs485);
+	uart_set_rs485_gpios(port, rs485);
 
 	scoped_guard(uart_port_lock_irqsave, port)
 		ret = port->rs485_config(port, NULL, rs485);
@@ -1502,10 +1493,29 @@ static int uart_get_rs485_config(struct uart_port *port,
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
+	bool defer_gpios, gpio_sleep = false;
+	bool set_term = false, set_rx = false;
 	int ret;
 
 	if (!(port->rs485_supported.flags & SER_RS485_ENABLED))
@@ -1518,27 +1528,63 @@ static int uart_set_rs485_config(struct tty_struct *tty, struct uart_port *port,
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
 
 	scoped_guard(uart_port_lock_irqsave, port) {
+		if (defer_gpios && (rs485.flags & SER_RS485_ENABLED)) {
+			u32 changed = port->rs485.flags ^ rs485.flags;
+
+			/* Disabling RS-485 leaves the pins at their old levels. */
+			if (!(port->rs485.flags & SER_RS485_ENABLED))
+				changed = SER_RS485_TERMINATE_BUS | SER_RS485_RX_DURING_TX;
+
+			set_term = port->rs485_term_gpio && (changed & SER_RS485_TERMINATE_BUS);
+			set_rx = port->rs485_rx_during_tx_gpio &&
+				 (changed & SER_RS485_RX_DURING_TX);
+			gpio_sleep = (set_term && gpiod_cansleep(port->rs485_term_gpio)) ||
+				     (set_rx && gpiod_cansleep(port->rs485_rx_during_tx_gpio));
+
+			/* Console writes bypass the start_tx() fence. */
+			if (gpio_sleep && uart_console(port))
+				return -EOPNOTSUPP;
+		}
+
 		ret = port->rs485_config(port, &tty->termios, &rs485);
 		if (!ret) {
 			port->rs485 = rs485;
 
 			/* Reset RTS and other mctrl lines when disabling RS485 */
-			if (!(rs485.flags & SER_RS485_ENABLED))
+			if (!(rs485.flags & SER_RS485_ENABLED)) {
 				port->ops->set_mctrl(port, port->mctrl);
+			} else if (gpio_sleep) {
+				port->rs485_configuring = true;
+			} else {
+				if (set_term)
+					gpiod_set_value(port->rs485_term_gpio,
+							!!(rs485.flags & SER_RS485_TERMINATE_BUS));
+				if (set_rx)
+					gpiod_set_value(port->rs485_rx_during_tx_gpio,
+							!!(rs485.flags & SER_RS485_RX_DURING_TX));
+			}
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
+	if (!ret && gpio_sleep) {
+		uart_set_rs485_gpios(port, &rs485);
+		uart_finish_rs485_config(port);
+	}
+	if (ret)
+		return ret;
 
 	if (copy_to_user(rs485_user, &port->rs485, sizeof(port->rs485)))
 		return -EFAULT;
@@ -2412,7 +2458,7 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 		return 0;
 	}
 
-	uport->suspended = 1;
+	WRITE_ONCE(uport->suspended, 1);
 
 	if (tty_port_initialized(port)) {
 		const struct uart_ops *ops = uport->ops;
@@ -2475,7 +2521,7 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 		return 0;
 	}
 	put_device(tty_dev);
-	uport->suspended = 0;
+	WRITE_ONCE(uport->suspended, 0);
 
 	/*
 	 * Re-enable the console device after suspending.
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 59e008a4406b..ddd8782cd333 100644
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

