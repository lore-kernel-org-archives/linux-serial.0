Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128674;
	b=t0DtrxitS3Q0/Lk5W9PxJXbPBaXVS7c+NsEC/97NxtqUZy+TWK6kRw2KO6PpIhhgU6g/
	 IEttOur7hChA209HenfhW17FwRGYGb1EImCgEmbEz+3NdAh03XJl3t82kX0fZyDe4zu9j
	 sutHsqKQnpeZ5Yaag42SyF5EwYzVWv2HlUKbD++X7+7UQCZoH8bG8GAM9m7/bPZCAy39r
	 WiGxfeGcgaaQYN074N813NtfsTunI0CxyJRFB5z1C4l7RqQndeUKeGVYlaJ2DZ0Yk72Ai
	 vCPjoLW84SN4xN29HwnHx//yU+OWcLp+mutAfhMqYyX5JXigfq7gnCtWY7s22dZ/faw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h6zHTe6HEiBGYCUST7pM0XkOlRA/QRDBH0pnvLAMiPE=;
	b=gP3u8OEGJH9YCTpjV+gCPkVU8CEqwsukhwr5Nf6Qd5p8+AoU6+x8WqGJ0ei3XWGkDLgt
	 /CXdily+0jMXZWQTRpvsAp+uamReDSeCvLdexUcFtzsLHMBjHVllThn/aR7J1BNDG3E2C
	 VhU3QSaMTZpOO9pFRavBbHtCwfM/ph87IJYIMWmm8eiOpObvQFxGvQLyHGc+X3qNm7/Vf
	 VyJ0YPI1bi+ShMtIaXlc0UqRVq5zM4AcBFFInWc4Ph6/6vfb469hqvyQ3gVAdQ/Xr0X1w
	 SkYAGFfl5xLV4bxQ7Nvx9rBYgpyLbYCg6+3oDkVroMws6cGH8keepu7kIn3pjKGZ/7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdN7HjBs;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFED606A31D
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 02:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEFED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdN7HjBs
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so10700915ad.0
        for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 18:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128673; x=1797733473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h6zHTe6HEiBGYCUST7pM0XkOlRA/QRDBH0pnvLAMiPE=;
        b=qdN7HjBsVAm5IxCTIqbcQGtXkyHS3TXLZlJpxX8kY4CMI5AtUkw6HZQIovIA83nkYM
         OojSsAPAfhLO3foMgwMjo0h7IZkgXR3hfXaEPGdxcfLmFf456jbWVZLqyxKjqfWaOE+6
         mxqceYf/UTSM1pw1RQFPIveWjFcpl4PdjKiKjMV7u+wALnfTmR1cmVGl63IWFwTGMb2h
         yiOIOy7zXjeRzBGMaUCdzNr4KFSaPzlAp3VEs0Wyv2QUyy5OWuR1XxhT3JSR1wEfx1OS
         yorefTGe7zFxC4TqaxiF0w8/Ep5zjg2G28b1/e4aX6/oo5BD78oLu6n/t1XAaJf2ceBm
         //5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128673; x=1797733473;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h6zHTe6HEiBGYCUST7pM0XkOlRA/QRDBH0pnvLAMiPE=;
        b=kYO+hQ/7MXRvTN3AVNErGNI34aDdghiBvFKxxbMVcBaXFLx3Dz/Qj7CN6lJFLnzIQ+
         QAgq+hH/MrtS+k5Mml4pKJANL3kZbjTwWGs/y4rU5IY0mzUDS+L3Lpdt9Z0evO4wuBVR
         qMGNNMKHB+Sa2SNgXmrz5bTNqJKExWb5N6wQpo4McUhubZctA43uM+9okuNo0fJhJ/mj
         gswDLT4P3naT7BeGls6h9YTypBd4ybkm/qFzggNaz7/fGu5x5WtCs4ltUx+gmh+g+/Vw
         VXg+TW/6ATdXKcK9EhFG7IyiRKu93kB/zzqDBtLiaYsHsplL214fOX12eA5z1akbzcCT
         /DZg==
X-Forwarded-Encrypted: i=1; AL+hErFZCyo5daUDzVcv/sHCVvG/40oUtkt+vluZplrUj3na0AqXTUcZUzaCvxDWqr4uRQQEdvMs2wPKkAbJqcQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+amkCBfI2zNpawFfvC+nQ7gsQRDAIzLTn34RFkFuqMxtUqwwug
	z4rFcEKWcFMfpSA6AWEymKRr3JlNVP7FVHA1Ckql7Nc4yVJSQpYb5hP8
X-Gm-Gg: AZFdTZfmi4zJGH0dBzDv2ES96yJYlhZh+n5qLZJnOHpXC+XdyyoOZIb7uqJLTwrwIYV
	quC25bRMHAUMtpKatqRL60uESeoMTh09dlvHwmvNwb0knZxPOMfCEwR4tE3aI6D1YntFyCryH6Y
	TrHcafJ6AAL426WYmUMfeanFiXxD1OsVB6CK8YS1qOHlbhuCjL6IZrZ0s2oJqooM0sNOIvDV/4Q
	Rx2JphgPD5VM0grKxEslyuCgGSjQFUrDrvhWn1czOsdiD+r+PyAp8LzNjtc8ovNtH395Zfsl3W6
	1thXfQTks2UEqFwr2Q202Y6Y5K/7hjz9e8ATswnK6cgFXjyKTvcmKxbyaujEYdqJUo8PG0sqn2L
	UEm2PIh+mDcSV7GiUoEJwN0VBE8oQg454bI91AIwYV/MxoONUyH3nGq9tqgDZodRRy8nQ1z7Fw+
	goSH3iSr1NytEsyrKcygrieeRW2bpOrBEHFuVcf8ocKfUCkEvIaSh4GFTUXnpofD4wuBdy2jYlY
	hOOVAayttT2NeAk6EF2OzAsS/Kvxb5a6a8F3bmaj9jOindYC/+jRwSlZoio6kySD9xVGaSu1mzu
	vnnOPkOtAH/eAb8TYaJ6WLlZhqiqgxE9YlX5YSffC+F3Q9bkJW+zDfDZ+BY7vwhhBzkZ5pfI6fq
	lRisM9gwrJt4rc/ErBdc=
X-Received: by 2002:a05:6a20:7d99:b0:41d:ec38:6c57 with SMTP id adf61e73a8af0-42341815fd7mr1671180637.40.1797128672860;
        Sat, 12 Dec 2026 18:24:32 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-95-40-187-104.ap-east-1.compute.amazonaws.com. [95.40.187.104])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbd95a4sm242393a12.13.2026.12.12.18.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:24:32 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	John Ogness <john.ogness@linutronix.de>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Petr Mladek <pmladek@suse.com>,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: [PATCH] serial: 8250: Pin runtime PM across RS485 stop delay
Date: Sun, 13 Dec 2026 10:24:23 +0800
Message-ID: <20261213022423.117892-1-shanshanzhang711@gmail.com>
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

The RS485 stop-delay hrtimer is not marked HRTIMER_MODE_HARD.  On a
!PREEMPT_RT kernel it therefore runs in hard interrupt context.  Its
callback takes the 8250 runtime PM guard, which calls
pm_runtime_get_sync(); if the device is not active, the runtime PM core
can wait and the callback can sleep in atomic context.

Commit 8700a7ea5519 ("serial: 8250_omap: Drop pm_runtime_irq_safe()")
removed the irq_safe runtime PM flag which had previously made the
callback's synchronous get safe.  The generic RS485 stop-timer path was
not updated at that time.

This is reachable on UART_CAP_RPM hardware, currently OMAP, when the
hardware falls back to software RS485 and a nonzero RTS-after-send
delay is configured.  After the last FIFO byte is written, the stop
timer may be armed and the TX runtime PM reference can be dropped
before the timer callback accesses the hardware to deassert RTS.

Keep an atomic noresume runtime PM reference for the armed stop-delay
window.  At that point the device is already active by the normal TX
or stop_tx reference, so no synchronous resume is needed.  Track the
reference with a new rpm_held bit and release it from the stop timer or
from the em485 destroy path if the timer is cancelled first.  Use an
asynchronous autosuspend put, which is atomic-safe.  This preserves the
existing RTS timing and avoids sleeping in hard IRQ.

Fixes: 8700a7ea5519 ("serial: 8250_omap: Drop pm_runtime_irq_safe()")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 49 +++++++++++++++++++++++++----
 include/linux/serial_8250.h         |  1 +
 2 files changed, 44 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..f2812bd2d016 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -585,6 +585,7 @@ static int serial8250_em485_init(struct uart_8250_port *p)
 	p->em485->port = p;
 	p->em485->active_timer = NULL;
 	p->em485->tx_stopped = true;
+	p->em485->rpm_held = false;
 
 deassert_rts:
 	if (p->em485->tx_stopped)
@@ -608,14 +609,24 @@ static int serial8250_em485_init(struct uart_8250_port *p)
  */
 void serial8250_em485_destroy(struct uart_8250_port *p)
 {
+	bool put_rpm = false;
+
 	if (!p->em485)
 		return;
 
 	hrtimer_cancel(&p->em485->start_tx_timer);
 	hrtimer_cancel(&p->em485->stop_tx_timer);
 
+	if (p->em485->rpm_held) {
+		p->em485->rpm_held = false;
+		put_rpm = true;
+	}
+
 	kfree(p->em485);
 	p->em485 = NULL;
+
+	if (put_rpm)
+		pm_runtime_put_autosuspend(p->port.dev);
 }
 EXPORT_SYMBOL_GPL(serial8250_em485_destroy);
 
@@ -1356,16 +1367,30 @@ static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t)
 	struct uart_8250_em485 *em485 = container_of(t, struct uart_8250_em485,
 			stop_tx_timer);
 	struct uart_8250_port *p = em485->port;
+	bool put_rpm = false;
 
-	guard(serial8250_rpm)(p);
-	guard(uart_port_lock_irqsave)(&p->port);
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		if (em485->active_timer == &em485->stop_tx_timer) {
+			p->rs485_stop_tx(p, true);
+			em485->active_timer = NULL;
+			em485->tx_stopped = true;
+		}
 
-	if (em485->active_timer == &em485->stop_tx_timer) {
-		p->rs485_stop_tx(p, true);
-		em485->active_timer = NULL;
-		em485->tx_stopped = true;
+		/*
+		 * This reference was taken in atomic context when the stop
+		 * delay timer was armed.  Release it only after leaving the
+		 * port lock, although the async runtime PM call itself is
+		 * also atomic safe.
+		 */
+		if (em485->rpm_held) {
+			em485->rpm_held = false;
+			put_rpm = true;
+		}
 	}
 
+	if (put_rpm)
+		pm_runtime_put_autosuspend(p->port.dev);
+
 	return HRTIMER_NORESTART;
 }
 
@@ -1388,6 +1413,18 @@ static void __stop_tx_rs485(struct uart_8250_port *p, u64 stop_delay)
 	 * AND flush RX FIFO if required.
 	 */
 	if (stop_delay > 0) {
+		/*
+		 * The hardware is active here: serial8250_start_tx() has the
+		 * TX runtime PM reference, or serial8250_stop_tx() has a
+		 * synchronous reference.  serial8250_rpm_put_tx() may drop the
+		 * TX reference before the stop delay expires, so keep another
+		 * reference until the timer has deasserted RTS.
+		 */
+		if ((p->capabilities & UART_CAP_RPM) && !em485->rpm_held) {
+			pm_runtime_get_noresume(p->port.dev);
+			em485->rpm_held = true;
+		}
+
 		em485->active_timer = &em485->stop_tx_timer;
 		hrtimer_start(&em485->stop_tx_timer, ns_to_ktime(stop_delay), HRTIMER_MODE_REL);
 	} else {
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index d91c0477be9d..c4811b94c131 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -103,6 +103,7 @@ struct uart_8250_em485 {
 	struct hrtimer		*active_timer;  /* pointer to active timer */
 	struct uart_8250_port	*port;          /* for hrtimer callbacks */
 	unsigned int		tx_stopped:1;	/* tx is currently stopped */
+	unsigned int		rpm_held:1;	/* stop delay pins runtime PM */
 };
 
 /*
-- 
2.43.0

