Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409666;
	b=UMAWfbtz1KS5gdu4BnJO7zE3hmJ8NKj1bLmE7OSVGNexrXQp2rojbzQTZsPMeC5yvkCV
	 Ul4wgCNyPetuz+uYRg1zsSI9uSKo0DgpsxhYoUULfJejLyMPqZZ9e567yyp5x76iV22/f
	 Lkikx71we4PIDT3yCpkDhyZcCMMADCA47n7WsRXpSPSfsVBysiGznFnrvCBWXeffjW8hN
	 M3gHMa6wcmGv7G5kVvFQKED7v0/Cf744xL+/I/9tor4sXCoiIBfcLFNGiuO6qz96xMPIe
	 VnM2U63xa7aC/EDMFz+bbPbUZ4rVm3vGNUHzBjTui3OxJ4C6OqUE6ERZhamCxEpr9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eKJSCpxAwcQKAw/WeoGC+WI4lwCyMhvzceaWWQCbqPM=;
	b=rY8Mbuxbopj3edYuZnvR+CXfabMmXwq7j30PAy/UQU7vHTjWGfqef2cuI+HDgsxdXCcq
	 yTXZiemNZQ5DSi14KiZH4ydaSXmhOWfcbQ8mPtF0WGsH7zJGReEzu9dNsE21L41v4MRfP
	 ULaCQ9/fVTvY6fn9CSzR4+c9sv8PTHIeEOp0yva+ovf4uVP3PxXk6ubOtdmRpIyFWkf8N
	 ULDogmnpD51d05I3kv2ycDBw8gEqwhKoSegE/0WOWex9FGbQetscHPQ+Pgd94G05LJmYj
	 ov02CmyLGVotrPY/RdsyooqpCX64BA96gs+3EPK9KiW2MPsJd6Fie2uuYucyrAewANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goyo7ngw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E4D606A321
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goyo7ngw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2C761F01562;
	Wed, 16 Dec 2026 08:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409665;
	bh=eKJSCpxAwcQKAw/WeoGC+WI4lwCyMhvzceaWWQCbqPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=goyo7ngwsXvgbBaX87ZZDWOtH7ClejzQFtdfW6PcW4LL9artkcaq3juQTr4pkM9YW
	 AcdqQ5+nrNwHe4JCE1uewmPnimbZR+deQzkbdS+UrPo9YVtfK/D9TmC7RJKD7YJFZy
	 GF3R6fbOy2iY59SO7YZQ7JnhAnk+rFTrQPBYZdzTd08BDsynAw8LqUNgMrcgsXwWP3
	 H6jxpuMDrHxuFfRTTiLJ9h+9ABiJ6us9Pdx3MAhbq9YGGWqwktBQ3LPlHHwVLwDE/l
	 n+qmO2QXIiW7vq28i1C9/qRVYldIt/FjUmlX9C7HLSiIokOyZHtueMIF0u/N4pXvix
	 AinsGqcOOW9BA==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	Kumaravel Thiagarajan <kumaravel.thiagarajan@microchip.com>
Subject: [PATCH 15/19] serial: 8250_pci1xxxx: use guard()s
Date: Wed, 16 Dec 2026 09:27:17 +0100
Message-ID: <f9ca32502217aca0e3aebf78f88d15ee6140f7ff.1797409533.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797409533.git.jirislaby@kernel.org>
References: <cover.1797409533.git.jirislaby@kernel.org>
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

Convert the port->lock, tport->mutex and uart port lock handling in
pci1xxxx_handle_irq(), pci1xxxx_port_suspend() and
pci1xxxx_port_resume() to guard() and scoped_guard().

This drops the explicit unlocks and the flags variables. The locked
regions are unchanged: every unlock was immediately followed by the end
of its scope or by the final return.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Cc: Kumaravel Thiagarajan <kumaravel.thiagarajan@microchip.com>
---
 drivers/tty/serial/8250/8250_pci1xxxx.c | 26 ++++++++++---------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_pci1xxxx.c b/drivers/tty/serial/8250/8250_pci1xxxx.c
index 607245041509..00eb518c1020 100644
--- a/drivers/tty/serial/8250/8250_pci1xxxx.c
+++ b/drivers/tty/serial/8250/8250_pci1xxxx.c
@@ -530,7 +530,6 @@ static void pci1xxxx_tx_burst(struct uart_port *port, u32 uart_status)
 
 static int pci1xxxx_handle_irq(struct uart_port *port)
 {
-	unsigned long flags;
 	u32 status;
 
 	status = pci1xxxx_read_burst_status(port);
@@ -538,7 +537,7 @@ static int pci1xxxx_handle_irq(struct uart_port *port)
 	if (status & UART_BST_STAT_IIR_INT_PEND)
 		return 0;
 
-	spin_lock_irqsave(&port->lock, flags);
+	guard(spinlock_irqsave)(&port->lock);
 
 	if (status & UART_BST_STAT_LSR_RX_MASK)
 		pci1xxxx_rx_burst(port, status);
@@ -546,8 +545,6 @@ static int pci1xxxx_handle_irq(struct uart_port *port)
 	if (status & UART_BST_STAT_LSR_THRE)
 		pci1xxxx_tx_burst(port, status);
 
-	spin_unlock_irqrestore(&port->lock, flags);
-
 	return 1;
 }
 
@@ -555,24 +552,23 @@ static bool pci1xxxx_port_suspend(struct uart_8250_port *up)
 {
 	struct uart_port *port = &up->port;
 	struct tty_port *tport = &port->state->port;
-	unsigned long flags;
 	bool ret = false;
 	u8 wakeup_mask;
 
-	mutex_lock(&tport->mutex);
+	guard(mutex)(&tport->mutex);
+
 	if (port->suspended == 0 && port->dev) {
 		wakeup_mask = readb(up->port.membase + UART_WAKE_MASK_REG);
 
-		uart_port_lock_irqsave(port, &flags);
-		port->mctrl &= ~TIOCM_OUT2;
-		port->ops->set_mctrl(port, port->mctrl);
-		uart_port_unlock_irqrestore(port, flags);
+		scoped_guard(uart_port_lock_irqsave, port) {
+			port->mctrl &= ~TIOCM_OUT2;
+			port->ops->set_mctrl(port, port->mctrl);
+		}
 
 		ret = (wakeup_mask & UART_WAKE_SRCS) != UART_WAKE_SRCS;
 	}
 
 	writeb(UART_WAKE_SRCS, port->membase + UART_WAKE_REG);
-	mutex_unlock(&tport->mutex);
 
 	return ret;
 }
@@ -581,19 +577,17 @@ static void pci1xxxx_port_resume(struct uart_8250_port *up)
 {
 	struct uart_port *port = &up->port;
 	struct tty_port *tport = &port->state->port;
-	unsigned long flags;
 
-	mutex_lock(&tport->mutex);
+	guard(mutex)(&tport->mutex);
+
 	writeb(UART_BLOCK_SET_ACTIVE, port->membase + UART_ACTV_REG);
 	writeb(UART_WAKE_SRCS, port->membase + UART_WAKE_REG);
 
 	if (port->suspended == 0) {
-		uart_port_lock_irqsave(port, &flags);
+		guard(uart_port_lock_irqsave)(port);
 		port->mctrl |= TIOCM_OUT2;
 		port->ops->set_mctrl(port, port->mctrl);
-		uart_port_unlock_irqrestore(port, flags);
 	}
-	mutex_unlock(&tport->mutex);
 }
 
 static int pci1xxxx_suspend(struct device *dev)
-- 
2.56.1

