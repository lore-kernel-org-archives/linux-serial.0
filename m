Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996737;
	b=rf/uZDRGbBgMqtMdBv0GNj9Qe1XoctiscSMnkOHO8gmrEVJGPmiDRhCF/YOwldylwqmr
	 n6XbYPyoczJwgAzKe5hRy++hNy8VapncDp1vpmSxgrNsgvEoUR0FuBy2DqABPCctWQV5o
	 bqX6piSdLD4lmwDBd32wjGqz1q924HrRAsHjshOqw2zdR2deqkvnGWEUIgRJezz3Qnup5
	 1sE3GSBwM7BG9zUJ7oqn0Ukgyj5oZ/vIfq6dbs8LCzshUYJTZZFiLFb5Mds/7Kfo8m90g
	 WL3U8mIxoHtpAaMj9o6YGzi/YinP0du08kEv/9/gxQHbRXyzNsk1kh/Ab8z/Lo4p2TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=eTzNl3YXgflVeRrdIbsgXhc4UP90bFyZAs5QEPPiu44=;
	b=DxSSvZrFTbazYXpVjWGWyUOBDosghlJ/JJ34hooCdCRK4tTwVJSaTUEkfy6B9v2qf5M+
	 hOHPG7nDU7aXb3rl78tNkpB6xdi9kk2yqR2/78S/gm96ZY+3mcA45E0uZ1gISLVEP+A1x
	 5u35c7KxVbIYUUVEKXM4EoOsxBJhK25kQtWLUQDeOK9KJpGDSwYxbxOU1crIzzWlKv/pc
	 Alg0d0KsksXu1bSvVaSN/U3nA56IujYk0LCvV6Uk+YGe3WKdYQQgnpwe7UkcsQ+/znnmy
	 hyBvVF3LcI1oBZVXhFvgH8MOo4QIB57RbdgWp7CA56ftJKpdZMmykOSmMWZGrZSFgDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uPut/ZqX";
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46B560A2618
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46B560A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uPut/ZqX
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-864d8135184so810214a34.2
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996734; x=1798601534; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eTzNl3YXgflVeRrdIbsgXhc4UP90bFyZAs5QEPPiu44=;
        b=uPut/ZqXGa2cUp2tVZkdoF9fApu64UKd1RassYnfMv/BARoYT2qvSAOOW9Mw1AF3nC
         IC4DNof2ryl/UMZuK3bwqOIFLVeoEgcTXwB63SOGsI3DkZhuTujn11n9hOA4t2yN2oDY
         Euc8x9Slojket5AoDF0uGNy1UZXAv6ykEmdw7YwT1OUoAT1qI+Y/LJqI45T8ITrDqTrE
         qIBos6NaMvCUtfYNJ7TA6VlSlfhqWqdBNgDs7ClQBRuXR/u+7TtkVQAbK61oPkKT81Up
         P1zyOW/xvcS196FDptxgS+J2axF2Phgu0FuYOwdnf3RNekZ6pr8fZi2lTaIEdqEVp+Wu
         +mwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996734; x=1798601534;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eTzNl3YXgflVeRrdIbsgXhc4UP90bFyZAs5QEPPiu44=;
        b=hiE4/brMv1lHPcTWmQ5lnTbIl0L0lJ2Z7JYBu3JiSENvoJe/IihHymtMqRQR4YaI0F
         wQ6IKWCBDwexFqfBLtaqV0qxV5lt5cDv9uXi0IwIgJz209d/jDNmgx7ZR6xUj5j1bM/P
         pgPdOumUrUEk7MFIxs5aPxWW+O81bZxrOHda0biFQJ4CA2tY4Xg9p6ATs09V+Y0WaWWG
         ZHAizxagt4lVtzkpM7/+RrRQp7DlqXlO2JkMtGWJjDvmY0y69Yg1wCzFIG84trINO/aE
         Fz77icVAk8gH0062jGRI67AFQo29V9MXNPu9X9SsjCx2O7YVVbtAWyQAgZkZWYNvM6bR
         QEeA==
X-Gm-Message-State: AB4q+uGCtURGFJvEgjqF9hqp6Bsdmsv7aL6vK/yDVl9Jh8P6oN+gmodM
	8rEAmLOukF+bKcyIjyN9Maxz4+NsaIa8inRSrQUEOIOA6MNaTAP0sEFN
X-Gm-Gg: AZFdTZep1W0dusRiCm1ST/CIM2ADrTEdKRV3Avv0n23urhEuIwjMDdh2RUq2mUky1lk
	06wGLxkTijd8MCxyxDOQ+8mntsz/64f5Z9nPTRXD4UnpUpDs3SX9+rjYoKEjhbVbbuQ6od2Me0F
	fcOpXSH/KjjHh5ebsIzpHTugozwEf0rwY5XdGM2R1W8pVy9IRDh6+JG3k90six22pwH+t5BLIwh
	ovuhcYHgsXeBzdtL8FqvqhLCCor3fMEwitUQlY92Xsl0fLBoDQD9B8BSKNHBaddw4xiEPW6sNi1
	GXJ48IYfz2rZRvevmEq3aQO38z9xKddJR7+huI+tra18DPGmAfzMdZ2+8mJKdnDCW+1efzLyrbT
	hznWJX65QvysZHdpi0ubHQtzhQjyPlZyMSyA7X64pktuPwCoIA33/u80neMHKCuevha+FEvHNqr
	KKAn6qU8r2EzwuOpUSjydPNM0fEla3Pmnil0JqpxD3YOciJe80L2GX3Yb6lkTNgUs6eUSi7iWk1
	3D/CTQi24HyaWhDH/8g3ptkWpwg+MBWlHkOUKhtKvTmQ455qJcrMg4RvmpY3o9JMC/TxfKw14pK
	Tf/Cv0eNOqCbNeGBoSJczcppfAbj2/WgjIV3r3t95AP28iOiq+J++M+edMkUdYiw1Jc/lA477XY
	vE8zDaKxqKHrkQZOCiCpyOOjO0kr/Irsv60uF8aTXHab+ihdglSU1WR26gRhHX+zCGnLvb/XohI
	DEECnejtibFzsOSn6yAll21hi80S2JY7ggNKzEO6qgpz5Mkad7VmuZVKmRiHGZWz/9eC4ItQzEG
	yW/x5ksrQLixB84/5dYccly
X-Received: by 2002:a05:6830:2e03:b0:862:ba3a:f061 with SMTP id 46e09a7af769-86683ff15a3mr3721151a34.7.1797996734406;
        Tue, 22 Dec 2026 19:32:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:46 -0700
Subject: [PATCH v19 04/26] serial: 8250: exclude console setup during port
 replacement and startup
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-4-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A sibling can register the shared console while an 8250 port is being
replaced, reconfigured, open or powered down. Console setup can then
select a partially configured slot, reinitialize a live port spinlock,
or read unclocked or sleeping registers.

Serialize slot lookup, table growth, lock initialization and console
selection under console_list_lock(), publish nr_uarts increments with
release/acquire ordering and serialize register_console() calls with a
mutex. Block automatic console attachment during slot replacement,
TIOCSSERIAL/TIOCSERCONFIG reconfiguration, active TTY use and
UART_PM_STATE_OFF, refusing to power off a newly registered non-
suspending console in uart_change_pm() under console_list_lock() while
using __uart_change_pm() under console_lock() in uart_configure_port()
to preserve lock ordering. Record console_retry on struct uart_port so
shutdown, resume and uart_restore_console_gate() retry registration
once idle or clear it when the port becomes PORT_UNKNOWN. Allow
explicit sysfs attachment under the port mutex.

Track tty_port.console and PM/suspend checks from
uart_console_registered() across probe, sysfs updates, suspend, resume
and close. Keep console_tty_busy set across open TTY sessions even
while registered so sysfs detach preserves the fence until close, and
shut down or power off an idle port via uart_shutdown_if_idle() across
sysfs detach and close without racing uart_wait_until_sent(). Acquire
runtime PM before probing baud or programming options in
serial8250_console_setup(), unwinding port->cons and co->index on
error. Unregister an unattached early console before slot reuse and
scrub all owner-specific fields, flags, status and I/O hooks on failed
registration or ISA fallback.

Fixes: 9d86719f8769 ("serial: 8250: Allow using ports higher than SERIAL_8250_RUNTIME_UARTS")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h          |   1 +
 drivers/tty/serial/8250/8250_core.c     | 286 +++++++++++++++++++++++++++-----
 drivers/tty/serial/8250/8250_platform.c |   5 +-
 drivers/tty/serial/8250/8250_port.c     |  67 +++++++-
 drivers/tty/serial/serial_core.c        | 250 +++++++++++++++++++++++++---
 include/linux/serial_8250.h             |   2 +
 include/linux/serial_core.h             |  11 ++
 7 files changed, 545 insertions(+), 77 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index c8d71543a898..bf3a537f0329 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -211,6 +211,7 @@ void serial8250_wait_for_xmitr(struct uart_8250_port *up, int bits);
 
 void serial8250_rpm_get(struct uart_8250_port *p);
 void serial8250_rpm_put(struct uart_8250_port *p);
+void serial8250_console_tty_busy(struct uart_8250_port *up, bool busy);
 DEFINE_GUARD(serial8250_rpm, struct uart_8250_port *,
 	     serial8250_rpm_get(_T), serial8250_rpm_put(_T));
 
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index cb99e542c3d7..0e477049ce3f 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -373,12 +373,41 @@ struct uart_8250_port *serial8250_setup_port(int index)
 	return up;
 }
 
+/* Serialize run-time registration and removal of 8250 ports. */
+static DEFINE_MUTEX(serial_mutex);
+
+static void serial8250_console_list_lock(void)
+{
+	if (IS_ENABLED(CONFIG_SERIAL_8250_CONSOLE))
+		console_list_lock();
+}
+
+static void serial8250_console_list_unlock(void)
+{
+	if (IS_ENABLED(CONFIG_SERIAL_8250_CONSOLE))
+		console_list_unlock();
+}
+
+static void serial8250_block_console(struct uart_8250_port *up)
+{
+	if (!IS_ENABLED(CONFIG_SERIAL_8250_CONSOLE))
+		return;
+
+	up->port.console_gate = UART_CONSOLE_REPLACING;
+	up->port.console_retry = false;
+	up->console_tty_busy = false;
+}
+
 void __init serial8250_register_ports(struct uart_driver *drv, struct device *dev)
 {
-	int i;
+	unsigned int i, count;
 
-	for (i = 0; i < nr_uarts; i++) {
+	guard(mutex)(&serial_mutex);
+	/* Pair with smp_store_release(&nr_uarts, ...) in slot expansion. */
+	count = smp_load_acquire(&nr_uarts);
+	for (i = 0; i < count; i++) {
 		struct uart_8250_port *up = &serial8250_ports[i];
+		bool console;
 
 		if (up->port.type == PORT_8250_CIR)
 			continue;
@@ -386,13 +415,30 @@ void __init serial8250_register_ports(struct uart_driver *drv, struct device *de
 		if (up->port.dev)
 			continue;
 
+		/* Console exit must see either no device or its owned PM ref. */
+		pm_runtime_get_sync(dev);
+		serial8250_console_list_lock();
 		up->port.dev = dev;
-
-		if (uart_console_registered(&up->port))
-			pm_runtime_get_sync(up->port.dev);
+		console = IS_ENABLED(CONFIG_SERIAL_8250_CONSOLE) &&
+			uart_console_registered_locked(&up->port);
+		if (!console)
+			serial8250_block_console(up);
+		serial8250_console_list_unlock();
+		if (!console)
+			pm_runtime_put(dev);
 
 		serial8250_apply_quirks(up);
-		uart_add_one_port(drv, &up->port);
+		if (uart_add_one_port(drv, &up->port)) {
+			/* A failed attachment must not leave a live console slot. */
+			serial8250_console_list_lock();
+			serial8250_block_console(up);
+			console = IS_ENABLED(CONFIG_SERIAL_8250_CONSOLE) &&
+				uart_console_registered_locked(&up->port);
+			serial8250_console_list_unlock();
+			if (console)
+				unregister_console(up->port.cons);
+			up->port.dev = NULL;
+		}
 	}
 }
 
@@ -428,10 +474,31 @@ static void univ8250_console_device_unlock(struct console *co, unsigned long fla
 	__uart_port_unlock_irqrestore(up, flags);
 }
 
+/* Both setup paths run under console_list_lock(). */
+static bool univ8250_console_blocked(struct uart_8250_port *up)
+{
+	if (up->port.console_gate == UART_CONSOLE_REPLACING ||
+	    up->port.console_gate == UART_CONSOLE_UNCONFIGURED ||
+	    up->port.console_pm_off || READ_ONCE(up->port.suspended))
+		return true;
+	if (up->port.console_gate == UART_CONSOLE_RECONFIGURING ||
+	    up->console_suspending ||
+	    (up->console_tty_busy && !up->port.console_attach_explicit)) {
+		if (!up->port.console_attach_explicit)
+			up->port.console_retry = true;
+		return true;
+	}
+	up->port.console_retry = false;
+	return false;
+}
+
 static int univ8250_console_setup(struct console *co, char *options)
 {
 	struct uart_8250_port *up;
 	struct uart_port *port;
+	struct console *old_cons;
+	int old_index = co->index;
+	int index = old_index;
 	int retval, i;
 
 	/*
@@ -439,27 +506,35 @@ static int univ8250_console_setup(struct console *co, char *options)
 	 * if so, search for the first available port that does have
 	 * console support.
 	 */
-	if (co->index < 0 || co->index >= UART_NR)
-		co->index = 0;
+	if (index < 0 || index >= UART_NR)
+		index = 0;
 
 	/*
 	 * If the console is past the initial isa ports, init more ports up to
 	 * co->index as needed and increment nr_uarts accordingly.
 	 */
-	for (i = nr_uarts; i <= co->index; i++) {
+	for (i = nr_uarts; i <= index; i++) {
 		up = serial8250_setup_port(i);
 		if (!up)
 			return -ENODEV;
-		nr_uarts++;
+		/* Publish initialized slot state before exposing the new nr_uarts bound. */
+		smp_store_release(&nr_uarts, i + 1);
 	}
 
-	port = &serial8250_ports[co->index].port;
+	up = &serial8250_ports[index];
+	if (univ8250_console_blocked(up))
+		return -EBUSY;
+	co->index = index;
+	port = &up->port;
+	old_cons = port->cons;
 	/* link port to console */
 	uart_port_set_cons(port, co);
 
 	retval = serial8250_console_setup(port, options, false);
-	if (retval != 0)
-		uart_port_set_cons(port, NULL);
+	if (retval != 0) {
+		uart_port_set_cons(port, old_cons);
+		co->index = old_index;
+	}
 	return retval;
 }
 
@@ -507,7 +582,8 @@ static int univ8250_console_match(struct console *co, char *name, int idx,
 	for (i = 0; i < nr_uarts; i++) {
 		struct uart_port *port = &serial8250_ports[i].port;
 
-		if (port->iotype != iotype)
+		/* Replacement updates the address outside console_list_lock(). */
+		if (port->console_gate != UART_CONSOLE_READY || port->iotype != iotype)
 			continue;
 		if ((iotype == UPIO_MEM || iotype == UPIO_MEM16 ||
 		     iotype == UPIO_MEM32 || iotype == UPIO_MEM32BE)
@@ -515,10 +591,21 @@ static int univ8250_console_match(struct console *co, char *name, int idx,
 			continue;
 		if (iotype == UPIO_PORT && port->iobase != addr)
 			continue;
+		if (univ8250_console_blocked(&serial8250_ports[i]))
+			return -EBUSY;
+
+		struct console *old_cons = port->cons;
+		int old_index = co->index;
+		int ret;
 
 		co->index = i;
 		uart_port_set_cons(port, co);
-		return serial8250_console_setup(port, options, true);
+		ret = serial8250_console_setup(port, options, true);
+		if (ret) {
+			uart_port_set_cons(port, old_cons);
+			co->index = old_index;
+		}
+		return ret;
 	}
 
 	return -ENODEV;
@@ -606,6 +693,19 @@ int __init early_serial_setup(struct uart_port *port)
 	return 0;
 }
 
+static void serial8250_retry_idle_console(struct uart_8250_port *up)
+{
+	struct uart_port *port = &up->port;
+	struct uart_state *state = serial8250_reg.state + port->line;
+
+	guard(mutex)(&state->port.mutex);
+	/* Clear busy state if hangup or resume failure skipped reopen. */
+	if (state->uart_port == port && !(port->flags & UPF_DEAD) &&
+	    !tty_port_initialized(&state->port) &&
+	    !tty_port_suspended(&state->port))
+		serial8250_console_tty_busy(up, false);
+}
+
 /**
  *	serial8250_suspend_port - suspend one serial port
  *	@up: serial port
@@ -615,8 +715,16 @@ int __init early_serial_setup(struct uart_port *port)
 void serial8250_suspend_port(struct uart_8250_port *up)
 {
 	struct uart_port *port = &up->port;
+	bool console;
+	int ret;
 
-	if (uart_console(port)) {
+	serial8250_console_list_lock();
+	up->console_suspending = true;
+	console = IS_ENABLED(CONFIG_SERIAL_8250_CONSOLE) &&
+		  uart_console_registered_locked(port);
+	serial8250_console_list_unlock();
+
+	if (console) {
 		/* No irq_work may be queued when suspending */
 		scoped_guard(uart_port_lock_irq, port)
 			up->console_msr_work_allow = false;
@@ -631,7 +739,12 @@ void serial8250_suspend_port(struct uart_8250_port *up)
 		}
 	}
 
-	uart_suspend_port(&serial8250_reg, port);
+	ret = uart_suspend_port(&serial8250_reg, port);
+	serial8250_console_list_lock();
+	up->console_suspending = false;
+	serial8250_console_list_unlock();
+	if (ret && !console)
+		serial8250_retry_idle_console(up);
 }
 EXPORT_SYMBOL(serial8250_suspend_port);
 
@@ -658,7 +771,9 @@ void serial8250_resume_port(struct uart_8250_port *up)
 	}
 	uart_resume_port(&serial8250_reg, port);
 
-	if (uart_console(port)) {
+	serial8250_retry_idle_console(up);
+
+	if (uart_console_registered(port)) {
 
 		guard(uart_port_lock_irq)(port);
 
@@ -672,13 +787,6 @@ void serial8250_resume_port(struct uart_8250_port *up)
 }
 EXPORT_SYMBOL(serial8250_resume_port);
 
-/*
- * serial8250_register_8250_port and serial8250_unregister_port allows for
- * 16x50 serial ports to be configured at run-time, to support PCMCIA
- * modems and PCI multiport cards.
- */
-static DEFINE_MUTEX(serial_mutex);
-
 /**
  * serial8250_match_port - are the two ports equivalent?
  * @port1: first port
@@ -747,15 +855,69 @@ static void serial_8250_overrun_backoff_work(struct work_struct *work)
 	serial_out(up, UART_IER, up->ier);
 }
 
+static void serial8250_reset_slot(struct uart_8250_port *uart)
+{
+	uart->gpios = NULL;
+	uart->dma = NULL;
+	uart->capabilities = 0;
+	uart->bugs = 0;
+	uart->overrun_backoff_time_ms = 0;
+	uart->lsr_save_mask = LSR_SAVE_FLAGS;
+	uart->port.membase = NULL;
+	uart->port.mapbase = 0;
+	uart->port.mapsize = 0;
+	uart->port.fifosize = 0;
+	uart->tx_loadsz = 0;
+	uart->port.flags = 0;
+	uart->port.status = 0;
+	uart->port.quirks = 0;
+	WRITE_ONCE(uart->port.suspended, 0);
+	uart->rpm_tx_active = 0;
+	uart->console_suspending = false;
+	uart->port.console_pm_off = false;
+	uart->port.serial_in = NULL;
+	uart->port.serial_out = NULL;
+	uart->port.handle_irq = NULL;
+	uart->dl_read = NULL;
+	uart->dl_write = NULL;
+	uart->port.set_termios = NULL;
+	uart->port.set_ldisc = NULL;
+	uart->port.get_mctrl = NULL;
+	uart->port.set_mctrl = NULL;
+	uart->port.break_ctl = NULL;
+	uart->port.pm = NULL;
+	uart->port.handle_break = NULL;
+	uart->port.throttle = NULL;
+	uart->port.unthrottle = NULL;
+	uart->port.private_data = NULL;
+	uart->port.rs485_term_gpio = NULL;
+	uart->port.rs485_rx_during_tx_gpio = NULL;
+	uart->port.rs485_config = NULL;
+	uart->port.rs485_supported = (struct serial_rs485){};
+	uart->port.rs485 = (struct serial_rs485){};
+	uart->rs485_start_tx = NULL;
+	uart->rs485_stop_tx = NULL;
+	uart->port.get_divisor = NULL;
+	uart->port.set_divisor = NULL;
+	/* The fallback port must use the generic RX trigger handlers. */
+	uart->port.get_rxtrig = NULL;
+	uart->port.set_rxtrig = NULL;
+	uart->port.attr_group = NULL;
+	uart->port.startup = NULL;
+	uart->port.shutdown = NULL;
+}
+
 static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 					   const struct uart_8250_port *up)
 {
 	bool cons_flow;
 	int ret;
 
-	/* Preserve specified console flow control. */
+	/* Publish the address to console matching only after configuration. */
+	serial8250_console_list_lock();
+	serial8250_block_console(uart);
 	cons_flow = uart_cons_flow_enabled(&uart->port);
-
+	serial8250_console_list_unlock();
 	if (uart->port.dev)
 		uart_remove_one_port(&serial8250_reg, &uart->port);
 
@@ -776,11 +938,17 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->port.private_data = up->port.private_data;
 	uart->tx_loadsz		= up->tx_loadsz;
 	uart->capabilities	= up->capabilities;
+	WRITE_ONCE(uart->port.suspended, 0);
+	uart->rpm_tx_active	= 0;
+	uart->console_suspending = false;
 	uart->port.throttle	= up->port.throttle;
 	uart->port.unthrottle	= up->port.unthrottle;
 	uart->port.rs485_config	= up->port.rs485_config;
 	uart->port.rs485_supported = up->port.rs485_supported;
 	uart->port.rs485	= up->port.rs485;
+	/* GPIO descriptors from the previous owner are devres-managed. */
+	uart->port.rs485_term_gpio = NULL;
+	uart->port.rs485_rx_during_tx_gpio = NULL;
 	uart->rs485_start_tx	= up->rs485_start_tx;
 	uart->rs485_stop_tx	= up->rs485_stop_tx;
 	uart->lsr_save_mask	= up->lsr_save_mask;
@@ -855,9 +1023,6 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 
 	/* Check the type (again)! It might have changed by the port.type assignment above. */
 	if (uart->port.type != PORT_8250_CIR) {
-		if (uart_console_registered(&uart->port))
-			pm_runtime_get_sync(uart->port.dev);
-
 		if (serial8250_isa_config != NULL)
 			serial8250_isa_config(0, &uart->port,
 					&uart->capabilities);
@@ -914,6 +1079,8 @@ struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port
 
 	guard(mutex)(&serial_mutex);
 
+	/* Console setup can grow nr_uarts without serial_mutex. */
+	serial8250_console_list_lock();
 	uart = serial8250_find_match_or_unused(&up->port);
 	if (!uart) {
 		/*
@@ -921,19 +1088,49 @@ struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port
 		 * port and increment nr_uarts accordingly.
 		 */
 		uart = serial8250_setup_port(nr_uarts);
-		if (!uart)
-			return ERR_PTR(-ENOSPC);
-		nr_uarts++;
+		if (uart) {
+			serial8250_block_console(uart);
+			/* Publish initialized slot state before exposing the new nr_uarts bound. */
+			smp_store_release(&nr_uarts, nr_uarts + 1);
+		}
 	}
+	serial8250_console_list_unlock();
+	if (!uart)
+		return ERR_PTR(-ENOSPC);
 
 	/* Check if it is CIR already. We check this below again, see there why. */
 	if (uart->port.type == PORT_8250_CIR)
 		return ERR_PTR(-ENODEV);
 
+	if (!uart->port.dev) {
+		bool console;
+
+		serial8250_console_list_lock();
+		serial8250_block_console(uart);
+		console = IS_ENABLED(CONFIG_SERIAL_8250_CONSOLE) &&
+			uart_console_registered_locked(&uart->port);
+		serial8250_console_list_unlock();
+		if (console)
+			unregister_console(uart->port.cons);
+	}
+
 	ret = __serial8250_register_8250_port(uart, up);
 	if (ret < 0) {
+		/* A sibling's console setup must not select a failed probe. */
+		serial8250_console_list_lock();
+		serial8250_block_console(uart);
+		uart->port.iotype = UPIO_PORT;
+		uart->port.iobase = 0;
+		uart->port.membase = NULL;
+		uart->port.mapbase = 0;
+		uart->port.mapsize = 0;
+		uart->port.regshift = 0;
+		uart->port.irq = 0;
+		uart->port.irqflags = 0;
+		uart->port.type = PORT_UNKNOWN;
 		uart->port.dev = NULL;
-		uart->gpios = NULL;
+		serial8250_reset_slot(uart);
+		serial8250_console_list_unlock();
 		return ERR_PTR(ret);
 	}
 
@@ -957,21 +1154,24 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 		serial8250_em485_destroy(uart);
 	}
 
+	serial8250_console_list_lock();
+	serial8250_block_console(uart);
+	serial8250_console_list_unlock();
 	uart_remove_one_port(&serial8250_reg, &uart->port);
-	uart->gpios = NULL;
-	uart->port.get_divisor = NULL;
-	uart->port.set_divisor = NULL;
-	/* The fallback port must use the generic RX trigger handlers. */
-	uart->port.get_rxtrig = NULL;
-	uart->port.set_rxtrig = NULL;
-	uart->port.attr_group = NULL;
+	serial8250_reset_slot(uart);
+	if (uart->port.iotype != UPIO_PORT) {
+		uart->port.iotype = UPIO_PORT;
+		uart->port.iobase = 0;
+		uart->port.regshift = 0;
+		uart->port.irq = 0;
+		uart->port.irqflags = 0;
+	}
 	if (serial8250_isa_devs) {
-		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;
 		uart->port.dev = &serial8250_isa_devs->dev;
 		uart->port.port_id = uart->port.line;
-		uart->capabilities = 0;
 		serial8250_init_port(uart);
+		serial8250_set_defaults(uart);
 		serial8250_apply_quirks(uart);
 		uart_add_one_port(&serial8250_reg, &uart->port);
 	} else {
diff --git a/drivers/tty/serial/8250/8250_platform.c b/drivers/tty/serial/8250/8250_platform.c
index 1a41a4ac25f8..323a34b7568b 100644
--- a/drivers/tty/serial/8250/8250_platform.c
+++ b/drivers/tty/serial/8250/8250_platform.c
@@ -224,9 +224,10 @@ static int serial8250_probe(struct platform_device *pdev)
  */
 static void serial8250_remove(struct platform_device *dev)
 {
-	int i;
+	/* Pair with smp_store_release(&nr_uarts, ...) in slot expansion. */
+	unsigned int i, count = smp_load_acquire(&nr_uarts);
 
-	for (i = 0; i < nr_uarts; i++) {
+	for (i = 0; i < count; i++) {
 		struct uart_8250_port *up = serial8250_get_port(i);
 
 		if (up->port.dev == &dev->dev)
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 0e96302f5df7..608f4250bfbb 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -460,6 +460,10 @@ static void set_io_from_upio(struct uart_port *p)
 		break;
 #endif
 	case UPIO_AU:
+		if (!p->serial_in)
+			p->serial_in = no_serial_in;
+		if (!p->serial_out)
+			p->serial_out = no_serial_out;
 		break;
 	default:
 		WARN(p->iotype != UPIO_PORT || p->iobase,
@@ -2414,11 +2418,50 @@ int serial8250_do_startup(struct uart_port *port)
 }
 EXPORT_SYMBOL_GPL(serial8250_do_startup);
 
+void serial8250_console_tty_busy(struct uart_8250_port *up, bool busy)
+{
+	struct console *cons = NULL;
+
+	if (!IS_ENABLED(CONFIG_SERIAL_8250_CONSOLE))
+		return;
+
+	/* A suspend shutdown is temporary. Keep the tty and its retry. */
+	if (!busy && READ_ONCE(up->port.suspended))
+		return;
+
+	console_list_lock();
+	/* Startup after setserial must not undo a concurrent removal. */
+	if (busy && up->port.console_gate == UART_CONSOLE_UNCONFIGURED &&
+	    up->port.type != PORT_UNKNOWN)
+		up->port.console_gate = UART_CONSOLE_READY;
+	up->console_tty_busy = busy;
+	if (!busy && !up->console_suspending && up->port.console_retry &&
+	    up->port.console_gate == UART_CONSOLE_READY &&
+	    up->port.cons && !console_is_registered_locked(up->port.cons))
+		cons = up->port.cons;
+	if (!busy && !up->console_suspending &&
+	    up->port.console_gate != UART_CONSOLE_RECONFIGURING)
+		up->port.console_retry = false;
+	console_list_unlock();
+	if (cons)
+		uart_retry_console(&up->port, cons);
+}
+EXPORT_SYMBOL_GPL(serial8250_console_tty_busy);
+
 static int serial8250_startup(struct uart_port *port)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+	int ret;
+
+	/* A shared console may be registered by a sibling during startup. */
+	serial8250_console_tty_busy(up, true);
 	if (port->startup)
-		return port->startup(port);
-	return serial8250_do_startup(port);
+		ret = port->startup(port);
+	else
+		ret = serial8250_do_startup(port);
+	if (ret)
+		serial8250_console_tty_busy(up, false);
+	return ret;
 }
 
 void serial8250_do_shutdown(struct uart_port *port)
@@ -2487,10 +2530,14 @@ EXPORT_SYMBOL_GPL(serial8250_do_shutdown);
 
 static void serial8250_shutdown(struct uart_port *port)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+
 	if (port->shutdown)
 		port->shutdown(port);
 	else
 		serial8250_do_shutdown(port);
+
+	serial8250_console_tty_busy(up, false);
 }
 
 static void serial8250_flush_buffer(struct uart_port *port)
@@ -3610,21 +3657,29 @@ int serial8250_console_setup(struct uart_port *port, char *options, bool probe)
 	up->console_msr_work_allow = true;
 	up->console_msr_work = IRQ_WORK_INIT_LAZY(console_msr_handler);
 
+	if (port->dev) {
+		ret = pm_runtime_get_sync(port->dev);
+		if (ret < 0 && pm_runtime_enabled(port->dev)) {
+			pm_runtime_put_noidle(port->dev);
+			return ret;
+		}
+	}
+
 	if (options)
 		uart_parse_options(options, &baud, &parity, &bits, &flow);
 	else if (probe)
 		baud = probe_baud(port);
 
 	ret = uart_set_options(port, port->cons, baud, parity, bits, flow);
-	if (ret)
+	if (ret) {
+		if (port->dev)
+			pm_runtime_put(port->dev);
 		return ret;
+	}
 
 	/* Track user-specified console flow control. */
 	uart_set_cons_flow_enabled(port, flow == 'r');
 
-	if (port->dev)
-		pm_runtime_get_sync(port->dev);
-
 	return 0;
 }
 
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 5b7895a5bb57..b0a6c3132103 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -40,6 +40,7 @@
  * This is used to lock changes in serial line configuration.
  */
 static DEFINE_MUTEX(port_mutex);
+static DEFINE_MUTEX(uart_console_register_mutex);
 
 /*
  * lockdep: port->lock is initialized in two places, but we
@@ -56,6 +57,8 @@ static struct lock_class_key port_lock_key;
 
 static void uart_change_pm(struct uart_state *state,
 			   enum uart_pm_state pm_state);
+static void uart_shutdown_if_idle(struct uart_state *state,
+				  struct tty_struct *tty);
 
 static void uart_port_shutdown(struct tty_port *port);
 
@@ -853,6 +856,52 @@ static int uart_get_info_user(struct tty_struct *tty,
 	return uart_get_info(port, ss) < 0 ? -EIO : 0;
 }
 
+static struct uart_port *uart_block_console_reconfig(struct uart_port *uport)
+{
+	struct uart_port *gated = NULL;
+
+	console_list_lock();
+	if (!uart_console_registered_locked(uport) &&
+	    uport->console_gate != UART_CONSOLE_REPLACING) {
+		uport->console_gate = UART_CONSOLE_RECONFIGURING;
+		gated = uport;
+	}
+	console_list_unlock();
+
+	return gated;
+}
+
+static void uart_restore_console_gate(struct uart_port *uport)
+{
+	struct console *cons = NULL;
+
+	if (!uport)
+		return;
+
+	console_list_lock();
+	if (uport->console_gate == UART_CONSOLE_RECONFIGURING) {
+		if (uport->type == PORT_UNKNOWN) {
+			uport->console_gate = UART_CONSOLE_UNCONFIGURED;
+			uport->console_retry = false;
+		} else {
+			uport->console_gate = UART_CONSOLE_READY;
+			if (!tty_port_initialized(&uport->state->port)) {
+				if (uport->console_retry &&
+				    !READ_ONCE(uport->suspended) &&
+				    uport->cons &&
+				    !console_is_registered_locked(uport->cons))
+					cons = uport->cons;
+				uport->console_retry = false;
+			}
+		}
+	}
+	console_list_unlock();
+	if (cons)
+		uart_retry_console(uport, cons);
+}
+DEFINE_FREE(uart_console_gate, struct uart_port *,
+	    uart_restore_console_gate(_T))
+
 static int uart_change_port(struct uart_port *uport,
 			    const struct serial_struct *new_info,
 			    unsigned long new_port)
@@ -909,6 +958,7 @@ static int uart_set_info(struct tty_struct *tty, struct tty_port *port,
 			 struct uart_state *state,
 			 struct serial_struct *new_info)
 {
+	struct uart_port *gated __free(uart_console_gate) = NULL;
 	struct uart_port *uport = uart_port_check(state);
 	unsigned long new_port;
 	unsigned int old_custom_divisor, close_delay, closing_wait;
@@ -1001,6 +1051,7 @@ static int uart_set_info(struct tty_struct *tty, struct tty_port *port,
 		if (tty_port_users(port) > 1)
 			return -EBUSY;
 
+		gated = uart_block_console_reconfig(uport);
 		/*
 		 * We need to shutdown the serial port at the old
 		 * port/type/irq combination.
@@ -1185,6 +1236,9 @@ static int uart_do_autoconfig(struct tty_struct *tty, struct uart_state *state)
 		if (tty_port_users(port) != 1)
 			return -EBUSY;
 
+		struct uart_port *gated __free(uart_console_gate) =
+			uart_block_console_reconfig(uport);
+
 		uart_shutdown(tty, state);
 
 		/*
@@ -1763,7 +1817,17 @@ static void uart_close(struct tty_struct *tty, struct file *filp)
 
 	pr_debug("uart_close(%d) called\n", tty->index);
 
+	scoped_guard(mutex, &state->port.mutex) {
+		struct uart_port *uport = uart_port_check(state);
+
+		if (uport)
+			state->port.console = uart_console_registered(uport);
+	}
+
 	tty_port_close(tty->port, tty, filp);
+
+	scoped_guard(mutex, &state->port.mutex)
+		uart_shutdown_if_idle(state, tty);
 }
 
 static void uart_tty_port_shutdown(struct tty_port *port)
@@ -1793,7 +1857,38 @@ static void uart_tty_port_shutdown(struct tty_port *port)
 
 	uart_free_xmit_buf(port);
 
-	uart_change_pm(state, UART_PM_STATE_OFF);
+	if (!uart_console_registered(uport))
+		uart_change_pm(state, UART_PM_STATE_OFF);
+}
+
+static void uart_shutdown_if_idle(struct uart_state *state,
+				  struct tty_struct *tty)
+{
+	struct tty_port *port = &state->port;
+	struct uart_port *uport = uart_port_check(state);
+	bool idle;
+
+	lockdep_assert_held(&port->mutex);
+
+	if (!uport || (uport->flags & UPF_DEAD) ||
+	    uart_console_registered(uport))
+		return;
+
+	scoped_guard(spinlock_irqsave, &port->lock)
+		idle = !port->count && !port->blocked_open && !port->tty;
+	if (!idle)
+		return;
+
+	if (tty_port_initialized(port)) {
+		tty_port_set_initialized(port, false);
+		if (tty && C_HUPCL(tty))
+			uart_port_dtr_rts(uport, false);
+		if (tty)
+			set_bit(TTY_IO_ERROR, &tty->flags);
+		uart_tty_port_shutdown(port);
+	} else if (uport->type != PORT_UNKNOWN) {
+		uart_change_pm(state, UART_PM_STATE_OFF);
+	}
 }
 
 static void uart_wait_until_sent(struct tty_struct *tty, int timeout)
@@ -1893,7 +1988,7 @@ static void uart_hangup(struct tty_struct *tty)
 			port->count = 0;
 		tty_port_set_active(port, false);
 		tty_port_tty_set(port, NULL);
-		if (uport && !uart_console(uport))
+		if (uport && !uart_console_registered(uport))
 			uart_change_pm(state, UART_PM_STATE_OFF);
 		wake_up_interruptible(&port->open_wait);
 		wake_up_interruptible(&port->delta_msr_wait);
@@ -2067,7 +2162,7 @@ static void uart_line_info(struct seq_file *m, struct uart_state *state)
 	guard(mutex)(&port->mutex);
 
 	uport = uart_port_check(state);
-	if (!uport)
+	if (!uport || (uport->flags & UPF_DEAD))
 		return;
 
 	seq_printf(m, "%u: uart:%s", uport->line, uart_type(uport));
@@ -2351,6 +2446,18 @@ uart_set_options(struct uart_port *port, struct console *co,
 EXPORT_SYMBOL_GPL(uart_set_options);
 #endif /* CONFIG_SERIAL_CORE_CONSOLE */
 
+static void __uart_change_pm(struct uart_state *state,
+			     enum uart_pm_state pm_state)
+{
+	struct uart_port *port = uart_port_check(state);
+
+	if (state->pm_state != pm_state) {
+		if (port && port->ops->pm)
+			port->ops->pm(port, pm_state, state->pm_state);
+		state->pm_state = pm_state;
+	}
+}
+
 /**
  * uart_change_pm - set power state of the port
  *
@@ -2364,13 +2471,53 @@ static void uart_change_pm(struct uart_state *state,
 {
 	struct uart_port *port = uart_port_check(state);
 
-	if (state->pm_state != pm_state) {
-		if (port && port->ops->pm)
-			port->ops->pm(port, pm_state, state->pm_state);
-		state->pm_state = pm_state;
+	if (state->pm_state == pm_state)
+		return;
+
+	if (port && pm_state != UART_PM_STATE_ON) {
+		console_list_lock();
+		if (!READ_ONCE(port->suspended) &&
+		    uart_console_registered_locked(port)) {
+			console_list_unlock();
+			return;
+		}
+		port->console_pm_off = true;
+		console_list_unlock();
+	}
+
+	__uart_change_pm(state, pm_state);
+
+	if (port && pm_state == UART_PM_STATE_ON) {
+		console_list_lock();
+		port->console_pm_off = false;
+		console_list_unlock();
 	}
 }
 
+void uart_retry_console(struct uart_port *uport, struct console *cons)
+{
+	struct uart_state *state = uport->state;
+	enum uart_pm_state old_pm;
+
+	if (!state || !cons || uport->type == PORT_UNKNOWN ||
+	    (uport->flags & UPF_DEAD))
+		return;
+
+	lockdep_assert_held(&state->port.mutex);
+	guard(mutex)(&uart_console_register_mutex);
+	if (console_is_registered(cons))
+		return;
+
+	old_pm = state->pm_state;
+	uart_change_pm(state, UART_PM_STATE_ON);
+	register_console(cons);
+	if (uart_console_registered(uport))
+		state->port.console = true;
+	else if (old_pm == UART_PM_STATE_OFF)
+		uart_change_pm(state, UART_PM_STATE_OFF);
+}
+EXPORT_SYMBOL_GPL(uart_retry_console);
+
 struct uart_match {
 	struct uart_port *port;
 	struct uart_driver *driver;
@@ -2409,7 +2556,7 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 	 * over RX line. However ensure that we will be
 	 * able to Re-start_rx later.
 	 */
-	if (!console_suspend_enabled && uart_console(uport)) {
+	if (!console_suspend_enabled && uart_console_registered(uport)) {
 		if (uport->ops->start_rx) {
 			guard(uart_port_lock_irq)(uport);
 			uport->ops->stop_rx(uport);
@@ -2418,7 +2565,7 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 		return 0;
 	}
 
-	uport->suspended = 1;
+	WRITE_ONCE(uport->suspended, 1);
 
 	if (tty_port_initialized(port)) {
 		const struct uart_ops *ops = uport->ops;
@@ -2454,7 +2601,7 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 	/*
 	 * Suspend the console device before suspending the port.
 	 */
-	if (uart_console(uport))
+	if (uart_console_registered(uport))
 		console_suspend(uport->cons);
 
 	uart_change_pm(state, UART_PM_STATE_OFF);
@@ -2470,6 +2617,7 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 	struct device *tty_dev;
 	struct uart_match match = {uport, drv};
 	struct ktermios termios;
+	bool console;
 
 	guard(mutex)(&port->mutex);
 
@@ -2481,12 +2629,13 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 		return 0;
 	}
 	put_device(tty_dev);
-	uport->suspended = 0;
+	console = uart_console_registered(uport);
+	WRITE_ONCE(uport->suspended, 0);
 
 	/*
 	 * Re-enable the console device after suspending.
 	 */
-	if (uart_console(uport)) {
+	if (console) {
 		/*
 		 * First try to use the console cflag setting.
 		 */
@@ -2520,7 +2669,7 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 		scoped_guard(uart_port_lock_irq, uport)
 			if (!(uport->rs485.flags & SER_RS485_ENABLED))
 				ops->set_mctrl(uport, 0);
-		if (console_suspend_enabled || !uart_console(uport)) {
+		if (console_suspend_enabled || !console) {
 			/* Protected by port mutex for now */
 			struct tty_struct *tty = port->tty;
 
@@ -2604,6 +2753,7 @@ uart_configure_port(struct uart_driver *drv, struct uart_state *state,
 		    struct uart_port *port)
 {
 	unsigned int flags;
+	bool lock_console;
 
 	/* If there isn't a port here, don't do anything further. */
 	if (uart_iotype_mmio(port->iotype) || uart_iotype_io(port->iotype))
@@ -2623,10 +2773,11 @@ uart_configure_port(struct uart_driver *drv, struct uart_state *state,
 			flags |= UART_CONFIG_TYPE;
 		}
 		/* Synchronize with possible boot console. */
-		if (uart_console(port))
+		lock_console = uart_console(port);
+		if (lock_console)
 			console_lock();
 		port->ops->config_port(port, flags);
-		if (uart_console(port))
+		if (lock_console)
 			console_unlock();
 	}
 
@@ -2634,11 +2785,12 @@ uart_configure_port(struct uart_driver *drv, struct uart_state *state,
 		uart_report_port(drv, port);
 
 		/* Synchronize with possible boot console. */
-		if (uart_console(port))
+		lock_console = uart_console(port);
+		if (lock_console)
 			console_lock();
 
 		/* Power up port for set_mctrl() */
-		uart_change_pm(state, UART_PM_STATE_ON);
+		__uart_change_pm(state, UART_PM_STATE_ON);
 
 		/*
 		 * Ensure that the modem control lines are de-activated.
@@ -2660,22 +2812,31 @@ uart_configure_port(struct uart_driver *drv, struct uart_state *state,
 
 		uart_rs485_config(port);
 
-		if (uart_console(port))
+		if (lock_console)
 			console_unlock();
+		if (port->console_pm_off || port->console_gate != UART_CONSOLE_READY) {
+			console_list_lock();
+			port->console_pm_off = false;
+			port->console_gate = UART_CONSOLE_READY;
+			console_list_unlock();
+		}
 
 		/*
 		 * If this driver supports console, and it hasn't been
 		 * successfully registered yet, try to re-register it.
 		 * It may be that the port was not available.
 		 */
-		if (port->cons && !console_is_registered(port->cons))
-			register_console(port->cons);
+		if (port->cons) {
+			guard(mutex)(&uart_console_register_mutex);
+			if (!console_is_registered(port->cons))
+				register_console(port->cons);
+		}
 
 		/*
 		 * Power down all ports by default, except the
 		 * console if we have one.
 		 */
-		if (!uart_console(port))
+		if (!uart_console_registered(port))
 			uart_change_pm(state, UART_PM_STATE_OFF);
 	}
 }
@@ -2700,7 +2861,7 @@ static int uart_poll_init(struct tty_driver *driver, int line, char *options)
 	guard(mutex)(&tport->mutex);
 
 	port = uart_port_check(state);
-	if (!port || port->type == PORT_UNKNOWN ||
+	if (!port || (port->flags & UPF_DEAD) || port->type == PORT_UNKNOWN ||
 	    !(port->ops->poll_get_char && port->ops->poll_put_char))
 		return -1;
 
@@ -3104,7 +3265,7 @@ static ssize_t console_store(struct device *dev,
 
 	guard(mutex)(&port->mutex);
 	uport = uart_port_check(state);
-	if (!uport)
+	if (!uport || (uport->flags & UPF_DEAD))
 		return -ENXIO;
 
 	oldconsole = uart_console_registered(uport);
@@ -3112,12 +3273,35 @@ static ssize_t console_store(struct device *dev,
 		ret = unregister_console(uport->cons);
 		if (ret < 0)
 			return ret;
+		port->console = false;
+		uart_shutdown_if_idle(state, NULL);
 	} else if (!oldconsole && newconsole) {
 		if (!uart_console(uport))
 			return -ENOENT;
+		if (uport->type == PORT_UNKNOWN)
+			return -ENODEV;
 
 		uport->console_reinit = 1;
-		register_console(uport->cons);
+		scoped_guard(mutex, &uart_console_register_mutex) {
+			if (!console_is_registered(uport->cons)) {
+				enum uart_pm_state old_pm = state->pm_state;
+
+				uart_change_pm(state, UART_PM_STATE_ON);
+				console_list_lock();
+				uport->console_attach_explicit = true;
+				console_list_unlock();
+				register_console(uport->cons);
+				console_list_lock();
+				uport->console_attach_explicit = false;
+				console_list_unlock();
+				if (!uart_console_registered(uport) &&
+				    old_pm == UART_PM_STATE_OFF)
+					uart_change_pm(state, UART_PM_STATE_OFF);
+			}
+		}
+		if (!uart_console_registered(uport))
+			return -EBUSY;
+		port->console = true;
 	}
 
 	return count;
@@ -3214,8 +3398,16 @@ static int serial_core_add_one_port(struct uart_driver *drv, struct uart_port *u
 	 * If this port is in use as a console then the spinlock is already
 	 * initialised.
 	 */
-	if (!uart_console_registered(uport))
+	if (!drv->cons && !uport->cons) {
 		uart_port_spin_lock_init(uport);
+	} else {
+		console_list_lock();
+		if (!uart_console_registered_locked(uport))
+			uart_port_spin_lock_init(uport);
+		/* Late console selection must not reinitialize a live port lock. */
+		uport->console_reinit = 1;
+		console_list_unlock();
+	}
 
 	state->pm_state = UART_PM_STATE_UNDEFINED;
 	uart_port_set_cons(uport, drv->cons);
@@ -3231,8 +3423,14 @@ static int serial_core_add_one_port(struct uart_driver *drv, struct uart_port *u
 	 */
 	tty_port_link_device(port, drv->tty_driver, uport->line);
 	uart_configure_port(drv, state, uport);
+	/* A placeholder can be configured later by setserial. */
+	if (uport->type == PORT_UNKNOWN && uport->console_gate == UART_CONSOLE_REPLACING) {
+		console_list_lock();
+		uport->console_gate = UART_CONSOLE_UNCONFIGURED;
+		console_list_unlock();
+	}
 
-	port->console = uart_console(uport);
+	port->console = uart_console_registered(uport);
 
 	if (uport->attr_group)
 		uport->tty_groups[1] = uport->attr_group;
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index d55bce4d4709..e62bff8509da 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -164,6 +164,8 @@ struct uart_8250_port {
 	struct irq_work		console_msr_work;
 
 	struct uart_8250_dma	*dma;
+	bool			console_tty_busy;	/* exclude late console during TTY use */
+	bool			console_suspending;	/* exclude console during suspend */
 	const struct uart_8250_ops *ops;
 
 	/* 8250 specific callbacks */
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index f2bce9591125..bdebe62fc305 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -572,6 +572,16 @@ struct uart_port {
 
 	bool			hw_stopped;		/* sw-assisted CTS flow state */
 	bool			cons_flow;		/* user specified console flow control */
+	bool			console_attach_explicit; /* sysfs request, console_list_lock */
+	bool			console_retry;		/* retry attach, console_list_lock */
+	bool			console_pm_off;		/* port powered off, console_list_lock */
+	/* Console selection under console_list_lock(). */
+	enum {
+		UART_CONSOLE_READY,
+		UART_CONSOLE_REPLACING,		/* slot removal or replacement */
+		UART_CONSOLE_RECONFIGURING,	/* TIOCSSERIAL / TIOCSERCONFIG */
+		UART_CONSOLE_UNCONFIGURED,	/* published ISA placeholder */
+	} console_gate;
 	unsigned int		mctrl;			/* current modem ctrl settings */
 	unsigned int		frame_time;		/* frame timing in ns */
 	unsigned int		type;			/* port type */
@@ -1124,6 +1134,7 @@ void uart_parse_options(const char *options, int *baud, int *parity, int *bits,
 			int *flow);
 int uart_set_options(struct uart_port *port, struct console *co, int baud,
 		     int parity, int bits, int flow);
+void uart_retry_console(struct uart_port *uport, struct console *cons);
 struct tty_driver *uart_console_device(struct console *co, int *index);
 struct uart_port *uart_console_port(struct console *co);
 void uart_console_write(struct uart_port *port, const char *s,

-- 
2.53.0

