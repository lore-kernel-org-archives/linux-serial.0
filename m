Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377856;
	b=U5XAuqZzbC31tSS0c4ESnmqNt6/40MqMg85xQk4zEg9kvI+NrSd9sIVIpeJa8t7lMUTf
	 A/66IV3PnprFGgqjz4KDFiwUzCV5jdogvpUrHsFtrpDxSU1InfuRLJhKwXwgDcZM53b1D
	 eprupGicrjTTFwSIi4JnjrufCsGvKagnSMiHw6tMmihSez92/Sovp9ZLzzvjGY9SrpEUX
	 4RY/9aO+D5xtHw++VD21pZubfIfBlZjX8pJHUogm2Hr5VPGJeBqgPKa1XLjRiZu5kpd1W
	 b2jiULYVD99xJYB2JtYo/WPOm5uKXY4qN/dw8OCUelW/t3F7NTRkQ7daO/tZx+DqPCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=M/jL3JvixvPI5lTBQ+1Ft7OuUVXXPOAPmlLhcALw0wo=;
	b=i/b+w/50LEYrHm+a9EAqEVPDIttD0xDMZwo5jVs18Ik5IOH6OS3PbgnktGdGYg6HvhKz
	 a+WdsxcopbcRqPPV7uMtwUQCU3j0VbVN/QCiYpO6SjgNgcZfW7xOP/zh8vkBUAnSxowPG
	 Rmtr1fLOZCCbcJqxXqlJGLQZ1ikhbg50CPfQ0eFowS5fpkEH26r0XtQGIeBjKWH4Io15V
	 hP9x8rCdutq9XXFWnBiaF32Zc941lFxchQDm4h1zQ/f5bgFZgKqMLWHKH13RkaVnzQUuy
	 D5GuPJYU660BFjLc7aOn6404uFt88T+GZmdtF4Hn545dGo5vdrlGYOaQWHplH+h59rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5h42lhU;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508A3606A322
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 09:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5h42lhU
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4b8587b395aso487312fac.3
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 01:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377855; x=1796982655; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M/jL3JvixvPI5lTBQ+1Ft7OuUVXXPOAPmlLhcALw0wo=;
        b=t5h42lhUhBMTKu6Sr0IjWUDMeoOn0PV9D2JVMb+1txJy8YAJhPX1zUDa4VQb+VnEht
         nFdaVUAf2N22TdMTJQlnAP4H/LO+6xkV4us987SKl1UYlRL+9dy3RkBZRcDPdKg0TXfn
         dVdQr81m5Jc8AFPsMSm920d+a5f+G5HRjpJJIdCphoXh5f2VYGhRAaho0DsnQPpo1ypO
         u6/wdC+NNqQmkYoiuno4LZQomqagQI52xew+qAxLtQD3P39L54YsuJuUBffJOlgfuuet
         CfTjUzJas9P3N12Xk8IcWySG7Xgs6FcC6Qgjg6tYf/P1J9kqo0kH/HH2tuqPBnRP5YLH
         /quw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377855; x=1796982655;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M/jL3JvixvPI5lTBQ+1Ft7OuUVXXPOAPmlLhcALw0wo=;
        b=esTaYrLEe3EEZgUPymunJ0F4QG7HdT/XoCQ1Vz/VmyP2jUcsIozpCmPnE4hXH5wgOf
         FnYT9hwgSjeciXI3G8W5m02mQrGEu+5pp8Gz7RzOxLQlNBpH1QEfqQnX6W//BCc/uIvt
         O5r+8zKVQh+T4Ihz1Iz2I246/l82u3ODa4iTDS38QYrRpR0E9IMnqmMGfdqOfFOuR6ot
         yYyhwU0afKRzWfxT+a62MM2M9nzOHaG8CLSBGSqwswB9wmWfN4fwThKI789JDI6gjEfJ
         QM7XyTxbHa0UT+RvKFL/VsVeXQUQ8tnjwGKhzGLu/yTW3ObsJWAQ2cjJWakvJZJRDVyA
         Jp2A==
X-Forwarded-Encrypted: i=1; AL+hErG/aQUBR/HsnjjXvO8AU0MfvGTWiMvm1hemW04t1egeIpgVJXnT75naPzHNAO/zKYG2cQBUOYFtmh/m3Ko=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Qr4NOryuaBC7rx7lLGRaYKG0SZ4nM73oMUbYTT0CdmIFe5Z8Y
	yVel9q9hCkwr+MDfWx1rlTHvTcdf8E/hbaNWRvQoJVUB611bdVKRHvn6
X-Gm-Gg: AZFdTZdQ4FzqyJ3mxWMPvRFk9w7O4JiKHzoK7M5ytnWa4VPCTq5a//6jhTqhwknRuN1
	ztSGQVlfmb57P01J2lyScnuXPhc5LOGnkBHMB4CArUvhnIUjmEJBpx4RyA0xI9s/H9Z+5UcnziG
	x2q5+n31JjLzJKmdswJMThYqv06k+vxeFFy+xuGTizrgORe9D/HESJYeE9JvKx6H0Nm+0B4oFYZ
	e7SlYXUWHp3WIrL1aveFiKf+xsfDZ7YoszMQXhIeI67Stej2Ocul3QM5DqFrQfqAzLY2ZBMLptx
	ipF7fjoNRDub7i6HcIs0a9aB6bws8X8ekdiQPf7XBPDwIPbt637WtE5zQ2fnGBiG3qhF7ZJS018
	QMkFntXCDOVgcWWCs/0JzPvhy8QudxB8QAbvK/0FNRnwQFe8MG5BY2EHQNL2rRQK60KSODJgpZJ
	7bGC4krzK9WWtRphizzPlp708jBO2+sm+VBBFJfmOld/yRmbo8SBXM5g0MTWOWbN3jiw8Hdhqx6
	FdkuI/Mjb1X1fAXIGIchxbOUWShNqGbL5EJ5b5GmBYaYU2yXNnHkSOJOKVWwtJg+73Q8MXQEKeF
	cB0ao/xZcco613iwb7maduu/pJWZWDHR52Q41250AvRn6aL6FgfO3WkmUqw3Es64yLxNq8YOcL/
	aYZIGasA0C8itB9GRuVE76/xEzTegvqWVCX0x0E5+/FKvOMEcYiQH3hASGkPbGS/WkubNXjN6r/
	saafm0c6ooM5NmkYFU9UDJV366c/02r+INuTbntAtRZLmXRBaapmFL3Wc=
X-Received: by 2002:a05:6870:2e05:b0:4a7:4324:1814 with SMTP id 586e51a60fabf-4e3d85a14d6mr1014273fac.59.1796377855262;
        Fri, 04 Dec 2026 01:50:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c2005e86sm1010293fac.17.2026.12.04.01.50.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:50:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:50:31 -0700
Subject: [PATCH v2] serial: 8250: prevent DMA callbacks from restarting a
 closing port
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
Message-Id: <20261204-submit-serial-8250-dma-shutdown-v1-v2-1-ebc7ee4852f1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WPz26EIBDGX8VwLiKiZrOnfY/GA+As0FW0MFo3G
 9+9sCa9N5k5fPPnm9+8SITgIJJr8SIBNhfd7JOoPwqirfQGqBuSJnVVd7yqOY2rmhzSvCZHeqn
 big6TpNGuOMw/nm6ctkKoZuiae9MqkoyWAHe3v4989qdOLl+gMTvnCSUjUBWk1zaXEJ8sJfWwY
 25bF3EOzzfkxrPNv3hScCoGoUFchO54czOTdGOp54n0xwkU4HtNz+NJeQJhALgWFnGJV8aMw/I
 BwcNYzsGwZVUs6omNzq87Oxt5hpkA5mEzf5lk8fdHfxy/VS+lgm4BAAA=
X-Change-ID: 20261021-submit-serial-8250-dma-shutdown-v1-533b4d64f45b
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Disabling UART interrupts does not prevent a DMA completion callback from
running. A TX callback can submit more data or enable THRI after shutdown
has cleared IER. An RX callback can also submit a new receive if data is
still present. A callback already running when terminate_sync() starts
can therefore restart the channel whose buffers are about to be freed.

Mark DMA as shutting down under the port lock when disabling interrupts.
Check that state under the same lock in the completion callbacks and
submission paths, so callbacks either finish before the shutdown boundary
or leave the channel stopped. The DMA provider's synchronization still
has to drain callbacks before release_dma() frees their resources.

Apply the same boundary to OMAP, which has its own shutdown and DMA
callbacks but shares the channel-request and release helpers. Check it
in MediaTek's receive callback after taking the port lock as well: its
earlier private shutdown check cannot serialize a callback that has
already passed that check. Reset the state after requesting channels
on the next open. Leave the Broadcom integrated DMA path, which manages
its own shutdown state, unchanged.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-shutdown-v1-v1-1-3d3ce383c614@gmail.com
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_dma.c  | 17 ++++++++++++++---
 drivers/tty/serial/8250/8250_mtk.c  |  3 +++
 drivers/tty/serial/8250/8250_omap.c | 15 ++++++++++++---
 drivers/tty/serial/8250/8250_port.c |  2 ++
 5 files changed, 33 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..457732e941af 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -51,6 +51,8 @@ struct uart_8250_dma {
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
+	/* Protected by the UART port lock. */
+	bool			shutting_down;
 };
 
 struct old_serial_port {
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..5f52ed5c14c3 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -19,11 +19,13 @@ static void __dma_tx_complete(void *param)
 	unsigned long	flags;
 	int		ret;
 
+	uart_port_lock_irqsave(&p->port, &flags);
+	if (dma->shutting_down)
+		goto out;
+
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	uart_port_lock_irqsave(&p->port, &flags);
-
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -35,6 +37,7 @@ static void __dma_tx_complete(void *param)
 	if (ret || !dma->tx_running)
 		serial8250_set_THRI(p);
 
+out:
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
 
@@ -71,6 +74,8 @@ static void dma_rx_complete(void *param)
 	unsigned long flags;
 
 	uart_port_lock_irqsave(&p->port, &flags);
+	if (dma->shutting_down)
+		goto out;
 	if (dma->rx_running)
 		__dma_rx_complete(p);
 
@@ -80,6 +85,7 @@ static void dma_rx_complete(void *param)
 	 */
 	if (!dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
 		p->dma->rx_dma(p);
+out:
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
 
@@ -94,6 +100,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	int i;
 	int ret;
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (dma->tx_running) {
 		if (up->x_char) {
 			dmaengine_pause(dma->txchan);
@@ -185,7 +194,7 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 	struct uart_8250_dma		*dma = p->dma;
 	struct dma_async_tx_descriptor	*desc;
 
-	if (dma->rx_running)
+	if (dma->shutting_down || dma->rx_running)
 		return 0;
 
 	serial8250_do_prepare_rx_dma(p);
@@ -308,6 +317,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	scoped_guard(uart_port_lock_irqsave, &p->port)
+		dma->shutting_down = false;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 4e16cfb05a85..cb0b4598ad07 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -106,6 +106,8 @@ static void mtk8250_dma_rx_complete(void *param)
 		return;
 
 	uart_port_lock_irqsave(&up->port, &flags);
+	if (dma->shutting_down)
+		goto out;
 
 	dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	total = dma->rx_size - state.residue;
@@ -131,6 +133,7 @@ static void mtk8250_dma_rx_complete(void *param)
 
 	mtk8250_rx_dma(up);
 
+out:
 	uart_port_unlock_irqrestore(&up->port, flags);
 }
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index ed0b8f125332..665f1f692f83 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -780,6 +780,8 @@ static void omap_8250_shutdown(struct uart_port *port)
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
+		if (up->dma)
+			up->dma->shutting_down = true;
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
@@ -963,6 +965,8 @@ static void __dma_rx_complete(void *param)
 
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(&p->port);
+	if (dma->shutting_down)
+		return;
 
 	/*
 	 * If the tx status is not DMA_COMPLETE, then this is a delayed
@@ -1019,6 +1023,9 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
@@ -1080,11 +1087,13 @@ static void omap_8250_dma_tx_complete(void *param)
 	bool			en_thri = false;
 	struct omap8250_priv	*priv = p->port.private_data;
 
+	guard(uart_port_lock_irqsave)(&p->port);
+	if (dma->shutting_down)
+		return;
+
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	guard(uart_port_lock_irqsave)(&p->port);
-
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -1123,7 +1132,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->tx_running)
+	if (dma->shutting_down || dma->tx_running)
 		return 0;
 	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..a6b8de8f2e1f 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2446,6 +2446,8 @@ void serial8250_do_shutdown(struct uart_port *port)
 	 * Synchronize UART_IER access against the console.
 	 */
 	scoped_guard(uart_port_lock_irqsave, port) {
+		if (up->dma)
+			up->dma->shutting_down = true;
 		up->ier = 0;
 		serial_port_out(port, UART_IER, 0);
 	}

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261021-submit-serial-8250-dma-shutdown-v1-533b4d64f45b

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

