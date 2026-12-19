Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654792;
	b=WeBUH8fxEIT3knGfJug1exN1DkHzjmVLolZvsNzSnOgyvEe5BKoKwiWkK5+JSdeGRe64
	 M5L0Zy9/7On97R/JxdL9QUTSDTONTjPCSFvJMsBd87qAYB/hNBJ3fzYHVo1jP+BFTCIAP
	 hJ4AShRZAzgkvtk5zaYR3qUVMXR06EzhjVb7NOIv1keejj2ux3eL418tUNvkpcgkK57P6
	 dfCk7RdQtHsP/3nIJXChFfM1PQdXvAX7N6w/bCTiNbz7VVSERo2V0DauupsAQKeGqR2OH
	 rMGxeZcppVIkqoIo/oZeSiuGcESyg/PKCcDCixUP2sr395dWae3NRM5DFKFJJ69DpsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KjDuXwRd5I05HjM/j0o87irgz2sBvhaKhb+WE3WmTcQ=;
	b=m/hEx8W8k/bi83KDBELIkcZ6vhe7Jn+jIoLVEf9ASdS2HYpn52XVRclxcVr7CwObXvkW
	 xjXw9BhmUkDmkJ6XITHIU4XJSwBKDCJ5jCXmVuEEXOMWo4WMR36YidVEquE6pELNHQIpT
	 u9DEBQ5ffDrooFBo0q7oKad9nRtpkKO5BvaVCaC0Zq/khuBMMZPfOcjttd8kd5KqklQsP
	 zR4DoCpBQdrpiRrcM88VGDi6dL8nKe+g2GS0swmI5W1mEXjaR7Ip3bWPmuPNlmVUxhNDJ
	 BJcTvqrmLf/9vKh1DoiFO2U78EZ7aM9UsZfjyOMyHXvynLaxKNv0fu3x3zG46CuIuiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILFKv2KV;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A609606A681
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 04:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A609606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILFKv2KV
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so1528950fac.3
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654790; x=1798259590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjDuXwRd5I05HjM/j0o87irgz2sBvhaKhb+WE3WmTcQ=;
        b=ILFKv2KVD/BCBsNlnjavRF7D0bFhHGcReCStX/fWUnpGCWJkxEPh8aVoyUstL4+CfV
         ZqTao2YyKw273x+n1DiJllTn08/GvXF6ayIw8Tyy/1nOOu/x+eHUA9/abZOlF1jU82WX
         oqtZLJF1J2iLBwjaSnrcnIZflQeB8tta5hpGFnVg3uQKQBrB8NNKEGL21lf3yUQGNn7/
         LVvkGm2vnoxgUGIHXSb1LXUgyWbvWnf6+Q1uAajarp6mpzY8Gc3I4/RSplK3wm5IXP46
         sjg0ghvRWAicB92KvhAiLag56A66coGm8U4ZXx7Boo4Us44SE6K5oKdMSkjGhXGK95Xr
         wH7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654790; x=1798259590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjDuXwRd5I05HjM/j0o87irgz2sBvhaKhb+WE3WmTcQ=;
        b=RrJ9seAm6n9QriP7tE+CCGaXtHoewfylVVGWrooX/0hp7k555u2Y3cJHbzZksHunjY
         NtG9/nRpUUz9yaaGoKEeo4txlDirA9Iz/H7/7RWHM/pdyYmqvnbVX44nlS7mjLgFmWtc
         ZYcJVXnfsEdWc0AW2mZ/qhRQoJFut57DoA8mFQQt9ZuR3KK0xGbwuRYpnEm7l/fDkXey
         P2bBeVehmQRkX0+ZtDFk+ffH/PHTh0n32PGEUEG7EpQJJWBX8PZ63yhQG9OGlOg+Ehuv
         QUeLZa2c9KlQVyDUjtVph9ARBqNiQp88begAkcFEmCWwhqFZlHfR577QAlX6HTYtXXZK
         64yQ==
X-Forwarded-Encrypted: i=1; AL+hErEvY2yCOWRenKP+zsqtgzvTeQz/t4dUo0GEGqy9G35fB38NCLFeu48WiEp2tiC/NWIBqi8rqSLGlsFg9/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcUEyS2TtY4J6iVSHkIomsevfYRoIBgnaMMWVU2JCitGyBCs11
	eNNfe0FwH6OPbGYykzguqTzxa5CMiKrvdARtjDiz/jpepfnP701Gy42R
X-Gm-Gg: AZFdTZf594FebCQUNZiAaCbyYHvayK3TV/PJN5obkZWxmNT1DefpbcXNr2OEIuP40jN
	j3j17oLmzy3WZwMr/8UsWpjC8PSJAV+VLdIMEuONQnCfjBTaTDRIlnPQ63Hdb5VJMPN7ODjSPls
	rxNRDHZFgdsT0hm7833iJiduOzeiNyo3xAPZjAjesu6w5ccUZnspJiFn2xwasQEpXyc0SnX9pcJ
	8IUAJdTHGju6vuU4e9OrpbqczObwGhAd+mJq5NGe7poJX0PNfC6HpPjPOQOQkd3y8LKjACZCdNk
	f4EeilbTxCSEeWu14QcswTJO6g6rDOCLZ2uKhW5LRsVrOPu6UF/lFYWR9/WnYMsuUddZUYVfGrd
	OJJnKHM9xvvZX+ReEorz5evA4xD5oGVOPYwukl5j7Cy5X6IbIQ2Il7EGStZrfcBKJ8zLaqC4MaH
	8Iyij7rlF9WpR6yeu+vMu8P1LcVuhK+Eri9jmHAUEYxOtM4ZzqLDm3lLm0519Yf/uwxWYHgJ2rg
	yi60nDZ/PMtAok42LHDbp+z0F9eHhxiVVHhFfh3yg4qOmDR6giXDHJnpO+4+ypKQSTr3AP/+fPn
	x8GYwj7x3MV+asoWIQ3gCqRs3q9p153rtXIKtZWeuha5+DflAxWw+Spnkn2kNYHUcZv0xh1r2UD
	G7haPDrhP7uk2Em8dQdqi6s/U6ImzPRMOVM5YCLtYVnX5EWfwDj9RXwJ6ySLdHISIaRAFyUIxuA
	Ghu9hNLln9EsYsAOGqpkNEV/Rs+yzpNbD8d3rZWsLXmffzCgFUhHIEk9WwPR2j9C6G7/9ht+QXc
	THSEA==
X-Received: by 2002:a05:6870:248:b0:4a6:f317:5e9a with SMTP id 586e51a60fabf-5121a2df670mr486134fac.16.1797654790500;
        Fri, 18 Dec 2026 20:33:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:53 -0700
Subject: [PATCH v18 03/15] serial: 8250: prevent DMA callbacks from
 restarting a closing port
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-3-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Lino Sanfilippo <l.sanfilippo@kunbus.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 linux-rpi-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Disabling UART interrupts does not prevent a DMA completion callback from
running. A TX callback can submit more data or enable THRI after shutdown
has cleared IER. An RX callback can also submit a new receive if data is
still present. A callback already running when terminate_sync() starts
can therefore restart the channel whose buffers are about to be freed.

Mark DMA as shutting down under the port lock before releasing the port.
Check that state under the same lock in the completion callbacks and
submission paths, so callbacks either finish before the shutdown boundary
or leave the channel stopped. The DMA provider's synchronization still
has to drain callbacks before release_dma() frees their resources.

Account for completed TX before checking the shutdown flag. Suspend
retains the transmit FIFO, so leaving a completed block in it would
send those bytes again on resume. A flush already sets tx_size to
zero to suppress accounting for discarded data.

Suspend and live reconfiguration keep the TTY open but release the
RX buffer. Flush it under the port lock before stopping DMA, so the
received prefix is delivered once and no callback can rearm it.
Clear rx_running even when a pause or status query fails: a provider
may mark a terminated cookie complete with no valid residue, and a
late callback must not then deliver the entire stale buffer. A
timeout handler that reaches the lock after shutdown begins uses the
same flush path. On close or hangup, discard the pending receive
instead. The line discipline may already be gone, leaving bytes
pushed into the flip buffer for the next open.

Classic DW DMA can invoke a completion from its status query. Let
the locked caller consume the result in that case instead of taking
the same lock recursively. A concurrent callback still takes the lock.

On OMAP, clear the IER2 receive mask even when discarding input.
Set the shutdown flag and flush RX under the same port lock
used by the completion callback. Otherwise a pending callback can
start another receive between the flush and the flag update, leaving
the new block undelivered when the channel is released.

The MediaTek RX callback now checks its private shutdown state under
the port lock. Let a callback that owns a completed block finish
copying it, but check the common shutdown flag under that lock before
queuing another transfer.

On hangup, flush input again after the receiver stops. A completion
can queue input after the line discipline's first flush but before
the UART shutdown gate closes. Drop the port mutex before flushing
and keep the tty lock across the operation to exclude reopen.

Reset the shutdown flag when requesting channels on the next open.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Fixes: 56dc5074cbec ("serial: 8250_dma: Rearm DMA Rx if more data is pending")
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 16 +++++++++++
 drivers/tty/serial/8250/8250_dma.c  | 54 ++++++++++++++++++++++++++++++-------
 drivers/tty/serial/8250/8250_mtk.c  |  2 +-
 drivers/tty/serial/8250/8250_omap.c | 34 ++++++++++++++++++-----
 drivers/tty/serial/8250/8250_port.c |  8 ++++++
 drivers/tty/serial/serial_core.c    | 12 ++++++---
 6 files changed, 105 insertions(+), 21 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 26de0a64ba78..ab38aa540f8a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -11,6 +11,7 @@
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
 #include <linux/dmaengine.h>
+#include <linux/tty.h>
 
 #include "../serial_mctrl_gpio.h"
 
@@ -43,6 +44,7 @@ struct uart_8250_dma {
 
 	dma_cookie_t		rx_cookie;
 	dma_cookie_t		tx_cookie;
+	struct task_struct	*rx_query;
 
 	void			*rx_buf;
 
@@ -54,8 +56,22 @@ struct uart_8250_dma {
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
+	/* Protected by the UART port lock. */
+	bool			shutting_down;
 };
 
+/* Suspend and live port reconfiguration retain the receiving tty. */
+static inline bool serial8250_keep_rx(struct uart_port *port)
+{
+	struct tty_struct *tty = tty_port_tty_get(&port->state->port);
+	bool keep = tty && !READ_ONCE(tty->closing) &&
+		    !test_bit(TTY_HUPPING, &tty->flags) &&
+		    !test_bit(TTY_HUPPED, &tty->flags);
+
+	tty_kref_put(tty);
+	return keep;
+}
+
 struct old_serial_port {
 	unsigned int uart;
 	unsigned int baud_base;
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index ea488e4cd3b7..88e531cd5f05 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -31,14 +31,36 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
+	if (dma->shutting_down)
+		goto out;
+
 	ret = serial8250_tx_dma(p);
 	if (ret || !dma->tx_running)
 		serial8250_set_THRI(p);
 
+out:
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
 
-static void __dma_rx_complete(struct uart_8250_port *p)
+/*
+ * Some controllers (notably classic DW DMA) can invoke the callback
+ * inline from tx_status(). The caller already owns the port lock and
+ * handles that completion. A callback on another CPU must still wait.
+ */
+static enum dma_status serial8250_rx_dma_status(struct uart_8250_port *p,
+					       struct dma_tx_state *state)
+{
+	struct uart_8250_dma *dma = p->dma;
+	enum dma_status status;
+
+	lockdep_assert_held_once(&p->port.lock);
+	WRITE_ONCE(dma->rx_query, current);
+	status = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, state);
+	WRITE_ONCE(dma->rx_query, NULL);
+	return status;
+}
+
+static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
 {
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tty_port = &p->port.state->port;
@@ -51,10 +73,15 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 	 * could acquire port's lock and it might still be ongoing. Don't to
 	 * anything in such case.
 	 */
-	dma_status = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
+	dma_status = serial8250_rx_dma_status(p, &state);
 	if (dma_status == DMA_IN_PROGRESS)
 		return;
 
+	/* Only an explicit flush can consume a paused transfer at shutdown. */
+	if (dma->shutting_down && dma_status != DMA_COMPLETE &&
+	    !(flush && dma_status == DMA_PAUSED))
+		return;
+
 	count = dma->rx_size - state.residue;
 
 	copied = tty_insert_flip_string(tty_port, dma->rx_buf, count);
@@ -71,15 +98,15 @@ static void dma_rx_complete(void *param)
 	struct uart_8250_dma *dma = p->dma;
 	unsigned long flags;
 
+	if (READ_ONCE(dma->rx_query) == current)
+		return;
+
 	uart_port_lock_irqsave(&p->port, &flags);
 	if (dma->rx_running)
-		__dma_rx_complete(p);
+		__dma_rx_complete(p, false);
 
-	/*
-	 * Cannot be combined with the previous check because __dma_rx_complete()
-	 * changes dma->rx_running.
-	 */
-	if (!dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
+	/* Deliver a completed block on suspend, but don't rearm the UART. */
+	if (!dma->shutting_down && !dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
 		p->dma->rx_dma(p);
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
@@ -96,6 +123,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	int i;
 	int ret;
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (dma->tx_running) {
 		if (up->x_char) {
 			dmaengine_pause(dma->txchan);
@@ -185,7 +215,7 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 	struct uart_8250_dma		*dma = p->dma;
 	struct dma_async_tx_descriptor	*desc;
 
-	if (dma->rx_running)
+	if (dma->shutting_down || dma->rx_running)
 		return 0;
 
 	serial8250_do_prepare_rx_dma(p);
@@ -214,7 +244,9 @@ void serial8250_rx_dma_flush(struct uart_8250_port *p)
 		return;
 
 	dmaengine_pause(dma->rxchan);
-	__dma_rx_complete(p);
+	__dma_rx_complete(p, true);
+	/* A terminated cookie may later report COMPLETE with no valid residue. */
+	dma->rx_running = 0;
 	dmaengine_terminate_async(dma->rxchan);
 }
 EXPORT_SYMBOL_GPL(serial8250_rx_dma_flush);
@@ -311,6 +343,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	scoped_guard(uart_port_lock_irqsave, &p->port)
+		dma->shutting_down = false;
 	dma->port = p;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 3913fb11959e..6aab0ff59a7a 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -187,7 +187,7 @@ static void mtk8250_dma_rx_complete(void *param)
 		mtk8250_rx_status(up);
 	mtk8250_rx_drain(up);
 	dma->rx_cookie = 0;
-	if (data->rx_status == DMA_RX_RUNNING)
+	if (data->rx_status == DMA_RX_RUNNING && !dma->shutting_down)
 		mtk8250_rx_dma(up);
 }
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 181916d964f9..a8f7b3751d35 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -767,12 +767,11 @@ static void omap_8250_shutdown(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct omap8250_priv *priv = port->private_data;
+	bool keep_rx = serial8250_keep_rx(port);
 
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
-		omap_8250_rx_dma_flush(up);
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -780,12 +779,25 @@ static void omap_8250_shutdown(struct uart_port *port)
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
+		if (up->dma) {
+			/* Prevent a completion from rearming RX after the flush. */
+			up->dma->shutting_down = true;
+			if (keep_rx)
+				omap_8250_rx_dma_flush(up);
+			else
+				up->dma->rx_running = 0;
+		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
 
 	disable_irq_nosync(port->irq);
 
+	/* Discarding RX bypasses the normal end-of-transfer unmask. */
+	if (priv->habit & UART_HAS_RHR_IT_DIS)
+		serial_out(up, UART_OMAP_IER2, serial_in(up, UART_OMAP_IER2) &
+			   ~UART_OMAP_IER2_RHR_IT_DIS);
+
 	serial8250_release_dma(up);
 	up->dma = NULL;
 
@@ -963,6 +975,8 @@ static void __dma_rx_complete(void *param)
 
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(&p->port);
+	if (dma->shutting_down)
+		return;
 
 	/*
 	 * If the tx status is not DMA_COMPLETE, then this is a delayed
@@ -1019,6 +1033,9 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
@@ -1088,14 +1105,19 @@ static void omap_8250_dma_tx_complete(void *param)
 
 	uart_xmit_advance(&p->port, dma->tx_size);
 
+	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
+		uart_write_wakeup(&p->port);
+
+	if (dma->shutting_down) {
+		priv->delayed_restore = 0;
+		return;
+	}
+
 	if (priv->delayed_restore) {
 		priv->delayed_restore = 0;
 		omap8250_restore_regs(p);
 	}
 
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
-
 	if (!kfifo_is_empty(&tport->xmit_fifo) && !uart_tx_stopped(&p->port)) {
 		int ret;
 
@@ -1122,7 +1144,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->tx_running)
+	if (dma->shutting_down || dma->tx_running)
 		return 0;
 	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 625a5bbd155c..c53ac35d9e15 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2432,6 +2432,7 @@ static int serial8250_startup(struct uart_port *port)
 void serial8250_do_shutdown(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
+	bool keep_rx = serial8250_keep_rx(port);
 	u32 lcr;
 
 	serial8250_rpm_get(up);
@@ -2441,6 +2442,13 @@ void serial8250_do_shutdown(struct uart_port *port)
 	 * Synchronize UART_IER access against the console.
 	 */
 	scoped_guard(uart_port_lock_irqsave, port) {
+		if (up->dma) {
+			up->dma->shutting_down = true;
+			if (keep_rx)
+				serial8250_rx_dma_flush(up);
+			else
+				up->dma->rx_running = 0;
+		}
 		up->ier = 0;
 		serial_port_out(port, UART_IER, 0);
 	}
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 0b588273f947..a242c01b35df 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
+#include <linux/tty_ldisc.h>
 #include <linux/slab.h>
 #include <linux/sched/signal.h>
 #include <linux/init.h>
@@ -1878,11 +1879,12 @@ static void uart_hangup(struct tty_struct *tty)
 
 	pr_debug("uart_hangup(%d)\n", tty->index);
 
-	guard(mutex)(&port->mutex);
-	uport = uart_port_check(state);
-	WARN(!uport, "hangup of detached port!\n");
+	scoped_guard(mutex, &port->mutex) {
+		uport = uart_port_check(state);
+		WARN(!uport, "hangup of detached port!\n");
+		if (!tty_port_active(port))
+			return;
 
-	if (tty_port_active(port)) {
 		uart_flush_buffer(tty);
 		uart_shutdown(tty, state);
 		scoped_guard(spinlock_irqsave, &port->lock)
@@ -1894,6 +1896,8 @@ static void uart_hangup(struct tty_struct *tty)
 		wake_up_interruptible(&port->open_wait);
 		wake_up_interruptible(&port->delta_msr_wait);
 	}
+	/* Discard RX queued after ldisc hangup. The tty lock excludes reopen. */
+	tty_ldisc_flush(tty);
 }
 
 /* uport == NULL if uart_port has already been removed */

-- 
2.53.0

