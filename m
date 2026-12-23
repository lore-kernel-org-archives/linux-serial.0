Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996746;
	b=bb4/Szqoxadzu8f21H4uGeix1Zky8Kinm5QO9pLNaJ1QwCHNnG6fzjpS6YBXiLfpyRLm
	 G2UVFszzZ89uCRt6ySTBvTETGbdySx120WWlbmNPOaWIITzPXGAfJOk6/BbMPs0VaMs9p
	 Ul0++PPXpgRFOH0K2dLXmGwHTiS8U66/xQk11DBto2Vy67h5Wa4Vu1B+w02aliia+VaVw
	 EMqJMVCkmT3SvCkIHWAtJeHlUgSPnV6z46Di06M1+PvRRb9TfF6THj4AcwoaQbL9pQr5k
	 giiGFSct9aJ8D4sKwThf80Sq9k4z0e1RrT5xD/BFPyAQt3uhxytKwLCgwSDB7t+JJFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=9tkPQa9X6BasnFgND8XW1AOTv5m9bBFOfIj50zNY2Ns=;
	b=csvGw6EsrTqG4Aj+0qaynNPPPhh/O1llGyhm//GG0XAKV6gHWDyQSZe9bTXriI0koSW7
	 6CA44Ue7NwWQ4IB3xm9SVuWWlUXdKnRgsOh7O1QzUXEMrGPCj5gHgw/4X6o7UOdvAphRg
	 wV/tQOd0/NYnDpQ4uPprBz3xsvPicrVD7a8UfJK3IHk8UxDhEY5M5Jj/HikIC+9GFZ2MM
	 K3CclUFCeVNfKcymP6I0FdERBm4pkcVRsngg2XRZl0kBEOjS0png3M8/3yScMMMtOqQK1
	 H40N2GW2fcCvsK0pqJclnMq2TuQDVujYlqFrBTG7Oon7EGDzAbIPK/RhUBDzjK26+IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BVs7spJ0;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0243C606A6B0
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0243C606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BVs7spJ0
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8654be80da9so929196a34.2
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996744; x=1798601544; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9tkPQa9X6BasnFgND8XW1AOTv5m9bBFOfIj50zNY2Ns=;
        b=BVs7spJ0M0elbj/niAAJMO334WyhSKudOMNjisSY0r+5MUpzxfVSgJuk7dqAHT8iHf
         w04graan7Z5CIYGRwGGMSVINSCefPIbjjWqzZHu4Z8CfV3Bypuxxiubz4ck0AeBH3eya
         KvAqQrObc48l9FY5BsUvut82B/E3NPLKpPy1RtaFrIG7CnNXmmxs5bwcJJdAUg71XmLo
         ZH201iwt83+hI+4jZINjxgDCto/JzVdkbgkRFsTIZKVu7egmVMvug0+99b7OIot/9ewK
         qKjr8F5R/IdE6VlM1BjQTld0uUVVRG8sMLtU/GpoRRhzVDWw98SLt0eYGDOq8qs7ibxp
         JhFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996744; x=1798601544;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tkPQa9X6BasnFgND8XW1AOTv5m9bBFOfIj50zNY2Ns=;
        b=J+2+hRe+YRE8uciTFlslyTLwOyb1BcOvy0dzCkD3A0e0IXWQGUjSQYxq5e5i+X0lSp
         CdY1wtnbtaYp+ghbFv2kjfTS0ixYsyitiWP1kzzct+TuLMyZQNSORLBY7FT7UKXzKVol
         to2VWKNN9J/PUzZSTjcDcDX6SONCDLHEYaxFjOXAEGiddiU8eC1CjM1fwN13wC/2tc9n
         uGB9hzu1nxQvecuXovmxYqB5S/dsUaezeAJ3pnI4JqMVWRTxXzvN18YQ++SzvGpB6ZZb
         DSWdGp4rPYuAfntYD9P69dVW8Q5oz0Vid9LDxwePIfJMPKs5MO1vDrc61tO8LrA/QA5Q
         dQjQ==
X-Gm-Message-State: AB4q+uHBVzOyh+NgZk2ojdbyCbgAaXlarjaBJE8BO7UbWg2xDO7bZR4g
	eaovDGZZZTx4viO/r+FscV6bhGg3QZ+LXN85xzflpUN/yghxkav4OFQw
X-Gm-Gg: AZFdTZcBmyhWDKY3uDeiICLfmoAeXk/Dz5gSmXW3ZIdCUtnNnhNpbLnQoE0QXPtUjLX
	UUUj4OzBfxAesWSFGzMuzfQW1A0bXf821xQtBHkSFSdB5jKgJB9TLK4EZATNERO2XBqxp9o/hLb
	KRfLbwHY/WgST75W23SasbzDRUlEKhVbtO/v8JcW31CJ+MHK99vKNEBCN5upEnhQZczsehzEpcl
	CcVXdcb1rEBquyRi8XsQ5UGV8QKyR1epCDWqHbq02YfXaQS4qoeFEkQIO+WnSfZsnxeQ/TkTMRt
	DPhuTwUVEwBr4oPi/Zvj0W46h9jzUcaJe3L3r6tnuZJFLv3UvQ8X6+gSwNmu/tyc18fCmZHfp54
	12jQvu0utUZYHxfPkIuEcvsuiGLsEUKi7Gt4XWmH1BnC+RkN08A18eZeckdRpuK4J0MTzekHOfr
	R9JEdxtWXntzWMivyxzkO06F4sD6aS9YDcR4/ymey8MQJUeaFGsuzjfV/ickXy3s+Ih8DXJyJ6O
	8Fs+eron+c/pr5CXthNM8u1YX0ymL2nFHj+NVvdge09c2iZmo5CB97FG77J1X1DHniU9xhImHA9
	Lv22wnuSl5F/8YwmJhhHBEhrnEh+GmkWNe8huFHqwjbnWYC+ue/DyVfUlzQQQboHviQCQDkDw+U
	eMTgZqvlfgWVXKq1gya2Z8st0kKoYYBZZ03P5hz9o7ErTR1Xf22GOFWTji1y2Rg9MTGXycoxxQU
	rAZ0JacmaEYz69AZw8eTSVUrPwdiThwUilnsHnJrIWCAnyvje2WohV/t8NYXC1W5Wm2QXRibPZB
	xk=
X-Received: by 2002:a05:6830:640d:b0:824:e29:e00e with SMTP id 46e09a7af769-86684024995mr3438306a34.20.1797996743830;
        Tue, 22 Dec 2026 19:32:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:55 -0700
Subject: [PATCH v19 13/26] serial: 8250_omap: serialize RX DMA completion
 and runtime PM recovery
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-13-40097e38d7bc@gmail.com>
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

When runtime suspend flushes RX concurrently with the DMA callback,
both can account the same transfer and insert its bytes into the flip
buffer because runtime suspend relied on a private RX DMA lock that
the callback no longer takes. In addition, synchronous runtime resume
under port.lock deadlocks against runtime suspend, and an unmasked
level IRQ on a suspended UART can livelock on PREEMPT_RT.

Fence suspended register accesses under port.lock with rpm_suspended
across 8250_port (including tx_empty, get_mctrl, break_ctl and
em485_config), 8250_core (including overrun backoff work) and OMAP
(including omap8250_rs485_config), deferring TX and modem updates to
resume via rpm_tx_pending and UPF_RPM_MCTRL and taking the TX PM
reference with pm_runtime_get_noresume() under port.lock.

Serialize OMAP RX DMA submission, completion and flushes under
port.lock, remove the redundant RX DMA lock, trylock port.lock during
runtime suspend with bounded autosuspend retry backoff, mask the level
IRQ while fenced and resume in the IRQ thread before unmasking.
Recover from timed-out soft resets and sticky runtime PM errors via
delayed work, honor rx_stopped, rx_throttled, overrun backoff and
half-duplex RS-485 on RX restarts, and roll back failed forced or
system suspend cleanly.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Peter Ujfalusi <peter.ujfalusi@ti.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |   4 +-
 drivers/tty/serial/8250/8250_core.c |   9 +-
 drivers/tty/serial/8250/8250_omap.c | 647 +++++++++++++++++++++++++++---------
 drivers/tty/serial/8250/8250_port.c |  47 ++-
 include/linux/serial_8250.h         |   2 +
 5 files changed, 532 insertions(+), 177 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index b24da2dae5b6..85bf206a8976 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -239,7 +239,9 @@ static inline void serial8250_mask_rx(struct uart_8250_port *up)
 	lockdep_assert_held_once(&up->port.lock);
 
 	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-	serial_out(up, UART_IER, up->ier);
+	/* OMAP restores the shadow under this lock before allowing access. */
+	if (!up->rpm_suspended)
+		serial_out(up, UART_IER, up->ier);
 }
 
 static inline u32 serial_dl_read(struct uart_8250_port *up)
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index e7e9a585dea6..749b74ab0869 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -856,8 +856,9 @@ static void serial_8250_overrun_backoff_work(struct work_struct *work)
 	if ((up->port.flags & UPF_DEAD) || !up->port.state || serial8250_rx_blocked(up))
 		return;
 	up->ier |= UART_IER_RLSI | UART_IER_RDI;
+	/* OMAP also replays the shadow on a subsequent successful resume. */
 	err = PM_RUNTIME_ACQUIRE_ERR(&pm);
-	if (err == -EAGAIN || err == -EBUSY || err == -EACCES) {
+	if (!up->rpm_suspended && (err == -EAGAIN || err == -EBUSY || err == -EACCES)) {
 		/* A failed parent resume can keep returning -EBUSY. */
 		unsigned int delay = up->overrun_retry_ms ?: 100;
 
@@ -866,7 +867,7 @@ static void serial_8250_overrun_backoff_work(struct work_struct *work)
 		return;
 	}
 	up->overrun_retry_ms = 0;
-	if (err)
+	if (err || up->rpm_suspended)
 		return;
 	serial_out(up, UART_IER, up->ier);
 }
@@ -894,6 +895,8 @@ static void serial8250_reset_slot(struct uart_8250_port *uart)
 	uart->tx_shutdown = false;
 	uart->rx_throttled = false;
 	uart->rx_stopped = true;
+	uart->rpm_suspended = false;
+	uart->rpm_tx_pending = false;
 	uart->port.console_pm_off = false;
 	uart->port.serial_in = NULL;
 	uart->port.serial_out = NULL;
@@ -963,6 +966,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->tx_shutdown	= false;
 	uart->console_suspending = false;
 	uart->port.throttle	= up->port.throttle;
+	uart->rpm_suspended	= false;
+	uart->rpm_tx_pending	= false;
 	uart->rx_throttled	= false;
 	uart->rx_stopped	= true;
 	uart->port.unthrottle	= up->port.unthrottle;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 0dacc039d2bb..bb5dbad7901f 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -8,7 +8,6 @@
  *
  */
 
-#include <linux/atomic.h>
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/err.h>
@@ -19,10 +18,12 @@
 #include <linux/tty_flip.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/of.h>
 #include <linux/of_irq.h>
 #include <linux/delay.h>
 #include <linux/pm_runtime.h>
+#include <linux/iopoll.h>
 #include <linux/console.h>
 #include <linux/pm_qos.h>
 #include <linux/pm_wakeirq.h>
@@ -139,17 +140,25 @@ struct omap8250_priv {
 
 	u8 tx_trigger;
 	u8 rx_trigger;
-	atomic_t active;
+	/* Resume failed with an interrupt pending. Protected by port.lock. */
+	bool irq_masked;
+	bool irq_shutdown;
+	bool mctrl_pending;
+	unsigned int pending_mctrl;
+	unsigned int suspend_retry_ms;
+	bool reset_pending;
+	bool resume_after_reset;
 	bool is_suspending;
 	int wakeirq;
 	u32 latency;
 	u32 calc_latency;
 	struct pm_qos_request pm_qos_request;
 	struct work_struct qos_work;
+	struct delayed_work suspend_retry_work;
+	struct delayed_work irq_resume_work;
+	struct delayed_work reset_work;
 	struct uart_8250_dma omap8250_dma;
-	spinlock_t rx_dma_lock;
 	bool rx_dma_broken;
-	bool throttled;
 
 	struct pinctrl *pinctrl;
 	struct pinctrl_state *pinctrl_wakeup;
@@ -207,16 +216,17 @@ static void __omap8250_set_mctrl(struct uart_port *port, unsigned int mctrl)
 
 static void omap8250_set_mctrl(struct uart_port *port, unsigned int mctrl)
 {
-	int err;
+	struct omap8250_priv *priv = port->private_data;
 
-	err = pm_runtime_resume_and_get(port->dev);
-	if (err)
+	/* Resume itself takes port.lock. Atomic callers can only request it. */
+	lockdep_assert_held_once(&port->lock);
+	if (up_to_u8250p(port)->rpm_suspended) {
+		priv->pending_mctrl = mctrl;
+		priv->mctrl_pending = true;
+		pm_request_resume(port->dev);
 		return;
-
+	}
 	__omap8250_set_mctrl(port, mctrl);
-
-	pm_runtime_mark_last_busy(port->dev);
-	pm_runtime_put_autosuspend(port->dev);
 }
 
 /*
@@ -501,7 +511,9 @@ static void omap_8250_set_termios_atomic(struct uart_port *port, struct ktermios
 			priv->efr |= OMAP_UART_SW_TX;
 		}
 	}
-	omap8250_restore_regs(up);
+	/* A failed reset leaves only the software configuration accessible. */
+	if (!up->rpm_suspended)
+		omap8250_restore_regs(up);
 }
 
 /*
@@ -546,12 +558,16 @@ static void omap_8250_pm(struct uart_port *port, unsigned int state,
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irq)(port);
 
+	up->ier = state ? UART_IERX_SLEEP : 0;
+	if (up->rpm_suspended)
+		return;
+
 	serial_out(up, UART_LCR, UART_LCR_CONF_MODE_B);
 	efr = serial_in(up, UART_EFR);
 	serial_out(up, UART_EFR, efr | UART_EFR_ECB);
 	serial_out(up, UART_LCR, 0);
 
-	serial_out(up, UART_IER, (state != 0) ? UART_IERX_SLEEP : 0);
+	serial_out(up, UART_IER, up->ier);
 	serial_out(up, UART_LCR, UART_LCR_CONF_MODE_B);
 	serial_out(up, UART_EFR, efr);
 	serial_out(up, UART_LCR, 0);
@@ -630,104 +646,227 @@ static void omap8250_uart_qos_work(struct work_struct *work)
 	cpu_latency_qos_update_request(&priv->pm_qos_request, priv->latency);
 }
 
+static void omap8250_recover_reset(struct work_struct *work);
+
+static void omap8250_retry_autosuspend(struct work_struct *work)
+{
+	struct omap8250_priv *priv;
+
+	priv = container_of(to_delayed_work(work), struct omap8250_priv, suspend_retry_work);
+	/* Retrying a contended suspend is not new device activity. */
+	__pm_runtime_suspend(priv->uport->port.dev, RPM_AUTO);
+}
+
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_dma_handle_irq(struct uart_port *port);
 #endif
 
-static irqreturn_t omap8250_irq(int irq, void *dev_id)
+static void omap8250_rx_timeout_quirk(struct uart_8250_port *up, u8 iir)
+{
+	struct omap8250_priv *priv = up->port.private_data;
+	unsigned char efr2, timeout_h, timeout_l;
+
+	/*
+	 * On K3 a timeout can remain asserted after the FIFO drains.
+	 * See erratum i2310 in https://www.ti.com/lit/pdf/sprz536.
+	 */
+	if (!(priv->habit & UART_RX_TIMEOUT_QUIRK) ||
+	    (iir & UART_IIR_RX_TIMEOUT) != UART_IIR_RX_TIMEOUT ||
+	    serial_in(up, UART_OMAP_RX_LVL))
+		return;
+
+	efr2 = serial_in(up, UART_OMAP_EFR2);
+	timeout_h = serial_in(up, UART_OMAP_TO_H);
+	timeout_l = serial_in(up, UART_OMAP_TO_L);
+	serial_out(up, UART_OMAP_TO_H, 0xFF);
+	serial_out(up, UART_OMAP_TO_L, 0xFF);
+	serial_out(up, UART_OMAP_EFR2, UART_OMAP_EFR2_TIMEOUT_BEHAVE);
+	serial_in(up, UART_IIR);
+	serial_out(up, UART_OMAP_EFR2, efr2);
+	serial_out(up, UART_OMAP_TO_H, timeout_h);
+	serial_out(up, UART_OMAP_TO_L, timeout_l);
+}
+
+static int omap8250_handle_irq(struct omap8250_priv *priv)
 {
-	struct omap8250_priv *priv = dev_id;
 	struct uart_8250_port *up = priv->uport;
 	struct uart_port *port = &up->port;
 	unsigned int iir, lsr;
-	int ret;
-
-	pm_runtime_get_noresume(port->dev);
 
-	/* Shallow idle state wake-up to an IO interrupt? */
-	if (atomic_add_unless(&priv->active, 1, 1)) {
-		priv->latency = priv->calc_latency;
-		schedule_work(&priv->qos_work);
-	}
+	guard(uart_port_lock_check_sysrq_irqsave)(port);
+	if (up->rpm_suspended)
+		return -EAGAIN;
 
 #ifdef CONFIG_SERIAL_8250_DMA
-	if (up->dma) {
-		ret = omap_8250_dma_handle_irq(port);
-		pm_runtime_mark_last_busy(port->dev);
-		pm_runtime_put(port->dev);
-		return IRQ_RETVAL(ret);
-	}
+	if (up->dma)
+		return omap_8250_dma_handle_irq(port);
 #endif
 
 	lsr = serial_port_in(port, UART_LSR);
 	iir = serial_port_in(port, UART_IIR);
-	ret = serial8250_handle_irq(port, iir);
-
-	/*
-	 * On K3 SoCs, it is observed that RX TIMEOUT is signalled after
-	 * FIFO has been drained or erroneously.
-	 * So apply solution of Errata i2310 as mentioned in
-	 * https://www.ti.com/lit/pdf/sprz536
-	 */
-	if (priv->habit & UART_RX_TIMEOUT_QUIRK &&
-	    (iir & UART_IIR_RX_TIMEOUT) == UART_IIR_RX_TIMEOUT &&
-	    serial_port_in(port, UART_OMAP_RX_LVL) == 0) {
-		unsigned char efr2, timeout_h, timeout_l;
-
-		efr2 = serial_in(up, UART_OMAP_EFR2);
-		timeout_h = serial_in(up, UART_OMAP_TO_H);
-		timeout_l = serial_in(up, UART_OMAP_TO_L);
-		serial_out(up, UART_OMAP_TO_H, 0xFF);
-		serial_out(up, UART_OMAP_TO_L, 0xFF);
-		serial_out(up, UART_OMAP_EFR2, UART_OMAP_EFR2_TIMEOUT_BEHAVE);
-		serial_in(up, UART_IIR);
-		serial_out(up, UART_OMAP_EFR2, efr2);
-		serial_out(up, UART_OMAP_TO_H, timeout_h);
-		serial_out(up, UART_OMAP_TO_L, timeout_l);
+	if (!(iir & UART_IIR_NO_INT)) {
+		serial8250_handle_irq_locked(port, iir);
+		omap8250_rx_timeout_quirk(up, iir);
 	}
 
 	/* Stop processing interrupts on input overrun */
 	if ((lsr & UART_LSR_OE) && up->overrun_backoff_time_ms > 0) {
 		unsigned long delay;
 
-		/* Synchronize UART_IER access against the console. */
-		uart_port_lock(port);
 		up->ier = serial_port_in(port, UART_IER);
 		if (up->ier & (UART_IER_RLSI | UART_IER_RDI)) {
-			serial8250_mask_rx(up);
-		} else {
-			/* Keep restarting the timer until
-			 * the input overrun subsides.
-			 */
-			cancel_delayed_work(&up->overrun_backoff);
+			up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
+			serial_out(up, UART_IER, up->ier);
 		}
-		uart_port_unlock(port);
 
 		delay = msecs_to_jiffies(up->overrun_backoff_time_ms);
-		schedule_delayed_work(&up->overrun_backoff, delay);
+		mod_delayed_work(system_wq, &up->overrun_backoff, delay);
 	}
 
-	pm_runtime_mark_last_busy(port->dev);
-	pm_runtime_put(port->dev);
+	return !(iir & UART_IIR_NO_INT);
+}
 
+static irqreturn_t omap8250_irq(int irq, void *dev_id)
+{
+	struct omap8250_priv *priv = dev_id;
+	struct device *dev = priv->uport->port.dev;
+	int ret;
+
+	pm_runtime_get_noresume(dev);
+	ret = omap8250_handle_irq(priv);
+	if (ret == -EAGAIN) {
+		/* A level interrupt must not starve the thread that resumes us. */
+		disable_irq_nosync(irq);
+		pm_runtime_put_noidle(dev);
+		return IRQ_WAKE_THREAD;
+	}
+	pm_runtime_mark_last_busy(dev);
+	pm_runtime_put(dev);
 	return IRQ_RETVAL(ret);
 }
 
+static bool omap8250_take_irq_unmask_locked(struct omap8250_priv *priv,
+					    bool ignore_shutdown)
+{
+	lockdep_assert_held_once(&priv->uport->port.lock);
+
+	if (!priv->irq_masked || (!ignore_shutdown && priv->irq_shutdown))
+		return false;
+	priv->irq_masked = false;
+	return true;
+}
+
+static void omap8250_retry_irq_resume(struct work_struct *work)
+{
+	struct omap8250_priv *priv = container_of(to_delayed_work(work),
+					    struct omap8250_priv, irq_resume_work);
+	struct uart_8250_port *up = priv->uport;
+	struct device *dev = up->port.dev;
+	bool unmask, suspended;
+
+	if (pm_runtime_resume_and_get(dev)) {
+		guard(uart_port_lock_irqsave)(&up->port);
+		if (!priv->irq_shutdown)
+			mod_delayed_work(system_freezable_wq, &priv->irq_resume_work,
+					 msecs_to_jiffies(100));
+		return;
+	}
+	scoped_guard(uart_port_lock_irqsave, &up->port) {
+		suspended = up->rpm_suspended;
+		if (suspended) {
+			unmask = false;
+			if (!priv->irq_shutdown)
+				mod_delayed_work(system_freezable_wq, &priv->irq_resume_work,
+						 msecs_to_jiffies(100));
+		} else {
+			unmask = omap8250_take_irq_unmask_locked(priv, false);
+		}
+	}
+	if (suspended) {
+		pm_runtime_put_noidle(dev);
+		return;
+	}
+	if (unmask)
+		enable_irq(up->port.irq);
+	pm_runtime_mark_last_busy(dev);
+	pm_runtime_put_autosuspend(dev);
+}
+
+static irqreturn_t omap8250_irq_thread(int irq, void *dev_id)
+{
+	struct omap8250_priv *priv = dev_id;
+	struct uart_8250_port *up = priv->uport;
+	struct device *dev = up->port.dev;
+	int ret;
+
+	/* With zero autosuspend delay a retrigger alone need never make progress. */
+	ret = pm_runtime_resume_and_get(dev);
+	if (!ret) {
+		if (omap8250_handle_irq(priv) != -EAGAIN) {
+			enable_irq(irq);
+			pm_runtime_put_autosuspend(dev);
+			return IRQ_HANDLED;
+		}
+		pm_runtime_put_noidle(dev);
+	}
+
+	scoped_guard(uart_port_lock_irqsave, &up->port) {
+		if (up->rpm_suspended) {
+			/* No further UART IRQ can initiate resume while it is masked. */
+			priv->irq_masked = true;
+			if (!priv->irq_shutdown)
+				mod_delayed_work(system_freezable_wq, &priv->irq_resume_work,
+					 msecs_to_jiffies(100));
+			return IRQ_HANDLED;
+		}
+	}
+	enable_irq(irq);
+	return IRQ_HANDLED;
+}
+
+static bool omap_8250_rx_blocked(struct uart_8250_port *p)
+{
+	return serial8250_rx_blocked(p);
+}
+
+static void omap_8250_enable_rx(struct uart_8250_port *up)
+{
+	u8 mask = UART_IER_RLSI | UART_IER_RDI;
+
+	lockdep_assert_held_once(&up->port.lock);
+	if ((up->ier & mask) == mask || omap_8250_rx_blocked(up))
+		return;
+
+	up->ier |= mask;
+	/* Unthrottle can race a failed reset. Resume replays the shadow. */
+	if (!up->rpm_suspended)
+		serial_out(up, UART_IER, up->ier);
+}
+
 static int omap_8250_startup(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct omap8250_priv *priv = port->private_data;
 	struct uart_8250_dma *dma = &priv->omap8250_dma;
+	struct tty_struct *tty;
 	int ret;
 
 	/* ISR and runtime PM need the uport; probe sets it only after registration */
 	priv->uport = up;
+	scoped_guard(uart_port_lock_irqsave, port)
+		priv->irq_shutdown = false;
 
 #ifdef CONFIG_PM
 	up->capabilities |= UART_CAP_RPM;
 #endif
 
-	guard(serial8250_rpm)(up);
+	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(port->dev, pm);
+
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
+	if (up->rpm_suspended)
+		return -EIO;
 
 	serial_out(up, UART_FCR, UART_FCR_CLEAR_RCVR | UART_FCR_CLEAR_XMIT);
 
@@ -749,11 +888,25 @@ static int omap_8250_startup(struct uart_port *port)
 		up->dma = NULL;
 	}
 
-	/* Synchronize UART_IER access against the console. */
+	/* Make an in-flight unthrottle visible before sampling the tty flag. */
+	scoped_guard(uart_port_lock_irq, port)
+		if (up->rx_throttled)
+			port->status |= UPSTAT_SYNC_FIFO;
+
+	/* Hangup can clear TTY_THROTTLED without calling unthrottle(). */
+	tty = tty_port_tty_get(&port->state->port);
 	scoped_guard(uart_port_lock_irq, port) {
-		up->ier = UART_IER_RLSI | UART_IER_RDI;
+		up->rx_stopped = false;
+		/* Console termios may temporarily clear the automatic flow flags. */
+		up->rx_throttled = tty && tty_throttled(tty) && up->rx_throttled;
+		if (up->rx_throttled)
+			port->status |= UPSTAT_SYNC_FIFO;
+		else
+			port->status &= ~UPSTAT_SYNC_FIFO;
+		up->ier = omap_8250_rx_blocked(up) ? 0 : UART_IER_RLSI | UART_IER_RDI;
 		serial_out(up, UART_IER, up->ier);
 	}
+	tty_kref_put(tty);
 
 	/* Enable module level wake up */
 	priv->wer = OMAP_UART_WER_MOD_WKUP;
@@ -776,17 +929,19 @@ static void omap_8250_shutdown(struct uart_port *port)
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct omap8250_priv *priv = port->private_data;
 	bool keep_rx = serial8250_keep_rx(port);
+	bool accessible;
+	bool unmask;
 
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
 
-	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
-
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
+		/* Always tear down the IRQ and DMA, even if resume failed. */
+		accessible = !up->rpm_suspended;
+		if (!accessible)
+			keep_rx = false;
 		if (up->dma) {
 			/* Prevent a completion from rearming RX after the flush. */
 			up->dma->shutting_down = true;
@@ -797,18 +952,36 @@ static void omap_8250_shutdown(struct uart_port *port)
 				up->dma->rx_running = 0;
 		}
 		up->ier = 0;
-		serial_out(up, UART_IER, 0);
+		priv->irq_shutdown = true;
+		port->status &= ~UPSTAT_SYNC_FIFO;
+		if (accessible) {
+			serial_out(up, UART_OMAP_WER, 0);
+			if (priv->habit & UART_HAS_EFR2)
+				serial_out(up, UART_OMAP_EFR2, 0x0);
+			serial_out(up, UART_IER, 0);
+		} else {
+			up->lcr &= ~UART_LCR_SBC;
+		}
 	}
 
+	/* Stop retries before synchronizing the IRQ; neither path can rearm it. */
+	cancel_delayed_work_sync(&priv->irq_resume_work);
 	disable_irq(port->irq);
+	scoped_guard(uart_port_lock_irqsave, port)
+		unmask = omap8250_take_irq_unmask_locked(priv, true);
+	/* Balance the top half's disable while retaining shutdown's disable. */
+	if (unmask)
+		enable_irq(port->irq);
 
 	/* Discarding RX bypasses the normal end-of-transfer unmask. */
-	if (priv->habit & UART_HAS_RHR_IT_DIS)
+	if (accessible && (priv->habit & UART_HAS_RHR_IT_DIS))
 		serial_out(up, UART_OMAP_IER2, serial_in(up, UART_OMAP_IER2) &
 			   ~UART_OMAP_IER2_RHR_IT_DIS);
 
 	serial8250_release_dma(up);
 	up->dma = NULL;
+	if (!accessible)
+		return;
 
 	serial8250_em485_finish_shutdown(up);
 
@@ -821,30 +994,33 @@ static void omap_8250_shutdown(struct uart_port *port)
 
 static void omap_8250_throttle(struct uart_port *port)
 {
-	struct omap8250_priv *priv = port->private_data;
 	struct uart_8250_port *up = up_to_u8250p(port);
 
 	guard(serial8250_rpm)(up);
 	guard(uart_port_lock_irqsave)(port);
 
+	/* Pair unthrottle even if the flow control mode changes meanwhile. */
+	port->status |= UPSTAT_SYNC_FIFO;
+	up->rx_throttled = true;
 	serial8250_mask_rx(up);
-	priv->throttled = true;
 }
 
 static void omap_8250_unthrottle(struct uart_port *port)
 {
-	struct omap8250_priv *priv = port->private_data;
 	struct uart_8250_port *up = up_to_u8250p(port);
 
 	guard(serial8250_rpm)(up);
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(port);
 
-	priv->throttled = false;
-	if (up->dma)
+	port->status &= ~UPSTAT_SYNC_FIFO;
+	up->rx_throttled = false;
+	if (omap_8250_rx_blocked(up))
+		return;
+	/* rx_dma() may mask RX again to wait for a pending completion. */
+	omap_8250_enable_rx(up);
+	if (up->dma && !up->rpm_suspended)
 		up->dma->rx_dma(up);
-	up->ier |= UART_IER_RLSI | UART_IER_RDI;
-	serial_out(up, UART_IER, up->ier);
 }
 
 static int omap8250_rs485_config(struct uart_port *port,
@@ -857,6 +1033,9 @@ static int omap8250_rs485_config(struct uart_port *port,
 	u32 fixed_delay_rts_after_send = 0;
 	unsigned int baud;
 
+	if (up->rpm_suspended)
+		return -EIO;
+
 	/*
 	 * There is a fixed delay of 3 bit clock cycles after the TX shift
 	 * register is going empty to allow time for the stop bit to transition
@@ -918,7 +1097,6 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -931,6 +1109,8 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -986,7 +1166,7 @@ static void __dma_rx_complete(void *param)
 
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down)
+	if (dma->shutting_down || !dma->rx_running)
 		return;
 
 	/*
@@ -998,11 +1178,7 @@ static void __dma_rx_complete(void *param)
 		return;
 
 	__dma_rx_do_complete(p);
-	if (priv->throttled)
-		return;
-
-	p->ier |= UART_IER_RLSI | UART_IER_RDI;
-	serial_out(p, UART_IER, p->ier);
+	omap_8250_enable_rx(p);
 	if (!(priv->habit & UART_HAS_EFR2))
 		omap_8250_rx_dma(p);
 }
@@ -1012,15 +1188,12 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 	struct omap8250_priv	*priv = p->port.private_data;
 	struct uart_8250_dma	*dma = p->dma;
 	struct dma_tx_state     state;
-	unsigned long		flags;
 	int ret;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
+	lockdep_assert_held_once(&p->port.lock);
 
-	if (!dma->rx_running) {
-		spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
+	if (!dma->rx_running)
 		return;
-	}
 
 	ret = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	if (ret == DMA_IN_PROGRESS) {
@@ -1029,29 +1202,26 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 			priv->rx_dma_broken = true;
 	}
 	__dma_rx_do_complete(p);
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
+	if (!(priv->habit & UART_HAS_EFR2))
+		omap_8250_enable_rx(p);
 }
 
 static int omap_8250_rx_dma(struct uart_8250_port *p)
 {
 	struct omap8250_priv		*priv = p->port.private_data;
 	struct uart_8250_dma            *dma = p->dma;
-	int				err = 0;
 	struct dma_async_tx_descriptor  *desc;
-	unsigned long			flags;
 	u32				reg;
 
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
-	if (dma->shutting_down)
+	if (omap_8250_rx_blocked(p))
 		return 0;
 
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
-
 	if (dma->rx_running) {
 		enum dma_status state;
 
@@ -1064,16 +1234,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 			p->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
 			serial_out(p, UART_IER, p->ier);
 		}
-		goto out;
+		return 0;
 	}
 
 	desc = dmaengine_prep_slave_single(dma->rxchan, dma->rx_addr,
 					   dma->rx_size, DMA_DEV_TO_MEM,
 					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
-	if (!desc) {
-		err = -EBUSY;
-		goto out;
-	}
+	if (!desc)
+		return -EBUSY;
 
 	dma->rx_running = 1;
 	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
@@ -1092,9 +1260,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	}
 
 	dma_async_issue_pending(dma->rxchan);
-out:
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
-	return err;
+	return 0;
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
@@ -1265,8 +1431,7 @@ static void am654_8250_handle_rx_dma(struct uart_8250_port *up, u8 iir,
 		omap_8250_rx_dma_flush(up);
 		serial_in(up, UART_IIR);
 		serial_out(up, UART_OMAP_EFR2, 0x0);
-		up->ier |= UART_IER_RLSI | UART_IER_RDI;
-		serial_out(up, UART_IER, up->ier);
+		omap_8250_enable_rx(up);
 	} else {
 		am654_8250_handle_uart_errors(up, iir, status);
 	}
@@ -1289,7 +1454,7 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 		return IRQ_HANDLED;
 	}
 
-	uart_port_lock(port);
+	lockdep_assert_held_once(&port->lock);
 
 	status = serial_port_in(port, UART_LSR);
 
@@ -1318,8 +1483,6 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 		}
 	}
 
-	uart_unlock_and_check_sysrq(port);
-
 	return 1;
 }
 
@@ -1448,6 +1611,7 @@ static int omap8250_probe(struct platform_device *pdev)
 	 * interrupt in the TX path.
 	 */
 	up.capabilities |= UART_CAP_RPM;
+	up.port.flags |= UPF_RPM_MCTRL;
 #endif
 	up.port.set_termios = omap_8250_set_termios;
 	up.port.set_mctrl = omap8250_set_mctrl;
@@ -1503,8 +1667,9 @@ static int omap8250_probe(struct platform_device *pdev)
 	priv->calc_latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	cpu_latency_qos_add_request(&priv->pm_qos_request, priv->latency);
 	INIT_WORK(&priv->qos_work, omap8250_uart_qos_work);
-
-	spin_lock_init(&priv->rx_dma_lock);
+	INIT_DELAYED_WORK(&priv->suspend_retry_work, omap8250_retry_autosuspend);
+	INIT_DELAYED_WORK(&priv->irq_resume_work, omap8250_retry_irq_resume);
+	INIT_DELAYED_WORK(&priv->reset_work, omap8250_recover_reset);
 
 	platform_set_drvdata(pdev, priv);
 
@@ -1525,7 +1690,9 @@ static int omap8250_probe(struct platform_device *pdev)
 	if (!of_get_available_child_count(pdev->dev.of_node))
 		pm_runtime_set_autosuspend_delay(&pdev->dev, -1);
 
-	pm_runtime_get_sync(&pdev->dev);
+	ret = pm_runtime_get_sync(&pdev->dev);
+	if (ret < 0)
+		goto err;
 
 	omap_serial_fill_features_erratas(&up, priv);
 	up.port.handle_irq = omap8250_no_handle_irq;
@@ -1567,8 +1734,8 @@ static int omap8250_probe(struct platform_device *pdev)
 #endif
 
 	irq_set_status_flags(up.port.irq, IRQ_NOAUTOEN);
-	ret = devm_request_irq(&pdev->dev, up.port.irq, omap8250_irq, 0,
-			       dev_name(&pdev->dev), priv);
+	ret = devm_request_threaded_irq(&pdev->dev, up.port.irq, omap8250_irq,
+					omap8250_irq_thread, 0, dev_name(&pdev->dev), priv);
 	if (ret < 0)
 		goto err;
 
@@ -1596,11 +1763,15 @@ static int omap8250_probe(struct platform_device *pdev)
 
 	return 0;
 err:
+	disable_delayed_work_sync(&priv->suspend_retry_work);
+	disable_delayed_work_sync(&priv->irq_resume_work);
+	disable_delayed_work_sync(&priv->reset_work);
 	dev_pm_clear_wake_irq(&pdev->dev);
 	pm_runtime_put_sync(&pdev->dev);
-	flush_work(&priv->qos_work);
 	pm_runtime_disable(&pdev->dev);
+	flush_work(&priv->qos_work);
 	cpu_latency_qos_remove_request(&priv->pm_qos_request);
+	device_init_wakeup(&pdev->dev, false);
 	return ret;
 }
 
@@ -1609,6 +1780,11 @@ static void omap8250_remove(struct platform_device *pdev)
 	struct omap8250_priv *priv = platform_get_drvdata(pdev);
 	int err;
 
+	disable_delayed_work_sync(&priv->suspend_retry_work);
+	disable_delayed_work_sync(&priv->irq_resume_work);
+	disable_delayed_work_sync(&priv->reset_work);
+	if (priv->resume_after_reset)
+		pm_runtime_put_noidle(&pdev->dev);
 	err = pm_runtime_resume_and_get(&pdev->dev);
 	if (err)
 		dev_err(&pdev->dev, "Failed to resume hardware\n");
@@ -1616,11 +1792,12 @@ static void omap8250_remove(struct platform_device *pdev)
 	serial8250_unregister_port(priv->uport);
 	priv->uport = NULL;
 	dev_pm_clear_wake_irq(&pdev->dev);
-	pm_runtime_put_sync(&pdev->dev);
-	flush_work(&priv->qos_work);
+	if (!err)
+		pm_runtime_put_sync(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
+	flush_work(&priv->qos_work);
 	cpu_latency_qos_remove_request(&priv->pm_qos_request);
-	device_set_wakeup_capable(&pdev->dev, false);
+	device_init_wakeup(&pdev->dev, false);
 }
 
 static int omap8250_prepare(struct device *dev)
@@ -1642,31 +1819,54 @@ static void omap8250_complete(struct device *dev)
 	priv->is_suspending = false;
 }
 
+static int omap8250_runtime_resume(struct device *dev);
+
 static int omap8250_suspend(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
-	int err = 0;
+	u8 wer;
+	int err;
+
+	if (READ_ONCE(priv->resume_after_reset))
+		return -EBUSY;
+
+	err = pm_runtime_resume_and_get(dev);
+	if (err)
+		return err;
 
 	err = omap8250_select_wakeup_pinctrl(dev, priv);
 	if (err) {
 		dev_err(dev, "Failed to select wakeup pinctrl, aborting suspend %pe\n",
 			ERR_PTR(err));
-		return err;
+		goto put;
 	}
 
 	serial8250_suspend_port(up);
 
-	err = pm_runtime_resume_and_get(dev);
-	if (err)
-		return err;
+	wer = priv->wer;
 	if (!device_may_wakeup(dev))
 		priv->wer = 0;
 	serial_out(up, UART_OMAP_WER, priv->wer);
 	if (uart_console(&up->port) && console_suspend_enabled)
 		err = pm_runtime_force_suspend(dev);
 	flush_work(&priv->qos_work);
+	if (!err)
+		return 0;
 
+	/* The PM core won't call ->resume() on the failing device. */
+	priv->wer = wer;
+	pinctrl_select_default_state(dev);
+	if (priv->reset_pending) {
+		/* Transfer the suspend reference to the worker until RESETDONE. */
+		WRITE_ONCE(priv->resume_after_reset, true);
+		mod_delayed_work(system_freezable_wq, &priv->reset_work, 0);
+		return err;
+	}
+	serial_out(up, UART_OMAP_WER, wer);
+	serial8250_resume_port(up);
+put:
+	pm_runtime_put_autosuspend(dev);
 	return err;
 }
 
@@ -1674,27 +1874,28 @@ static int omap8250_resume(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
-	int err;
+	int err, ret;
 
 	err = pinctrl_select_default_state(dev);
-	if (err) {
+	if (err)
 		dev_err(dev, "Failed to select default pinctrl state on resume: %pe\n",
 			ERR_PTR(err));
-		return err;
-	}
 
 	if (uart_console(&up->port) && console_suspend_enabled) {
-		err = pm_runtime_force_resume(dev);
-		if (err)
-			return err;
+		ret = pm_runtime_force_resume(dev);
+		if (ret) {
+			err = ret;
+			goto put;
+		}
 	}
 
 	serial8250_resume_port(up);
+put:
 	/* Paired with pm_runtime_resume_and_get() in omap8250_suspend() */
 	pm_runtime_mark_last_busy(dev);
 	pm_runtime_put_autosuspend(dev);
 
-	return 0;
+	return err;
 }
 
 static int omap8250_lost_context(struct uart_8250_port *up)
@@ -1717,13 +1918,24 @@ static void uart_write(struct omap8250_priv *priv, u32 reg, u32 val)
 	writel(val, priv->membase + (reg << OMAP_UART_REGSHIFT));
 }
 
+static int omap8250_wait_reset(struct omap8250_priv *priv)
+{
+	u32 syss;
+	int ret;
+
+	/* Normally takes 1 us. Include a final sample after the deadline. */
+	ret = read_poll_timeout_atomic(uart_read, syss, syss & OMAP_UART_SYSS_RESETDONE,
+				       1, 100, true, priv, UART_OMAP_SYSS);
+	if (!ret)
+		priv->reset_pending = false;
+	return ret;
+}
+
 /* TODO: in future, this should happen via API in drivers/reset/ */
 static int omap8250_soft_reset(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
-	int timeout = 100;
 	int sysc;
-	int syss;
 
 	/*
 	 * At least on omap4, unused uarts may not idle after reset without
@@ -1742,33 +1954,150 @@ static int omap8250_soft_reset(struct device *dev)
 
 	/* softreset the UART */
 	sysc |= OMAP_UART_SYSC_SOFTRESET;
+	priv->reset_pending = true;
 	uart_write(priv, UART_OMAP_SYSC, sysc);
+	return omap8250_wait_reset(priv);
+}
 
-	/* By experiments, 1us enough for reset complete on AM335x */
-	do {
-		udelay(1);
-		syss = uart_read(priv, UART_OMAP_SYSS);
-	} while (--timeout && !(syss & OMAP_UART_SYSS_RESETDONE));
+static void omap8250_irq_resume(struct omap8250_priv *priv, bool reset)
+{
+	struct uart_8250_port *up = priv->uport;
+	bool unmask;
 
-	if (!timeout) {
-		dev_err(dev, "timed out waiting for reset done\n");
-		return -ETIMEDOUT;
+	if (!up)
+		return;
+
+	scoped_guard(uart_port_lock_irqsave, &up->port) {
+		if (reset || omap8250_lost_context(up)) {
+			omap8250_restore_regs(up);
+			if (reset)
+				serial_out(up, UART_OMAP_WER, priv->wer);
+		}
+		if (priv->mctrl_pending) {
+			__omap8250_set_mctrl(&up->port, priv->pending_mctrl);
+			priv->mctrl_pending = false;
+		}
+		/* Publish register access in the same section as the last RX check. */
+		if (up->dma && up->dma->rxchan && !(priv->habit & UART_HAS_EFR2) &&
+		    !up->dma->rx_running)
+			omap_8250_rx_dma(up);
+
+		/* stop_rx() may have updated only the shadow, even if SCR survived. */
+		serial_out(up, UART_IER, up->ier);
+		up->rpm_suspended = false;
+		if (up->rpm_tx_pending) {
+			up->rpm_tx_pending = false;
+			if (!up->tx_shutdown && (up->port.x_char || !uart_tx_stopped(&up->port)))
+				up->port.ops->start_tx(&up->port);
+		}
+		unmask = omap8250_take_irq_unmask_locked(priv, false);
 	}
+	if (unmask)
+		enable_irq(up->port.irq);
+}
 
-	return 0;
+/*
+ * A failed runtime suspend leaves the device active but runtime_error
+ * prevents a subsequent get from calling ->runtime_resume(). Wait for
+ * that error to be published, then recover with the clocks still on.
+ */
+static void omap8250_recover_reset(struct work_struct *work)
+{
+	struct omap8250_priv *priv = container_of(to_delayed_work(work),
+						  struct omap8250_priv, reset_work);
+	struct uart_8250_port *up = priv->uport;
+	struct device *dev = up->port.dev;
+
+	/* Failed force_suspend leaves runtime PM active and re-enabled. */
+	if (READ_ONCE(priv->resume_after_reset)) {
+		if (omap8250_runtime_resume(dev)) {
+			queue_delayed_work(system_freezable_wq, &priv->reset_work, HZ);
+			return;
+		}
+		serial8250_resume_port(up);
+		WRITE_ONCE(priv->resume_after_reset, false);
+		pm_runtime_put_autosuspend(dev);
+		return;
+	}
+
+	pm_runtime_get_noresume(dev);
+	pm_runtime_barrier(dev);
+	guard(mutex)(&up->port.state->port.mutex);
+	if (!priv->reset_pending || !pm_runtime_enabled(dev))
+		goto put;
+
+	if (!(uart_read(priv, UART_OMAP_SYSS) & OMAP_UART_SYSS_RESETDONE)) {
+		queue_delayed_work(system_freezable_wq, &priv->reset_work, HZ);
+		goto put;
+	}
+
+	if (pm_runtime_set_active(dev)) {
+		dev_err(dev, "Failed to reactivate UART after reset\n");
+		queue_delayed_work(system_freezable_wq, &priv->reset_work, HZ);
+		goto put;
+	}
+	priv->reset_pending = false;
+	omap8250_irq_resume(priv, true);
+	pm_runtime_put_autosuspend(dev);
+	return;
+put:
+	pm_runtime_put_noidle(dev);
 }
 
 static int omap8250_runtime_suspend(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
+	bool flush_rx = up && up->dma && up->dma->rxchan;
+	unsigned long flags;
+	int ret = 0;
+
+	/* A port-lock holder may be waiting for this PM transition. */
+	if (up && !uart_port_trylock_irqsave(&up->port, &flags)) {
+		/* With zero autosuspend delay, -EBUSY alone does not arm a retry. */
+		if (pm_runtime_enabled(dev)) {
+			priv->suspend_retry_ms = clamp(priv->suspend_retry_ms * 2, 10U, 1000U);
+			queue_delayed_work(system_freezable_wq, &priv->suspend_retry_work,
+					   msecs_to_jiffies(priv->suspend_retry_ms));
+		}
+		return -EBUSY;
+	}
+	priv->suspend_retry_ms = 0;
 
-	if (priv->habit & UART_ERRATA_CLOCK_DISABLE) {
-		int ret;
+	/* TX can take a reference after the PM core committed to suspend. */
+	if (up && up->rpm_tx_active) {
+		uart_port_unlock_irqrestore(&up->port, flags);
+		return -EBUSY;
+	}
+
+	/* Never reset the UART while RX DMA may still own the FIFO. */
+	if (flush_rx && up->dma->rx_running) {
+		omap_8250_rx_dma_flush(up);
+		/* The flush consumed the completion that would unmask RX. */
+		if (priv->habit & UART_HAS_EFR2) {
+			serial_in(up, UART_IIR);
+			serial_out(up, UART_OMAP_EFR2, 0);
+			omap_8250_enable_rx(up);
+		}
+	}
+
+	/* Fence the IRQ before dropping the lock for the reset poll. */
+	if (up) {
+		up->rpm_suspended = true;
+		uart_port_unlock_irqrestore(&up->port, flags);
+	}
 
+	if (priv->habit & UART_ERRATA_CLOCK_DISABLE) {
 		ret = omap8250_soft_reset(dev);
-		if (ret)
+		if (ret) {
+			/* Leave IRQs, DMA and TX fenced until a successful restore. */
+			dev_err(dev, "timed out waiting for reset done\n");
+			/* Forced suspend queues rollback after restoring the pins. */
+			if (up && pm_runtime_enabled(dev))
+				queue_delayed_work(system_freezable_wq, &priv->reset_work,
+						   msecs_to_jiffies(10));
 			return ret;
+		}
 
 		if (up) {
 			/* Restore to UART mode after reset (for wakeup) */
@@ -1778,12 +2107,10 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-	if (up && up->dma && up->dma->rxchan)
-		omap_8250_rx_dma_flush(up);
 
+	cancel_delayed_work(&priv->suspend_retry_work);
 	priv->latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	schedule_work(&priv->qos_work);
-	atomic_set(&priv->active, 0);
 
 	return 0;
 }
@@ -1791,23 +2118,15 @@ static int omap8250_runtime_suspend(struct device *dev)
 static int omap8250_runtime_resume(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
-	struct uart_8250_port *up = priv->uport;
+	bool reset = priv->reset_pending;
 
-	/* Did the hardware wake to a device IO interrupt before a wakeirq? */
-	if (atomic_read(&priv->active))
-		return 0;
+	cancel_delayed_work(&priv->suspend_retry_work);
 
-	if (up && omap8250_lost_context(up)) {
-		guard(uart_port_lock_irq)(&up->port);
-		omap8250_restore_regs(up);
-	}
-
-	if (up && up->dma && up->dma->rxchan && !(priv->habit & UART_HAS_EFR2)) {
-		guard(uart_port_lock_irq)(&up->port);
-		omap_8250_rx_dma(up);
-	}
+	if (reset && !(uart_read(priv, UART_OMAP_SYSS) & OMAP_UART_SYSS_RESETDONE))
+		return -ETIMEDOUT;
+	priv->reset_pending = false;
+	omap8250_irq_resume(priv, reset);
 
-	atomic_set(&priv->active, 1);
 	priv->latency = priv->calc_latency;
 	schedule_work(&priv->qos_work);
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index a3fbdaab6025..5f3f2c8d3a92 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -624,6 +624,9 @@ int serial8250_em485_config(struct uart_port *port, struct ktermios *termios,
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 
+	if (up->rpm_suspended)
+		return -EIO;
+
 	/*
 	 * Both serial8250_em485_init() and serial8250_em485_destroy()
 	 * are idempotent.
@@ -654,8 +657,9 @@ static void serial8250_rpm_get_tx(struct uart_8250_port *p)
 	if (!(p->capabilities & UART_CAP_RPM) || p->rpm_tx_active)
 		return;
 
+	/* OMAP publishes register availability under this same lock. */
+	pm_runtime_get_noresume(p->port.dev);
 	p->rpm_tx_active = 1;
-	pm_runtime_get_sync(p->port.dev);
 }
 
 static void serial8250_rpm_put_tx(struct uart_8250_port *p)
@@ -1282,9 +1286,6 @@ static void serial8250_stop_rx(struct uart_port *port)
 
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
-
-	guard(serial8250_rpm)(up);
-
 	up->rx_stopped = true;
 	serial8250_mask_rx(up);
 }
@@ -1462,6 +1463,7 @@ static void serial8250_quiesce_tx(struct uart_8250_port *up)
 	lockdep_assert_held_once(&up->port.lock);
 
 	up->tx_shutdown = true;
+	up->rpm_tx_pending = false;
 	/* Mask level-triggered THRE interrupts while TX is blocked. */
 	serial8250_clear_THRI(up);
 	if (up->dma)
@@ -1472,7 +1474,15 @@ static void serial8250_stop_tx(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 
-	guard(serial8250_rpm)(up);
+	/* Runtime resume takes the port lock. Never wait for it here. */
+	if (up->rpm_suspended) {
+		up->ier &= ~UART_IER_THRI;
+		if (READ_ONCE(port->suspended))
+			serial8250_quiesce_tx(up);
+		else if (!port->x_char)
+			up->rpm_tx_pending = false;
+		return;
+	}
 	/* Suspend drops the port lock to drain TX before calling shutdown. */
 	if (READ_ONCE(port->suspended))
 		serial8250_quiesce_tx(up);
@@ -1588,6 +1598,11 @@ static void serial8250_start_tx(struct uart_port *port)
 	    (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo)))
 		return;
 
+	if (up->rpm_suspended) {
+		up->rpm_tx_pending = true;
+		pm_request_resume(port->dev);
+		return;
+	}
 	serial8250_rpm_get_tx(up);
 
 	if (em485) {
@@ -1622,7 +1637,8 @@ static void serial8250_disable_ms(struct uart_port *port)
 	mctrl_gpio_disable_ms_no_sync(up->gpios);
 
 	up->ier &= ~UART_IER_MSI;
-	serial_port_out(port, UART_IER, up->ier);
+	if (!up->rpm_suspended)
+		serial_port_out(port, UART_IER, up->ier);
 }
 
 static void serial8250_enable_ms(struct uart_port *port)
@@ -1640,8 +1656,10 @@ static void serial8250_enable_ms(struct uart_port *port)
 
 	up->ier |= UART_IER_MSI;
 
-	guard(serial8250_rpm)(up);
-	serial_port_out(port, UART_IER, up->ier);
+	if (up->rpm_suspended)
+		pm_request_resume(port->dev);
+	else
+		serial_port_out(port, UART_IER, up->ier);
 }
 
 void serial8250_read_char(struct uart_8250_port *up, u16 lsr)
@@ -1976,6 +1994,8 @@ static unsigned int serial8250_tx_empty(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 	guard(uart_port_lock_irqsave)(port);
 
+	if (up->rpm_suspended)
+		return TIOCSER_TEMT;
 	if (!serial8250_tx_dma_running(up) && uart_lsr_tx_empty(serial_lsr_in(up)))
 		return TIOCSER_TEMT;
 
@@ -1988,8 +2008,14 @@ unsigned int serial8250_do_get_mctrl(struct uart_port *port)
 	unsigned int status;
 	unsigned int val;
 
-	scoped_guard(serial8250_rpm, up)
+	if (up->rpm_suspended) {
+		status = up->msr_saved_flags;
+	} else if (port->flags & UPF_RPM_MCTRL) {
 		status = serial8250_modem_status(up);
+	} else {
+		guard(serial8250_rpm)(up);
+		status = serial8250_modem_status(up);
+	}
 
 	val = serial8250_MSR_to_TIOCM(status);
 	if (up->gpios)
@@ -2041,7 +2067,8 @@ void serial8250_do_break_ctl(struct uart_port *port, int break_state)
 		up->lcr |= UART_LCR_SBC;
 	else
 		up->lcr &= ~UART_LCR_SBC;
-	serial_port_out(port, UART_LCR, up->lcr);
+	if (!up->rpm_suspended)
+		serial_port_out(port, UART_LCR, up->lcr);
 }
 EXPORT_SYMBOL_GPL(serial8250_do_break_ctl);
 
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index eb792859a665..e8be7501e5e0 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -133,6 +133,8 @@ struct uart_8250_port {
 	unsigned char		mcr;
 	unsigned char		cur_iotype;	/* Running I/O type */
 	unsigned int		rpm_tx_active;
+	bool			rpm_tx_pending;
+	bool			rpm_suspended;	/* register access fenced under port lock */
 	bool			tx_shutdown;	/* TX stopped across shutdown */
 	bool			rx_throttled;	/* Keep RX off on RS-485 turnaround */
 	bool			rx_stopped;	/* Preserve an explicit stop_rx() request */

-- 
2.53.0

