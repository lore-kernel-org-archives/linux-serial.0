Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955181;
	b=zp7LnHj3Rxd5kFSr64rHfEDxl4G5QxetAmL5nsYqU5HziXu6/i2VftK9LRiy0g2Ev+09
	 HuYAiv6hti0pG2vc9Wa6QV+uJubgT1u7qNhyuOWO9gkxeBKWs/v0LQgShUz0ZKA5NZrFg
	 PZ1Quie70Ndk9IKh6l4qEAriEJM3RBCwbB5kKB4nK8R+TruqBxZObKP6QlbxN5D2FAVk3
	 a/whirriuw3UCqv17CcETYUAG2P/SvyPGsqmAIkItbczmjaFGwivL6mppxeEuf1e3yhP7
	 nMTYhOEpB013xux8JtL1UwSVIW5UFDu5V3IgEtOJ7E70MYbtCv93V+DaFnEP8kGdWOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4UuKI/2iGMqErqcCMt61mXOhBNSxSWC9zG2+PdOP3nw=;
	b=bFDkaGeLbbQ8wQVZM+z6gezsKIzoV33CYJw9l6ZR9x3Zf5gO4L3FgwTCyYjD9L9iqMwG
	 nTtb360YQ9qMABWNYft0e8XqOX7h6QmcoF89h8SsEKMF6t6dimhAlh17TA8FnV/Rk6aD2
	 joM3hlwGYznpGK6iAuZGjhFy7OS9F/FOxptrytJtOjwWnNeARvMF52u6YtZ3sd0CKAfkI
	 M9BaR/BBJgrJkeMGHTmbwcZ/XAHA8W5epKCpzBf2NdZa+lKG1oILIZ6dPoSeN+u50UIeX
	 TVzOX3USUhqQNBcCb/LPn/iL7fp4cMW12BkodPEdeZZ84ktZYRvuIMPW4YPIEyIvSyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohO1F6iR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF8F606A31A;
	Fri, 11 Dec 2026 02:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohO1F6iR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9FC81F0093B;
	Fri, 11 Dec 2026 02:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796955181;
	bh=4UuKI/2iGMqErqcCMt61mXOhBNSxSWC9zG2+PdOP3nw=;
	h=From:To:Cc:Subject:Date;
	b=ohO1F6iR/qjfhXkI062Rh2wBr4z1x5fVPHTL+po7DHi5cANI2f5/JizhUckE2OgUz
	 qKiDTyYUwdmdOeDOX4+qvci6GfDeodv5mGT3uoqEvoIiIb5/a96pHIoMVVLJ1JirIw
	 Hz0xQKmIl1Ii3tE3aLw8QULsYdq6tJGOgcD7a0gghlmjdQZHyEizaZS8lmelPFnyaF
	 vwLmrCya3xGIjBQ/dXB9HD6qH6cCJHPckp38hby0P8O7KEVw9yWlpmwudXd+9lG73y
	 oAKf3d8b+C2UCy5HD2tQhOQYFgwI+AV1WlNjkNC2V8lyN5/JyrvbKrlE5asH/f1eBk
	 dD3+KCIkZJ48w==
From: Jisheng Zhang <jszhang@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH] serial: 8250_dw: flush stalled RX DMA with a software timer
Date: Fri, 11 Dec 2026 09:52:36 +0800
Message-ID: <20261211015236.7976-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

An RX DMA transfer can drain the FIFO and suppress the UART RX timeout.
If the sender stops before the DMA descriptor completes, received bytes
can remain buffered in memory without being delivered to the TTY.

Arm a software timer for DesignWare RX channels that use DMA-side
flow control and report burst-granularity residue. If the residue
stops changing, pause the channel, snapshot the residue, and
terminate the descriptor before pushing the received bytes to the
TTY. Shut down the timer before releasing the DMA channel.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 drivers/tty/serial/8250/8250.h     |   6 ++
 drivers/tty/serial/8250/8250_dma.c | 102 ++++++++++++++++++++++++++---
 drivers/tty/serial/8250/8250_dw.c  |  13 +++-
 3 files changed, 109 insertions(+), 12 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..07bfd8f37039 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -11,6 +11,7 @@
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
 #include <linux/dmaengine.h>
+#include <linux/timer.h>
 
 #include "../serial_mctrl_gpio.h"
 
@@ -48,6 +49,11 @@ struct uart_8250_dma {
 	size_t			rx_size;
 	size_t			tx_size;
 
+	struct timer_list	rx_timer;
+	struct uart_8250_port	*rx_timer_port;
+	u32			rx_last_residue;
+	bool			rx_dma_timeout;
+
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..0da206da7603 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -38,13 +38,25 @@ static void __dma_tx_complete(void *param)
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
 
+static void serial8250_rx_dma_push(struct uart_8250_port *p, size_t count)
+{
+	struct uart_8250_dma *dma = p->dma;
+	struct tty_port *tty_port = &p->port.state->port;
+
+	tty_insert_flip_string(tty_port, dma->rx_buf, count);
+	p->port.icount.rx += count;
+	dma->rx_running = 0;
+	if (dma->rx_timer_port)
+		timer_delete(&dma->rx_timer);
+
+	tty_flip_buffer_push(tty_port);
+}
+
 static void __dma_rx_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma	*dma = p->dma;
-	struct tty_port		*tty_port = &p->port.state->port;
 	struct dma_tx_state	state;
 	enum dma_status		dma_status;
-	int			count;
 
 	/*
 	 * New DMA Rx can be started during the completion handler before it
@@ -55,13 +67,7 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 	if (dma_status == DMA_IN_PROGRESS)
 		return;
 
-	count = dma->rx_size - state.residue;
-
-	tty_insert_flip_string(tty_port, dma->rx_buf, count);
-	p->port.icount.rx += count;
-	dma->rx_running = 0;
-
-	tty_flip_buffer_push(tty_port);
+	serial8250_rx_dma_push(p, dma->rx_size - state.residue);
 }
 
 static void dma_rx_complete(void *param)
@@ -180,6 +186,65 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	dma->tx_running = 0;
 }
 
+static void serial8250_rx_dma_arm_timer(struct uart_8250_port *p)
+{
+	u64 timeout_ns = 4ULL * p->port.frame_time;
+	unsigned long delay = max(nsecs_to_jiffies(timeout_ns), msecs_to_jiffies(20));
+
+	mod_timer(&p->dma->rx_timer, jiffies + delay);
+}
+
+static void serial8250_rx_dma_timeout(struct timer_list *timer)
+{
+	struct uart_8250_dma *dma = timer_container_of(dma, timer, rx_timer);
+	struct uart_8250_port *p = dma->rx_timer_port;
+	struct dma_tx_state state;
+	unsigned long flags;
+	enum dma_status status;
+
+	uart_port_lock_irqsave(&p->port, &flags);
+	/* A new descriptor may have rearmed the timer while we took the lock. */
+	if (!dma->rx_running || timer_pending(timer))
+		goto unlock;
+
+	status = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
+	if (status == DMA_IN_PROGRESS) {
+		if (state.residue != dma->rx_last_residue) {
+			dma->rx_last_residue = state.residue;
+			goto rearm;
+		}
+
+		/* An empty UART FIFO cannot signal the end of this burst. */
+		if (dmaengine_pause(dma->rxchan))
+			goto rearm;
+
+		status = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
+		if (status == DMA_IN_PROGRESS)
+			goto rearm;
+		dma->rx_last_residue = state.residue;
+	}
+	/* A descriptor that completed during the pause has its own callback. */
+	if (status != DMA_PAUSED)
+		goto unlock;
+
+	if (dma->rx_last_residue > dma->rx_size) {
+		dma->rx_last_residue = state.residue;
+		goto rearm;
+	}
+
+	/* A stop can change the hardware residue. Keep the paused snapshot. */
+	if (dmaengine_terminate_async(dma->rxchan))
+		goto rearm;
+
+	serial8250_rx_dma_push(p, dma->rx_size - dma->rx_last_residue);
+	goto unlock;
+
+rearm:
+	serial8250_rx_dma_arm_timer(p);
+unlock:
+	uart_port_unlock_irqrestore(&p->port, flags);
+}
+
 int serial8250_rx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
@@ -204,6 +269,11 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 
 	dma_async_issue_pending(dma->rxchan);
 
+	if (dma->rx_timer_port) {
+		dma->rx_last_residue = dma->rx_size;
+		serial8250_rx_dma_arm_timer(p);
+	}
+
 	return 0;
 }
 
@@ -231,6 +301,7 @@ int serial8250_request_dma(struct uart_8250_port *p)
 				  dma->tx_dma_addr : p->port.mapbase;
 	dma_cap_mask_t		mask;
 	struct dma_slave_caps	caps;
+	bool			use_rx_timer;
 	int			ret;
 
 	/* Default slave configuration parameters */
@@ -262,6 +333,10 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto release_rx;
 	}
 
+	/* We need progress within the single RX DMA buffer. */
+	use_rx_timer = dma->rx_dma_timeout && dma->rxchan->device->device_tx_status &&
+		       caps.residue_granularity == DMA_RESIDUE_GRANULARITY_BURST;
+
 	dmaengine_slave_config(dma->rxchan, &dma->rxconf);
 
 	/* Get a channel for TX */
@@ -310,6 +385,11 @@ int serial8250_request_dma(struct uart_8250_port *p)
 
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
+	if (use_rx_timer) {
+		dma->rx_timer_port = p;
+		timer_setup(&dma->rx_timer, serial8250_rx_dma_timeout, 0);
+	}
+
 	return 0;
 err:
 	dma_release_channel(dma->txchan);
@@ -326,9 +406,13 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	if (!dma)
 		return;
 
+	if (dma->rx_timer_port)
+		timer_shutdown_sync(&dma->rx_timer);
+
 	/* Release RX resources */
 	dmaengine_terminate_sync(dma->rxchan);
 	dma->rx_running = 0;
+	dma->rx_timer_port = NULL;
 	dma_free_coherent(dmaengine_get_dma_device(dma->rxchan), dma->rx_size,
 			  dma->rx_buf, dma->rx_addr);
 	dma_release_channel(dma->rxchan);
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..66d7a12e13a9 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -770,9 +770,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {
-		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
-		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
-		up->dma = &data->data.dma;
+		struct uart_8250_dma *dma = &data->data.dma;
+
+		dma->rxconf.src_maxburst = p->fifosize / 4;
+		dma->txconf.dst_maxburst = p->fifosize / 4;
+		/*
+		 * UART-side flow control has its own RX DMA abort sequence.
+		 * Use the software timer with DMA-controller flow control.
+		 */
+		dma->rx_dma_timeout = !dma->rxconf.device_fc;
+		up->dma = dma;
 	}
 
 	data->data.uport = serial8250_register_8250_port(up);
-- 
2.55.0

