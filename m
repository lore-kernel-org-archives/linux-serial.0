Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996751;
	b=nSF+xjr7VrBZjEeKd48I8j65NUuFI3Aoc9qXMiU7HpTyoeOrS60exSedkEeBFeTnW4eF
	 cNNBDmYhBQ0C/sBfZQ7lBvM7fiJAWmQppNB7c2apUVD3mzO7L7E7NlSUV2HspD8sC0tTU
	 T0+467LlJx/fqSoFfNSKvZ7iJ1O5vOZWChH8V9GIv8P3EfY4033cE0Q2MFamh3KgNo/fj
	 h0grxU9KxFTTECWNEHY563oyPLtUjCmqfIXacccxjWACTfsCx22nT0xKzB8UK1jQfihCI
	 7Tkmp2NmVHAGWnARPw+fYuDbpJQ7z4sQjLtPslw4RerNKuH/MGAxRexoS4ErxxObeCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Ok54tZ2nCEixk30aI7L41Ar2A4WBh3J6d0LzEOdJjAs=;
	b=3akEzLUYAALZ6Tv2JLbVAkU63yORFcYwcbqP7E5uoytBgS9GzD+nT1ZEfXXI8G/pXWfj
	 Frc0MirHRpp9lKIq5olFJHZzSSe8MJOMQBZVA2g8WOc9Xof/49KbnEx9hzCLMMPAyAhNy
	 EEdX4nrJxVBJoHWGtlpcZBa47qXc0qtX7e97um7S1oDD3MtbYRfNcTXGH+rInP7bQVa+4
	 XMgT2XIT0ANzx4y8pvs3ztOv/tU3Zd/r5Ol3MRegFasuGgbb3m5IZdWxxCLXW4DLSr0Wz
	 KbAnEd9tFUZJ+O/hf3hqdARaJU919Hln+vfLiPNVzx6r2nhjtheWbC8HSaJd0VPcsqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsoisr1+;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2611606B69F
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2611606B69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsoisr1+
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-865e37abe77so949178a34.2
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996749; x=1798601549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ok54tZ2nCEixk30aI7L41Ar2A4WBh3J6d0LzEOdJjAs=;
        b=zsoisr1+EKmjwxrT4SD/I5tE4LjN0s5tPU7NuZSsWRa8sEBnpY495xVAWoijFOvkS+
         sjvEY3cnIKkK4anWdnXL5xz3uzViMhaJlnuB4/rur/aHR4O5MQ5s5ZF4nMRZovDSU9oz
         JT1w2LUDzT4Ob2RqlDKjk/1xv6CvIxQ0XkXsociZ8zylAMpMaQs+zlSu8MK8v0Aweiyo
         7ceoDdgyR1mNsmQWcRvqxzD6Y5tMlyGSiNZbs5dYUt320bAroSg+Gt1STLe3+n2VtMTS
         bevdy0o+FgqFAfa09p/sqZ5ZtYGGNwNt5T7lQcwcPQlwqYbzH3E9Yy3VtSpTVua/6kLe
         fIxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996749; x=1798601549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ok54tZ2nCEixk30aI7L41Ar2A4WBh3J6d0LzEOdJjAs=;
        b=MmyEoU85T4zkppZwVJln2VkW0M3Vx6Ihk9MWXihRKlHy6mSBaXdCFxVvf7a/RB9uRy
         MRuAhH3iav2hwPRjGdQXmuQwU5Q8lCyULZm2MIUvqrqzU9pGfJZAExiw2iuecb79YExi
         LAIr0z4aJfHYPfyEThT5eqkdFDoisZeyJRqViZfAn9Nl3RZORK4QijMxz5ijoMg2dAeK
         pp7c60Zk1xkTf0o1vCAyvtUee9jqgRa8BMDMi/mOIAEZfPB/G3dnaTC/EgQjvpnkGcPL
         n3QFZ+uAI9ZUusZgqTF/XudINTq878mhTmOSUgoyypW93UWK99fxuFGJ3zJVr1aEFVts
         7TFQ==
X-Gm-Message-State: AB4q+uFlY3JAxBURTNrILfNaU+aIp6AR9ThuVRHn/kVlH8eTbKOvZC5R
	MK9mSuouNCK4os3YOCzZdMZo1dac8tQcTvnf7VRbUbWNMTXLaf1hpTHp
X-Gm-Gg: AZFdTZe2kZ2AWjn/XyAbCjrgb0cBplKRd/e+cJ4rNTRkv9RC3Fabt7wJ31zmvcpxr5B
	QaQNbCtWhJsgaHx/8XGWIuP2YFb2TkMr2/1qXiLA+5ruPlhB/J5CTMwl60yWu8AWzqeIGz6JQAs
	xsvW8Wi/dj1em4FacySqXkHVV3r7p0VRXyqokMSeJTBgKZ683QBg/K7ZvWWVnhNrROQaKf0Kaux
	H5+EyC1nRtrdf8t/Zi/fw4PRs28YaVTBMsL5DmIpUgW+QFR5AGjvZPkxo4pYGvvo4+G1WEz/XRn
	BnCq/ZaciU5ecylbSp4KEizTtaOz7Q0ZrxI2BnCstBN2oNK8R1cLnBm8uQ0rpLH8zPNNJI97x2J
	FYqU2/vg0IzZfeN4SFplN6s8eUIR/+hgIzcg4gwomc233Fxs9Szu4BOvq7IEyE5IbK2k8U9PZnW
	CNt2nQavQwcj6MNI1z9VwAUT0gwLMRV5cyCeeiSY3OTtl61sv4zP9oXAFre9RFKyCyztNrQH9Zx
	J4EQ7h0eShUkgBIuvIWj4Bs5pgBWQxQMETsr/xC+RKWWfmHD0KLt3sIvj2DnwfEAUxvPQxLasRA
	SRCN0ob5fjeXUQxGVJeckvk+cNbP2chuoRS8XbwBBxXsh62sgdmHGpHaDDRReijZtbFFFdlbsVt
	fyqSfH75/b+zwF70HcJ3yw2A862KbrJXzN4sdOct3JQ7/J8g0pvqt2DjRn34EMD0OV1jq2iS/vX
	yaBq0LyBwayD2MdE4upa1dFzbp7AOTuK35epExcMdXqT4DujDnQ59MNzbgs4wOJ0ooPNq93pwOL
	to=
X-Received: by 2002:a05:6820:610:b0:717:da:ba40 with SMTP id 006d021491bc7-73ac3e11535mr3110033eaf.26.1797996748783;
        Tue, 22 Dec 2026 19:32:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:32:00 -0700
Subject: [PATCH v19 18/26] serial: 8250: drain canceled TX DMA before
 reusing its buffer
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-18-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

A write immediately after a flush can overwrite data still being read
by TX DMA, and a late completion can advance the FIFO for a newer
transfer because serial core resets the FIFO before calling the driver
and an asynchronous stop does not drain callbacks.

Track descriptor ownership in one port-locked state machine. Redirect
post-flush writers into a spare FIFO until a worker terminates and
synchronizes the canceled transfer outside port.lock, then copy any
new bytes back in FIFO order and sync only the occupied spans. Retry
failed terminations from delayed work, check the active cookie when a
provider lacks device_synchronize() and keep THRI masked (including in
__stop_tx(), serial8250_tx_dma_defer() and serial8250_tx_dma_restart())
whenever TX DMA is blocked or not in UART8250_TX_IDLE.

Pause live TX DMA across shared-bank DLAB/termios updates, falling
back to PIO when the provider lacks reversible pause unless the port
supports live_termios (MediaTek, OMAP). Undo timed-out pauses, handle
completions racing pause/resume and replay deferred clock or custom
divisor updates once TX stops.

Fixes: a424a34b8fad ("serial: 8250: Fix TX deadlock when using DMA")
Fixes: a26503092c75 ("serial: 8250_dma: terminate correct DMA in tx_dma_flush()")
Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 164 ++++++++++++--
 drivers/tty/serial/8250/8250_dma.c  | 434 +++++++++++++++++++++++++++++++-----
 drivers/tty/serial/8250/8250_dw.c   |  32 ++-
 drivers/tty/serial/8250/8250_mtk.c  |   6 +-
 drivers/tty/serial/8250/8250_omap.c |  44 +++-
 drivers/tty/serial/8250/8250_port.c |  69 +++++-
 6 files changed, 662 insertions(+), 87 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 85bf206a8976..2f32fa2f8d9f 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -12,9 +12,26 @@
 #include <linux/serial_core.h>
 #include <linux/dmaengine.h>
 #include <linux/tty.h>
+#include <linux/workqueue.h>
 
 #include "../serial_mctrl_gpio.h"
 
+/*
+ * TX DMA under the port lock. Only IDLE admits a new descriptor.
+ *
+ * RUNNING <-> PAUSED: the descriptor still owns the buffer.
+ * STOP_FAILED -> SYNCING: even a successful async stop needs a barrier.
+ * RESTART: DMA is quiescent, but the setter or worker owes a restart.
+ */
+enum uart_8250_tx_state {
+	UART8250_TX_IDLE,
+	UART8250_TX_RUNNING,
+	UART8250_TX_PAUSED,
+	UART8250_TX_STOP_FAILED,
+	UART8250_TX_SYNCING,
+	UART8250_TX_RESTART,
+};
+
 struct uart_8250_dma {
 	int (*tx_dma)(struct uart_8250_port *p);
 	int (*rx_dma)(struct uart_8250_port *p);
@@ -44,17 +61,31 @@ struct uart_8250_dma {
 
 	dma_cookie_t		rx_cookie;
 	dma_cookie_t		tx_cookie;
+	struct task_struct	*tx_query;
 	struct task_struct	*rx_query;
 
 	void			*rx_buf;
 
 	size_t			rx_size;
 	size_t			tx_size;
+	size_t			tx_offset;
+	u8			*tx_spare;
 
-	unsigned char		tx_running;
+	struct uart_8250_port	*port;
+	struct delayed_work	tx_flush_work;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
 	/* Protected by the UART port lock. */
+	enum uart_8250_tx_state	tx_state;
+	bool			tx_paused;
+	bool			tx_check_cookie;
+	bool			tx_pio;
+	bool			tx_flushed;
+	bool			setting_termios;
+	bool			termios_pending;
+	bool			termios_rejected;
+	/* The variant's setter does not alias the DMA destination. */
+	bool			live_termios;
 	bool			shutting_down;
 };
 
@@ -277,7 +308,8 @@ static inline bool serial8250_clear_THRI(struct uart_8250_port *up)
 	if (!(up->ier & UART_IER_THRI))
 		return false;
 	up->ier &= ~UART_IER_THRI;
-	serial_out(up, UART_IER, up->ier);
+	if (!up->rpm_suspended)
+		serial_out(up, UART_IER, up->ier);
 	return true;
 }
 
@@ -422,7 +454,49 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 }
 #endif
 
+static inline bool serial8250_tx_dma_active(const struct uart_8250_dma *dma)
+{
+	return dma->tx_state == UART8250_TX_RUNNING || dma->tx_state == UART8250_TX_PAUSED;
+}
+
+static inline bool serial8250_tx_dma_stopping(const struct uart_8250_dma *dma)
+{
+	return dma->tx_state == UART8250_TX_STOP_FAILED ||
+	       dma->tx_state == UART8250_TX_SYNCING;
+}
+
+/*
+ * Only IDLE can hand the FIFO to DMA. The setter can release the
+ * register bank before serial core commits software CTS. Keep one
+ * restart until both parts of the change are complete.
+ */
+static inline bool serial8250_tx_ready(struct uart_port *port)
+{
+	return port->x_char ||
+	       (!uart_tx_stopped(port) &&
+		!kfifo_is_empty(&port->state->port.xmit_fifo));
+}
+
+static inline bool serial8250_tx_dma_defer(struct uart_8250_dma *dma)
+{
+	if (dma->tx_state != UART8250_TX_IDLE)
+		return true;
+	if (!dma->setting_termios && !dma->termios_pending &&
+	    !READ_ONCE(dma->port->port.state->changing_termios))
+		return false;
+
+	dma->tx_state = UART8250_TX_RESTART;
+	serial8250_clear_THRI(dma->port);
+	if (!dma->setting_termios)
+		mod_delayed_work(system_percpu_wq, &dma->tx_flush_work,
+				 dma->termios_pending ? 0 : 1);
+	return true;
+}
+
 #ifdef CONFIG_SERIAL_8250_DMA
+bool serial8250_begin_termios(struct uart_8250_port *up, struct ktermios *termios,
+			      const struct ktermios *old, bool clock_update);
+void serial8250_end_termios(struct uart_8250_port *up);
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 int serial8250_tx_dma_submit(struct uart_8250_port *p, struct scatterlist *sgl,
@@ -448,11 +522,17 @@ static inline void serial8250_do_prepare_rx_dma(struct uart_8250_port *p)
 		dma->prepare_rx_dma(p);
 }
 
+/* Includes a cancelled descriptor until the worker completes its barrier. */
 static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
 
-	return dma && dma->tx_running;
+	return dma && (serial8250_tx_dma_active(dma) || serial8250_tx_dma_stopping(dma));
+}
+
+static inline bool serial8250_tx_dma_blocked(struct uart_8250_dma *dma)
+{
+	return dma->shutting_down || serial8250_tx_dma_defer(dma);
 }
 
 /* Called with the port locked after DMA completion or cancellation. */
@@ -462,7 +542,7 @@ static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
 	struct uart_8250_em485 *em485 = p->em485;
 	struct uart_port *port = &p->port;
 
-	if (p->dma->shutting_down || p->tx_shutdown)
+	if (p->dma->shutting_down || p->tx_shutdown || serial8250_tx_dma_defer(p->dma))
 		return;
 
 	/* Apply deferred register changes even if TX stays idle. */
@@ -477,36 +557,88 @@ static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
 	if (em485 && em485->active_timer == &em485->start_tx_timer)
 		return;
 
-	if (port->x_char || (!uart_tx_stopped(port) &&
-			     !kfifo_is_empty(&port->state->port.xmit_fifo))) {
+	if (serial8250_tx_ready(port)) {
 		port->ops->start_tx(port);
 		return;
 	}
 
-	if (p->dma->tx_dma(p) || (force_thri && !p->dma->tx_running))
+	/* The stop timer owns the last TX reference and direction change. */
+	if (em485 && em485->active_timer == &em485->stop_tx_timer)
+		return;
+
+	/* A stop can consume the TX reference while a restart is pending. */
+	if ((p->capabilities & UART_CAP_RPM) && !p->rpm_tx_active)
+		return;
+
+	if (p->dma->tx_dma(p) || (force_thri && p->dma->tx_state == UART8250_TX_IDLE))
 		serial8250_set_THRI(p);
 }
 
-static inline void serial8250_tx_dma_pause(struct uart_8250_port *p)
+/* A nested register update can share the setter's pause, not end it. */
+static inline bool serial8250_tx_dma_pause(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
+	int ret;
 
-	if (!dma->tx_running)
-		return;
+	lockdep_assert_held_once(&p->port.lock);
+	if (dma->tx_state != UART8250_TX_RUNNING)
+		return dma->tx_state == UART8250_TX_PAUSED;
 
-	dmaengine_pause(dma->txchan);
+	if (!dma->txchan->device->device_resume)
+		return false;
+	ret = dmaengine_pause(dma->txchan);
+	if (ret) {
+		/* DW AXI leaves the suspend request set on timeout. */
+		if (ret == -EAGAIN)
+			dmaengine_resume(dma->txchan);
+		return false;
+	}
+	dma->tx_paused = true;
+	dma->tx_state = UART8250_TX_PAUSED;
+	return true;
 }
 
 static inline void serial8250_tx_dma_resume(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
 
-	if (!dma->tx_running)
+	lockdep_assert_held_once(&p->port.lock);
+	if (dma->tx_state != UART8250_TX_PAUSED || dma->setting_termios ||
+	    dma->shutting_down || p->tx_shutdown)
+		return;
+
+	/* The driver setter returns before serial core publishes software CTS. */
+	if (READ_ONCE(p->port.state->changing_termios)) {
+		p->port.state->restart_after_termios = true;
+		return;
+	}
+
+	/* Pausing DMA does not drain the UART FIFO, especially with CTS low. */
+	if (p->port.x_char && !(serial_lsr_in(p) & UART_LSR_THRE)) {
+		serial8250_set_THRI(p);
+		return;
+	}
+	serial8250_clear_THRI(p);
+	/* A priority character bypasses the stop, the descriptor does not. */
+	if (p->port.x_char)
+		uart_xchar_out(&p->port, UART_TX);
+	if (uart_tx_stopped(&p->port))
 		return;
 
-	dmaengine_resume(dma->txchan);
+	if (dmaengine_resume(dma->txchan)) {
+		mod_delayed_work(system_percpu_wq, &dma->tx_flush_work, msecs_to_jiffies(100));
+		return;
+	}
+	dma->tx_paused = false;
+	dma->tx_state = UART8250_TX_RUNNING;
 }
 #else
+static inline bool serial8250_begin_termios(struct uart_8250_port *up, struct ktermios *termios,
+					    const struct ktermios *old, bool clock_update)
+{
+	return true;
+}
+static inline void serial8250_end_termios(struct uart_8250_port *up) { }
 static inline int serial8250_tx_dma(struct uart_8250_port *p)
 {
 	return -1;
@@ -527,8 +659,12 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 {
 	return false;
 }
+static inline bool serial8250_tx_dma_blocked(struct uart_8250_dma *dma)
+{
+	return false;
+}
 
-static inline void serial8250_tx_dma_pause(struct uart_8250_port *p) { }
+static inline bool serial8250_tx_dma_pause(struct uart_8250_port *p) { return false; }
 static inline void serial8250_tx_dma_resume(struct uart_8250_port *p) { }
 #endif
 
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 6541c32b5d41..def9802abc60 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -4,6 +4,7 @@
  *
  * Copyright (C) 2013 Intel Corporation
  */
+#include <linux/pm_runtime.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
 #include <linux/serial_reg.h>
@@ -11,21 +12,96 @@
 
 #include "8250.h"
 
+/* A FIFO transfer can wrap once. Return only the ranges given to DMA. */
+static void serial8250_tx_dma_sync_for_cpu(struct uart_8250_dma *dma)
+{
+	struct device *dev = dmaengine_get_dma_device(dma->txchan);
+	size_t len = min(dma->tx_size, UART_XMIT_SIZE - dma->tx_offset);
+
+	dma_sync_single_range_for_cpu(dev, dma->tx_addr, dma->tx_offset, len,
+				      DMA_TO_DEVICE);
+	if (len < dma->tx_size)
+		dma_sync_single_range_for_cpu(dev, dma->tx_addr, 0, dma->tx_size - len,
+					      DMA_TO_DEVICE);
+}
+
+/*
+ * A flush can race a writer that has already sampled write_room(). Keep
+ * the full FIFO available on separate storage until DMA releases its
+ * mapping, then move only the post-flush bytes back, in FIFO order.
+ */
+static void serial8250_tx_dma_restore(struct uart_8250_port *p)
+{
+	struct tty_port *tport = &p->port.state->port;
+	struct uart_8250_dma *dma = p->dma;
+	unsigned int count;
+
+	lockdep_assert_held_once(&p->port.lock);
+	if (!dma->tx_flushed)
+		return;
+
+	count = kfifo_out_peek(&tport->xmit_fifo, tport->xmit_buf, UART_XMIT_SIZE);
+	kfifo_init(&tport->xmit_fifo, tport->xmit_buf, UART_XMIT_SIZE);
+	kfifo_dma_in_finish(&tport->xmit_fifo, count);
+	dma->tx_flushed = false;
+}
+
 static void serial8250_tx_dma_callback(void *param)
 {
-	struct uart_8250_port	*p = param;
-	struct uart_8250_dma	*dma = p->dma;
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
 
-	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				UART_XMIT_SIZE, DMA_TO_DEVICE);
+	if (READ_ONCE(dma->tx_query) == current)
+		return;
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
-	dma->tx_running = 0;
+	if (!serial8250_tx_dma_active(dma) && dma->tx_state != UART8250_TX_STOP_FAILED)
+		return;
+
+	/*
+	 * A provider without a synchronize hook may have detached an old
+	 * completion before termination. Only account the current transfer
+	 * once its cookie is complete. As on RX, a status query can invoke
+	 * the callback inline while we already hold the port lock.
+	 */
+	if (dma->tx_check_cookie) {
+		enum dma_status status;
+
+		WRITE_ONCE(dma->tx_query, current);
+		status = dmaengine_tx_status(dma->txchan, dma->tx_cookie, NULL);
+		WRITE_ONCE(dma->tx_query, NULL);
+		if (status != DMA_COMPLETE)
+			return;
+	}
+
+	/* The provider may have queued completion just before our pause. */
+	if (dma->tx_paused && !dma->shutting_down) {
+		int ret = dmaengine_resume(dma->txchan);
 
-	uart_xmit_advance(&p->port, dma->tx_size);
+		/* Providers such as stm32-dma and omap-dma reject resume once idle. */
+		if (ret && ret != -EINVAL && ret != -EPERM)
+			/* Retire this descriptor but never submit to a halted channel. */
+			dma->tx_pio = true;
+		dma->tx_paused = false;
+	}
 
-	uart_write_wakeup_if_needed(&p->port);
+	if (dma->tx_state == UART8250_TX_STOP_FAILED) {
+		/* A normal completion can race a failed termination. */
+		p->port.icount.tx += dma->tx_size;
+		dma->tx_state = UART8250_TX_SYNCING;
+		return;
+	}
+	serial8250_tx_dma_sync_for_cpu(dma);
+	dma->tx_state = UART8250_TX_IDLE;
+
+	if (dma->tx_flushed) {
+		p->port.icount.tx += dma->tx_size;
+		serial8250_tx_dma_restore(p);
+	} else {
+		uart_xmit_advance(&p->port, dma->tx_size);
+		uart_write_wakeup_if_needed(&p->port);
+	}
 
 	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
 }
@@ -52,21 +128,25 @@ int serial8250_tx_dma_submit(struct uart_8250_port *p, struct scatterlist *sgl,
 	if (!desc)
 		return -EBUSY;
 
+	/* A provider can start reading the FIFO as soon as we submit. */
 	dma->tx_size = 0;
-	for_each_sg(sgl, sg, nents, i)
-		dma->tx_size += sg_dma_len(sg);
+	dma->tx_offset = sg_dma_address(sgl) - dma->tx_addr;
+	for_each_sg(sgl, sg, nents, i) {
+		size_t offset = sg_dma_address(sg) - dma->tx_addr;
 
-	/* A provider can start reading the FIFO as soon as we submit. */
-	dma_sync_single_for_device(dev, dma->tx_addr, UART_XMIT_SIZE, DMA_TO_DEVICE);
+		dma->tx_size += sg_dma_len(sg);
+		dma_sync_single_range_for_device(dev, dma->tx_addr, offset,
+						 sg_dma_len(sg), DMA_TO_DEVICE);
+	}
 	serial8250_do_prepare_tx_dma(p);
 
-	dma->tx_running = 1;
+	dma->tx_state = UART8250_TX_RUNNING;
 	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 	dma->tx_cookie = dmaengine_submit(desc);
 	ret = dma_submit_error(dma->tx_cookie);
 	if (ret) {
-		dma_sync_single_for_cpu(dev, dma->tx_addr, UART_XMIT_SIZE, DMA_TO_DEVICE);
-		dma->tx_running = 0;
+		serial8250_tx_dma_sync_for_cpu(dma);
+		dma->tx_state = UART8250_TX_IDLE;
 		return ret;
 	}
 
@@ -154,23 +234,37 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	unsigned int			nents;
 	int ret;
 
-	if (dma->shutting_down)
+	if (dma->tx_state == UART8250_TX_PAUSED) {
+		serial8250_tx_dma_resume(p);
 		return 0;
+	}
 
-	if (dma->tx_running) {
-		if (up->x_char) {
-			dmaengine_pause(dma->txchan);
-			uart_xchar_out(up, UART_TX);
-			dmaengine_resume(dma->txchan);
-		}
+	if (up->x_char && dma->tx_state == UART8250_TX_RUNNING) {
+		/* If DMA can't pause, completion will retry the priority byte. */
+		if (!dma->shutting_down && !dma->setting_termios &&
+		    serial8250_tx_dma_pause(p))
+			serial8250_tx_dma_resume(p);
 		return 0;
-	} else if (up->x_char) {
-		uart_xchar_out(up, UART_TX);
 	}
 
+	if (serial8250_tx_dma_blocked(dma))
+		return 0;
+	/* Leave priority output and flow control to the ordinary THRE path. */
+	if (dma->tx_pio && serial8250_tx_ready(up)) {
+		ret = -EBUSY;
+		goto err;
+	}
+	if (up->x_char && !(serial_lsr_in(p) & UART_LSR_THRE)) {
+		/* Completion can leave the UART FIFO full after DMA goes idle. */
+		dma->tx_err = 1;
+		return -EBUSY;
+	}
+	if (up->x_char)
+		uart_xchar_out(up, UART_TX);
+
 	/* A delayed start can expire after TX is stopped or emptied. */
 	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo))
-		return p->em485 ? -EBUSY : 0;
+		return (p->em485 || (p->capabilities & UART_CAP_RPM)) ? -EBUSY : 0;
 
 	/* The RZ/N1 UART signals the end of one DMA block at a time. */
 	nents = dma->txconf.device_fc ? 1 : ARRAY_SIZE(sgl);
@@ -186,35 +280,229 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	return ret;
 }
 
+/* The port lock protects the descriptor, but the barrier can sleep. */
+static void serial8250_tx_dma_flush_work(struct work_struct *work)
+{
+	struct uart_8250_dma *dma = container_of(to_delayed_work(work), struct uart_8250_dma,
+						 tx_flush_work);
+	struct uart_8250_port *p = dma->port;
+	bool sync, replay;
+	int pm_err;
+
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		if (dma->shutting_down)
+			return;
+
+		switch (dma->tx_state) {
+		case UART8250_TX_IDLE:
+		case UART8250_TX_RUNNING:
+			return;
+		case UART8250_TX_PAUSED:
+			serial8250_tx_dma_resume(p);
+			return;
+		case UART8250_TX_STOP_FAILED:
+			/* Termination may have lost the completion callback. */
+			if (dmaengine_terminate_async(dma->txchan)) {
+				schedule_delayed_work(&dma->tx_flush_work, msecs_to_jiffies(100));
+				dev_err_ratelimited(p->port.dev, "retrying TX DMA termination\n");
+				return;
+			}
+			dma->tx_paused = false;
+			dma->tx_state = UART8250_TX_SYNCING;
+			break;
+		case UART8250_TX_SYNCING:
+		case UART8250_TX_RESTART:
+			break;
+		}
+		sync = dma->tx_state == UART8250_TX_SYNCING;
+	}
+
+	if (sync) {
+		dmaengine_synchronize(dma->txchan);
+		serial8250_tx_dma_sync_for_cpu(dma);
+	}
+
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		if (dma->shutting_down)
+			return;
+		if (sync) {
+			serial8250_tx_dma_restore(p);
+			dma->tx_state = UART8250_TX_RESTART;
+		}
+		if (dma->setting_termios)
+			return;
+		replay = dma->termios_pending;
+	}
+
+	if (replay && !uart_try_reapply_termios(&p->port)) {
+		schedule_delayed_work(&dma->tx_flush_work, msecs_to_jiffies(10));
+		return;
+	}
+
+	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(p->port.dev, pm);
+	pm_err = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (pm_err) {
+		/* Keep the restart pending until registers are accessible. */
+		guard(uart_port_lock_irqsave)(&p->port);
+		if (!dma->shutting_down &&
+		    (pm_err == -EAGAIN || pm_err == -EBUSY || pm_err == -EACCES))
+			mod_delayed_work(system_percpu_wq, &dma->tx_flush_work,
+					 msecs_to_jiffies(100));
+		return;
+	}
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		if (dma->shutting_down || dma->setting_termios)
+			return;
+		if (p->rpm_suspended) {
+			p->rpm_tx_pending = true;
+			return;
+		}
+
+		dma->termios_pending = false;
+		dma->tx_state = UART8250_TX_IDLE;
+		/* Only direction control and TX runtime PM need a final idle IRQ. */
+		serial8250_tx_dma_restart(p, p->em485 || (p->capabilities & UART_CAP_RPM));
+	}
+
+}
+
 void serial8250_tx_dma_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
+	int ret;
 
-	if (!dma->tx_running)
+	if (!dma)
 		return;
 
-	/*
-	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in serial8250_tx_dma_callback().
-	 */
-	dma->tx_size = 0;
+	if (!serial8250_tx_dma_active(dma))
+		return;
 
-	/*
-	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
-	 * holding the uart port spinlock.
-	 */
-	dmaengine_terminate_async(dma->txchan);
+	/* The core reset the FIFO indices, but DMA may still read its storage. */
+	if (!dma->tx_flushed) {
+		kfifo_init(&p->port.state->port.xmit_fifo, dma->tx_spare, UART_XMIT_SIZE);
+		dma->tx_flushed = true;
+	}
+	/* Terminating a paused transfer may remove the pause before it stops. */
+	if (dma->shutting_down || p->tx_shutdown || dma->setting_termios)
+		return;
 
-	/*
-	 * The callback might or might not run. If it doesn't run, we need to ensure
-	 * that `tx_running` is cleared so that we can schedule new transactions.
-	 * If it does run, then the zombie callback will clear `tx_running` again
-	 * and perform a no-op since `tx_size` was cleared above.
-	 *
-	 * In either case, we ASSUME the DMA transaction will terminate before we
-	 * issue a new `serial8250_tx_dma`.
-	 */
-	dma->tx_running = 0;
+	/* Termination can return before the transfer actually stops. */
+	ret = dmaengine_terminate_async(dma->txchan);
+	if (!ret)
+		dma->tx_paused = false;
+	dma->tx_state = ret ? UART8250_TX_STOP_FAILED : UART8250_TX_SYNCING;
+	/* THRE cannot service TX while the worker owns cancellation. */
+	serial8250_clear_THRI(p);
+
+	/* Synchronization can sleep, but the caller holds the port lock. */
+	dma->tx_check_cookie = !dma->txchan->device->device_synchronize;
+	mod_delayed_work(system_percpu_wq, &dma->tx_flush_work, 0);
+}
+
+/* Preserve independent line discipline changes when the UART cannot switch. */
+static void serial8250_restore_termios(struct uart_8250_port *up,
+				       struct ktermios *termios, const struct ktermios *old)
+{
+	tcflag_t mask = IGNBRK | BRKINT | IGNPAR | PARMRK | INPCK;
+
+	if (!old)
+		return;
+
+	termios->c_ispeed = old->c_ispeed;
+	termios->c_ospeed = old->c_ospeed;
+	termios->c_cflag = (termios->c_cflag & HUPCL) | (old->c_cflag & ~HUPCL);
+	if (up->port.flags & UPF_SOFT_FLOW) {
+		mask |= IXON | IXOFF | IXANY;
+		termios->c_cc[VSTART] = old->c_cc[VSTART];
+		termios->c_cc[VSTOP] = old->c_cc[VSTOP];
+	}
+	termios->c_iflag = (termios->c_iflag & ~mask) | (old->c_iflag & mask);
+}
+
+/*
+ * A tty request must be validated now, using the immediately preceding
+ * settings, without draining a transfer that may be waiting for CTS.
+ * A clock or custom divisor update has no old settings to restore.
+ */
+bool serial8250_begin_termios(struct uart_8250_port *up, struct ktermios *termios,
+			      const struct ktermios *old, bool clock_update)
+{
+	struct uart_8250_dma *dma = up->dma;
+
+	if (!dma)
+		return true;
+
+	scoped_guard(uart_port_lock_irqsave, &up->port) {
+		dma->termios_rejected = false;
+		if (dma->shutting_down && dma->txchan) {
+			dma->termios_rejected = true;
+			goto restore;
+		}
+		if (!dma->txchan)
+			return true;
+		if (clock_update && dma->termios_pending)
+			return false;
+
+		/* Clock-only updates bypass the variant's live setter. */
+		if (!old && serial8250_tx_dma_running(up) &&
+		    (clock_update || !dma->live_termios || serial8250_tx_dma_stopping(dma))) {
+			dma->termios_pending = true;
+			return false;
+		}
+
+		/* DLAB turns THR into the divisor latch on a shared register bank. */
+		if (!dma->live_termios && serial8250_tx_dma_active(dma) &&
+		    !serial8250_tx_dma_pause(up)) {
+			dma->termios_rejected = true;
+			goto restore;
+		}
+		dma->setting_termios = true;
+		/* A PIO retry must also wait for the new software CTS state. */
+		if (serial8250_clear_THRI(up))
+			serial8250_tx_dma_defer(dma);
+		if (!serial8250_tx_dma_stopping(dma)) {
+			dma->termios_pending = false;
+			return true;
+		}
+	}
+
+	/* Wait for one stop attempt. The worker leaves the restart to us. */
+	flush_delayed_work(&dma->tx_flush_work);
+	scoped_guard(uart_port_lock_irqsave, &up->port) {
+		if (dma->tx_state == UART8250_TX_RESTART) {
+			dma->termios_pending = false;
+			return true;
+		}
+		dma->setting_termios = false;
+		dma->termios_rejected = true;
+	}
+restore:
+	serial8250_restore_termios(up, termios, old);
+	return false;
+}
+
+void serial8250_end_termios(struct uart_8250_port *up)
+{
+	struct uart_8250_dma *dma = up->dma;
+
+	if (!dma)
+		return;
+
+	guard(uart_port_lock_irqsave)(&up->port);
+	if (!dma->setting_termios)
+		return;
+	dma->setting_termios = false;
+
+	/* A flush while paused redirected writers but could not unpause DMA. */
+	if (dma->tx_flushed) {
+		serial8250_tx_dma_flush(up);
+	} else if (dma->tx_state == UART8250_TX_RESTART) {
+		/* During replay the worker itself continues to the restart. */
+		if (current_work() != &dma->tx_flush_work.work)
+			mod_delayed_work(system_percpu_wq, &dma->tx_flush_work, 0);
+	} else {
+		serial8250_tx_dma_resume(up);
+	}
 }
 
 int serial8250_rx_dma(struct uart_8250_port *p)
@@ -258,6 +546,18 @@ void serial8250_rx_dma_flush(struct uart_8250_port *p)
 }
 EXPORT_SYMBOL_GPL(serial8250_rx_dma_flush);
 
+static void serial8250_dma_reset_state(struct uart_8250_dma *dma)
+{
+	dma->tx_state = UART8250_TX_IDLE;
+	dma->tx_paused = false;
+	dma->tx_check_cookie = false;
+	dma->tx_flushed = false;
+	dma->termios_pending = false;
+	dma->termios_rejected = false;
+	dma->setting_termios = false;
+	dma->rx_running = 0;
+}
+
 int serial8250_request_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma	*dma = p->dma;
@@ -322,6 +622,13 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	/*
+	 * A shared register bank needs reversible pause for line changes.
+	 * Live-bank variants can keep TX DMA and defer priority output until
+	 * the current descriptor completes when pause is unavailable.
+	 */
+	dma->tx_pio = !dma->live_termios && (!caps.cmd_pause || !caps.cmd_resume);
+
 	ret = dmaengine_slave_config(dma->txchan, &dma->txconf);
 	if (ret)
 		goto err;
@@ -340,25 +647,42 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
-	/* TX buffer */
+	/* flush_buffer cannot allocate under the port lock. */
+	dma->tx_spare = kmalloc(UART_XMIT_SIZE, GFP_KERNEL);
+	if (!dma->tx_spare) {
+		ret = -ENOMEM;
+		goto free_rx;
+	}
+
 	dma->tx_addr = dma_map_single(tx_dev, p->port.state->port.xmit_buf,
 				      UART_XMIT_SIZE, DMA_TO_DEVICE);
 	if (dma_mapping_error(tx_dev, dma->tx_addr)) {
-		dma_free_coherent(rx_dev, dma->rx_size,
-				  dma->rx_buf, dma->rx_addr);
+		kfree(dma->tx_spare);
+		dma->tx_spare = NULL;
 		ret = -ENOMEM;
-		goto err;
+		goto free_rx;
 	}
+	dma_sync_single_for_cpu(tx_dev, dma->tx_addr, UART_XMIT_SIZE, DMA_TO_DEVICE);
+
+	dma->port = p;
+	INIT_DELAYED_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
 
-	scoped_guard(uart_port_lock_irqsave, &p->port)
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		serial8250_dma_reset_state(dma);
 		dma->shutting_down = false;
+	}
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
+free_rx:
+	dma_free_coherent(rx_dev, dma->rx_size, dma->rx_buf, dma->rx_addr);
 err:
 	dma_release_channel(dma->txchan);
 release_rx:
 	dma_release_channel(dma->rxchan);
+	dma->rxchan = NULL;
+	dma->txchan = NULL;
+	dma->rx_buf = NULL;
 	return ret;
 }
 EXPORT_SYMBOL_GPL(serial8250_request_dma);
@@ -370,6 +694,8 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	if (!dma)
 		return;
 
+	cancel_delayed_work_sync(&dma->tx_flush_work);
+
 	/* Release RX resources */
 	dmaengine_terminate_sync(dma->rxchan);
 	dma->rx_running = 0;
@@ -384,7 +710,13 @@ void serial8250_release_dma(struct uart_8250_port *p)
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);
 	dma->txchan = NULL;
-	dma->tx_running = 0;
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		serial8250_tx_dma_restore(p);
+		serial8250_dma_reset_state(dma);
+	}
+
+	kfree(dma->tx_spare);
+	dma->tx_spare = NULL;
 
 	dev_dbg_ratelimited(p->port.dev, "dma channels released\n");
 }
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index e9a8251b0cfc..3ea67e2e3b25 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -93,6 +93,7 @@ struct dw8250_data {
 
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
+	unsigned int		lcr_pending:1;
 
 	u8			idle_mcr;
 	u8			no_int_count;
@@ -154,20 +155,24 @@ static int dw8250_idle_enter(struct uart_port *p)
 
 	lockdep_assert_held_once(&p->lock);
 
+	/* An unpaused cancelled transfer can still write to THR. */
+	if (up->dma && serial8250_tx_dma_stopping(up->dma))
+		return -EBUSY;
+
 	if (d->uart_16550_compatible)
 		return 0;
 
+	if (serial8250_tx_dma_running(up) && !serial8250_tx_dma_pause(up))
+		return -EBUSY;
+
 	d->in_idle = 1;
 	d->idle_mcr = serial_port_in(p, UART_MCR);
 
 	/* Prevent triggering interrupt from RBR filling */
 	serial_port_out(p, UART_IER, 0);
 
-	if (up->dma) {
+	if (up->dma)
 		serial8250_rx_dma_flush(up);
-		if (serial8250_tx_dma_running(up))
-			serial8250_tx_dma_pause(up);
-	}
 
 	/*
 	 * Wait until Tx becomes empty + one extra frame time to ensure all bits
@@ -229,6 +234,18 @@ static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 	dw8250_idle_exit(p);
 }
 
+static void dw8250_restore_pending(struct uart_8250_port *up)
+{
+	struct uart_port *p = &up->port;
+	struct dw8250_data *d = to_dw8250_data(p->private_data);
+
+	if (d->lcr_pending) {
+		serial_port_out(p, UART_LCR, up->lcr);
+		if (!((serial_port_in(p, UART_LCR) ^ up->lcr) & ~UART_LCR_SPAR))
+			d->lcr_pending = false;
+	}
+}
+
 /*
  * This function is being called as part of the uart_port::serial_out()
  * routine. Hence, special care must be taken when serial_port_out() or
@@ -238,6 +255,7 @@ static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 static void dw8250_check_lcr(struct uart_port *p, unsigned int offset, u32 value)
 {
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
 	u32 lcr;
 	int ret;
 
@@ -254,8 +272,11 @@ static void dw8250_check_lcr(struct uart_port *p, unsigned int offset, u32 value
 		goto write_err;
 
 	ret = dw8250_idle_enter(p);
-	if (ret < 0)
+	if (ret < 0) {
+		if (value == up->lcr && serial8250_tx_dma_running(up))
+			d->lcr_pending = true;
 		goto write_err;
+	}
 
 	serial_port_out(p, UART_LCR, value);
 	dw8250_idle_exit(p);
@@ -898,6 +919,7 @@ static int dw8250_probe(struct platform_device *pdev)
 		p->shutdown = dw8250_shutdown;
 	}
 
+	data->data.dma.finish_tx_dma = dw8250_restore_pending;
 	dw8250_setup_dma_filter(p, data);
 
 	if (data->pdata && data->pdata->setup)
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index c6809c02383d..4763679be152 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -172,8 +172,8 @@ static void mtk8250_dma_enable(struct uart_8250_port *up)
 
 	serial_out(up, UART_FCR, UART_FCR_ENABLE_FIFO | UART_FCR_CLEAR_RCVR |
 		UART_FCR_CLEAR_XMIT);
-	serial_out(up, MTK_UART_DMA_EN,
-		   MTK_UART_DMA_EN_RX | MTK_UART_DMA_EN_TX);
+	serial_out(up, MTK_UART_DMA_EN, MTK_UART_DMA_EN_RX |
+		   (dma->tx_pio ? 0 : MTK_UART_DMA_EN_TX));
 
 	serial_out(up, UART_LCR, UART_LCR_CONF_MODE_B);
 	serial_out(up, MTK_UART_EFR, UART_EFR_ECB);
@@ -508,6 +508,8 @@ static int mtk8250_probe_of(struct platform_device *pdev, struct uart_port *p,
 			return -ENOMEM;
 
 		data->dma->fn = mtk8250_dma_filter;
+		/* APDMA reads the dedicated TX window, not the divisor latch. */
+		data->dma->live_termios = true;
 		data->dma->rx_size = MTK_UART_RX_SIZE;
 		data->dma->rxconf.src_maxburst = MTK_UART_RX_TRIGGER;
 		data->dma->txconf.dst_maxburst = MTK_UART_TX_TRIGGER;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index d109703ee13f..2574a3523974 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -136,6 +136,7 @@ struct omap8250_priv {
 	u8 xon;
 	u8 xoff;
 	u8 delayed_restore;
+	bool efr_pending;
 	u16 quot;
 
 	u8 tx_trigger;
@@ -186,6 +187,24 @@ static u32 uart_read(struct omap8250_priv *priv, u32 reg)
 	return readl(priv->membase + (reg << OMAP_UART_REGSHIFT));
 }
 
+static void omap8250_write_efr(struct uart_8250_port *up)
+{
+	struct omap8250_priv *priv = up->port.private_data;
+	u8 lcr;
+
+	/* Mode B selects the divisor latch at the TX DMA destination. */
+	if (serial8250_tx_dma_running(up)) {
+		priv->efr_pending = true;
+		return;
+	}
+
+	lcr = serial_in(up, UART_LCR);
+	serial_out(up, UART_LCR, UART_LCR_CONF_MODE_B);
+	serial_out(up, UART_EFR, priv->efr);
+	serial_out(up, UART_LCR, lcr);
+	priv->efr_pending = false;
+}
+
 /*
  * Called on runtime PM resume path from omap8250_restore_regs(), and
  * omap8250_set_mctrl().
@@ -194,7 +213,6 @@ static void __omap8250_set_mctrl(struct uart_port *port, unsigned int mctrl)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct omap8250_priv *priv = port->private_data;
-	u8 lcr;
 
 	serial8250_do_set_mctrl(port, mctrl);
 
@@ -203,14 +221,11 @@ static void __omap8250_set_mctrl(struct uart_port *port, unsigned int mctrl)
 		 * Turn off autoRTS if RTS is lowered and restore autoRTS
 		 * setting if RTS is raised
 		 */
-		lcr = serial_in(up, UART_LCR);
-		serial_out(up, UART_LCR, UART_LCR_CONF_MODE_B);
 		if ((mctrl & TIOCM_RTS) && (port->status & UPSTAT_AUTORTS))
 			priv->efr |= UART_EFR_RTS;
 		else
 			priv->efr &= ~UART_EFR_RTS;
-		serial_out(up, UART_EFR, priv->efr);
-		serial_out(up, UART_LCR, lcr);
+		omap8250_write_efr(up);
 	}
 }
 
@@ -324,6 +339,8 @@ static void omap8250_restore_regs(struct uart_8250_port *up)
 		priv->delayed_restore = 1;
 		return;
 	}
+	priv->delayed_restore = 0;
+	priv->efr_pending = false;
 
 	serial_out(up, UART_LCR, UART_LCR_CONF_MODE_B);
 	serial_out(up, UART_EFR, UART_EFR_ECB);
@@ -397,14 +414,13 @@ static void omap_8250_set_termios_atomic(struct uart_port *port, struct ktermios
 	if (termios->c_cflag & CMSPAR)
 		cval |= UART_LCR_SPAR;
 
-	omap_8250_get_divisor(port, baud, priv);
-
 	/*
 	 * Ok, we're now changing the port state. Do it with
 	 * interrupts disabled.
 	 */
 	guard(serial8250_rpm)(up);
 	guard(uart_port_lock_irq)(port);
+	omap_8250_get_divisor(port, baud, priv);
 
 	/*
 	 * Update the per-port timeout.
@@ -946,6 +962,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 			/* Prevent a completion from rearming RX after the flush. */
 			up->dma->shutting_down = true;
 			priv->delayed_restore = 0;
+			priv->efr_pending = false;
 			if (keep_rx)
 				omap_8250_rx_dma_flush(up);
 			else
@@ -1270,10 +1287,10 @@ static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
 {
 	struct omap8250_priv *priv = p->port.private_data;
 
-	if (priv->delayed_restore) {
-		priv->delayed_restore = 0;
+	if (priv->delayed_restore)
 		omap8250_restore_regs(p);
-	}
+	else if (priv->efr_pending)
+		omap8250_write_efr(p);
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p)
@@ -1286,7 +1303,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->shutting_down || serial8250_tx_dma_running(p))
+	if (serial8250_tx_dma_blocked(dma))
 		return 0;
 
 	omap_8250_finish_tx_dma(p);
@@ -1725,6 +1742,8 @@ static int omap8250_probe(struct platform_device *pdev)
 
 		dma->fn = the_no_dma_filter_fn;
 		dma->tx_dma = omap_8250_tx_dma;
+		/* omap8250_restore_regs() defers bank changes until TX is idle. */
+		dma->live_termios = true;
 		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
 		if (pdata)
@@ -1996,6 +2015,9 @@ static void omap8250_irq_resume(struct omap8250_priv *priv, bool reset)
 		/* stop_rx() may have updated only the shadow, even if SCR survived. */
 		serial_out(up, UART_IER, up->ier);
 		up->rpm_suspended = false;
+		if (up->dma && !up->dma->shutting_down &&
+		    up->dma->tx_state == UART8250_TX_RESTART)
+			mod_delayed_work(system_percpu_wq, &up->dma->tx_flush_work, 0);
 		if (up->rpm_tx_pending) {
 			up->rpm_tx_pending = false;
 			if (!up->tx_shutdown && (up->port.x_char || !uart_tx_stopped(&up->port)))
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 8b492913e3c0..e6fea9a6a060 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1438,7 +1438,8 @@ static inline void __stop_tx(struct uart_8250_port *p)
 			if (!serial8250_em485_stop_delay(p, &stop_delay)) {
 				hrtimer_try_to_cancel(&em485->start_tx_timer);
 				em485->active_timer = NULL;
-				serial8250_set_THRI(p);
+				if (!p->dma || !serial8250_tx_dma_blocked(p->dma))
+					serial8250_set_THRI(p);
 				return;
 			}
 			hrtimer_try_to_cancel(&em485->start_tx_timer);
@@ -1453,6 +1454,10 @@ static inline void __stop_tx(struct uart_8250_port *p)
 		__stop_tx_rs485(p, stop_delay);
 	}
 
+	/* A paused descriptor still needs THRE to send its priority byte. */
+	if (p->dma && p->dma->tx_state == UART8250_TX_PAUSED && p->port.x_char)
+		return;
+
 	if (serial8250_clear_THRI(p) &&
 	    (!em485 || em485->active_timer != &em485->stop_tx_timer))
 		serial8250_rpm_put_tx(p);
@@ -1606,6 +1611,11 @@ static void serial8250_start_tx(struct uart_port *port)
 	     !serial8250_tx_restart_needed(port)))
 		return;
 
+	if (up->dma && up->dma->setting_termios) {
+		serial8250_tx_dma_defer(up->dma);
+		return;
+	}
+
 	if (up->rpm_suspended) {
 		up->rpm_tx_pending = true;
 		pm_request_resume(port->dev);
@@ -1766,7 +1776,26 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 	    (up->em485 && up->em485->active_timer == &up->em485->start_tx_timer))
 		return;
 
+#ifdef CONFIG_SERIAL_8250_DMA
+	/* THRE can be retried here by the backup timer or TXEN workaround. */
+	if (up->dma && up->dma->tx_state == UART8250_TX_PAUSED) {
+		serial8250_tx_dma_resume(up);
+		return;
+	}
+#endif
+
+	/*
+	 * The backup timer can call us on an unrelated interrupt. With DMA,
+	 * only service an armed PIO request while the CPU owns the FIFO.
+	 */
+	if (up->dma && (up->dma->tx_state != UART8250_TX_IDLE ||
+			!(up->ier & UART_IER_THRI)))
+		return;
+
 	if (port->x_char) {
+		/* The backup timer can enter here before THRE is asserted. */
+		if (!(serial_lsr_in(up) & UART_LSR_THRE))
+			return;
 		uart_xchar_out(port, UART_TX);
 		return;
 	}
@@ -1930,9 +1959,10 @@ void serial8250_handle_irq_locked(struct uart_port *port, unsigned int iir)
 	}
 	serial8250_modem_status(up);
 	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
-		if (!up->dma || up->dma->tx_err)
+		if (!up->dma || up->dma->tx_err ||
+		    up->dma->tx_state == UART8250_TX_PAUSED)
 			serial8250_tx_chars(up);
-		else if (!up->dma->tx_running)
+		else if (!serial8250_tx_dma_active(up->dma))
 			__stop_tx(up);
 	}
 }
@@ -2905,7 +2935,11 @@ void serial8250_update_uartclk(struct uart_port *port, unsigned int uartclk)
 		if (!tty_port_initialized(tport))
 			return;
 
-		serial8250_do_set_termios(port, &tty->termios, NULL);
+		if (serial8250_begin_termios(up_to_u8250p(port), &tty->termios,
+					     NULL, true)) {
+			serial8250_do_set_termios(port, &tty->termios, NULL);
+			serial8250_end_termios(up_to_u8250p(port));
+		}
 
 		return;
 	}
@@ -3109,10 +3143,17 @@ static void
 serial8250_set_termios(struct uart_port *port, struct ktermios *termios,
 		       const struct ktermios *old)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+
+	if (!serial8250_begin_termios(up, termios, old, false))
+		return;
+
+	/* The port mutex serializes the original request and its replay. */
 	if (port->set_termios)
 		port->set_termios(port, termios, old);
 	else
 		serial8250_do_set_termios(port, termios, old);
+	serial8250_end_termios(up);
 }
 
 void serial8250_do_set_ldisc(struct uart_port *port, struct ktermios *termios)
@@ -3855,6 +3896,9 @@ static void console_msr_handler(struct irq_work *iwp)
 int serial8250_console_setup(struct uart_port *port, char *options, bool probe)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
+	int old_cflag = port->cons ? port->cons->cflag : 0;
+	unsigned int old_ispeed = port->cons ? port->cons->ispeed : 0;
+	unsigned int old_ospeed = port->cons ? port->cons->ospeed : 0;
 	int baud = 9600;
 	int bits = 8;
 	int parity = 'n';
@@ -3881,8 +3925,25 @@ int serial8250_console_setup(struct uart_port *port, char *options, bool probe)
 	else if (probe)
 		baud = probe_baud(port);
 
+	if (up->dma) {
+		guard(uart_port_lock_irqsave)(port);
+		up->dma->termios_rejected = false;
+	}
+
 	ret = uart_set_options(port, port->cons, baud, parity, bits, flow);
+	if (!ret && up->dma) {
+		guard(uart_port_lock_irqsave)(port);
+		if (up->dma->termios_rejected) {
+			up->dma->termios_rejected = false;
+			ret = -EBUSY;
+		}
+	}
 	if (ret) {
+		if (port->cons) {
+			port->cons->cflag = old_cflag;
+			port->cons->ispeed = old_ispeed;
+			port->cons->ospeed = old_ospeed;
+		}
 		if (port->dev)
 			pm_runtime_put(port->dev);
 		return ret;

-- 
2.53.0

