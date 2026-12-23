Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996760;
	b=2RzN8W08aZrvVIN0v1FBRXhH4kNpzYdxTMwjgZnwTxAuufFKGCl8Yd6HQ/j8HWxL0dDO
	 2VuTvafBjkU9E+jUzPYUOK5vXgtLCC6z+MY7waNBCJ56bBba6tkre245jFMrpqehtJwA1
	 d+/9h9AU+wPvEW23HT9J0MjM59t9dzxhaE/3Wjyd+cMFP/EslmXar41qM1egNujNy1krO
	 21UUaisQ4tukLMseaeSFkNfGpMQdlglSQRQgGntc4Ozcj9n9JSsffaaf5MLZIDc/IVyg1
	 RN2PZXO4AU8wM+zd9pvSS6VXyWAXaobyEMkA+Wa0P7aopE/VqVbMbsTOFR29kMevm1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=euLFrwDAGF/JjozFUbKS8llZsySwwA5PBZlhJqfVeuU=;
	b=1O65zxc0890VrAZN5lm2KyzmJ9/+Qzs0TPBBYpzzl28rjBpVO2aoYIm3Y7qYDlIqJlHI
	 ztCUlFoH7f7fV6poUInS4y6vxvewGBa6V0bE4hWtwoMsWver7gwztqlsycY4Z9KkOPzto
	 B6DE+ML2moBLlb4BNglGBVlprFsCSHLpJB/wq/ayCJUr0swNV1N95M0nKIWcev8ONrkj1
	 4cKXSeeGXtTNgBKwtK5fpd3LKAVF6PXbAp3UdrimOjcMUFiOabf0vfcU3KG7vEy5lA2Zb
	 dBA20GlHA+VgDs8IGDy/hys1OOlgoO9RidcqoT3hcTJrIKe7o/63Y2+m/QOAraBefYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M97rE9cX;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5449606B9D4
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5449606B9D4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M97rE9cX
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86649c36fa0so1332948a34.0
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996758; x=1798601558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=euLFrwDAGF/JjozFUbKS8llZsySwwA5PBZlhJqfVeuU=;
        b=M97rE9cXctBVzZD0PgL5ppa4OAYYczu+o4CMy+HINgucyVMu/ZVk9j/EpBjxpdjxX5
         1O0G1NkcvWp3FQpqS+u095EpV1vZZgjaO5yyveJyEG4qdZMnxpbog4OZ6+LuWi1ARrem
         yAU6ybF4oKUgH4W7druvwuzYfhhdUnDla6M3ZoXLJAdSkCgsAdyrdKjWpEDoHV0QE3/o
         SGjD3LeGzBqG1smOfGx9gq+hL9EY0uGizebaogo9gr/584XJ8tD+4lYTPQFdhftCwffu
         ASdtrK4ms8XF826IDtzQrLRISVxg1sP9SSB4A4twUJ6MjLOGhtmmk9F9rnD6L95c6X8+
         W8Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996758; x=1798601558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=euLFrwDAGF/JjozFUbKS8llZsySwwA5PBZlhJqfVeuU=;
        b=icT/qcWH8YSpZ+3KTlsXI/C6TgGFmMjQupB6VFXXz+9DXsrpUezcwPuSWLmChdd0ei
         7WeW5wppng9RepH9H05N6q6ECoDGufGlGB39dLrcEZOvmpjroJWgkWJcMtGl3nJxafAX
         1PvQozIgJBQkyyiZX+w/8MnVWPt4YlvNk7yka+7WyVpK0OZvBNvgMseN2atcSM6L0hMs
         8Se4yCfCuwZ74FkymxvTZlcQqFUF6OCgHQhjvFaOMfKvYY+S9Sqb6lUPNo8ZtQuP3AhF
         6YtzsreC2yC5VkCPKhVe9dp04qgYfqW1Al0oZte+IuE1IYDjrc5smyfY+W1f3f3WcKxE
         kG2A==
X-Gm-Message-State: AB4q+uFAGvWOrNdehENQVOvrwTjz1Q3G+LbHbB+9nLX+NMHm3io1JmSA
	80PX5i14W183zuvdTl6K/c87ppS5tdN08IyferKcrfaAeI+taEQ6w1Rg
X-Gm-Gg: AZFdTZdpFJbFBXXJn71XodRiO3n4SU/1P3Xmui1FiKP0DxHeHKwqq61ReQ1jSzT9TzJ
	eGjxLA4gbW6Bf9swfYiCDguzcb8ymG/RCLfzh3LcOtaLkFvlA0yEGqjnCtuGztKdv2qsozRcRSE
	xEF6heJ5KBYj5sbEoCKa0vfKRIFXhuowYK8N2QUNI2kVRAN7y34e3B/foXj4/4O/thbuT0i/mO5
	5fPo85CRHyzf6WzP+BFahFXx4tYJDTNYdrefUYt+OnBHigK1hX9JcmlNmY59YvZqcp+o3ugo+c0
	Dy1IY3G6aja2/3qOiPMoPN+o1DNs7S3SO7M/RRwNZHqZrmDTdo7f27vu4+0sr7nzwG/S6VlkqwL
	4o6yQHTakVfZ3I+MWqLiqLwS2SUxGRte5GyxCMikMtPgWvw73ondDUBAnYNJqbziRLDcJ2gqRoq
	fI6lJ0TdX6D/fepFoykDSKN1dPSWfd3mONvY4zS3i/nC7BLek5K8iKP9k8w/jcGBdlBJXL1JdAT
	6D86sAUQTwem+5UCKdFgTC6fgEFBr1bOfFu8oTsrXN38K3971DcXZbOtFmTcsMjQZ0fP+brWBt8
	hzwabQTELGCySYdlYYG76tgGDvs3j/2wI3EaSq1dvUNQUHfhsKpQ8WTQb3wuOkSsZUIlFBZJe4a
	X7iMLuovracHk8z7GrRpqcBxKwPwzFkxkwzrpIOEQs/yMZwe76WvYLB09qxeaiCiQhXnfnnR2lv
	4DOYF0HFL0ofqcnO4lOGphHoWePwSMO0EIMsV9yQDG9PZwca+v51Yj+str+GDSuRjNo602if+uY
	6o=
X-Received: by 2002:a05:6830:270b:b0:866:21ef:66e0 with SMTP id 46e09a7af769-8667b645be2mr3983745a34.37.1797996757658;
        Tue, 22 Dec 2026 19:32:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:32:08 -0700
Subject: [PATCH v19 26/26] serial: 8250: defer DMA cleanup if a channel
 fails to stop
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-26-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

If a DMA provider returns an error from device_terminate_all(),
dmaengine_terminate_sync() returns without draining callbacks. Freeing
the mapping, buffer or callback state then lets an active transfer or
late callback access released memory, whereas retrying synchronously
can block close, suspend or unrelated registrations indefinitely.

Allocate a per-open callback context addressed through an XArray ID
looked up under RCU with a reference count, using line + 1 in
serial8250_dma_publish() when both channels support
device_synchronize() (excluding reuse via dma_pending if stop fails)
and allocating from a separate namespace otherwise. Release stopped
channels immediately; if a channel fails to stop, detach any
still-mapped TX FIFO with uart_xmit_detach(), hold device, runtime PM,
module and I/O region references and retry cleanup from unbound
delayed work with backoff from one second to one minute.

Keep the port unavailable across registration, startup, console setup,
poll init, FIFO trigger updates, TIOCSSERIAL and suspend while cleanup
is pending via ops->shutdown_pending. Avoid resetting DMA-owned FIFOs
while still clearing break (using DW_UART_SBCR and a 20 ms retry on
DesignWare), hang up a tty whose suspend failed and wait for cleanup
on device removal after dropping serial locks. Once both channels
stop, clear dma_pending, replay a skipped sleep write if safe and
retry deferred console registration.

Each DMA completion pays an XArray lookup and reference pair (6250
pairs/s on RX at 3 Mbaud, 8N1, 48-byte blocks) so a detached callback
that outlives close can never dereference a reused port.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Suggested-by: Raul E Rangel <rrangel@chromium.org>
Link: https://lore.kernel.org/r/20261029222734.3086943-2-rrangel@chromium.org/
Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h       |  23 +-
 drivers/tty/serial/8250/8250_core.c  |  95 +++++---
 drivers/tty/serial/8250/8250_dma.c   | 459 ++++++++++++++++++++++++++++++++---
 drivers/tty/serial/8250/8250_dw.c    |  19 ++
 drivers/tty/serial/8250/8250_dwlib.c |   2 +
 drivers/tty/serial/8250/8250_dwlib.h |   1 +
 drivers/tty/serial/8250/8250_omap.c  |  29 ++-
 drivers/tty/serial/8250/8250_port.c  | 143 ++++++++---
 drivers/tty/serial/serial_core.c     | 102 ++++++--
 include/linux/serial_8250.h          |   2 +
 include/linux/serial_core.h          |   9 +
 11 files changed, 747 insertions(+), 137 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index f6fec46cd1d8..df2a48710946 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -44,8 +44,10 @@ struct uart_8250_dma {
 	void (*rx_recovered)(struct uart_8250_port *p);
 	void (*rx_retired)(struct uart_8250_port *p);
 	void (*rx_config)(struct uart_8250_port *p);
+	void (*set_sleep)(struct uart_8250_port *p, int sleep);
 	/* Completion processing with the port lock held. */
 	void (*rx_complete)(struct uart_8250_port *p);
+	struct serial8250_dma_ctx *ctx;
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -103,6 +105,9 @@ struct uart_8250_dma {
 	/* The variant's setter does not alias the DMA destination. */
 	bool			live_termios;
 	bool			shutting_down;
+	/* Do not recover an LCR write by resetting a DMA-owned FIFO. */
+	bool			stop_failed;
+	bool			break_clear_failed;
 	bool			rx_terminating;
 	/* Keep RX masked until the pending flush is retired. */
 	bool			rx_pause_pending;
@@ -573,7 +578,10 @@ int serial8250_tx_dma_submit(struct uart_8250_port *p, struct scatterlist *sgl,
 extern int serial8250_rx_dma(struct uart_8250_port *);
 int serial8250_rx_dma_flush(struct uart_8250_port *p);
 extern int serial8250_request_dma(struct uart_8250_port *);
-extern void serial8250_release_dma(struct uart_8250_port *p, bool keep_rx);
+bool serial8250_dma_busy(const struct uart_port *port);
+bool serial8250_dma_hold_region(struct uart_8250_port *up);
+void serial8250_dma_wait(struct device *dev);
+bool serial8250_release_dma(struct uart_8250_port *p, bool keep_rx);
 
 static inline void serial8250_do_prepare_tx_dma(struct uart_8250_port *p)
 {
@@ -733,7 +741,16 @@ static inline int serial8250_request_dma(struct uart_8250_port *p)
 {
 	return -1;
 }
-static inline void serial8250_release_dma(struct uart_8250_port *p, bool keep_rx) { }
+static inline bool serial8250_release_dma(struct uart_8250_port *p, bool keep_rx)
+{
+	return true;
+}
+static inline bool serial8250_dma_busy(const struct uart_port *port) { return false; }
+static inline bool serial8250_dma_hold_region(struct uart_8250_port *up)
+{
+	return false;
+}
+static inline void serial8250_dma_wait(struct device *dev) { }
 
 static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 {
@@ -748,6 +765,8 @@ static inline bool serial8250_tx_dma_pause(struct uart_8250_port *p) { return fa
 static inline void serial8250_tx_dma_resume(struct uart_8250_port *p) { }
 #endif
 
+void serial8250_set_sleep(struct uart_8250_port *p, int sleep);
+
 static inline int ns16550a_goto_highspeed(struct uart_8250_port *up)
 {
 	unsigned char status;
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 5cf90b0e67b4..be3aa22b8718 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -481,12 +481,14 @@ static void univ8250_console_device_unlock(struct console *co, unsigned long fla
 /* Both setup paths run under console_list_lock(). */
 static bool univ8250_console_blocked(struct uart_8250_port *up)
 {
+	bool dma_busy = READ_ONCE(up->dma_pending) || serial8250_dma_busy(&up->port);
+
 	if (up->port.console_gate == UART_CONSOLE_REPLACING ||
 	    up->port.console_gate == UART_CONSOLE_UNCONFIGURED ||
 	    up->port.console_pm_off || READ_ONCE(up->port.suspended))
 		return true;
 	if (up->port.console_gate == UART_CONSOLE_RECONFIGURING ||
-	    up->console_suspending ||
+	    up->console_suspending || dma_busy ||
 	    (up->console_tty_busy && !up->port.console_attach_explicit)) {
 		if (!up->port.console_attach_explicit)
 			up->port.console_retry = true;
@@ -838,41 +840,37 @@ static bool serial8250_match_port(const struct uart_port *port1,
 		return false;
 }
 
+static bool serial8250_slot_unused(unsigned int line)
+{
+	struct uart_8250_port *up = &serial8250_ports[line];
+
+	/* A stale address on an unconfigured line does not reserve the slot. */
+	return up->port.type == PORT_UNKNOWN && !READ_ONCE(up->dma_pending);
+}
+
 static struct uart_8250_port *serial8250_find_match_or_unused(const struct uart_port *port)
 {
+	struct uart_8250_port *fresh = NULL;
+	struct uart_8250_port *unused = NULL;
 	int i;
 
-	/*
-	 * First, find a port entry which matches.
-	 */
-	for (i = 0; i < nr_uarts; i++)
-		if (serial8250_match_port(&serial8250_ports[i].port, port))
-			return &serial8250_ports[i];
-
-	/* try line number first if still available */
-	i = port->line;
-	if (i < nr_uarts && serial8250_ports[i].port.type == PORT_UNKNOWN &&
-			serial8250_ports[i].port.iobase == 0)
-		return &serial8250_ports[i];
-	/*
-	 * We didn't find a matching entry, so look for the first
-	 * free entry.  We look for one which hasn't been previously
-	 * used (indicated by zero iobase).
-	 */
-	for (i = 0; i < nr_uarts; i++)
-		if (serial8250_ports[i].port.type == PORT_UNKNOWN &&
-		    serial8250_ports[i].port.iobase == 0)
-			return &serial8250_ports[i];
+	/* A matching port takes precedence over any unused slot. */
+	for (i = 0; i < nr_uarts; i++) {
+		struct uart_8250_port *up = &serial8250_ports[i];
 
-	/*
-	 * That also failed.  Last resort is to find any entry which
-	 * doesn't have a real port associated with it.
-	 */
-	for (i = 0; i < nr_uarts; i++)
-		if (serial8250_ports[i].port.type == PORT_UNKNOWN)
-			return &serial8250_ports[i];
+		if (serial8250_match_port(&up->port, port))
+			return up;
+		if (!serial8250_slot_unused(i))
+			continue;
+		if (!up->port.iobase) {
+			if (!fresh || i == port->line)
+				fresh = up;
+		} else if (!unused) {
+			unused = up;
+		}
+	}
 
-	return NULL;
+	return fresh ?: unused;
 }
 
 static void serial_8250_overrun_backoff_work(struct work_struct *work)
@@ -956,6 +954,7 @@ static void serial8250_reset_slot(struct uart_8250_port *uart)
 	uart->port.throttle = NULL;
 	uart->port.unthrottle = NULL;
 	uart->port.private_data = NULL;
+	uart->dma_retry = NULL;
 	uart->port.rs485_term_gpio = NULL;
 	uart->port.rs485_rx_during_tx_gpio = NULL;
 	uart->port.rs485_config = NULL;
@@ -1024,6 +1023,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->dma		= up->dma;
 	uart->port.require_config = (up->port.flags & UPF_FIXED_TYPE) &&
 				    up->port.type != PORT_UNKNOWN;
+	uart->dma_retry		= NULL;
 
 	uart_set_cons_flow_enabled(&uart->port, uart_cons_flow_enabled(&up->port) | cons_flow);
 
@@ -1125,14 +1125,14 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
  *	serial8250_register_8250_port - register a serial port
  *	@up: serial port template
  *
- *	Configure the serial port specified by the request. If the
- *	port exists and is in use, it is hung up and unregistered
- *	first.
+ *	Configure the serial port specified by the request. Refuse to
+ *	replace a port with DMA resources in use. Otherwise hang up and
+ *	unregister an existing port first.
  *
  *	The port is then probed and if necessary the IRQ is autodetected
  *	If this fails an error is returned.
  *
- *	On success the port is ready to use and the line number is returned.
+ *	Return: the registered port on success or an error pointer on failure.
  */
 struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port *up)
 {
@@ -1144,6 +1144,9 @@ struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port
 
 	guard(mutex)(&serial_mutex);
 
+	if (serial8250_dma_busy(&up->port))
+		return ERR_PTR(-EBUSY);
+
 	/* Console setup can grow nr_uarts without serial_mutex. */
 	serial8250_console_list_lock();
 	uart = serial8250_find_match_or_unused(&up->port);
@@ -1174,6 +1177,13 @@ struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port
 			if (!serial8250_match_port(&uart->port, &up->port) &&
 			    uart->port.type != PORT_UNKNOWN)
 				return ERR_PTR(-EBUSY);
+			/*
+			 * Exclude new opens and ioctl restarts before dropping the
+			 * mutex. Only this slot's DMA can prevent its removal.
+			 * ->request_port() checks the new range when claiming it.
+			 */
+			if (READ_ONCE(uart->dma_pending) || (uart->dma && uart->dma->ctx))
+				return ERR_PTR(-EBUSY);
 			uart->port.flags |= UPF_DEAD;
 			serial8250_console_list_lock();
 			serial8250_block_console(uart);
@@ -1184,6 +1194,8 @@ struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port
 	} else {
 		bool console;
 
+		if (READ_ONCE(uart->dma_pending))
+			return ERR_PTR(-EBUSY);
 		serial8250_console_list_lock();
 		serial8250_block_console(uart);
 		console = IS_ENABLED(CONFIG_SERIAL_8250_CONSOLE) &&
@@ -1247,11 +1259,16 @@ static void __serial8250_unregister_port(struct uart_8250_port *uart)
 
 void serial8250_unregister_owned_port(struct uart_8250_port *up, struct device *dev)
 {
-	guard(mutex)(&serial_mutex);
-	guard(mutex)(&serial8250_slot_mutex[up->port.line]);
-	if (dev && up->port.dev != dev)
-		return;
-	__serial8250_unregister_port(up);
+	scoped_guard(mutex, &serial_mutex) {
+		guard(mutex)(&serial8250_slot_mutex[up->port.line]);
+		if (!dev)
+			dev = up->port.dev;
+		else if (up->port.dev != dev)
+			return;
+		__serial8250_unregister_port(up);
+	}
+	/* Removal may now drop managed clocks and assert reset. */
+	serial8250_dma_wait(dev);
 }
 EXPORT_SYMBOL_NS_GPL(serial8250_unregister_owned_port, "SERIAL_8250_PCI");
 
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index a4e968ba770d..9e3edd49a148 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -4,17 +4,101 @@
  *
  * Copyright (C) 2013 Intel Corporation
  */
+#include <linux/completion.h>
 #include <linux/delay.h>
+#include <linux/ioport.h>
 #include <linux/jiffies.h>
 #include <linux/minmax.h>
+#include <linux/module.h>
 #include <linux/pm_runtime.h>
+#include <linux/rcupdate.h>
+#include <linux/refcount.h>
+#include <linux/slab.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
 #include <linux/serial_reg.h>
 #include <linux/dma-mapping.h>
+#include <linux/wait_bit.h>
+#include <linux/xarray.h>
 
 #include "8250.h"
 
+/* Descriptors can outlive both the port and its low-level driver. */
+struct serial8250_dma_ctx {
+	unsigned long id;
+	refcount_t refs;
+	struct completion drained;
+	struct rcu_head rcu;
+	struct uart_8250_port *owner;
+	struct uart_8250_dma *dma;
+	struct uart_state *state;
+
+	/* State needed to release each mapping even after port removal. */
+	struct list_head node;
+	struct delayed_work retry;
+	unsigned long delay;
+	struct device *dev;
+	resource_size_t mapbase;
+	unsigned long iobase;
+	unsigned int port_size;
+	bool region_held;
+	bool detaching;
+	struct dma_chan *rxchan;
+	struct dma_chan *txchan;
+	void *rx_buf;
+	size_t rx_size;
+	dma_addr_t rx_addr;
+	u8 *tx_buf;
+	dma_addr_t tx_addr;
+};
+
+/*
+ * A provider can have copied callback_param without entering the callback
+ * yet. Pass an opaque, per-open ID, never an address that close can free.
+ * Readers pin the owner before leaving RCU; close waits only for those
+ * readers, not a global grace period. A line ID can be reused only if
+ * both providers drain callbacks before the line can be reopened.
+ */
+static DEFINE_XARRAY(serial8250_dma_contexts);
+static atomic_long_t serial8250_dma_next = ATOMIC_LONG_INIT(UART_NR + 1);
+
+static int serial8250_dma_publish(struct uart_8250_port *up)
+{
+	struct uart_8250_dma *dma = up->dma;
+	struct serial8250_dma_ctx *ctx = dma->ctx;
+
+	/* A failed stop excludes the line until the retry synchronizes it. */
+	if (dma->rxchan->device->device_synchronize &&
+	    dma->txchan->device->device_synchronize) {
+		ctx->id = up->port.line + 1;
+	} else {
+		/* No barrier for callbacks copied but not yet entered. */
+		ctx->id = atomic_long_fetch_add_unless(&serial8250_dma_next, 1, -1);
+		if (ctx->id == ULONG_MAX)
+			return -EOVERFLOW;
+	}
+
+	return xa_insert(&serial8250_dma_contexts, ctx->id, ctx, GFP_KERNEL);
+}
+
+static struct serial8250_dma_ctx *serial8250_dma_get(void *param)
+{
+	struct serial8250_dma_ctx *ctx;
+
+	guard(rcu)();
+	ctx = xa_load(&serial8250_dma_contexts, (unsigned long)param);
+	if (!ctx || !refcount_inc_not_zero(&ctx->refs))
+		return NULL;
+	return ctx;
+}
+
+static void serial8250_dma_put(struct serial8250_dma_ctx *ctx)
+{
+	if (ctx && refcount_dec_and_test(&ctx->refs))
+		complete(&ctx->drained);
+}
+DEFINE_FREE(serial8250_dma_put, struct serial8250_dma_ctx *, serial8250_dma_put(_T))
+
 /* A FIFO transfer can wrap once. Return only the ranges given to DMA. */
 static void serial8250_tx_dma_sync_for_cpu(struct uart_8250_dma *dma)
 {
@@ -51,9 +135,14 @@ static void serial8250_tx_dma_restore(struct uart_8250_port *p)
 
 static void serial8250_tx_dma_callback(void *param)
 {
-	struct uart_8250_port *p = param;
-	struct uart_8250_dma *dma = p->dma;
+	struct serial8250_dma_ctx *ctx __free(serial8250_dma_put) = serial8250_dma_get(param);
+	struct uart_8250_port *p;
+	struct uart_8250_dma *dma;
 
+	if (!ctx)
+		return;
+	p = ctx->owner;
+	dma = p->dma;
 	if (READ_ONCE(dma->tx_query) == current)
 		return;
 
@@ -109,6 +198,7 @@ static void serial8250_tx_dma_callback(void *param)
 	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
 }
 
+/* The caller supplies room for one contiguous range or a FIFO wrap. */
 int serial8250_tx_dma_submit(struct uart_8250_port *p, struct scatterlist *sgl,
 			      unsigned int nents, unsigned int count)
 {
@@ -144,7 +234,7 @@ int serial8250_tx_dma_submit(struct uart_8250_port *p, struct scatterlist *sgl,
 	serial8250_do_prepare_tx_dma(p);
 
 	dma->tx_state = UART8250_TX_RUNNING;
-	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, (void *)dma->ctx->id);
 	dma->tx_cookie = dmaengine_submit(desc);
 	ret = dma_submit_error(dma->tx_cookie);
 	if (ret) {
@@ -276,25 +366,34 @@ static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
 
 static void serial8250_rx_dma_callback(void *param)
 {
-	struct uart_8250_port *p = param;
-	struct uart_8250_dma *dma = p->dma;
+	struct serial8250_dma_ctx *ctx __free(serial8250_dma_put) = serial8250_dma_get(param);
+	struct uart_8250_port *p;
+
+	if (!ctx)
+		return;
+	p = ctx->owner;
 
 	guard(uart_port_lock_check_sysrq_irqsave)(&p->port);
 
-	if (dma->shutting_down)
+	if (p->dma->shutting_down)
 		return;
-	if (dma->rx_ring && (dma->rx_ier_mask & UART_IER_RLSI))
+	if (p->dma->rx_ring && (p->dma->rx_ier_mask & UART_IER_RLSI))
 		serial8250_ring_status(p, UART_IIR_NO_INT, serial_lsr_in(p));
-	dma->rx_complete(p);
+	p->dma->rx_complete(p);
 }
 
 static void dma_rx_complete(void *param)
 {
-	struct uart_8250_port *p = param;
-	struct uart_8250_dma *dma = p->dma;
+	struct serial8250_dma_ctx *ctx __free(serial8250_dma_put) = serial8250_dma_get(param);
+	struct uart_8250_port *p;
+	struct uart_8250_dma *dma;
 	struct dma_tx_state state;
 	enum dma_status status;
 
+	if (!ctx)
+		return;
+	p = ctx->owner;
+	dma = p->dma;
 	if (READ_ONCE(dma->rx_query) == current)
 		return;
 
@@ -670,11 +769,11 @@ bool serial8250_begin_termios(struct uart_8250_port *up, struct ktermios *termio
 
 	scoped_guard(uart_port_lock_irqsave, &up->port) {
 		dma->termios_rejected = false;
-		if (dma->shutting_down && dma->txchan) {
+		if (dma->shutting_down && (dma->ctx || dma->stop_failed)) {
 			dma->termios_rejected = true;
 			goto restore;
 		}
-		if (!dma->txchan)
+		if (!dma->ctx)
 			return true;
 		if (clock_update && dma->termios_pending)
 			return false;
@@ -749,7 +848,7 @@ int serial8250_rx_dma_submit(struct uart_8250_dma *dma,
 
 	if (dma->rx_complete)
 		callback = serial8250_rx_dma_callback;
-	dmaengine_desc_set_callback(desc, callback, NULL, dma->port);
+	dmaengine_desc_set_callback(desc, callback, NULL, (void *)dma->ctx->id);
 	dma->rx_cookie = dmaengine_submit(desc);
 	return dma_submit_error(dma->rx_cookie);
 }
@@ -827,6 +926,8 @@ int serial8250_rx_dma_flush(struct uart_8250_port *p)
 }
 EXPORT_SYMBOL_GPL(serial8250_rx_dma_flush);
 
+static struct workqueue_struct *serial8250_dma_wq;
+
 static void serial8250_dma_reset_state(struct uart_8250_dma *dma)
 {
 	dma->tx_state = UART8250_TX_IDLE;
@@ -858,6 +959,9 @@ int serial8250_request_dma(struct uart_8250_port *p)
 	struct dma_slave_caps	caps;
 	int			ret;
 
+	if (!serial8250_dma_wq)
+		return -ENODEV;
+
 	/* Default slave configuration parameters */
 	dma->rxconf.direction		= DMA_DEV_TO_MEM;
 	dma->rxconf.src_addr_width	= DMA_SLAVE_BUSWIDTH_1_BYTE;
@@ -923,6 +1027,15 @@ int serial8250_request_dma(struct uart_8250_port *p)
 	rx_dev = dmaengine_get_dma_device(dma->rxchan);
 	tx_dev = dmaengine_get_dma_device(dma->txchan);
 
+	dma->ctx = kzalloc_obj(*dma->ctx);
+	if (!dma->ctx) {
+		ret = -ENOMEM;
+		goto err;
+	}
+	dma->ctx->owner = p;
+	refcount_set(&dma->ctx->refs, 1);
+	init_completion(&dma->ctx->drained);
+
 	/* RX buffer */
 	if (!dma->rx_size)
 		dma->rx_size = PAGE_SIZE;
@@ -931,7 +1044,7 @@ int serial8250_request_dma(struct uart_8250_port *p)
 					 GFP_KERNEL);
 	if (!dma->rx_buf) {
 		ret = -ENOMEM;
-		goto err;
+		goto free_ctx;
 	}
 
 	/* flush_buffer cannot allocate under the port lock. */
@@ -951,6 +1064,14 @@ int serial8250_request_dma(struct uart_8250_port *p)
 	}
 	dma_sync_single_for_cpu(tx_dev, dma->tx_addr, UART_XMIT_SIZE, DMA_TO_DEVICE);
 
+	ret = serial8250_dma_publish(p);
+	if (ret) {
+		dma_unmap_single(tx_dev, dma->tx_addr, UART_XMIT_SIZE, DMA_TO_DEVICE);
+		kfree(dma->tx_spare);
+		dma->tx_spare = NULL;
+		goto free_rx;
+	}
+
 	dma->port = p;
 	INIT_DELAYED_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
 	INIT_DELAYED_WORK(&dma->rx_flush_work, serial8250_rx_dma_flush_work);
@@ -959,12 +1080,16 @@ int serial8250_request_dma(struct uart_8250_port *p)
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		serial8250_dma_reset_state(dma);
 		dma->shutting_down = false;
+		dma->stop_failed = false;
 	}
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
 free_rx:
 	dma_free_coherent(rx_dev, dma->rx_size, dma->rx_buf, dma->rx_addr);
+free_ctx:
+	kfree(dma->ctx);
+	dma->ctx = NULL;
 err:
 	dma_release_channel(dma->txchan);
 release_rx:
@@ -976,6 +1101,245 @@ int serial8250_request_dma(struct uart_8250_port *p)
 }
 EXPORT_SYMBOL_GPL(serial8250_request_dma);
 
+static LIST_HEAD(serial8250_dma_pending);
+static DEFINE_SPINLOCK(serial8250_dma_lock);
+
+/* TIOCSSERIAL can leave a stale value in the unused address field. */
+static resource_size_t serial8250_dma_mapbase(const struct uart_port *port)
+{
+	return uart_iotype_mmio(port->iotype) ? port->mapbase : 0;
+}
+
+static unsigned long serial8250_dma_iobase(const struct uart_port *port)
+{
+	return uart_iotype_io(port->iotype) ? port->iobase : 0;
+}
+
+/* Compare distances so the end of a range cannot wrap. */
+static bool serial8250_dma_overlap(u64 a, unsigned int size_a, u64 b, unsigned int size_b)
+{
+	if (!a || !b)
+		return false;
+	return a < b ? b - a < size_a : a - b < size_b;
+}
+
+bool serial8250_dma_busy(const struct uart_port *port)
+{
+	resource_size_t mapbase = serial8250_dma_mapbase(port);
+	unsigned long iobase = serial8250_dma_iobase(port);
+	struct serial8250_dma_ctx *ctx;
+	unsigned int size;
+
+	/* No failed stops is the common case, including on PIO-only ports. */
+	if (list_empty(&serial8250_dma_pending))
+		return false;
+
+	size = serial8250_port_size(port);
+	guard(spinlock)(&serial8250_dma_lock);
+	list_for_each_entry(ctx, &serial8250_dma_pending, node) {
+		if (!ctx->owner)
+			continue;
+		if (&ctx->owner->port == port)
+			return true;
+		if (serial8250_dma_overlap(mapbase, size, ctx->mapbase, ctx->port_size))
+			return true;
+		if (serial8250_dma_overlap(iobase, size, ctx->iobase, ctx->port_size))
+			return true;
+		if (!mapbase && !iobase && port->dev == ctx->dev)
+			return true;
+	}
+	return false;
+}
+EXPORT_SYMBOL_GPL(serial8250_dma_busy);
+
+/*
+ * ->release_port() can run before a failed stop completes. Hand off the
+ * physical reservation under the same lock that disconnects the owner.
+ * The CPU mapping can go away as soon as serial core detaches the port.
+ */
+bool serial8250_dma_hold_region(struct uart_8250_port *up)
+{
+	struct serial8250_dma_ctx *ctx;
+
+	if (!READ_ONCE(up->dma_pending))
+		return false;
+
+	guard(spinlock)(&serial8250_dma_lock);
+	list_for_each_entry(ctx, &serial8250_dma_pending, node) {
+		if (ctx->owner == up) {
+			ctx->region_held = true;
+			return true;
+		}
+	}
+	return false;
+}
+
+static bool serial8250_dma_device_busy(struct device *dev)
+{
+	struct serial8250_dma_ctx *ctx;
+
+	guard(spinlock)(&serial8250_dma_lock);
+	list_for_each_entry(ctx, &serial8250_dma_pending, node)
+		if (ctx->dev == dev)
+			return true;
+	return false;
+}
+
+void serial8250_dma_wait(struct device *dev)
+{
+	struct serial8250_dma_ctx *ctx;
+	bool pending = false;
+
+	/* Don't inherit a long close-time retry delay on removal. */
+	scoped_guard(spinlock, &serial8250_dma_lock) {
+		list_for_each_entry(ctx, &serial8250_dma_pending, node) {
+			if (ctx->dev != dev)
+				continue;
+			pending = true;
+			if (ctx->detaching)
+				continue;
+			ctx->detaching = true;
+			/* A running or finished worker must not be queued again. */
+			if (cancel_delayed_work(&ctx->retry))
+				queue_delayed_work(serial8250_dma_wq, &ctx->retry, 0);
+		}
+	}
+	if (!pending)
+		return;
+
+	/* A device reference alone does not pin its managed resources. */
+	while (!wait_var_event_timeout(dev, !serial8250_dma_device_busy(dev), 60 * HZ))
+		dev_warn(dev, "Waiting for DMA to stop before removing UART\n");
+}
+EXPORT_SYMBOL_GPL(serial8250_dma_wait);
+
+/* Release each direction as soon as the provider has drained it. */
+static bool serial8250_dma_stop(struct serial8250_dma_ctx *ctx, struct device *dev)
+{
+	int rx = ctx->rxchan ? dmaengine_terminate_sync(ctx->rxchan) : 0;
+	int tx = ctx->txchan ? dmaengine_terminate_sync(ctx->txchan) : 0;
+
+	/*
+	 * Let completed TX advance the FIFO retained across suspend. On
+	 * the first stop disconnect both directions before freeing either.
+	 * Retries have no published callback target.
+	 */
+	if (dev) {
+		xa_erase(&serial8250_dma_contexts, ctx->id);
+		serial8250_dma_put(ctx);
+		wait_for_completion(&ctx->drained);
+	}
+
+	if (ctx->rxchan && !rx) {
+		dma_free_coherent(dmaengine_get_dma_device(ctx->rxchan), ctx->rx_size,
+				  ctx->rx_buf, ctx->rx_addr);
+		dma_release_channel(ctx->rxchan);
+		ctx->rxchan = NULL;
+	}
+
+	if (ctx->txchan && !tx) {
+		dma_unmap_single(dmaengine_get_dma_device(ctx->txchan), ctx->tx_addr,
+				 UART_XMIT_SIZE, DMA_TO_DEVICE);
+		dma_release_channel(ctx->txchan);
+		ctx->txchan = NULL;
+		kfree(ctx->tx_buf);
+	}
+
+	if ((rx || tx) && dev)
+		dev_err(dev, "DMA stop failed (RX %d, TX %d), deferring cleanup\n", rx, tx);
+	return !rx && !tx;
+}
+
+static void serial8250_dma_finish(struct serial8250_dma_ctx *ctx)
+{
+	struct uart_state *state = ctx->state;
+	struct uart_8250_port *up = ctx->owner;
+
+	/*
+	 * Unregister waits for the pending entry before releasing the driver.
+	 * The line may already have been detached or returned to ISA, though.
+	 * Serialize with uart_change_pm() until the busy check can pass.
+	 */
+	bool same_port;
+
+	guard(mutex)(&state->port.mutex);
+	same_port = state->uart_port == &up->port && up->port.dev == ctx->dev &&
+		    !(up->port.flags & UPF_DEAD);
+	if (same_port) {
+		scoped_guard(uart_port_lock_irqsave, &up->port)
+			ctx->dma->stop_failed = false;
+
+		/* Replay only the skipped register write, not the PM put. */
+		if (state->pm_state == UART_PM_STATE_OFF) {
+			if (ctx->dma->set_sleep)
+				ctx->dma->set_sleep(up, 1);
+			/* EFR bank changes can raise BUSY after IRQ teardown. */
+			else if (!(up->capabilities & UART_CAP_EFR))
+				serial8250_set_sleep(up, 1);
+		}
+	}
+
+	pm_runtime_put(ctx->dev);
+
+	/* Allow PM changes, but keep unregister waiting for the mutex release. */
+	spin_lock(&serial8250_dma_lock);
+	if (ctx->region_held) {
+		/* Keep the slot and its address busy through resource release. */
+		spin_unlock(&serial8250_dma_lock);
+		if (ctx->mapbase)
+			release_mem_region(ctx->mapbase, ctx->port_size);
+		else
+			release_region(ctx->iobase, ctx->port_size);
+		spin_lock(&serial8250_dma_lock);
+	}
+	WRITE_ONCE(up->dma_pending, false);
+	ctx->owner = NULL;
+	spin_unlock(&serial8250_dma_lock);
+
+	/* Retry a console attach that close or failed suspend had to defer. */
+	if (same_port && !tty_port_initialized(&state->port) &&
+	    !tty_port_suspended(&state->port))
+		serial8250_console_tty_busy(up, false);
+}
+
+static void serial8250_dma_retry(struct work_struct *work)
+{
+	struct serial8250_dma_ctx *ctx;
+
+	ctx = container_of(to_delayed_work(work), struct serial8250_dma_ctx, retry);
+	if (!serial8250_dma_stop(ctx, NULL)) {
+		guard(spinlock)(&serial8250_dma_lock);
+		ctx->delay = ctx->detaching ? HZ : min(ctx->delay * 2, 60UL * HZ);
+		queue_delayed_work(serial8250_dma_wq, &ctx->retry, ctx->delay);
+		return;
+	}
+
+	dev_info(ctx->dev, "DMA channels released after retry\n");
+	serial8250_dma_finish(ctx);
+	scoped_guard(spinlock, &serial8250_dma_lock)
+		list_del(&ctx->node);
+	/* Pair with prepare_to_wait_event() in wait_var_event_timeout(). */
+	smp_mb();
+	wake_up_var(ctx->dev);
+	put_device(ctx->dev);
+	kfree_rcu(ctx, rcu);
+	module_put(THIS_MODULE);
+}
+
+static int __init serial8250_dma_init(void)
+{
+	serial8250_dma_wq = alloc_workqueue("8250_dma", WQ_UNBOUND, 0);
+	return serial8250_dma_wq ? 0 : -ENOMEM;
+}
+subsys_initcall(serial8250_dma_init);
+
+/* Wait for the worker which dropped the last 8250_base reference. */
+static void __exit serial8250_dma_exit(void)
+{
+	destroy_workqueue(serial8250_dma_wq);
+}
+module_exit(serial8250_dma_exit);
+
 static void serial8250_rx_dma_final_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
@@ -1009,12 +1373,14 @@ static void serial8250_rx_dma_final_flush(struct uart_8250_port *p)
 		 ret);
 }
 
-void serial8250_release_dma(struct uart_8250_port *p, bool keep_rx)
+bool serial8250_release_dma(struct uart_8250_port *p, bool keep_rx)
 {
 	struct uart_8250_dma *dma = p->dma;
+	struct serial8250_dma_ctx *ctx;
+	bool done;
 
-	if (!dma)
-		return;
+	if (!dma || !dma->ctx)
+		return true;
 
 	cancel_delayed_work_sync(&dma->tx_flush_work);
 	cancel_delayed_work_sync(&dma->rx_flush_work);
@@ -1022,32 +1388,53 @@ void serial8250_release_dma(struct uart_8250_port *p, bool keep_rx)
 	if (keep_rx)
 		serial8250_rx_dma_final_flush(p);
 
-	/* Release RX resources */
-	dmaengine_terminate_sync(dma->rxchan);
-	scoped_guard(uart_port_lock_irqsave, &p->port) {
-		dma->rx_running = 0;
-		dma->rx_terminating = false;
-		dma->rx_pause_pending = false;
-	}
-	dma_free_coherent(dmaengine_get_dma_device(dma->rxchan), dma->rx_size,
-			  dma->rx_buf, dma->rx_addr);
-	dma_release_channel(dma->rxchan);
-	dma->rxchan = NULL;
+	ctx = dma->ctx;
+	ctx->dma = dma;
+	ctx->rxchan = dma->rxchan;
+	ctx->rx_addr = dma->rx_addr;
+	ctx->rx_buf = dma->rx_buf;
+	ctx->rx_size = dma->rx_size;
+	ctx->txchan = dma->txchan;
+	ctx->tx_addr = dma->tx_addr;
+
+	done = serial8250_dma_stop(ctx, p->port.dev);
 
-	/* Release TX resources */
-	dmaengine_terminate_sync(dma->txchan);
-	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-			 UART_XMIT_SIZE, DMA_TO_DEVICE);
-	dma_release_channel(dma->txchan);
-	dma->txchan = NULL;
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
-		serial8250_tx_dma_restore(p);
+		dma->stop_failed = !done;
+		dma->ctx = NULL;
+		dma->rxchan = NULL;
+		dma->rx_buf = NULL;
+		dma->txchan = NULL;
+		if (ctx->txchan)
+			ctx->tx_buf = uart_xmit_detach(&p->port);
+		else
+			serial8250_tx_dma_restore(p);
 		serial8250_dma_reset_state(dma);
 	}
 
 	kfree(dma->tx_spare);
 	dma->tx_spare = NULL;
 
-	dev_dbg_ratelimited(p->port.dev, "dma channels released\n");
+	if (done) {
+		kfree_rcu(ctx, rcu);
+		return true;
+	}
+
+	/* Pin the DMA slave and callback code until the last retry. */
+	ctx->dev = get_device(p->port.dev);
+	ctx->state = p->port.state;
+	pm_runtime_get_noresume(ctx->dev);
+	ctx->mapbase = serial8250_dma_mapbase(&p->port);
+	ctx->iobase = serial8250_dma_iobase(&p->port);
+	ctx->port_size = serial8250_port_size(&p->port);
+	__module_get(THIS_MODULE);
+	ctx->delay = HZ;
+	INIT_DELAYED_WORK(&ctx->retry, serial8250_dma_retry);
+	scoped_guard(spinlock, &serial8250_dma_lock) {
+		WRITE_ONCE(p->dma_pending, true);
+		list_add(&ctx->node, &serial8250_dma_pending);
+		queue_delayed_work(serial8250_dma_wq, &ctx->retry, ctx->delay);
+	}
+	return false;
 }
 EXPORT_SYMBOL_GPL(serial8250_release_dma);
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 489039d5588b..412ee00119b1 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -516,6 +516,21 @@ static void dw8250_check_lcr(struct uart_port *p, unsigned int offset, u32 value
 		return;
 	}
 
+	/*
+	 * Never enter the FIFO-clearing recovery path after a DMA stop
+	 * failure. Try the shadow break register if this UART has one.
+	 */
+	if (up->dma && up->dma->stop_failed) {
+		unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
+
+		/* Acknowledge the rejected write even on the last shutdown try. */
+		serial_port_in(p, usr_reg);
+		if (!(value & UART_LCR_SBC) && d->data.srbr != UART_RX)
+			dw8250_writel_ext(p, DW_UART_SBCR, 0);
+		d->data.dma.break_clear_failed = !!(serial_port_in(p, UART_LCR) & UART_LCR_SBC);
+		return;
+	}
+
 	if (d->in_idle)
 		goto write_err;
 
@@ -978,7 +993,11 @@ static void dw8250_shutdown(struct uart_port *port)
 	/* tx_shutdown prevents the DMA callbacks from queuing another replay. */
 	cancel_delayed_work_sync(&d->restore_work);
 	d->restore_delay = 0;
+	d->data.dma.break_clear_failed = false;
 	serial8250_do_shutdown(port);
+	if (d->data.dma.break_clear_failed)
+		dev_warn_ratelimited(port->dev,
+				     "break remains asserted after failed DMA shutdown\n");
 	d->data.dma.divisor_pending = false;
 	d->lcr_pending = false;
 	d->dlab_stuck = false;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 2afe6c52ac19..58e026a4692d 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -291,6 +291,8 @@ static int dw8250_set_rxtrig(struct uart_port *p, u16 bytes)
 		return fcr;
 
 	guard(mutex)(&p->state->port.mutex);
+	if (serial8250_dma_busy(p))
+		return -EBUSY;
 
 	ret = dw8250_check_rxtrig(up);
 	if (ret)
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index b896dd9bebb7..acfd7420afcc 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -24,6 +24,7 @@
 #define DW_UART_TAR	0xc8 /* Transmit Address Register */
 #define DW_UART_LCR_EXT	0xcc /* Line Extended Control Register */
 #define DW_UART_CPR	0xf4 /* Component Parameter Register */
+#define DW_UART_SBCR	0x90 /* Shadow Break Control Register */
 #define DW_UART_UCV	0xf8 /* UART Component Version */
 
 /* Interrupt ID Register bits */
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 5743094fd866..32128f0f2111 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -558,17 +558,16 @@ static void omap_8250_set_termios(struct uart_port *port,
 }
 
 /* same as 8250 except that we may have extra flow bits set in EFR */
-static void omap_8250_pm(struct uart_port *port, unsigned int state,
-			 unsigned int oldstate)
+static void omap_8250_set_sleep(struct uart_8250_port *up, int sleep)
 {
-	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_port *port = &up->port;
 	u8 efr;
 
 	guard(serial8250_rpm)(up);
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irq)(port);
 
-	up->ier = state ? UART_IERX_SLEEP : 0;
+	up->ier = sleep ? UART_IERX_SLEEP : 0;
 	if (up->rpm_suspended)
 		return;
 
@@ -583,6 +582,13 @@ static void omap_8250_pm(struct uart_port *port, unsigned int state,
 	serial_out(up, UART_LCR, 0);
 }
 
+static void omap_8250_pm(struct uart_port *port, unsigned int state,
+			 unsigned int oldstate)
+{
+	if (!port->ops->shutdown_pending(port))
+		omap_8250_set_sleep(up_to_u8250p(port), state != 0);
+}
+
 static void omap_serial_fill_features_erratas(struct uart_8250_port *up,
 					      struct omap8250_priv *priv)
 {
@@ -939,6 +945,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct omap8250_priv *priv = port->private_data;
 	bool keep_rx = serial8250_keep_rx(port);
+	bool dma_released;
 	bool accessible;
 	bool unmask;
 
@@ -990,18 +997,21 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_OMAP_IER2, serial_in(up, UART_OMAP_IER2) &
 			   ~UART_OMAP_IER2_RHR_IT_DIS);
 
-	serial8250_release_dma(up, keep_rx);
+	dma_released = serial8250_release_dma(up, keep_rx);
 	up->dma = NULL;
 	if (!accessible)
 		return;
 
 	serial8250_em485_finish_shutdown(up);
 
-	/* Serialize the final FIFO reset with console writes. */
+	/* DMA may still own the FIFO, but break must end on either path. */
 	guard(uart_port_lock_irqsave)(port);
-	if (up->lcr & UART_LCR_SBC)
-		serial_out(up, UART_LCR, up->lcr & ~UART_LCR_SBC);
-	serial_out(up, UART_FCR, UART_FCR_CLEAR_RCVR | UART_FCR_CLEAR_XMIT);
+	if (up->lcr & UART_LCR_SBC) {
+		up->lcr &= ~UART_LCR_SBC;
+		serial_out(up, UART_LCR, up->lcr);
+	}
+	if (dma_released)
+		serial_out(up, UART_FCR, UART_FCR_CLEAR_RCVR | UART_FCR_CLEAR_XMIT);
 }
 
 static void omap_8250_throttle(struct uart_port *port)
@@ -1862,6 +1872,7 @@ static int omap8250_probe(struct platform_device *pdev)
 		struct uart_8250_dma *dma = &priv->omap8250_dma;
 
 		dma->fn = the_no_dma_filter_fn;
+		dma->set_sleep = omap_8250_set_sleep;
 		dma->tx_dma = omap_8250_tx_dma;
 		/* omap8250_restore_regs() defers bank changes until TX is idle. */
 		dma->live_termios = true;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 51cfcd9aed14..1b84f490c5df 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -678,7 +678,7 @@ static void serial8250_rpm_put_tx(struct uart_8250_port *p)
  * capability" bit enabled.  Note that on XR16C850s, we need to
  * reset LCR to write to IER.
  */
-static void serial8250_set_sleep(struct uart_8250_port *p, int sleep)
+void serial8250_set_sleep(struct uart_8250_port *p, int sleep)
 {
 	unsigned char lcr = 0, efr = 0;
 
@@ -1343,8 +1343,8 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 			if (!serial8250_rx_masked(p))
 				p->ier |= UART_IER_RLSI | UART_IER_RDI;
 			serial8250_out_IER(p, p->ier);
-		} else {
-			/* The console clears its own IER and never uses DMA. */
+		} else if (!p->tx_shutdown || uart_console(&p->port)) {
+			/* Console output survives close and does not use DMA. */
 			serial8250_clear_and_reinit_fifos(p);
 		}
 	}
@@ -2597,10 +2597,18 @@ int serial8250_do_startup(struct uart_port *port)
 
 		if (uart_console(port))
 			msg = "forbid DMA for kernel console";
-		else if (serial8250_request_dma(up))
-			msg = "failed to request DMA";
+		else {
+			int err = serial8250_request_dma(up);
+
+			if (err == -ENOMEM)
+				up->dma_retry = up->dma;
+			if (err)
+				msg = "failed to request DMA";
+		}
 		if (msg) {
 			dev_warn_ratelimited(port->dev, "%s\n", msg);
+			/* A shared IRQ may already inspect this port's DMA state. */
+			guard(uart_port_lock_irqsave)(port);
 			up->dma = NULL;
 		}
 	}
@@ -2633,12 +2641,13 @@ EXPORT_SYMBOL_GPL(serial8250_do_startup);
 void serial8250_console_tty_busy(struct uart_8250_port *up, bool busy)
 {
 	struct console *cons = NULL;
+	bool pending = READ_ONCE(up->dma_pending);
 
 	if (!IS_ENABLED(CONFIG_SERIAL_8250_CONSOLE))
 		return;
 
-	/* A suspend shutdown is temporary. Keep the tty and its retry. */
-	if (!busy && READ_ONCE(up->port.suspended))
+	/* A suspend shutdown is temporary unless failed DMA stop hangs up the tty. */
+	if (!busy && READ_ONCE(up->port.suspended) && !pending)
 		return;
 
 	console_list_lock();
@@ -2647,11 +2656,12 @@ void serial8250_console_tty_busy(struct uart_8250_port *up, bool busy)
 	    up->port.type != PORT_UNKNOWN)
 		up->port.console_gate = UART_CONSOLE_READY;
 	up->console_tty_busy = busy;
-	if (!busy && !up->console_suspending && up->port.console_retry &&
+	if (!busy && !pending && !up->console_suspending &&
+	    up->port.console_retry &&
 	    up->port.console_gate == UART_CONSOLE_READY &&
 	    up->port.cons && !console_is_registered_locked(up->port.cons))
 		cons = up->port.cons;
-	if (!busy && !up->console_suspending &&
+	if (!busy && !pending && !up->console_suspending &&
 	    up->port.console_gate != UART_CONSOLE_RECONFIGURING)
 		up->port.console_retry = false;
 	console_list_unlock();
@@ -2665,6 +2675,15 @@ static int serial8250_startup(struct uart_port *port)
 	struct uart_8250_port *up = up_to_u8250p(port);
 	int ret;
 
+	/* Even PIO must not race an old transfer on this UART. */
+	if (serial8250_dma_busy(port))
+		return -EBUSY;
+
+	/* Let a variant's startup hook prepare DMA again after a PIO open. */
+	if (up->dma_retry) {
+		up->dma = up->dma_retry;
+		up->dma_retry = NULL;
+	}
 	/* A shared console may be registered by a sibling during startup. */
 	serial8250_console_tty_busy(up, true);
 	if (port->startup)
@@ -2753,10 +2772,31 @@ void serial8250_em485_finish_shutdown(struct uart_8250_port *up)
 }
 EXPORT_SYMBOL_NS_GPL(serial8250_em485_finish_shutdown, "SERIAL_8250");
 
+static void serial8250_retry_break_clear(struct uart_8250_port *up)
+{
+	ktime_t deadline = ktime_add_ms(ktime_get(), 20);
+	u32 lcr;
+
+	/* BUSY can reject the LCR write. Keep the IRQ handler installed. */
+	do {
+		usleep_range(500, 1000);
+		guard(uart_port_lock_irqsave)(&up->port);
+
+		lcr = serial_in(up, UART_LCR);
+		if (lcr & UART_LCR_SBC)
+			serial_out(up, UART_LCR, lcr & ~UART_LCR_SBC);
+		if (!(serial_in(up, UART_LCR) & UART_LCR_SBC)) {
+			up->dma->break_clear_failed = false;
+			return;
+		}
+	} while (ktime_before(ktime_get(), deadline));
+}
+
 void serial8250_do_shutdown(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 	bool keep_rx = serial8250_keep_rx(port);
+	bool dma_released;
 	u32 lcr;
 
 	serial8250_rpm_get(up);
@@ -2778,35 +2818,42 @@ void serial8250_do_shutdown(struct uart_port *port)
 
 	synchronize_irq(port->irq);
 
-	if (up->dma)
-		serial8250_release_dma(up, keep_rx);
-
+	/* A failed stop leaves the FIFO and data registers owned by DMA. */
+	dma_released = serial8250_release_dma(up, keep_rx);
 	serial8250_em485_finish_shutdown(up);
 
 	scoped_guard(uart_port_lock_irqsave, port) {
-		if (port->flags & UPF_FOURPORT) {
-			/* reset interrupts on the AST Fourport board */
-			inb((port->iobase & 0xfe0) | 0x1f);
-			port->mctrl |= TIOCM_OUT1;
-		} else
-			port->mctrl &= ~TIOCM_OUT2;
-
-		serial8250_set_mctrl(port, port->mctrl);
+		up->lcr &= ~UART_LCR_SBC;
+		if (dma_released) {
+			if (port->flags & UPF_FOURPORT) {
+				/* reset interrupts on the AST Fourport board */
+				inb((port->iobase & 0xfe0) | 0x1f);
+				port->mctrl |= TIOCM_OUT1;
+			} else {
+				port->mctrl &= ~TIOCM_OUT2;
+			}
 
-		/* Disable break condition */
-		lcr = serial_port_in(port, UART_LCR);
-		lcr &= ~UART_LCR_SBC;
-		serial_port_out(port, UART_LCR, lcr);
+			serial8250_set_mctrl(port, port->mctrl);
 
-		/* A console write can still start after the RS-485 drain. */
-		serial8250_clear_fifos(up);
+			/* Even an LCR write can trigger FIFO recovery on DW. */
+			lcr = serial_port_in(port, UART_LCR);
+			serial_port_out(port, UART_LCR, lcr & ~UART_LCR_SBC);
+			serial8250_clear_fifos(up);
+			serial_port_in(port, UART_RX);
+		} else {
+			/*
+			 * Only change the break bit. Even when the stop failed,
+			 * the hardware must not keep sending break after close.
+			 * Do not reset FIFOs or read data registers owned by DMA.
+			 */
+			lcr = serial_port_in(port, UART_LCR);
+			if (lcr & UART_LCR_SBC)
+				serial_port_out(port, UART_LCR,
+						lcr & ~UART_LCR_SBC);
+		}
 	}
-
-	/*
-	 * Read data port to reset things, and then unlink from
-	 * the IRQ chain.
-	 */
-	serial_port_in(port, UART_RX);
+	if (!dma_released && up->dma->break_clear_failed)
+		serial8250_retry_break_clear(up);
 	/*
 	 * LCR writes on DW UART can trigger late (unmaskable) IRQs.
 	 * Handle them before releasing the handler.
@@ -3290,7 +3337,8 @@ void serial8250_do_pm(struct uart_port *port, unsigned int state,
 {
 	struct uart_8250_port *p = up_to_u8250p(port);
 
-	serial8250_set_sleep(p, state != 0);
+	if (!serial8250_dma_busy(port))
+		serial8250_set_sleep(p, state != 0);
 }
 EXPORT_SYMBOL(serial8250_do_pm);
 
@@ -3314,7 +3362,6 @@ static int serial8250_request_std_resource(struct uart_8250_port *up)
 
 	if (!size)
 		return -EINVAL;
-
 	if (uart_iotype_mmio(port->iotype)) {
 		if (!port->mapbase)
 			return -EINVAL;
@@ -3351,9 +3398,11 @@ static void serial8250_release_std_resource(struct uart_8250_port *up)
 			port->membase = NULL;
 		}
 
-		release_mem_region(port->mapbase, size);
+		if (!serial8250_dma_hold_region(up))
+			release_mem_region(port->mapbase, size);
 	} else if (uart_iotype_io(port->iotype)) {
-		release_region(port->iobase, size);
+		if (!serial8250_dma_hold_region(up))
+			release_region(port->iobase, size);
 	}
 }
 
@@ -3367,8 +3416,19 @@ static void serial8250_release_port(struct uart_port *port)
 static int serial8250_request_port(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
+	int ret;
+
+	ret = serial8250_request_std_resource(up);
+	if (ret)
+		return ret;
 
-	return serial8250_request_std_resource(up);
+	/* Another port could have shut down before we claimed the region. */
+	if (serial8250_dma_busy(port)) {
+		serial8250_release_std_resource(up);
+		return -EBUSY;
+	}
+
+	return 0;
 }
 
 static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
@@ -3448,6 +3508,9 @@ static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 	if (!(up->capabilities & UART_CAP_FIFO) || uport->fifosize <= 1)
 		return -EINVAL;
 
+	if (serial8250_dma_busy(uport))
+		return -EBUSY;
+
 	rxtrig = bytes_to_fcr_rxtrig(up, bytes);
 	if (rxtrig < 0)
 		return rxtrig;
@@ -3511,6 +3574,11 @@ static void serial8250_config_port(struct uart_port *port, int flags)
 	struct uart_8250_port *up = up_to_u8250p(port);
 	int ret;
 
+	if (serial8250_dma_busy(port)) {
+		port->type = PORT_UNKNOWN;
+		return;
+	}
+
 	/*
 	 * Find the region that we can probe for.  This in turn
 	 * tells us whether we can probe for the type of port.
@@ -3576,6 +3644,7 @@ static const struct uart_ops serial8250_pops = {
 	.enable_ms	= serial8250_enable_ms,
 	.break_ctl	= serial8250_break_ctl,
 	.startup	= serial8250_startup,
+	.shutdown_pending = serial8250_dma_busy,
 	.shutdown	= serial8250_shutdown,
 	.flush_buffer	= serial8250_flush_buffer,
 	.set_termios	= serial8250_set_termios,
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 6e4d82b6ed23..614747183fc1 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -442,6 +442,34 @@ static int uart_alloc_xmit_buf(struct tty_port *port)
 	return 0;
 }
 
+static u8 *uart_take_xmit_buf(struct tty_port *port)
+{
+	u8 *buf = port->xmit_buf;
+
+	port->xmit_buf = NULL;
+	INIT_KFIFO(port->xmit_fifo);
+	return buf;
+}
+
+/**
+ * uart_xmit_detach - take ownership of TX storage still in use by DMA
+ * @port: UART being shut down
+ *
+ * If shutdown cannot stop DMA, discard queued output and keep the old
+ * storage out of both the close and resume paths. The caller must kfree()
+ * the returned buffer after DMA has stopped and the mapping is released.
+ *
+ * Context: driver's shutdown callback with @port->lock held.
+ *
+ * Return: Detached transmit buffer pointer, or %NULL if none was allocated.
+ */
+u8 *uart_xmit_detach(struct uart_port *port)
+{
+	lockdep_assert_held_once(&port->lock);
+	return uart_take_xmit_buf(&port->state->port);
+}
+EXPORT_SYMBOL_GPL(uart_xmit_detach);
+
 static void uart_free_xmit_buf(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
@@ -458,14 +486,17 @@ static void uart_free_xmit_buf(struct tty_port *port)
 	uport = uart_port_ref_lock(state, &flags);
 	if (uport)
 		uport->x_char = 0;
-	xmit_buf = port->xmit_buf;
-	port->xmit_buf = NULL;
-	INIT_KFIFO(port->xmit_fifo);
+	xmit_buf = uart_take_xmit_buf(port);
 	uart_port_unlock_deref(uport, flags);
 
 	kfree(xmit_buf);
 }
 
+static bool uart_shutdown_pending(struct uart_port *uport)
+{
+	return uport->ops->shutdown_pending && uport->ops->shutdown_pending(uport);
+}
+
 static int __uart_port_startup(struct tty_struct *tty, struct uart_state *state,
 			       struct uart_port *uport, bool init_hw)
 {
@@ -528,6 +559,9 @@ static int uart_port_startup(struct tty_struct *tty, struct uart_state *state,
 	struct uart_port *uport = uart_port_check(state);
 	int retval;
 
+	/* Even a configuration-only open must wait for hardware release. */
+	if (uart_shutdown_pending(uport))
+		return -EBUSY;
 	if (uport->type == PORT_UNKNOWN)
 		return 1;
 
@@ -628,7 +662,6 @@ static void uart_shutdown(struct tty_struct *tty, struct uart_state *state)
 
 		uart_port_shutdown(port);
 	}
-
 	if (uport) {
 		guard(uart_port_lock_irq)(uport);
 		state->xmit_draining = false;
@@ -1083,10 +1116,12 @@ static struct uart_port *uart_block_console_reconfig(struct uart_port *uport)
 static void uart_restore_console_gate(struct uart_port *uport)
 {
 	struct console *cons = NULL;
+	bool pending;
 
 	if (!uport)
 		return;
 
+	pending = uart_shutdown_pending(uport);
 	console_list_lock();
 	if (uport->console_gate == UART_CONSOLE_RECONFIGURING) {
 		if (uport->type == PORT_UNKNOWN) {
@@ -1094,7 +1129,7 @@ static void uart_restore_console_gate(struct uart_port *uport)
 			uport->console_retry = false;
 		} else {
 			uport->console_gate = UART_CONSOLE_READY;
-			if (!tty_port_initialized(&uport->state->port)) {
+			if (!tty_port_initialized(&uport->state->port) && !pending) {
 				if (uport->console_retry &&
 				    !READ_ONCE(uport->suspended) &&
 				    uport->cons &&
@@ -1134,12 +1169,16 @@ static int uart_change_port(struct uart_port *uport,
 	uport->regshift = new_info->iomem_reg_shift;
 	uport->mapbase = (unsigned long)new_info->iomem_base;
 
-	if (uport->type == PORT_UNKNOWN || !uport->ops->request_port)
-		return 0;
+	/* The old port was idle, but the new address may still own DMA. */
+	retval = -EBUSY;
+	if (!uart_shutdown_pending(uport)) {
+		if (uport->type == PORT_UNKNOWN || !uport->ops->request_port)
+			return 0;
 
-	retval = uport->ops->request_port(uport);
-	if (retval == 0)
-		return 0; /* succeeded => done */
+		retval = uport->ops->request_port(uport);
+		if (!retval)
+			return 0;
+	}
 
 	/*
 	 * If we fail to request resources for the new port, try to restore the
@@ -1154,9 +1193,8 @@ static int uart_change_port(struct uart_port *uport,
 	if (old_type == PORT_UNKNOWN)
 		return retval;
 
-	retval = uport->ops->request_port(uport);
-	/* If we failed to restore the old settings, we fail like this. */
-	if (retval)
+	if (uport->ops->request_port && uport->ops->request_port(uport))
+		/* If we failed to restore the old settings, we fail like this. */
 		uport->type = PORT_UNKNOWN;
 
 	/* We failed anyway. */
@@ -1271,6 +1309,11 @@ static int uart_set_info(struct tty_struct *tty, struct tty_port *port,
 		 * port/type/irq combination.
 		 */
 		uart_shutdown(tty, state);
+		if (uart_shutdown_pending(uport)) {
+			if (!uart_console_registered(uport))
+				uart_change_pm(state, UART_PM_STATE_OFF);
+			return -EBUSY;
+		}
 	}
 
 	if (change_port) {
@@ -1471,6 +1514,11 @@ static int uart_do_autoconfig(struct tty_struct *tty, struct uart_state *state)
 			uart_block_console_reconfig(uport);
 
 		uart_shutdown(tty, state);
+		if (uart_shutdown_pending(uport)) {
+			if (!uart_console_registered(uport))
+				uart_change_pm(state, UART_PM_STATE_OFF);
+			return -EBUSY;
+		}
 
 		/*
 		 * If we already have a port type configured,
@@ -2793,6 +2841,9 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 	    !tty_port_initialized(port))
 		return 0;
 
+	if (uart_shutdown_pending(uport))
+		return -EBUSY;
+
 	tty_dev = device_find_child(&uport->port_dev->dev, &match, serial_match_port);
 	if (tty_dev && device_may_wakeup(tty_dev)) {
 		enable_irq_wake(uport->irq);
@@ -2851,6 +2902,24 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 		scoped_guard(uart_port_lock_irq, uport)
 			state->xmit_draining = false;
 		uport->mctrl = mctrl;
+		if (uart_shutdown_pending(uport)) {
+			struct tty_struct *tty = tty_port_tty_get(port);
+
+			/*
+			 * A failed suspend has no matching resume. Hang up the
+			 * dead session so blocked I/O wakes and the tty can be
+			 * reopened after cleanup. Hangup takes port->mutex.
+			 */
+			uart_shutdown(tty, state);
+			if (tty) {
+				tty_hangup(tty);
+				tty_kref_put(tty);
+			}
+			WRITE_ONCE(uport->suspended, 0);
+			if (!uart_console_registered(uport))
+				uart_change_pm(state, UART_PM_STATE_OFF);
+			return -EBUSY;
+		}
 	}
 
 	/*
@@ -2933,7 +3002,10 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 			/* Protected by port mutex for now */
 			struct tty_struct *tty = port->tty;
 
-			ret = ops->startup(uport);
+			/* Shutdown may have detached a still-mapped TX buffer. */
+			ret = port->xmit_buf ? 0 : uart_alloc_xmit_buf(port);
+			if (!ret)
+				ret = ops->startup(uport);
 			if (ret == 0) {
 				if (tty)
 					uart_change_line_settings(tty, state, NULL);
@@ -3125,6 +3197,8 @@ static int uart_poll_init(struct tty_driver *driver, int line, char *options)
 	if (!port || (port->flags & UPF_DEAD) || port->type == PORT_UNKNOWN ||
 	    !(port->ops->poll_get_char && port->ops->poll_put_char))
 		return -1;
+	if (uart_shutdown_pending(port))
+		return -EBUSY;
 
 	pm_state = state->pm_state;
 	uart_change_pm(state, UART_PM_STATE_ON);
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index a18e779ab7f5..be0597d84487 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -136,6 +136,7 @@ struct uart_8250_port {
 	bool			rpm_tx_pending;
 	bool			rpm_suspended;	/* register access fenced under port lock */
 	bool			tx_shutdown;	/* TX stopped across shutdown */
+	bool			dma_pending;	/* deferred cleanup owns this slot */
 	bool			rx_throttled;	/* Keep RX off on RS-485 turnaround */
 	bool			rx_stopped;	/* Preserve an explicit stop_rx() request */
 	unsigned char		canary;		/* non-zero during system sleep
@@ -171,6 +172,7 @@ struct uart_8250_port {
 	struct uart_8250_dma	*dma;
 	bool			console_tty_busy;	/* exclude late console during TTY use */
 	bool			console_suspending;	/* exclude console during suspend */
+	struct uart_8250_dma	*dma_retry;	/* retry allocation on next startup */
 	const struct uart_8250_ops *ops;
 
 	/* 8250 specific callbacks */
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 4cfa36de1cc7..a5edbc44e7c6 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -208,6 +208,13 @@ struct gpio_desc;
  *	Locking: port_sem taken.
  *	Interrupts: caller dependent.
  *
+ * @shutdown_pending: ``bool ()(const struct uart_port *port)``
+ *
+ *	Return true while a previous shutdown still owns hardware resources
+ *	that preclude startup, reconfiguration and system suspend.
+ *
+ *	Locking: caller holds tty_port->mutex
+ *
  * @flush_buffer: ``void ()(struct uart_port *port)``
  *
  *	Flush any write buffers, reset any DMA state and stop any ongoing DMA
@@ -395,6 +402,7 @@ struct uart_ops {
 	void		(*break_ctl)(struct uart_port *, int ctl);
 	int		(*startup)(struct uart_port *);
 	void		(*shutdown)(struct uart_port *);
+	bool		(*shutdown_pending)(const struct uart_port *port);
 	void		(*flush_buffer)(struct uart_port *);
 	void		(*set_termios)(struct uart_port *, struct ktermios *new,
 				       const struct ktermios *old);
@@ -953,6 +961,7 @@ static inline void uart_write_wakeup_if_needed(struct uart_port *port)
 		uart_write_wakeup(port);
 }
 
+u8 *uart_xmit_detach(struct uart_port *port);
 
 /**
  * enum UART_TX_FLAGS -- flags for uart_port_tx_flags()

-- 
2.53.0

