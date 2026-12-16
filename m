Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409669;
	b=CkjYXFOd+Yl9N9V03tuPuBzfNvzW/KfOBprtzVTANfCHkMKhLGSRVY4jK36NcKjJ/CQQ
	 D11Jm8eh9zrLBdNNf4pY6p4t9/PI+7AnANKblLduYhZVdhtuZKWhP3RjaxspM1Bv8hDiU
	 P/bjIPLhc778dw42j8+sDGlWE38YI04PR0vR+v2+ZoXU4WZbYahTkOCQselqsz2ZYkJb5
	 DeiRmeH/CIl0ViRl4tzZqMX14PVRnKXEnART+oyT0zB8xDSXrsjwFE6ByQZqEmxIVGmyd
	 lakEXL1HXrElPn7pKhFWTulK8Exse2b8wXJOUkZg1WRCopVHMbuZAPLQkbQrS3SNfFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o38qhutd+pGKC7JOohlXL0SBGCUKDduUpi9flrT6pPc=;
	b=ZwgpOEP3c2rRpdvglyI9HBc1v0zY+iDD3LRwoSn/+rnXAIj01oQzGhcGyMEf6/5gyJ6R
	 Sp6NmTZotGo4PZPZHMNiqEZDtYHDZKO/0YXLHTWXUjGwMH5dbGrAo8x6hXM5lBm7nWYyp
	 FlFYRL/n8MRdlw6Wg2M01F+oMnjm3OJofSuitX0Tg6wHFaWegpq7EmKDa/qvdTm0M3q9Z
	 CGZsmbjOb+2VVYylxuAWPEeF/Mje5uUBWBLDE8P1QNswS0UYqGZQeYq49GblrddkK604R
	 vL1owQUf0oiytvjhmcuyxQ/H9iK1rfaJ6sedlDA/LE1UjHrcL8RwXRpzQuAxcRbKstw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kn8W8cF7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A766606A322
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kn8W8cF7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6161F01565;
	Wed, 16 Dec 2026 08:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409669;
	bh=o38qhutd+pGKC7JOohlXL0SBGCUKDduUpi9flrT6pPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kn8W8cF7QI8Gk/NGBzezowTydqQalUHlvGy2OPBsY61Knd9t8s6NUAWkHVjKmrX3J
	 6CMKyEqlYMWSabfVDcBdF3M5X+KAZScfm4Szjdm/Gym1eHC3P599vABorgdX7/Al1P
	 wPiF5PCZNWN4RoG3MghEx/gJJAuwbZrYJbEM6iG3zbma91RAR8BNUKI3SYI5uo8ZBE
	 0EgaFlkfh5DreHWnZ1lF9vVejgo6jKKGA9ZFfVocxXywaaq66C+dXk1LRKw2ULwVi0
	 bror9rFHA3xnCRR0VnCHrjNuqrVM6Yp2JXZttGCPJBbUK3vUkvZ1oCC8LwqE7ipYc/
	 l7NuqpwVQm7DQ==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 17/19] serial: lantiq: use guard()s
Date: Wed, 16 Dec 2026 09:27:19 +0100
Message-ID: <90839a76e2b26cabb845775cc6ca52bf9e2948bd.1797409533.git.jirislaby@kernel.org>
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

Use guard()s and scoped_guard()s for ltq_port->lock instead of the
open-coded spin_lock_irqsave()/spin_unlock_irqrestore() pairs.

This simplifies the code by dropping the explicit unlocks and the flags
variables. The locked regions are unchanged. In particular,
lqasc_start_tx() is still called from lqasc_tx_int() without the lock
held, and the IRQ request/free in startup/shutdown stay outside it.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/serial/lantiq.c | 134 ++++++++++++++++--------------------
 1 file changed, 60 insertions(+), 74 deletions(-)

diff --git a/drivers/tty/serial/lantiq.c b/drivers/tty/serial/lantiq.c
index fc75476c0935..16e0b78f4e38 100644
--- a/drivers/tty/serial/lantiq.c
+++ b/drivers/tty/serial/lantiq.c
@@ -149,16 +149,14 @@ static bool lqasc_tx_ready(struct uart_port *port)
 static void
 lqasc_start_tx(struct uart_port *port)
 {
-	unsigned long flags;
 	struct ltq_uart_port *ltq_port = to_ltq_uart_port(port);
 	u8 ch;
 
-	spin_lock_irqsave(&ltq_port->lock, flags);
+	guard(spinlock_irqsave)(&ltq_port->lock);
+
 	uart_port_tx(port, ch,
 		lqasc_tx_ready(port),
 		writeb(ch, port->membase + LTQ_ASC_TBUF));
-	spin_unlock_irqrestore(&ltq_port->lock, flags);
-	return;
 }
 
 static void
@@ -232,57 +230,55 @@ lqasc_rx_chars(struct uart_port *port)
 static irqreturn_t
 lqasc_tx_int(int irq, void *_port)
 {
-	unsigned long flags;
 	struct uart_port *port = (struct uart_port *)_port;
 	struct ltq_uart_port *ltq_port = to_ltq_uart_port(port);
 
-	spin_lock_irqsave(&ltq_port->lock, flags);
-	__raw_writel(ASC_IRNCR_TIR, port->membase + LTQ_ASC_IRNCR);
-	spin_unlock_irqrestore(&ltq_port->lock, flags);
+	scoped_guard(spinlock_irqsave, &ltq_port->lock)
+		__raw_writel(ASC_IRNCR_TIR, port->membase + LTQ_ASC_IRNCR);
+
 	lqasc_start_tx(port);
+
 	return IRQ_HANDLED;
 }
 
 static irqreturn_t
 lqasc_err_int(int irq, void *_port)
 {
-	unsigned long flags;
 	struct uart_port *port = (struct uart_port *)_port;
 	struct ltq_uart_port *ltq_port = to_ltq_uart_port(port);
 
-	spin_lock_irqsave(&ltq_port->lock, flags);
+	guard(spinlock_irqsave)(&ltq_port->lock);
+
 	__raw_writel(ASC_IRNCR_EIR, port->membase + LTQ_ASC_IRNCR);
 	/* clear any pending interrupts */
 	asc_update_bits(0, ASCWHBSTATE_CLRPE | ASCWHBSTATE_CLRFE |
 		ASCWHBSTATE_CLRROE, port->membase + LTQ_ASC_WHBSTATE);
-	spin_unlock_irqrestore(&ltq_port->lock, flags);
+
 	return IRQ_HANDLED;
 }
 
 static irqreturn_t
 lqasc_rx_int(int irq, void *_port)
 {
-	unsigned long flags;
 	struct uart_port *port = (struct uart_port *)_port;
 	struct ltq_uart_port *ltq_port = to_ltq_uart_port(port);
 
-	spin_lock_irqsave(&ltq_port->lock, flags);
+	guard(spinlock_irqsave)(&ltq_port->lock);
+
 	__raw_writel(ASC_IRNCR_RIR, port->membase + LTQ_ASC_IRNCR);
 	lqasc_rx_chars(port);
-	spin_unlock_irqrestore(&ltq_port->lock, flags);
+
 	return IRQ_HANDLED;
 }
 
 static irqreturn_t lqasc_irq(int irq, void *p)
 {
-	unsigned long flags;
 	u32 stat;
 	struct uart_port *port = p;
 	struct ltq_uart_port *ltq_port = to_ltq_uart_port(port);
 
-	spin_lock_irqsave(&ltq_port->lock, flags);
-	stat = readl(port->membase + LTQ_ASC_IRNCR);
-	spin_unlock_irqrestore(&ltq_port->lock, flags);
+	scoped_guard(spinlock_irqsave, &ltq_port->lock)
+		stat = readl(port->membase + LTQ_ASC_IRNCR);
 	if (!(stat & ASC_IRNCR_MASK))
 		return IRQ_NONE;
 
@@ -328,33 +324,31 @@ lqasc_startup(struct uart_port *port)
 {
 	struct ltq_uart_port *ltq_port = to_ltq_uart_port(port);
 	int retval;
-	unsigned long flags;
 
 	if (!IS_ERR(ltq_port->clk))
 		clk_prepare_enable(ltq_port->clk);
 	port->uartclk = clk_get_rate(ltq_port->freqclk);
 
-	spin_lock_irqsave(&ltq_port->lock, flags);
-	asc_update_bits(ASCCLC_DISS | ASCCLC_RMCMASK, (1 << ASCCLC_RMCOFFSET),
-		port->membase + LTQ_ASC_CLC);
-
-	__raw_writel(0, port->membase + LTQ_ASC_PISEL);
-	__raw_writel(
-		((TXFIFO_FL << ASCTXFCON_TXFITLOFF) & ASCTXFCON_TXFITLMASK) |
-		ASCTXFCON_TXFEN | ASCTXFCON_TXFFLU,
-		port->membase + LTQ_ASC_TXFCON);
-	__raw_writel(
-		((RXFIFO_FL << ASCRXFCON_RXFITLOFF) & ASCRXFCON_RXFITLMASK)
-		| ASCRXFCON_RXFEN | ASCRXFCON_RXFFLU,
-		port->membase + LTQ_ASC_RXFCON);
-	/* make sure other settings are written to hardware before
-	 * setting enable bits
-	 */
-	wmb();
-	asc_update_bits(0, ASCCON_M_8ASYNC | ASCCON_FEN | ASCCON_TOEN |
-		ASCCON_ROEN, port->membase + LTQ_ASC_CON);
-
-	spin_unlock_irqrestore(&ltq_port->lock, flags);
+	scoped_guard(spinlock_irqsave, &ltq_port->lock) {
+		asc_update_bits(ASCCLC_DISS | ASCCLC_RMCMASK, (1 << ASCCLC_RMCOFFSET),
+			port->membase + LTQ_ASC_CLC);
+
+		__raw_writel(0, port->membase + LTQ_ASC_PISEL);
+		__raw_writel(
+			((TXFIFO_FL << ASCTXFCON_TXFITLOFF) & ASCTXFCON_TXFITLMASK) |
+			ASCTXFCON_TXFEN | ASCTXFCON_TXFFLU,
+			port->membase + LTQ_ASC_TXFCON);
+		__raw_writel(
+			((RXFIFO_FL << ASCRXFCON_RXFITLOFF) & ASCRXFCON_RXFITLMASK)
+			| ASCRXFCON_RXFEN | ASCRXFCON_RXFFLU,
+			port->membase + LTQ_ASC_RXFCON);
+		/* make sure other settings are written to hardware before
+		 * setting enable bits
+		 */
+		wmb();
+		asc_update_bits(0, ASCCON_M_8ASYNC | ASCCON_FEN | ASCCON_TOEN |
+			ASCCON_ROEN, port->membase + LTQ_ASC_CON);
+	}
 
 	retval = ltq_port->soc->request_irq(port);
 	if (retval)
@@ -369,17 +363,14 @@ static void
 lqasc_shutdown(struct uart_port *port)
 {
 	struct ltq_uart_port *ltq_port = to_ltq_uart_port(port);
-	unsigned long flags;
 
 	ltq_port->soc->free_irq(port);
 
-	spin_lock_irqsave(&ltq_port->lock, flags);
-	__raw_writel(0, port->membase + LTQ_ASC_CON);
-	asc_update_bits(ASCRXFCON_RXFEN, ASCRXFCON_RXFFLU,
-		port->membase + LTQ_ASC_RXFCON);
-	asc_update_bits(ASCTXFCON_TXFEN, ASCTXFCON_TXFFLU,
-		port->membase + LTQ_ASC_TXFCON);
-	spin_unlock_irqrestore(&ltq_port->lock, flags);
+	scoped_guard(spinlock_irqsave, &ltq_port->lock) {
+		__raw_writel(0, port->membase + LTQ_ASC_CON);
+		asc_update_bits(ASCRXFCON_RXFEN, ASCRXFCON_RXFFLU, port->membase + LTQ_ASC_RXFCON);
+		asc_update_bits(ASCTXFCON_TXFEN, ASCTXFCON_TXFFLU, port->membase + LTQ_ASC_TXFCON);
+	}
 	if (!IS_ERR(ltq_port->clk))
 		clk_disable_unprepare(ltq_port->clk);
 }
@@ -393,7 +384,6 @@ lqasc_set_termios(struct uart_port *port, struct ktermios *new,
 	unsigned int divisor;
 	unsigned int baud;
 	unsigned int con = 0;
-	unsigned long flags;
 	struct ltq_uart_port *ltq_port = to_ltq_uart_port(port);
 
 	cflag = new->c_cflag;
@@ -448,35 +438,33 @@ lqasc_set_termios(struct uart_port *port, struct ktermios *new,
 	/* set error signals  - framing, parity  and overrun, enable receiver */
 	con |= ASCCON_FEN | ASCCON_TOEN | ASCCON_ROEN;
 
-	spin_lock_irqsave(&ltq_port->lock, flags);
+	scoped_guard(spinlock_irqsave, &ltq_port->lock) {
+		/* set up CON */
+		asc_update_bits(0, con, port->membase + LTQ_ASC_CON);
 
-	/* set up CON */
-	asc_update_bits(0, con, port->membase + LTQ_ASC_CON);
+		/* Set baud rate - take a divider of 2 into account */
+		baud = uart_get_baud_rate(port, new, old, 0, port->uartclk / 16);
+		divisor = uart_get_divisor(port, baud);
+		divisor = divisor / 2 - 1;
 
-	/* Set baud rate - take a divider of 2 into account */
-	baud = uart_get_baud_rate(port, new, old, 0, port->uartclk / 16);
-	divisor = uart_get_divisor(port, baud);
-	divisor = divisor / 2 - 1;
+		/* disable the baudrate generator */
+		asc_update_bits(ASCCON_R, 0, port->membase + LTQ_ASC_CON);
 
-	/* disable the baudrate generator */
-	asc_update_bits(ASCCON_R, 0, port->membase + LTQ_ASC_CON);
+		/* make sure the fractional divider is off */
+		asc_update_bits(ASCCON_FDE, 0, port->membase + LTQ_ASC_CON);
 
-	/* make sure the fractional divider is off */
-	asc_update_bits(ASCCON_FDE, 0, port->membase + LTQ_ASC_CON);
+		/* set up to use divisor of 2 */
+		asc_update_bits(ASCCON_BRS, 0, port->membase + LTQ_ASC_CON);
 
-	/* set up to use divisor of 2 */
-	asc_update_bits(ASCCON_BRS, 0, port->membase + LTQ_ASC_CON);
+		/* now we can write the new baudrate into the register */
+		__raw_writel(divisor, port->membase + LTQ_ASC_BG);
 
-	/* now we can write the new baudrate into the register */
-	__raw_writel(divisor, port->membase + LTQ_ASC_BG);
+		/* turn the baudrate generator back on */
+		asc_update_bits(0, ASCCON_R, port->membase + LTQ_ASC_CON);
 
-	/* turn the baudrate generator back on */
-	asc_update_bits(0, ASCCON_R, port->membase + LTQ_ASC_CON);
-
-	/* enable rx */
-	__raw_writel(ASCWHBSTATE_SETREN, port->membase + LTQ_ASC_WHBSTATE);
-
-	spin_unlock_irqrestore(&ltq_port->lock, flags);
+		/* enable rx */
+		__raw_writel(ASCWHBSTATE_SETREN, port->membase + LTQ_ASC_WHBSTATE);
+	}
 
 	/* Don't rewrite B0 */
 	if (tty_termios_baud_rate(new))
@@ -599,7 +587,6 @@ static void
 lqasc_console_write(struct console *co, const char *s, u_int count)
 {
 	struct ltq_uart_port *ltq_port;
-	unsigned long flags;
 
 	if (co->index >= MAXPORTS)
 		return;
@@ -608,9 +595,8 @@ lqasc_console_write(struct console *co, const char *s, u_int count)
 	if (!ltq_port)
 		return;
 
-	spin_lock_irqsave(&ltq_port->lock, flags);
+	guard(spinlock_irqsave)(&ltq_port->lock);
 	lqasc_serial_port_write(&ltq_port->port, s, count);
-	spin_unlock_irqrestore(&ltq_port->lock, flags);
 }
 
 static int __init
-- 
2.56.1

