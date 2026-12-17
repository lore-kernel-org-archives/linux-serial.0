Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531717;
	b=vRya7dog+zN2lH8SLlSsQfj2DK0WB5b3UE+N52IsE0quC+sU8BKmZCW9pbrn902jQYcX
	 tUy55yQL1zWiBZJg30/51HewQt0GUKia6FGfGt83DpV2ofXrTQhhiim1bQ3j6XRPT+2DB
	 Q1ncCh4FIqzc8SK7uv+K3YhVmfN1VBKnRpjL9acecBlQXzw+iFZdWJwOTwcKR+dxKrdD5
	 D67DiXzmgnEUI4YUYm/uuyTHKwGGAVASpn5FjLfgEFcaB0m9uRZnKYo0GR04/DDjzAnW1
	 ZAUJHo8bobguI0OvO5xK1yD6cFIZPOMuiok1FQCTXkDkBJ5XQZ36byRLKVBbtgiDUIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dLVFJdlLUfpWxKQLGVngOK7SKQpRRw9wl5F9QYymhQ4=;
	b=DGXAMEpRQShJrCxsU5OwzLn4ckJsh9eztn0cEI37fZKGkKZse9gL807WP+qe204yCn4h
	 CsdzTIwCHRVox+IzppgwHp/EO+0oT597VQOOHJsSZBv77J3WKYREjHPOvyz//N+k/1DIv
	 lH2S0znIzibQzy8WF6eyRVXISNFcyFRkP1GxDDB4350tcQZ+NahbeJk5ECrYOXB7GEFXB
	 oX07zHrZzoDemJM3NiMUn0fdj31bVhhMeHWdvvCXrv4sQwxYfPzKU7Z4mKhjCc0p+paFu
	 on+XUvbf1d5JRZMRw9TpQV9aiRhjOKqnsnfBv4BJI1ni878awiE9VrAkkxNeaEmReEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r0eFZcU/";
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12230606A33A
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12230606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0eFZcU/
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ad5f20016so743487eaf.1
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531716; x=1798136516; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dLVFJdlLUfpWxKQLGVngOK7SKQpRRw9wl5F9QYymhQ4=;
        b=r0eFZcU/K1xTYONvt8hpWOCmSkXiRwo56C7Tb/dZvLp2LMkZ78hHSsJb9UzlhZWUlW
         mP6G23duiK1nqv4LwIDMTaLOHYz43RZtR8XXiP73ZErJTZiJqy/XNaaOa40nT1R4Cny4
         +qXpmc6YbhKzJWPFe6C6yw6aHxKhYwEr0DCThBIhVFTkuKPQNdWcn42uQJyDBiryY0x6
         2O15io9+dDNW7WYi5ZLwfjG6WDwfegwvtxj5lN+oRxtqT6ZmmCpUqvcvqmX0lzLWXrgu
         76/uw7rZv4G/nESJFiTsxRalkYjNPLsnsjHH8bKyLE/JWXn6l0q9Vn9zdeJoLY44JvWt
         HYNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531716; x=1798136516;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dLVFJdlLUfpWxKQLGVngOK7SKQpRRw9wl5F9QYymhQ4=;
        b=r95vepNpPiO9st8Wq9EnZXfWs61LNsVKgtGqTAgK7flo//c+mddpvArtzWk5MSlSWZ
         J/2P58RHsyLRYYjX1Hr+CG4fg7KzwQfze96QKG9qRueb6864laiSnvzkZXpkcjrZzzi9
         pfkUMZp04bfErBCe6lZloXIDFnCcJXMh+xsvFNerB5Rrec9rFETruTcAopmtPVO67brA
         opghtduO1gzhpBvd6LJF/MPym5CC6SftANh5SHDaizc19ur9n3DQ+bv+uy5qW1VUXjXB
         tq2iH77MRXiIvH44cDuc0eCHpL+crzoIYkZHl4l+SZ1+JSeok3YigFItkDCjcYQVLftU
         N3sA==
X-Gm-Message-State: AB4q+uEsD23b0XNMxO/s9j4Qd8MhdwMCWO6CaZcyl3WDCa67gtL6RlLt
	jgPyi/EqQUzhulW3fdRC11b73LbpTZyP3kZ+W5Zs8EkAgB/8PXtjat2a
X-Gm-Gg: AZFdTZeoZOruDd9TO8OO+NnuSKI2wsnr0Nibk7Ob7XKJ03x4vi78B22SfFsi75qZR+R
	EhQTNmdexISqvNpmll+jcpEaIm+1oZIN4nIIDD4r+E3dyqE9+TrvKwTKM5tX7Ux4viAx0MJFX1R
	GDwyD7u5JpgMVmBv6Bf+aTzD4uV3zBUbuWXJ0kY89xmk5Lp3N/fGRQ32bk+TqjeKY2uZuuFUYYb
	Sy4CCVoFH1q6soUAECNZcoqSNmRceg8U0Xk/XtCz0tCXfHxCF9wqatMSEb3jRIw2G3YSIDdPewA
	XIsU+9pTSyratqxPXdYOGT6UkI7DVzyKwv17LWQvEdQ6Q2tK2HCZgXaK/wM2sCrvQknZBVxhlcA
	M9sGmqu3JP3j89SmupHXvQgWxMNT3bVE0uEZRjlI27SW+AlbzoiNJjQ0KdlP1Dw8QB/KRZtj/Ht
	qeJUbGAg/rmCzGt+5gRw+nYig5YV6MWIsOH7/HSLi5JgGgJBKl5ylAd0wBib2ls2ZIlG57XE42V
	BpqNGu1yweyRPvg5n+N0kprK+mLExhvhvKAmRTy/mEbTuC+tID0P1pLYYB8BvloBzwYoZNm3SUp
	0gn4q+LgMI6DKsHV2+rgO4IlY2SuOQ707DLwAsrYQlzerDghk/B0i3XURpNbU8Rw/drLBAA+kHJ
	+GrEXzxhyHgRY+sgQiWb95+0Zd/42LJi2DQ8YO3mqha6p9HDML470W3arfusQtMAVkAD6VhN6k8
	naVdPkYwZH+ZINuIB1KS0GzBr+0YlqSTZHZqa3a8bpw04IAviNhNZGcAkgjpYJepR28xQJPkjFd
	RQc
X-Received: by 2002:a05:6820:e097:b0:71b:df4:1b35 with SMTP id 006d021491bc7-725d81371admr1376974eaf.49.1797531715986;
        Thu, 17 Dec 2026 10:21:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b00782f0sm8250627fac.0.2026.12.17.10.21.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:21:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:21:43 -0700
Subject: [PATCH v3 3/4] serial: 8250: serialize live RS-485 changes with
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
Message-Id: <20261217-submit-serial-8250-fixes-v1-v3-3-a80192238cd4@gmail.com>
References: <20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com>
In-Reply-To: <20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Tony Lindgren <tony@atomide.com>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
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
pending output afterwards. Console writers bypass start_tx(), so keep
the existing GPIO ordering on consoles with sleeping GPIOs; this avoids
rejecting previously valid TIOCSRS485 requests.

Track a flushed DMA transfer until synchronization on every port
that can use software direction control. Even without optional GPIOs,
an ioctl could otherwise enable RS-485 while an earlier transfer can
still refill the FIFO. Retry queued data as before, but only force a
final idle interrupt for direction control or TX runtime PM.

Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
Fixes: 07c30ea5861f ("serial: Do not hold the port lock when setting rx-during-tx GPIO")
Cc: "Matwey V. Kornilov" <matwey@sai.msu.ru>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 33 +++++++++++++-
 drivers/tty/serial/8250/8250_core.c |  5 +++
 drivers/tty/serial/8250/8250_dma.c  |  9 ++--
 drivers/tty/serial/8250/8250_omap.c | 16 ++++++-
 drivers/tty/serial/8250/8250_port.c | 19 ++++++++
 drivers/tty/serial/serial_core.c    | 90 +++++++++++++++++++++++++++++--------
 include/linux/serial_core.h         |  4 ++
 7 files changed, 152 insertions(+), 24 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 97e25a219541..d91b3a59221e 100644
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
 
@@ -434,6 +435,9 @@ static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
 		return;
 	}
 
+	if (port->rs485_configuring)
+		return;
+
 	if (p->dma->tx_dma(p) || (force_thri && !p->dma->tx_running))
 		serial8250_set_THRI(p);
 }
@@ -483,6 +487,33 @@ static inline void serial8250_tx_dma_pause(struct uart_8250_port *p) { }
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
index b007860205eb..88426b5a9133 100644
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
@@ -187,14 +188,16 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
 	 * holding the uart port spinlock.
 	 */
-	if (p->em485 && !dma->shutting_down) {
+	if (p->rs485_start_tx && !dma->shutting_down) {
 		/* A paused channel cannot write THR while DLAB selects DLL. */
 		paused = !dmaengine_pause(dma->txchan);
 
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
index bebba84e724c..887b9fcff546 100644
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
index 0b588273f947..f224c8d288c3 100644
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
@@ -1518,27 +1528,69 @@ static int uart_set_rs485_config(struct tty_struct *tty, struct uart_port *port,
 	if (ret)
 		return ret;
 	uart_sanitize_serial_rs485(port, &rs485);
-	uart_set_rs485_termination(port, &rs485);
-	uart_set_rs485_rx_during_tx(port, &rs485);
+
+	/* A busy rejection cannot undo a GPIO transition during TX. */
+	defer_gpios = port->quirks & UPQ_RS485_GPIO_AFTER_CONFIG;
+	/*
+	 * Atomic console output bypasses the TX-start fence. Preserve the
+	 * previous GPIO ordering when a console GPIO can sleep.
+	 */
+	if (defer_gpios && uart_console(port) &&
+	    ((port->rs485_term_gpio && gpiod_cansleep(port->rs485_term_gpio)) ||
+	     (port->rs485_rx_during_tx_gpio &&
+	      gpiod_cansleep(port->rs485_rx_during_tx_gpio))))
+		defer_gpios = false;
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
@@ -2412,7 +2464,7 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 		return 0;
 	}
 
-	uport->suspended = 1;
+	WRITE_ONCE(uport->suspended, 1);
 
 	if (tty_port_initialized(port)) {
 		const struct uart_ops *ops = uport->ops;
@@ -2475,7 +2527,7 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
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

