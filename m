Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752585;
	b=DLDJoVKJMhxaytjBMCdqwpl2v3lITtJ5w7NL6D6bB+LBox8FAd7YojcqorBCL6M6n3vJ
	 rK3va4ZgnVEjzpz0ISau/KVkW3wUY6G8Hdp88mcHqGdFZsjNwWNN5023oCKENdDvDKbCI
	 ezle04eRunhpNDC5t2go4fpdtQKMijp6HYmsC2IWlb7IKalvhgnARLLZF9dUp323QE1yj
	 2Rlr1trZCY4Gc+rd56WEwso/JvuFvq4RM8gYEJSXBtwi7pXnM8wJHVxcli22Hmb76NRlR
	 3UIWc1jT/rnHOBrUxIyWdIN7XQ7HfF1MwNdteUJC4AfWSPjawvA0zgn2A9/q5Rr7mqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oqKMB09jSMmtObBoKsxJMvWgAR3RkrdR/9ZZjtXCW1o=;
	b=q+GMcIHdf4tRk+yNiJ9aEQpwxm2sraYMvlKF3rW/4pxFYWpaR6/7RPgq7+ChnyWsZIA6
	 5YUyp6nsrIPWSF2nDhAZronPFkA5UufUBz8VyjiYc3XtU1OPa08nSzQvnshAsGbbRjXIn
	 SAo+Yty1E+SJIvdBK//sdNCUc7fAyIdlJEPh/MOBfzqkGX6utRyjGizk4K2/XKSgKJLA0
	 usdJeU7LhrX2nez1jQQt7jVzu79HewEsgX7emMbYsC7NKZZv+iBdMNi6fHAlOPgHs/Dj8
	 uwfSeY3Pd7hSpvqbAIWDhmdUrKnme8f2y5bEjIIzVseGKiaNSlm5WW02jaRGv7cypEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdyVfii+;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD0E606A69A
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 17:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDD0E606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdyVfii+
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8629ef48703so58365a34.3
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 09:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752584; x=1797357384; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqKMB09jSMmtObBoKsxJMvWgAR3RkrdR/9ZZjtXCW1o=;
        b=PdyVfii+glHfTNpuPYwa1kVvsR64qGK+iZywfqp4oMkV1vNqWWf8MEckLuH91EC5W5
         yHOi3qCfpVAHJnEwSBEFB022dJ7zpiKLMNZzbpX5KRJ2yw7pr4WetogfCliAawQJ+sAg
         k1R/QxD8DQo5NsAalqYGQD5XRiIivBQb1E2H34/X5NRjlYMti1F9mxh72dwBC0ofEJOf
         HhK8KJVuL58Nr4x0OdmlSenyJF5HhZa/42nN2t7STcrwrsyxkL7z4Aw9BnVHjWXtm+Pi
         6wk+ILRF77+X9purUH3gSTi4KMRC3v4Cr73PoUHHBzzeDVVzDpZlxBhxCVrWuLrCSZOG
         9X9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752584; x=1797357384;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqKMB09jSMmtObBoKsxJMvWgAR3RkrdR/9ZZjtXCW1o=;
        b=EzprrnXF0BIoTTFAEyrcboRIU75L3jCeKktI01qTVWG9mnkujOIYKg5/LWok0zBqSJ
         VDqIgsUCLMVW7D7Eqpy3cOKi3Z7b35ANFmrA5rY8k2l1GCeiZQbibpRxlkKU5TJSgvGM
         ET9pOomMdxB9PmbrlzSkHovfz/LBAtX2zr45VR0bw0fV6dVr0bSpv9yQ3BuenitJWL70
         BvO9auwipf0mgEwYlY6GNMktqYk+vfBAcN+DqCf7jrJc34i7rCA8oAOAIEKQncJLpAh9
         Ck9wRAd4DJgw0k8J+tkVdwVNdXnawueSoVkdoWh5yHHBcMEDNylx5FKrD0VaiS+EHl7G
         f7ng==
X-Forwarded-Encrypted: i=1; AL+hErFDDiE6+irry4ZSumTCqEHjwUGgVpz8mll7J4uyxcUj8B9FZxUWStZJhfHgV57+rKnb7+YO02/zGOcZfHA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8G0IZr3JHosidaVj/vHw70jaA5gV2zFTZABgwO6cyJtEG1ZruM
	ge6vEXz2kve855Sn3Nd1wuozgS8vuUEycixYSykLs/PV23GNM6HX9TMs
X-Gm-Gg: AZFdTZfG7abdj6b4/A+oTBOluD5YtwhVLRWqslB9FynfcmnRvxp87syMbgkHOohmu9v
	l40kVZt+mWDweWbeIB7ksy2okyQqFTEXtX/lEMv8BjI31+c0j+X8Uy20ozt07HvAzhi+L/YM5rc
	ncFZE0Dg4M8uqVy5WyjQz4XDUl6vzR4gaqn6XzEb5alxf8QG1MyEpucO4LQMvz9PcOiZmh/s43U
	ycqJqnjGutecKTDRY4VmVW6pcRztcHU54zZ2kZsU5v58whQ8k5jHJ7iWTcGBRTIZJKLotiT/Gol
	Yf8JuIVWx8bhcaYwKrL3s0E0EO1dxpgWhImcIlkQth+rvZRYwmEnEKRTkMBDd5IyeN6D14LDSEl
	CiP4Gw6R4F62f8kY5YXgFN3Qjsx0Y9yqjhhxcaKM9WFYF7jRvb3rm/vXfmx6YwqNKjQWxKtr3M3
	ctv2HGwR2fKJYl8rEhvdpoKs1taQFGhv/jLj2YGvgHCauA4PxjDCxFH5OlOxfrgihQONh9gmS0Z
	JUqT8vEdXK8wpqF/8/zwtTSuqrzB+qpjtXvEndDyhMD91SMLSBP7AnTt26DGEiFuZfk87KmcCw0
	K+RTxeEhmyYMfKGzn1i2/wkyEMhBcT7PhzHZoC3jDJH10YI8nXI8loVmp7aq7Pn+Vu6GFL97XHl
	Lpp9ySd1pV+C4e3LEWJe4WakBl9zHANdUmwztnyS36RcMWhw1qocXtPt/OEPTxtfBPVLjNRRy7/
	kYaQTctV7dLmfW9NNPoQ/yKNXoLaot5vENnndNK5mx/KuziYI1KREuhI8=
X-Received: by 2002:a05:6830:2308:b0:85a:e0c5:dc91 with SMTP id 46e09a7af769-8643c3f4d4dmr59381a34.16.1796752583740;
        Tue, 08 Dec 2026 09:56:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:09 -0700
Subject: [PATCH 3/7] serial: 8250: implement contiguous framed transmit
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
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-3-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

An empty 8250 transmit FIFO can accept a complete short frame without an
interrupt- or scheduler-dependent refill. Add a write_frame() operation
which disables THRI, rechecks THRE and TEMT under the port lock, and writes
the complete frame directly to the FIFO.

Reject ports and runtime states for which the FIFO or completion guarantee
is unreliable. A configured TX DMA channel is allowed only after its
previous transfer has drained.

For software-emulated RS-485, wait for pending ordinary-transmit direction
handling, then assert and release the configured direction around each
frame. DesignWare hardware-controlled RS-485 retains its automatic
direction control.

Front-end drivers opt in by setting a FIFO-sized PIO frame limit. A later
8250 DMA change can raise that runtime limit while retaining this path as a
fallback.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c |  1 +
 drivers/tty/serial/8250/8250_port.c | 90 +++++++++++++++++++++++++++++++++++++
 2 files changed, 91 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index b9ce22948389..69acfceea5d2 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -753,6 +753,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->port.irqflags     = up->port.irqflags;
 	uart->port.uartclk      = up->port.uartclk;
 	uart->port.fifosize     = up->port.fifosize;
+	uart->port.framed_tx_max = up->port.framed_tx_max;
 	uart->port.regshift     = up->port.regshift;
 	uart->port.iotype       = up->port.iotype;
 	uart->port.flags        = up->port.flags | UPF_BOOT_AUTOCONF;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..0f7b0637d4b9 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1908,6 +1908,93 @@ static int serial8250_tx_threshold_handle_irq(struct uart_port *port)
 	return serial8250_handle_irq(port, iir);
 }
 
+static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
+				  size_t len, ktime_t *start)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	u16 lsr;
+	size_t i;
+
+	lockdep_assert_held_once(&port->lock);
+
+	if (!(up->capabilities & UART_CAP_FIFO) ||
+	    !(up->fcr & UART_FCR_ENABLE_FIFO) ||
+	    (up->capabilities & (UART_CAP_HFIFO | UART_CAP_MINI |
+				 UART_CAP_RPM)) ||
+	    (up->bugs & UART_BUG_TXRACE) ||
+	    (up->lcr & UART_LCR_SBC))
+		return -EOPNOTSUPP;
+	if (!len || len > port->framed_tx_max || len > up->tx_loadsz)
+		return -EMSGSIZE;
+	/* A configured TX DMA channel is safe only after its transfer drains. */
+	if (serial8250_tx_dma_running(up) || port->x_char)
+		return -EBUSY;
+
+	/* Keep deferred normal output from using a TX interrupt mid-frame. */
+	serial8250_clear_THRI(up);
+	lsr = serial_lsr_in(up);
+	if (lsr == 0xff && !(port->flags & UPF_BUGGY_UART))
+		return -EIO;
+	if (!uart_lsr_tx_empty(lsr))
+		return -EBUSY;
+
+	serial_out(up, UART_TX, buf[0]);
+	*start = ktime_get();
+	for (i = 1; i < len; i++)
+		serial_out(up, UART_TX, buf[i]);
+	port->icount.tx += len;
+
+	return 0;
+}
+
+static int serial8250_prepare_frame(struct uart_port *port)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485;
+
+	if (!(port->rs485.flags & SER_RS485_ENABLED) || !up->em485)
+		return 0;
+
+	guard(uart_port_lock_irqsave)(port);
+	em485 = up->em485;
+	if (em485->active_timer == &em485->stop_tx_timer)
+		return -EAGAIN;
+	if (em485->active_timer || !up->rs485_start_tx || !up->rs485_stop_tx)
+		return -EBUSY;
+
+	/* Settle an already empty ordinary transmission before taking over. */
+	if (!em485->tx_stopped) {
+		up->rs485_stop_tx(up, true);
+		em485->tx_stopped = true;
+	}
+
+	em485->tx_stopped = false;
+	up->rs485_start_tx(up, true);
+
+	return 0;
+}
+
+static int serial8250_finish_frame(struct uart_port *port)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485;
+
+	if (!(port->rs485.flags & SER_RS485_ENABLED) || !up->em485)
+		return 0;
+
+	guard(uart_port_lock_irqsave)(port);
+	em485 = up->em485;
+	if (WARN_ON_ONCE(em485->active_timer))
+		return -EBUSY;
+	if (em485->tx_stopped)
+		return 0;
+
+	up->rs485_stop_tx(up, true);
+	em485->tx_stopped = true;
+
+	return 0;
+}
+
 static unsigned int serial8250_tx_empty(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
@@ -3174,6 +3261,9 @@ static const char *serial8250_type(struct uart_port *port)
 
 static const struct uart_ops serial8250_pops = {
 	.tx_empty	= serial8250_tx_empty,
+	.write_frame	= serial8250_write_frame,
+	.prepare_frame	= serial8250_prepare_frame,
+	.finish_frame	= serial8250_finish_frame,
 	.set_mctrl	= serial8250_set_mctrl,
 	.get_mctrl	= serial8250_get_mctrl,
 	.stop_tx	= serial8250_stop_tx,

-- 
2.53.0

