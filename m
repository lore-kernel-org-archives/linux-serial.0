Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168427;
	b=wBjSwcOo/b72FksSPLKs4Oo+WKqDEdd4QvDI4YqunePlaCw7FOn4L2Oz4IXl+u+M6W/x
	 /qpZJXyw7RFByHyU/Zb62chenQZz/x3KQjASstHLQfeWC8E5LNWvj+6DO+vtQqdFd2cRp
	 hcXFUZPOnOI19jKYdauQrH7T3lMGPwus4rsuwFflXXdEAB9NMt/GabEGiFsMp3UcNcoFn
	 7FoQCmZcdRDaGVYgs+/irAOmoKr20F05NZDO6KIesj9gdLw8wP416oS32Ug0tuHqjczrA
	 A2iNAaVmXNO2nFd8cvUHk4pcRVefnsfFSKKIuDJKYiGVnSsgAM0fHAnGMYTZyh/yCYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VmeGz0dirN4bOxvZmaCR8ohFeBKIdSUWnsTdBRrao7I=;
	b=Fw0+AcvJm4pdSBmLwQ3D2zojw+La0HT8JcPVlM6Ru4iMs0Da0hA8g6UFzBiF+cLOsDEX
	 /1E34NM9rCDkkKsSiOUs95tlL94c/jNUQcRrHWOGc83ky6khTLi90p4oqyGeeF2qj8K5g
	 jB3MaClrvL2rfcHGcAtKjb/X0D92YzpBFGoZ9CHS4g8Q8yrjYqst7PHJ+zqogcuHM71e5
	 48e23l91IXzhZoAwEVdOX7Rd9XQu82115BYaElv+BqheXOAXhAVFYCAgjU2+VQNpQ3GRF
	 NICaxCitTB479PXbGFdWl6aRTr2PbZpwRFBARQ/oKlF129sccwFIJxArq4P33s5+j3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ct+6BLrJ;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE828606A31D
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 13:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE828606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ct+6BLrJ
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so12669105ad.0
        for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 05:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168426; x=1797773226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmeGz0dirN4bOxvZmaCR8ohFeBKIdSUWnsTdBRrao7I=;
        b=Ct+6BLrJtEW7dq7sqH+tqvOtq/FpBA0Xxx3bgx8sIPPEnyCTyxgggLbKTSfHOHJEuK
         mSM0BJwHbU9DdczOb/IpgX+pZmO89aAilFoeRhBQ0hm2vPERLBtPbud9n0jboon62IN/
         geKwS1j/49XX4vZ2RNZd06Sbrc+tIEnUnOkQHK0PWJu7uw1udyBvA/fz+r0uxgiMuReT
         yshoVaxOa8CdEolKxL0Uv8PuBMcn2twKrUkyZkMRI3sO5pJyvhdsmVrtaKjL7eyvj7Ko
         2dhESBuVJd+uiWzuQ4+PwCNHEVsCho9cgr8CKieP6i8I0+U7F09F3cxwx0JzkCXNWPjQ
         Yvvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168426; x=1797773226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VmeGz0dirN4bOxvZmaCR8ohFeBKIdSUWnsTdBRrao7I=;
        b=BrW/cqN0NRN0JvhkrJ8hP+PwEufTsTBZ6yFO3xV7WyVYiEF5PPN1bZWBfoiEzK/wfH
         05E64qdFZ+w0CWhKWgkTh069jhNc6WWNYKAp1apCiLgq6ciQUhI/olYtqHwHNLHkgpP9
         vJHODEa3fDbCvRfnOpVqix0zmYNDmCDdcspUTbIEhu5EYh5iOFZY+U3NIJRXw/G1PXrv
         aEf1nSZ2omPFnewyA6DzzTk54tThsjyM94w8XnCIFQ/GNROYmyntigqyOVYd5dLaXTli
         7xhZ0iWNxQE6Rg6UVTR+PUyYGIWaOPRaQfXyrD+F7wqaSfzsAWDtpRdcK2vzvEHOhwkg
         5ULg==
X-Forwarded-Encrypted: i=1; AL+hErG7bxf3Rf7rgrnyrSLu7ys8xlyWw4krMiJ2g1FbcNhxf132IN4NViOcENdQH5ou+h1Pyjt8RiN5MB/sZ+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gDkMNkUIg4DFP0k9wLS2qQZ9+qjx6KOtaxpXcYs1CLr1SED7/
	2O/j+N93l9DSaHIOkUBg/vzStDSAplD6KRWx96Fy2eLYWWDs8aV0gl8c
X-Gm-Gg: AZFdTZcu8gZQ4ZvHsjewpndldyyaeseBVXA6VIkjrpLQ5OWlAiLcdPdFRRXR7jCwUa7
	0A8GqXMhdnco0EwJwbG3fJtCCHHXdQW8Y7OJHDyT0kBtQWuykMGHYWTuArdJ3L8GpENCqvjQ30D
	q1Vhm2YImsCbZoLWjObDTvZjVU2U/9rjR8wg67TaSy1wgFQaIv4qDBiivP3SPX7+Y2mIaupd+xy
	490la1i5bKCp5Lxe/Fnp2QXyGgfWtcZQtDKgfhU5q1Y0SqSoS2l8/eJeFMB3E82ipUswJ3P/fxq
	Nwm4UJXpN9OlYxEW4Ixh54IeZQuSMc4asc+zTa/zrzL84V+GcJWwLc2bo1qSy/8wT0B6UKjh8EW
	MKfOGq+ECme8Fm+DHDHxjhRbo2l8GUcq+kWJfyITZJfTnce/LfaMrl2nC8uiVQq9OMv15aowX/V
	f1L6ZEVA3tOpwseESe5riYEcfprB06s74LjJIPqNn5t15N+sphQdt4u00lLNMny+YQhYAkop/vo
	PgL1zwI7IalA2LEW9lZ/oCgxnZAvYWFrVSaikzn2EDnQPLKBg1+9/jDxBWbAo2HwtILan5eK+gp
	olffs3fJ6vnLM6yfS5VCQSp/hOKO7jg9atk72p/lj/KhT4YwKVuEt9ejmjOXvjLvY1RCS+PdI89
	cNF/ggwZN3fpKYn9ieB8=
X-Received: by 2002:a05:6a21:8285:b0:3fa:7d82:5e9b with SMTP id adf61e73a8af0-42342314ae7mr3204918637.64.1797168425967;
        Sun, 13 Dec 2026 05:27:05 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bb6f98edsm1006532a12.0.2026.12.13.05.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:27:05 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2 3/3] serial: pic32: Allow RX and TX IRQ handlers to be threaded
Date: Sun, 13 Dec 2026 21:26:05 +0800
Message-ID: <8fe51cf517dea676f95ae4bbc1d5e21818d35e2c.1797168239.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <5c1bdf0e0e00ba6ef1a651e307bb86ddaf529591.1797168239.git.shanshanzhang711@gmail.com>
References: <sashiko-outbox-266387@kernel.org> <cover.1797168239.git.shanshanzhang711@gmail.com> <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com> <5c1bdf0e0e00ba6ef1a651e307bb86ddaf529591.1797168239.git.shanshanzhang711@gmail.com>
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

pic32_uart_rx_interrupt() and pic32_uart_tx_interrupt() are registered
with IRQF_NO_THREAD, so they remain in hardirq context even on
PREEMPT_RT.  The RX handler calls uart_port_lock(), and the TX handler
calls uart_port_lock_irqsave().  Both wrappers use struct uart_port's
spinlock_t, which is a sleeping lock on PREEMPT_RT.  Keeping these
handlers in hardirq therefore makes sleeping-while-atomic unavoidable.

Drop IRQF_NO_THREAD from the RX and TX interrupts so PREEMPT_RT can
force-thread them, and so the handlers can also be threaded when
threadirqs is requested.  The fault interrupt is a no-op, so leave it in
hardirq context.

PIC32 UART interrupts are persistent level interrupts.  The EVIC level
chip must defer EOI until after a threaded handler has cleared the
peripheral condition; otherwise unmasking can retrigger the interrupt.
The preceding IRQCHIP_EOI_THREADED patch provides that behavior.

pic32_uart_stop_rx() can be called by the serial core with the port lock
held.  Once the RX handler can be threaded, disable_irq() there would
wait for the RX thread while the thread may be waiting for the same port
lock.  Use disable_irq_nosync() instead; later free_irq() in
pic32_uart_shutdown() still synchronizes the handler.

pic32_uart_shutdown() now frees all IRQs before disabling the peripheral
clock, so no outstanding RX/TX thread can access UART registers after
the clock has been turned off.

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Link: https://lore.kernel.org/all/20261213070643.144455-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Add the EVIC IRQCHIP_EOI_THREADED prerequisite to the series.
- Add the shutdown clock-ordering fix to the series.
- Use disable_irq_nosync() in pic32_uart_stop_rx() to avoid waiting for
  a threaded RX handler while the port lock is held (Sashiko).
- Explain the RX/TX locking, EVIC level-IRQ, and shutdown-ordering
  constraints.
---
 drivers/tty/serial/pic32_uart.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index b210224e1c14..b08b789d5208 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -228,8 +228,12 @@ static void pic32_uart_stop_rx(struct uart_port *port)
 {
 	struct pic32_sport *sport = to_pic32_sport(port);
 
-	/* disable rx interrupts */
-	disable_irq(sport->irq_rx);
+	/*
+	 * The serial core may call this callback with the port lock held.
+	 * Use disable_irq_nosync() because disable_irq() would wait for a
+	 * threaded RX handler that may be waiting for the same port lock.
+	 */
+	disable_irq_nosync(sport->irq_rx);
 
 	/* receiver Enable bit OFF */
 	pic32_uart_writel(sport, PIC32_CLR(PIC32_UART_STA),
@@ -511,7 +515,7 @@ static int pic32_uart_startup(struct uart_port *port)
 	}
 	irq_set_status_flags(sport->irq_rx, IRQ_NOAUTOEN);
 	ret = request_irq(sport->irq_rx, pic32_uart_rx_interrupt,
-			  IRQF_NO_THREAD, sport->irq_rx_name, port);
+			  0, sport->irq_rx_name, port);
 	if (ret) {
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_rx, ret,
@@ -529,7 +533,7 @@ static int pic32_uart_startup(struct uart_port *port)
 	}
 	irq_set_status_flags(sport->irq_tx, IRQ_NOAUTOEN);
 	ret = request_irq(sport->irq_tx, pic32_uart_tx_interrupt,
-			  IRQF_NO_THREAD, sport->irq_tx_name, port);
+			  0, sport->irq_tx_name, port);
 	if (ret) {
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_tx, ret,
-- 
2.43.0

