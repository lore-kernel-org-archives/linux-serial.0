Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145614;
	b=xs4pQpQlllmJBekX2BcY4fMG59LDZcJ7v4MqvHDazKUz0LM95mGIToqmptpyxt4m9BO2
	 6pr5vAPHLu8nZr+/gPGDI1u8QpyEOiTS2BOkD7MoFQ3Wd00qL8NqVauyZv6Ly+1du2c8s
	 4D1+KyEbieDDwKO0dLXYkJbO5KXkBYYzZ9kPFq2PWAMO/7LzhzY1/CyGqru8l6Rfnb27U
	 9d4u2Ftz3L6FqZUh8Wza0QEcrzrlEwTDFTfsAxKY2KpMSKLc78VRUo/i45EDUayS+Y1Kf
	 R4f1FJUJ3twPuzu6EmnTZsDiJd2b3naxO7DP7OReNb40sbQTvYd+ftKg+dI12O95bKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NPw+uRe3oyIMviZvOX0Lk2EEIA9jR6G0O7cgJ7VHwJQ=;
	b=1RoNQpMT9lQwjMzwl0Qc9eP1dIE4U4qKRfF2UmaCs7shSsYB9wkrIduzJB4ogKZZuu50
	 kiFTlzHalRDhpt2dycnbfzrqAcMQMaPPIqJxVt3RszaPwmqzY4CXDes2fGtqvOyTE9EdU
	 OlhMREAWKr1LugMghP9bCpQrvTMPcs2c36/92hrl1pMYh9uBKeuktrlyuzUnV7sxaYs/L
	 gPSc242gY36uFSTz34QJjelWlNqLl2VTEpnXIy2BjO6lRXrhy8wcrn9SfngAWY4xbdNYS
	 lDWuxxkPqw4PTunSYP4FVy1nra2xcHLih0LUQ3j6KIN4bsbWT7gy0TzwRu2eeDusO8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AT+i/OVk";
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01DB606A329
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 07:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A01DB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AT+i/OVk
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1139293a91.1
        for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 23:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145613; x=1797750413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NPw+uRe3oyIMviZvOX0Lk2EEIA9jR6G0O7cgJ7VHwJQ=;
        b=AT+i/OVkj8hrRPcbVSI6BizDs5gwqXImfLsTAf9zOrZnIIP7YwWBOzwOr2mmtsqoQa
         sganLwzSXjMfjKRKb9fA37UNIcZMxh3Kw+Ftj1GjzN6fbyaMgDfoC9ZXKRSCeENC3tuk
         bTNJvFyQj46mlmKl5meCmeqfRfDiUHLtU8/rTYNwFoM6MEsYIdfyNwMWItFGYpezcMXK
         ENe6HMidjvQLW0h56zKJZOKDyBkI/Fy+w6L87Cg2vSlU867s/5A9iWdFi5m9CrUU0Uyw
         BlmzcYDMbv0zeYP6h342vB+ppIzEjIHjWHqTmuoV+RnIcPlAPiDgxfsJJBu2lBN81qFR
         8qBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145613; x=1797750413;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NPw+uRe3oyIMviZvOX0Lk2EEIA9jR6G0O7cgJ7VHwJQ=;
        b=TdDwAxgfGZ2vF23Bf6cdGM3cwnUz9FDEytCO1vMU0f6WVqel+gcdeb00Ywc63TG7dG
         QrQYbVNY0wxRb2Zs0CgzVab/rvUO0rpMbOyOWSnfcgSQWTvfybQrCAo2SDhn1Fp0Zf0o
         KZjZfaTgWZ7YzQKtoGZk+7PTj4ooBTB3nfKdK6bpFqVYZ5NKFn4Fu5h2OuDhJCJwbv9h
         yyTFvNBcSRGZmrqaLztzQ12AVgm8TzvGDNEEfXic/QSpY8WkNKxVuXXf7ZH/yAta/sBr
         t+zE6JvLaI1SFKbeJhyOCgLQJpj6J3BW7pRtZPI4jubFwLA55lI8E4bW7lq4Pi6iqdy8
         ABfg==
X-Forwarded-Encrypted: i=1; AL+hErHheNfD3SWndNwD+yhG9WxNrR0q0KvPCi9A6pOrcIV9dQ49nR8kCyMn3ApOJBhnWEFJqx19A3Z+4DMSDVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkQlO+hqbCcnkvcFjvkanWqnZ3I0PTvxZ4dinN/ZOSOWfNRHCi
	VK9kJii8lFrSo+kOEX+yERg0HPyMVi/RAu2tGjlUoysrJfgkEeR+NDGR
X-Gm-Gg: AZFdTZfvzIcKdFhkmdkXA71T1xKqsJck4+5oig/Hnu0BlZZmIDZ9jaN421iVtAe9TeT
	6IJJ4tDl/MrIBLxqB/qpHcjd8+28HjBTgUmZsYMRcuuAV9J52WzMuNxGdj3dM4bhQK2eOVzRYEY
	yD5kbCJYeIwOV6CYOBCjG+uRmGuRlWbk2IYmSMdnmlBdEtfTFySulKqQWm9j8PQOAZ/qMGs8yhw
	ZBt46apgOEJSojwmTItRQo88jex0deus2/em+wO7jNSOlUdbRqJW3kfdsfglWfTsm9XTvecNVQR
	DoHEVmTdBNS57w91MajyCKYUa9b6aUFw77i++3HlyuTtY4WCOaZxFpiiYY1SIs/1+Wz22BxrbrO
	IZndouGZiLllEjHiDkNf3VK4E70p09pj9c+2LjPWBBNYYp7OxWNZOvO856rtQnNtFPTCO4hlJz4
	t7L80Cc7Rz+d7eDi3+tuIoNEX39DhIC/jg1Q36x18bqNrOUOCJVMa9IIIxxZ9wpFUkURlY9CSRH
	BncPgfps/+1FIBKVuFHzukmRzzcGWf/pQXwwCHHOFDwOopqbv/kA9UG1rhkAV6mm+Qhz0NuFDbi
	oyn51TEI0e/WHFd6CXr5Gaz04M5n4EHZIWimEGiq1lZ8mXQE8mEolC2/B8R0VFa8u/634m+5QjO
	mYHcb/6phA/KK+NhcyzM/nkxvqNsuUkRG7rna5BnX
X-Received: by 2002:a17:90b:3c0b:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b8ea00f5c0mr1625153a91.10.1797145612913;
        Sat, 12 Dec 2026 23:06:52 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm9680092a91.2.2026.12.12.23.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:06:52 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] serial: pic32: Allow RX and TX IRQ handlers to be threaded
Date: Sun, 13 Dec 2026 15:06:43 +0800
Message-ID: <20261213070643.144455-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On PREEMPT_RT, spinlock_t is sleeping and hardirq handlers may not
acquire it. pic32 UART explicitly passes IRQF_NO_THREAD for its RX and
TX interrupts, so both handlers remain in hardirq context.

The RX path is:

  pic32_uart_rx_interrupt()
    pic32_uart_do_rx()
      uart_port_lock() / spin_lock(&uart_port.lock)
      tty_insert_flip_char()
    tty_flip_buffer_push()

The TX path is:

  pic32_uart_tx_interrupt()
    uart_port_lock_irqsave() / spin_lock_irqsave(&uart_port.lock)
    pic32_uart_do_tx()
    uart_port_unlock_irqrestore()

uart_port.lock is spinlock_t. Sleeping while holding it can be woken in
threaded context, so keeping the handlers in hardirq context is unsafe
on PREEMPT_RT.

Drop IRQF_NO_THREAD for RX and TX so PREEMPT_RT can force-thread them.
The fault interrupt is a no-op, so leave its hardirq registration
unchanged. On non-RT kernels, behavior changes only when threadirqs is
enabled. The handlers already serialize the port state with
uart_port.lock, and the PIC32 EVIC implements mask and unmask operations
for one-shot threaded interrupts.

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/tty/serial/pic32_uart.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index a645b646bf8d..069c5046815d 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -511,7 +511,7 @@ static int pic32_uart_startup(struct uart_port *port)
 	}
 	irq_set_status_flags(sport->irq_rx, IRQ_NOAUTOEN);
 	ret = request_irq(sport->irq_rx, pic32_uart_rx_interrupt,
-			  IRQF_NO_THREAD, sport->irq_rx_name, port);
+			  0, sport->irq_rx_name, port);
 	if (ret) {
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_rx, ret,
@@ -529,7 +529,7 @@ static int pic32_uart_startup(struct uart_port *port)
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

