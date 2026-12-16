Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414299;
	b=2PVtwcy/AXvK0eH/IL/LmHxD+/tRTnqRE06sXwtrykAPvD4b7F+nIGwY2QoEtq7hVi2S
	 x4YfaisKNYYZXpPqB5QlDLI62XOZCz5mF6WY8o0sudpdf2Mi0wZhdhvM8j0Cn3UYHBED1
	 jLZOEI2JN1habFxbLcIF05St4BigI4BMc1HnG7fv/J3f/z622CuYFDuWwkED/rjsbKaBm
	 SGgdi3UR9wDJqtQuoqQ8UumY/t43NGO3kN+Pq2rS05jAiNkfitDXaEOnBq992Rep2X02L
	 iHFUT2jBgCc47T2tki9+dhZ/7BhgDoGuBvZPbX1WLfEBUIP0diTFrUn+nzBGoRqgNOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lE7uu/eb6Tv7ZWETOlCq+AsrKy6DgWnj1BNDppmRCcc=;
	b=Y0Q8LSsaXKdat7mxg3Kl5XsxzClrS4md4JPdCEJvBW/B0ukYf3yp7t6KrIFAd3GeCtur
	 IF5cAm7uS4y7kVNiQcEO8Jia7UmEBp90OXuNCtHR222NZDsRJmfiXFMYMgOtgHJSNgZHA
	 QW0wd/NoOi16VuaETAL8NMwR/StgrEJ4v+gTL9YgA9E7sVHN3M7KDXIcCo1Pr3j8Q7LgZ
	 uzztK2JJ/R7GD7aeBU+my9U+Q6yBuSYoZGdrnOhVKxHfLIsjXDShf+peqTtXSqh1lhwqr
	 u8sdLOtN3KvJEZcnSFD/rM1YW2GzkIbJBTYHhKH4kEDrgrQRKqNMMveA5mK0GPgBiVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOdlbU97;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7374F606A320
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 09:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7374F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOdlbU97
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1780382a91.1
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 01:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414299; x=1798019099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lE7uu/eb6Tv7ZWETOlCq+AsrKy6DgWnj1BNDppmRCcc=;
        b=UOdlbU97IuevcnWu0AD4p5zy0pJzmbdEUk+cI/waUyTDHe4JqRKcl0al03AXfAQJxh
         UNx70pCI2rt68DnWBFpMNXl8EGqn9VD1zker6huI1JOQBkkZ2VdS+ZbaG4EQr4YXlBL9
         qw60X8btcL/c6tTlSc5fmZG6KBha+hakXJ3kYvxHXpDmromxmrRX0HY7QuS4ysgwVhK7
         GUT6rZcsywoDfIQQZ/MNnYzN8f63KSqP4ixJF/TmKJN4goFTuvyKVazAtbJQjrNNK2Co
         6HelBjLsG6o3yd5Gh4VLrEYFgLodSJfuBC2d1CcrVRJ37W8wUcI2jV2Uj689b0mwt0zQ
         gx9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414299; x=1798019099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lE7uu/eb6Tv7ZWETOlCq+AsrKy6DgWnj1BNDppmRCcc=;
        b=MS2c9XYcP/etYBYEl4wOd27mba4ZzQO5CNZ+cn2gzipyl5eUPT49D23+RjNBbIM0N7
         mqRSmCqMin503vDHTSIQh6uK6z96dHOAxOmkLq4besezsv4ytO6m/eWevFe1Dw2uNH8N
         9/SDkH/7kRnkbtpkiH82qwVOawhY46vQPWJI2SGewAkzIy+t1iye9zE5d2BVKWNT1H5f
         ZqVZhjlYqpupOhA7OQEQPglXJhkW/vfsQ1m8yIIRS09OO3rAxZfc83sJDVGjWnheMsdW
         3078HNYVO/T31mNzugufVa+DQlvx2cxQikWnYWq0bSp1YxyMEDOkc4c3NT7vlHswRT0O
         FJYQ==
X-Forwarded-Encrypted: i=1; AL+hErEA7+1Fa7tTbXJn4qgGpOmyupKqJpRw3t8WZk7oM5G9HGkL/vVgPlQ8m73jOShgyzuoHGrsGs4XjIIDiI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEveJTllXmpOG8hSoZsxCN8oCUJM2uYfpT4c9Jm7q4rdjk6hLAM
	Y3sDUGEkYEysLlPO0gsDzzLIu/4wNnwQquBGxVUPvErpxfWYspUI1/ab
X-Gm-Gg: AZFdTZecvIck21i5eWxnXbqOgTzkNUP3WcJndu1bqcX67lWI4CqsIZH7OJuxhMLv4Mu
	fDo5A07pme3qNs/GR+2fq42P7CKDXa/R8Y4LrZ6OU/PB2ZGrUvZ/UUGetEJItTYBYCaSO04o/lF
	YuH03q6KzW77MKSNdPj8caz6lJC4xQClhD37KpKItzqG152UBI20ypp99EnRd80Ob6evJFs8FmV
	wVjb9I1tXkYbmrVqfvodrLFA7G3g9kPmD2w5UXl6lw007uhLuXPSE69AbL72uGf6yYTqeVHNAZg
	zjcwN3XX7CY3Yf6Zt3Bfse75tERGBHd6cp2wbDExal6+0ZT4Kw5CYKtFwdTzXlEhaJjpDgPNf/q
	vROsTg8lm+tbhaVf9yP59tAJFdcKdXOu/Kf4Kpyb8AN3f2d7Sn8jJ8fAnHTyNDbubF97LRV9fC9
	6fLRN0SxriSE1fHi4rjwucF6ACrxb5xbRX/NtLKGWdhj/i4mt3/m8uiKjJqZtlR1YxUoICw8kyt
	4j/gOI4xNQQYbWdPnOxuGnMggxWWNCYc2zVDp2Re+XYdeVaE2aeyCWCB4AGiUrLpcgrgeac3tDL
	Olpg2n4pcE/v25To8I8cbo4ZRHji186lRcWkbFksYZC9U0sz2sV7WQNVzdGcpBM=
X-Received: by 2002:a17:90b:2245:b0:3b3:b636:5644 with SMTP id 98e67ed59e1d1-3b94c90c2b5mr1109176a91.12.1797414298666;
        Wed, 16 Dec 2026 01:44:58 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b4bbsm42539625ad.44.2026.12.16.01.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:44:58 -0800 (PST)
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
Subject: [PATCH v3 3/3] serial: pic32: Allow RX and TX IRQ handlers to be threaded
Date: Wed, 16 Dec 2026 17:43:52 +0800
Message-ID: <20261216094352.137749-4-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216094352.137749-1-shanshanzhang711@gmail.com>
References: <20261216094352.137749-1-shanshanzhang711@gmail.com>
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
- Remove IRQF_NO_THREAD from the RX and TX handlers so PREEMPT_RT can
  force-thread them.
- Use disable_irq_nosync() in pic32_uart_stop_rx() to avoid waiting
  for the RX thread while the port lock is held (Sashiko).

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

