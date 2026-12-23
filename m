Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996756;
	b=EOtThWytW9TQMpp2t4RlPzSR+c0tNmcJhcEHs8026RfZUyBBkfui99pYXdwcj1Oo+vPF
	 3ci0/0dFVjth2ZNMobfoReLgcnPZDXwo+arqLOk8fWb4zbfo8TblRJRLrjCnTeJzT/3Ag
	 /9gj8GbY6Ny88xuqUsDpiyAu0xavWmI1zryH1hTt8NnHApO0Hq/H4ZnS3bXo3x/p7pXs/
	 4OBDGyTgCcJcEO9Oboy2B+R7ifXgxDAICj/KybAChrDOKnpccZyYsvu/Aa74xerywVMz2
	 iuYVqugqlHN4PEIjGmzvqne+WhBjI05W9PT1niIjnHqGccBrTNWMtobyJVy2bxq+Txw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Fr2Yz6y0wtlHNizNpsM9krN17oJsshqGbdBiBrdxMdY=;
	b=B4O3WtWPKiAckJRWa4iKXWIiuVjhjI5KYM1fFoo5+/vvxqU9uTFDn8hybJliyKxhEvKc
	 5S7Dw4LwBOTUpxx/s7ulSd8Iv9gUhcZBobHZLPY7VoYn173ZYOIaXd1Epj3WFUYKIjQw3
	 NpXl+Q+8CBTFUnNR8BHBTxcbjDHInhETItY9FKLFUEHWzGVQkLoLtOaEB5vXro4B/i+za
	 FkijfLegNz8D+nQRjEHf0Kq/xTiDa8H/JI/Xb8DJsda7x11zEsjRk5zoT2uzSR/k1aD+u
	 HnVSlHqZ1nTqZZ/ktGL3JZyYy1Cb5sVorAcjrzzzLd/a2xWbm+OsGdsC6YZCja5vmUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBDzp0MJ;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0156F606DF05
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0156F606DF05
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBDzp0MJ
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-7215fde316dso830715eaf.0
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996755; x=1798601555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fr2Yz6y0wtlHNizNpsM9krN17oJsshqGbdBiBrdxMdY=;
        b=lBDzp0MJHg9FV38QTSnDqOAa/TEgJGIDr/lSk8sZaH0UfVqzF/rHEgW+/+xVJWlQRB
         046NmuOz53dPaPngMjXClNRcF2n9gw+45xk5x58jyx2D+j4TCw2EIPnBglLGJjRg6a0Q
         LeiYSY8kVjyl0i1dVHKmeIMS9KHdge9H+lvPZmK/kOMwKs0nOt1Iq6nlrqCURXe9/Ov7
         Jz8QkF+tWA8YIOPBpl0WhZ58mAI/waOqnJNdXwN+Z41QUpc3mr1bS1qnj3HLzIf6EOju
         1m8A9xNGgiD35es8mMx8IUAn3hgWn9LHEzg63pmXt0Xmcrc2c55VPLvm7wgbhNHBzN+7
         0qAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996755; x=1798601555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fr2Yz6y0wtlHNizNpsM9krN17oJsshqGbdBiBrdxMdY=;
        b=nIYCODPQWd9pceVJjn7qCJ5UWGxAGMP47PEY+BRhz/52DJGblixIxfQIR5wQNt02e2
         wHr3GOLpOcuSIZigxIqA1r8q6OpkeQPCzgJP8RHM+ioU5be05hAvO8BYT4qGJFgOlbHR
         +XC31hAujAL/Xp8qYIwPgGCMoO7m4Yq01gOV8jEXXUG4ARTbdEJpLKjLo8x2Cgti3Eox
         kMsnTBIX1MCSKy8R3Onw9Kf2p9PhvthnACUzx5QXDvCkPZKnxgMZBG6o/4K3X/6hYomh
         vYfYoXnKuYXE3KFwIkWYVEM0JSKc6P6gkK1JOHHqsGIDSZBjWVXhYNJNgp5DZo9ElsP+
         zSdA==
X-Gm-Message-State: AB4q+uFMBWVYGsLE/IDGmj+6cFXmjYdPTHbhXnywLtRlQb/A4WlIL1CF
	3s8jmx51lj/Nl0qsg6t7+esRIA1oxgdQaX7NXQdpFBivJMfZ//v5Sq/B
X-Gm-Gg: AZFdTZd66mv1X7LOHP7ww378ByfZBCIv2txgLL19Tt9aBcjtDX42dyO5T3ThfTVasF8
	jt5/MkvZaAUjPyIg84+SJB1vWxLkjVqKhaRSddve2h/PjologOL9Bf97Y3vFDs63wcsz3h7y1iR
	9ifz/V4ohMa7pMCrl74BuAw3kP4HEVMr9F3mo0KUJLXm5J49/eXzbBZKZIdAle7fPDit5MWdeqM
	afB6BD9Sz4E8JbclS8gTar1MNp4WLDEgMeaMSsENc9NVdlLvIWedLQ+fzE3TGYIt7nYLxxEeOxF
	Z7+VFuQK7RXJd7O83iWP/DTM83TcllsBmuIr/qYeKrpFG7GPc11k8hZ26xHFQ3TxqFLyTi+LKTh
	rhg7GbHd86l7vqo7Wq2fCbraKeNkhZuGiMDovcJN9onMoGEawGKpY9bSwc7xOpX3LkcfY1/n+lm
	wwY/RUyxL2sGhVtychdYRDgXeKOFROAvxhSG/tBWvm1mNKdSZqEvFoPRiTqzIwuDnGdI0Wg3GKi
	/xrbgkB2/nGiEGPPVrsRTUrqZcQgnegS8KNJujOei9C8hzSdlvPbKh22iSxaiO5WlbpEcelzGHG
	/2oIHe4+RN4EEpCXAmeyyXjPNY7j71jZsRmhTAe6IaTJR65geeeeBD+RpQahsOFo2NuGhAfYRhG
	ENyVb5KcyHJygIYnl2B81eh75HbgPWA075lfHq706W5755H2Grr+HIku6rTo8e+2SOG+lkkDa1V
	NrsgusmYuxBPxh1hTZD0fbNRPdNyvsTQwPy0yFfQDH/YF25hYp9fWVkpJjZSYhD78fnjcIjqZak
	wU=
X-Received: by 2002:a05:6820:f06:b0:71b:7deb:6544 with SMTP id 006d021491bc7-73ac5aef7e7mr3394290eaf.40.1797996754893;
        Tue, 22 Dec 2026 19:32:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:32:06 -0700
Subject: [PATCH v19 24/26] serial: 8250: hand off fixed resource claims and
 serialize slot ownership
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-24-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

When a fixed-type 8250 port fails its resource claim in config_port(),
it currently keeps its preconfigured type and publishes a tty pointing
at registers it does not own. Meanwhile, TIOCSSERIAL can change a
slot's address or type concurrently with slot selection, and reusing a
slot can retain callbacks, RS-485 timers or a stale port.dev pointer
from its previous owner.

Check for regshift overflow in serial8250_port_size(), clear
port->type to PORT_UNKNOWN when serial8250_config_port() fails its
resource claim, and reject failed UPF_FIXED_TYPE probes in
serial_core_add_one_port() under port.mutex before publishing the tty.
Let 8250_loongson hand off its MMIO resource claim to the 8250 core
and drop 8250_lpss's ehl_serial_exit() so the core owns dma pointer
cleanup.

Serialize slot replacement and unregistration with a per-slot mutex,
recheck the selected slot under port.mutex before marking it UPF_DEAD,
hang up the previous owner before destroying its RS-485 timers,
unconditionally replace optional callbacks on reuse and fall back to
serial8250_isa_devs (or return -ENODEV if absent) when a dev == NULL
driver reuses a slot. Skip PM transitions on unconfigured
PORT_UNKNOWN slots that do not own hardware resources.

Fixes: 25e95d763176 ("serial: 8250: Add Loongson uart driver support")
Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h          |  20 ++++--
 drivers/tty/serial/8250/8250_core.c     | 108 ++++++++++++++++++++------------
 drivers/tty/serial/8250/8250_loongson.c |  14 ++---
 drivers/tty/serial/8250/8250_lpss.c     |  13 ++--
 drivers/tty/serial/8250/8250_port.c     |  24 +++----
 drivers/tty/serial/serial_core.c        |  36 ++++++++---
 include/linux/serial_core.h             |   1 +
 7 files changed, 135 insertions(+), 81 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index ac4aafc14317..4b438dd06bd5 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -8,6 +8,7 @@
  */
 
 #include <linux/bits.h>
+#include <linux/overflow.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
 #include <linux/dmaengine.h>
@@ -470,11 +471,11 @@ static inline int fintek_8250_probe(struct uart_8250_port *uart) { return 0; }
 
 #ifdef CONFIG_ARCH_OMAP1
 #include <linux/soc/ti/omap1-soc.h>
-static inline int is_omap1_8250(struct uart_8250_port *pt)
+static inline int is_omap1_8250(const struct uart_port *port)
 {
 	int res;
 
-	switch (pt->port.mapbase) {
+	switch (port->mapbase) {
 	case OMAP1_UART1_BASE:
 	case OMAP1_UART2_BASE:
 	case OMAP1_UART3_BASE:
@@ -493,10 +494,10 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 	if (!cpu_is_omap1510())
 		return 0;
 
-	return is_omap1_8250(pt);
+	return is_omap1_8250(&pt->port);
 }
 #else
-static inline int is_omap1_8250(struct uart_8250_port *pt)
+static inline int is_omap1_8250(const struct uart_port *port)
 {
 	return 0;
 }
@@ -506,6 +507,17 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 }
 #endif
 
+static inline unsigned int serial8250_port_size(const struct uart_port *port)
+{
+	unsigned int size;
+
+	if (port->mapsize)
+		return port->mapsize;
+	if (check_shl_overflow(is_omap1_8250(port) ? 0x16U : 8U, port->regshift, &size))
+		return 0;
+	return size;
+}
+
 static inline bool serial8250_tx_dma_active(const struct uart_8250_dma *dma)
 {
 	return dma->tx_state == UART8250_TX_RUNNING || dma->tx_state == UART8250_TX_PAUSED;
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 2aac42ae47bf..8fd786691a09 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -328,6 +328,7 @@ static const struct uart_8250_ops univ8250_driver_ops = {
 };
 
 static struct uart_8250_port serial8250_ports[UART_NR];
+static struct mutex serial8250_slot_mutex[UART_NR];
 
 /**
  * serial8250_get_port - retrieve struct uart_8250_port
@@ -359,6 +360,7 @@ struct uart_8250_port *serial8250_setup_port(int index)
 		return NULL;
 
 	up = &serial8250_ports[index];
+	mutex_init(&serial8250_slot_mutex[index]);
 	up->port.line = index;
 	up->port.port_id = index;
 
@@ -409,6 +411,8 @@ void __init serial8250_register_ports(struct uart_driver *drv, struct device *de
 		struct uart_8250_port *up = &serial8250_ports[i];
 		bool console;
 
+		guard(mutex)(&serial8250_slot_mutex[i]);
+
 		if (up->port.type == PORT_8250_CIR)
 			continue;
 
@@ -730,7 +734,8 @@ void serial8250_suspend_port(struct uart_8250_port *up)
 			up->console_msr_work_allow = false;
 		irq_work_sync(&up->console_msr_work);
 
-		if (!console_suspend_enabled && port->type != PORT_8250) {
+		if (!console_suspend_enabled && port->type != PORT_UNKNOWN &&
+		    port->type != PORT_8250) {
 			unsigned char canary = 0xa5;
 
 			serial_out(up, UART_SCR, canary);
@@ -760,7 +765,7 @@ void serial8250_resume_port(struct uart_8250_port *up)
 
 	up->canary = 0;
 
-	if (up->capabilities & UART_NATSEMI) {
+	if (port->type != PORT_UNKNOWN && (up->capabilities & UART_NATSEMI)) {
 		/* Ensure it's still in high speed mode */
 		serial_port_out(port, UART_LCR, 0xE0);
 
@@ -872,6 +877,18 @@ static void serial_8250_overrun_backoff_work(struct work_struct *work)
 	serial8250_out_IER(up, up->ier);
 }
 
+static void serial8250_detach_slot(struct uart_8250_port *uart)
+{
+	/* Hang up before freeing timers used by the old shutdown path. */
+	uart_remove_one_port(&serial8250_reg, &uart->port);
+	if (uart->em485) {
+		guard(uart_port_lock_irqsave)(&uart->port);
+		serial8250_em485_destroy(uart);
+	}
+	uart->port.startup = NULL;
+	uart->port.shutdown = NULL;
+}
+
 static void serial8250_reset_slot(struct uart_8250_port *uart)
 {
 	uart->gpios = NULL;
@@ -898,6 +915,7 @@ static void serial8250_reset_slot(struct uart_8250_port *uart)
 	uart->rpm_suspended = false;
 	uart->rpm_tx_pending = false;
 	uart->port.console_pm_off = false;
+	uart->port.require_config = false;
 	uart->port.serial_in = NULL;
 	uart->port.serial_out = NULL;
 	uart->port.handle_irq = NULL;
@@ -941,8 +959,6 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	serial8250_block_console(uart);
 	cons_flow = uart_cons_flow_enabled(&uart->port);
 	serial8250_console_list_unlock();
-	if (uart->port.dev)
-		uart_remove_one_port(&serial8250_reg, &uart->port);
 
 	uart->port.ctrl_id	= up->port.ctrl_id;
 	uart->port.port_id	= up->port.port_id;
@@ -981,6 +997,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->rs485_stop_tx	= up->rs485_stop_tx;
 	uart->lsr_save_mask	= up->lsr_save_mask ?: LSR_SAVE_FLAGS;
 	uart->dma		= up->dma;
+	uart->port.require_config = (up->port.flags & UPF_FIXED_TYPE) &&
+				    up->port.type != PORT_UNKNOWN;
 
 	uart_set_cons_flow_enabled(&uart->port, uart_cons_flow_enabled(&up->port) | cons_flow);
 
@@ -993,6 +1011,11 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 		ret = uart_get_rs485_mode(&uart->port);
 		if (ret)
 			return ret;
+	} else if (serial8250_isa_devs) {
+		uart->port.dev = &serial8250_isa_devs->dev;
+		uart->port.port_id = uart->port.line;
+	} else {
+		return -ENODEV;
 	}
 
 	if (up->port.flags & UPF_FIXED_TYPE)
@@ -1020,30 +1043,21 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 		uart->port.serial_out = up->port.serial_out;
 	if (up->port.handle_irq)
 		uart->port.handle_irq = up->port.handle_irq;
-	/*  Possibly override set_termios call */
-	if (up->port.set_termios)
-		uart->port.set_termios = up->port.set_termios;
-	if (up->port.set_ldisc)
-		uart->port.set_ldisc = up->port.set_ldisc;
-	if (up->port.get_mctrl)
-		uart->port.get_mctrl = up->port.get_mctrl;
-	if (up->port.set_mctrl)
-		uart->port.set_mctrl = up->port.set_mctrl;
+	/* A reused slot must not inherit callbacks from its previous owner. */
+	uart->port.set_termios = up->port.set_termios;
+	uart->port.set_ldisc = up->port.set_ldisc;
+	uart->port.get_mctrl = up->port.get_mctrl;
+	uart->port.set_mctrl = up->port.set_mctrl;
 	uart->port.get_divisor = up->port.get_divisor;
 	uart->port.set_divisor = up->port.set_divisor;
 	uart->port.get_rxtrig = up->port.get_rxtrig;
 	uart->port.set_rxtrig = up->port.set_rxtrig;
 	uart->port.attr_group = NULL;
-	if (up->port.startup)
-		uart->port.startup = up->port.startup;
-	if (up->port.shutdown)
-		uart->port.shutdown = up->port.shutdown;
-	if (up->port.break_ctl)
-		uart->port.break_ctl = up->port.break_ctl;
-	if (up->port.pm)
-		uart->port.pm = up->port.pm;
-	if (up->port.handle_break)
-		uart->port.handle_break = up->port.handle_break;
+	uart->port.startup = up->port.startup;
+	uart->port.shutdown = up->port.shutdown;
+	uart->port.break_ctl = up->port.break_ctl;
+	uart->port.pm = up->port.pm;
+	uart->port.handle_break = up->port.handle_break;
 	if (up->dl_read)
 		uart->dl_read = up->dl_read;
 	if (up->dl_write)
@@ -1123,12 +1137,26 @@ struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port
 	serial8250_console_list_unlock();
 	if (!uart)
 		return ERR_PTR(-ENOSPC);
+	guard(mutex)(&serial8250_slot_mutex[uart->port.line]);
 
 	/* Check if it is CIR already. We check this below again, see there why. */
 	if (uart->port.type == PORT_8250_CIR)
 		return ERR_PTR(-ENODEV);
 
-	if (!uart->port.dev) {
+	if (uart->port.port_dev) {
+		scoped_guard(mutex, &uart->port.state->port.mutex) {
+			/* TIOCSSERIAL can change the address or type during selection. */
+			if (!serial8250_match_port(&uart->port, &up->port) &&
+			    uart->port.type != PORT_UNKNOWN)
+				return ERR_PTR(-EBUSY);
+			uart->port.flags |= UPF_DEAD;
+			serial8250_console_list_lock();
+			serial8250_block_console(uart);
+			serial8250_console_list_unlock();
+		}
+		serial8250_detach_slot(uart);
+		serial8250_reset_slot(uart);
+	} else {
 		bool console;
 
 		serial8250_console_list_lock();
@@ -1164,27 +1192,13 @@ struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port
 }
 EXPORT_SYMBOL(serial8250_register_8250_port);
 
-/**
- *	serial8250_unregister_port - remove a 16x50 serial port at runtime
- *	@uart: port
- *
- *	Remove one serial port.  This may not be called from interrupt
- *	context.  We hand the port back to the our control.
- */
-void serial8250_unregister_port(struct uart_8250_port *uart)
+static void __serial8250_unregister_port(struct uart_8250_port *uart)
 {
-	guard(mutex)(&serial_mutex);
-
-	/* Hang up the port before freeing timers used by its shutdown path. */
 	serial8250_console_list_lock();
 	serial8250_block_console(uart);
 	serial8250_console_list_unlock();
-	uart_remove_one_port(&serial8250_reg, &uart->port);
+	serial8250_detach_slot(uart);
 
-	if (uart->em485) {
-		guard(uart_port_lock_irqsave)(&uart->port);
-		serial8250_em485_destroy(uart);
-	}
 	serial8250_reset_slot(uart);
 	if (uart->port.iotype != UPIO_PORT) {
 		uart->port.iotype = UPIO_PORT;
@@ -1205,6 +1219,20 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 		uart->port.dev = NULL;
 	}
 }
+
+/**
+ *	serial8250_unregister_port - remove a 16x50 serial port at runtime
+ *	@uart: port
+ *
+ *	Remove one serial port.  This may not be called from interrupt
+ *	context.  We hand the port back to the our control.
+ */
+void serial8250_unregister_port(struct uart_8250_port *uart)
+{
+	guard(mutex)(&serial_mutex);
+	guard(mutex)(&serial8250_slot_mutex[uart->port.line]);
+	__serial8250_unregister_port(uart);
+}
 EXPORT_SYMBOL(serial8250_unregister_port);
 
 MODULE_LICENSE("GPL");
diff --git a/drivers/tty/serial/8250/8250_loongson.c b/drivers/tty/serial/8250/8250_loongson.c
index 7c638f65127f..b9ab8425dba6 100644
--- a/drivers/tty/serial/8250/8250_loongson.c
+++ b/drivers/tty/serial/8250/8250_loongson.c
@@ -52,7 +52,6 @@ static const struct loongson_uart_ddata ls2k3000_uart_data = {
 struct loongson_uart_priv {
 	struct uart_8250_port *uport;
 	struct clk *clk;
-	struct resource *res;
 	struct reset_control *rst;
 	const struct loongson_uart_ddata *ddata;
 };
@@ -116,6 +115,7 @@ static int loongson_uart_probe(struct platform_device *pdev)
 	struct uart_8250_port uart = {};
 	struct loongson_uart_priv *priv;
 	struct uart_port *port;
+	struct resource *res;
 	int ret;
 
 	priv = devm_kzalloc_obj(dev, *priv);
@@ -133,12 +133,12 @@ static int loongson_uart_probe(struct platform_device *pdev)
 	port->type = PORT_16550A;
 	port->private_data = priv;
 
-	port->membase = devm_platform_get_and_ioremap_resource(pdev, 0, &priv->res);
-	if (IS_ERR(port->membase))
-		return PTR_ERR(port->membase);
-
-	port->mapbase = priv->res->start;
-	port->mapsize = resource_size(priv->res);
+	/* Let the 8250 core claim and map the UART register window. */
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return -EINVAL;
+	port->mapbase = res->start;
+	port->mapsize = resource_size(res);
 	port->serial_in = loongson_serial_in;
 	port->serial_out = loongson_serial_out;
 
diff --git a/drivers/tty/serial/8250/8250_lpss.c b/drivers/tty/serial/8250/8250_lpss.c
index b1edba4a5731..f5e466e3b70b 100644
--- a/drivers/tty/serial/8250/8250_lpss.c
+++ b/drivers/tty/serial/8250/8250_lpss.c
@@ -185,12 +185,6 @@ static int ehl_serial_setup(struct lpss8250 *lpss, struct uart_port *port)
 	return 0;
 }
 
-static void ehl_serial_exit(struct lpss8250 *lpss)
-{
-	if (lpss->data.uport)
-		lpss->data.uport->dma = NULL;
-}
-
 #ifdef CONFIG_SERIAL_8250_DMA
 static const struct dw_dma_platform_data qrk_serial_dma_pdata = {
 	.nr_channels = 2,
@@ -372,7 +366,8 @@ static int lpss8250_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	return 0;
 
 err_exit:
-	lpss->board->exit(lpss);
+	if (lpss->board->exit)
+		lpss->board->exit(lpss);
 	pci_free_irq_vectors(pdev);
 	return ret;
 }
@@ -383,7 +378,8 @@ static void lpss8250_remove(struct pci_dev *pdev)
 
 	serial8250_unregister_port(lpss->data.uport);
 
-	lpss->board->exit(lpss);
+	if (lpss->board->exit)
+		lpss->board->exit(lpss);
 	pci_free_irq_vectors(pdev);
 }
 
@@ -398,7 +394,6 @@ static const struct lpss8250_board ehl_board = {
 	.freq = 200000000,
 	.base_baud = 12500000,
 	.setup = ehl_serial_setup,
-	.exit = ehl_serial_exit,
 };
 
 static const struct lpss8250_board qrk_board = {
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index fae0a22e652c..51cfcd9aed14 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3304,23 +3304,16 @@ serial8250_pm(struct uart_port *port, unsigned int state,
 		serial8250_do_pm(port, state, oldstate);
 }
 
-static unsigned int serial8250_port_size(struct uart_8250_port *pt)
-{
-	if (pt->port.mapsize)
-		return pt->port.mapsize;
-	if (is_omap1_8250(pt))
-		return 0x16 << pt->port.regshift;
-
-	return 8 << pt->port.regshift;
-}
-
 /*
  * Resource handling.
  */
 static int serial8250_request_std_resource(struct uart_8250_port *up)
 {
-	unsigned int size = serial8250_port_size(up);
 	struct uart_port *port = &up->port;
+	unsigned int size = serial8250_port_size(port);
+
+	if (!size)
+		return -EINVAL;
 
 	if (uart_iotype_mmio(port->iotype)) {
 		if (!port->mapbase)
@@ -3346,8 +3339,8 @@ static int serial8250_request_std_resource(struct uart_8250_port *up)
 
 static void serial8250_release_std_resource(struct uart_8250_port *up)
 {
-	unsigned int size = serial8250_port_size(up);
 	struct uart_port *port = &up->port;
+	unsigned int size = serial8250_port_size(port);
 
 	if (uart_iotype_mmio(port->iotype)) {
 		if (!port->mapbase)
@@ -3522,9 +3515,12 @@ static void serial8250_config_port(struct uart_port *port, int flags)
 	 * Find the region that we can probe for.  This in turn
 	 * tells us whether we can probe for the type of port.
 	 */
-	ret = serial8250_request_std_resource(up);
-	if (ret < 0)
+	ret = serial8250_request_port(port);
+	if (ret < 0) {
+		/* A fixed type cannot authorize access without owning the registers. */
+		port->type = PORT_UNKNOWN;
 		return;
+	}
 
 	if (port->iotype != up->cur_iotype)
 		set_io_from_upio(port);
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 863968f07093..6e4d82b6ed23 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -1178,9 +1178,9 @@ static int uart_set_info(struct tty_struct *tty, struct tty_port *port,
 
 	/*
 	 * TTY_IO_ERROR is also set on a port that could not be started, and
-	 * this is how such a port is configured. Only refuse a hung up port.
+	 * this is how such a port is configured. Exclude hangup and removal.
 	 */
-	if (!uport || !tty_port_active(port))
+	if (!uport || (uport->flags & UPF_DEAD) || !tty_port_active(port))
 		return -EIO;
 
 	new_port = new_info->port;
@@ -1460,8 +1460,8 @@ static int uart_do_autoconfig(struct tty_struct *tty, struct uart_state *state)
 	 */
 	scoped_cond_guard(mutex_intr, return -ERESTARTSYS, &port->mutex) {
 		uport = uart_port_check(state);
-		/* As in uart_set_info(), only refuse a hung up port. */
-		if (!uport || !tty_port_active(port))
+		/* As in uart_set_info(), exclude hangup and removal. */
+		if (!uport || (uport->flags & UPF_DEAD) || !tty_port_active(port))
 			return -EIO;
 
 		if (tty_port_users(port) != 1)
@@ -2788,6 +2788,11 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 
 	guard(mutex)(&port->mutex);
 
+	/* An unconfigured line can alias another UART without owning its resources. */
+	if (uport->type == PORT_UNKNOWN && !uart_console_registered(uport) &&
+	    !tty_port_initialized(port))
+		return 0;
+
 	tty_dev = device_find_child(&uport->port_dev->dev, &match, serial_match_port);
 	if (tty_dev && device_may_wakeup(tty_dev)) {
 		enable_irq_wake(uport->irq);
@@ -2870,6 +2875,11 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 	bool console;
 
 	guard(mutex)(&port->mutex);
+	if (uport->flags & UPF_DEAD)
+		return -ENODEV;
+	if (uport->type == PORT_UNKNOWN && !uart_console_registered(uport) &&
+	    !tty_port_suspended(port))
+		return 0;
 
 	tty_dev = device_find_child(&uport->port_dev->dev, &match, serial_match_port);
 	if (!uport->suspended && device_may_wakeup(tty_dev)) {
@@ -3595,6 +3605,14 @@ static const struct attribute_group tty_dev_attr_group = {
 	.attrs = tty_dev_attrs,
 };
 
+static void uart_unlink_port(struct uart_state *state)
+{
+	lockdep_assert_held(&state->port.mutex);
+	WARN_ON(atomic_dec_return(&state->refcount) < 0);
+	wait_event(state->remove_wait, !atomic_read(&state->refcount));
+	state->uart_port = NULL;
+}
+
 /**
  * serial_core_add_one_port - attach a driver-defined port structure
  * @drv: pointer to the uart low level driver structure for this port
@@ -3674,6 +3692,12 @@ static int serial_core_add_one_port(struct uart_driver *drv, struct uart_port *u
 	 */
 	tty_port_link_device(port, drv->tty_driver, uport->line);
 	uart_configure_port(drv, state, uport);
+	if (uport->require_config && uport->type == PORT_UNKNOWN) {
+		uart_unlink_port(state);
+		kfree(uport->tty_groups);
+		kfree(uport->name);
+		return -EBUSY;
+	}
 	/* A placeholder can be configured later by setserial. */
 	if (uport->type == PORT_UNKNOWN && uport->console_gate == UART_CONSOLE_REPLACING) {
 		console_list_lock();
@@ -3767,9 +3791,7 @@ static void serial_core_remove_one_port(struct uart_driver *drv,
 	uport->port_dev = NULL;
 
 	guard(mutex)(&port->mutex);
-	WARN_ON(atomic_dec_return(&state->refcount) < 0);
-	wait_event(state->remove_wait, !atomic_read(&state->refcount));
-	state->uart_port = NULL;
+	uart_unlink_port(state);
 }
 
 static struct serial_ctrl_device *
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 05088d1f4a4e..4cfa36de1cc7 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -585,6 +585,7 @@ struct uart_port {
 	bool			console_attach_explicit; /* sysfs request, console_list_lock */
 	bool			console_retry;		/* retry attach, console_list_lock */
 	bool			console_pm_off;		/* port powered off, console_list_lock */
+	bool			require_config;		/* reject failed initial probe */
 	/* Console selection under console_list_lock(). */
 	enum {
 		UART_CONSOLE_READY,

-- 
2.53.0

