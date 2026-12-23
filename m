Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996748;
	b=G3BFCPlmBC9xkYv//uFSk+2qTL6sV+WQufHPZqeDNxVoO1t6ZBGwsMBH1+kv0hVA03jU
	 QQk24inpvJt1CdVMsbMoAh6x9Vsb3+fpmAt0AEpsmDLUPMfafcnkW/YnPX91elDAA9Rd8
	 hkWVQfOK5d18bfcWOPbljH4rpTp1q/lv8x9c18cp7LAgi+SSMuem1qD1sl7LkKlV7uSuk
	 ifZY6eUcF/5nW61ctsWd0mxKycj0YKhXkLOsdsvjFIWcyAXTMhBtJWXB0dA8B10YmpKY6
	 rq+or1hx+tuvL9jjXcqtV9O+TQ/FkIiGW2Ih6+/xnl/LDku8Me6mTpn86QOaKFea9vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=3p2mDWJczDw7Pkfp/in10uPfFspQqb4ORw7lAQE8H7w=;
	b=uPKksqegOn8kcor8rAdkIKxaeNy9cA68J3k4C+0lQ7V95TP+YcEBgxjA06z+1+DQk29O
	 6Kwc5jzNoPbua1rPZ2kGuwtWa69MjGz90qAXkUYEIFqKA9+2qgEe+/5qXw+0YBWnRZA1n
	 MH3s5pvOwC9WedxItkpuCn2KPy+dN4vK6P+TU5UVdsZhsgTkwadYBGu52RZN3xepfwnNp
	 7oR+5t9uRttrQMdVTcBU1iHK14KZXHO/M62UEPl/vAtAyxlQEZ9F3qnaivq05/OYUQ6wE
	 pPaPCsQwKkhdnTUlPak+mxR+O6EM3ltqWthwr2y66ftPzuh3YSdjoNF5BJXynBykGEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZ97s0XX;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E128606DF03
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E128606DF03
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZ97s0XX
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-734e9f2ab98so967853eaf.3
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996746; x=1798601546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3p2mDWJczDw7Pkfp/in10uPfFspQqb4ORw7lAQE8H7w=;
        b=CZ97s0XXZYeOG9u9knMX5n3Tvsy3TdLhS/bW00qnAjqOV7r7eiscyfiYlG0kVLyql7
         rmLsDpeGERINCBatUDZnR+kkq6Yda00DEtjMAjpYdqg/lsDCUCcGuYQXyw+IeRT5lCEA
         CAxBS+HjtHbge+taOJRGfLOR6FmEAVokR8k/qiSVTKZYJEPPwwR+jiqKy3cSvF0RSNhH
         32tM3AxKJbOgJ4QGszkgXzAeHg67LWbBWCsp9qtP22t8etvO77kjCvyJufYcGrLqSIDR
         GpTTQaTWnQ0iZ/c00ZEBokU2BT00ASmDI68fxf8CT/MlSWoaz5GbjjgWh1mksB5Jf9GR
         09JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996746; x=1798601546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3p2mDWJczDw7Pkfp/in10uPfFspQqb4ORw7lAQE8H7w=;
        b=EFRMLJuXcnCezNpbKyqUetzYFGwGQxxxi6cMVvl7PtbwU4LV4pIKDUqxFnxYzRog2U
         MMKW9FhGgYGAYeCGdNezy8quXjzuEAcQLUg/qnIT8tWB/MDzKAouhe5JPhU5xW/zvDot
         CqD7LLJsn3OZva7DXs2y9DULEyz7UsZSUcLz/qG8duGmOKVwE+59+7VWPO26bh71SwQU
         epzjd6sOssXIEoJawl+3/wWluEH060VZ2YKmMvoz6PL9oqpiDK1ChlbvYg5If0MMr4Yk
         8QJER9F3jOwRzLiwn2XxrWuSGkeH9ykOvadwEqLxF/lc53JOjPiDDGekkE6d8yYdYI7d
         QK/w==
X-Gm-Message-State: AB4q+uGMWcbdik7W9kRveGe3BOFPEwEB1m87FXlVq2Zb+8z8Csnp2lHu
	9HkB5ZkZba5ss4yYPrJa1JRSlX4bXR2StkKbThUGo8PmMJGwq6AdZGoA
X-Gm-Gg: AZFdTZcxFatFsFhFamCWUtnN471IkIKYg/isoEgJ2axObebUM/uuLhPvum2CO6dj4fq
	2g942ekqpLsHhl8gEJ1m/q5eTFzKp+pHoEuWqpn2UOvef7pTS4l/NX+yGQMR/UJw9VoLGkclFuo
	d2E9YBYy8GCzFDPBJpZA4I6NA0d0p2gwqSpd4OwauBdQaZBk7aaX8EZDQl+0y1/F+gxUR191M+6
	SfooCTmlJrPdTPNpNAMCcdo6yuuQ4a72l+prmUTDP9+02lVYKF+p22mRD0H/nxfTZ9SlhylNgxZ
	yJq9jkgPNMrAKRpjJksD9yPlMSC9FDi/7Cb4nXjwAzR38r9Z3T1etnVxMG6gYkEDckxzuF4J5OU
	oa4B0JqgWnd6RB9vSnAPltDhig2fU741L8Ml6Ye/en9Cd8tIAuB/0RoAZ6gpdk0LfGyMfE173bs
	mvsGb75toZTQld4oe0/M8hl22z8KwqEFT8aLUWHOA01KoVnlasBlBBUnAn2o0FOAwYXRxPDcm0C
	SFegPFHyLWquHk9eWf1tOBNo65qrQwpXPP/aijdLioQJ10Q5UK8HKr/Yw9T/pVPMNiLXao67M1Q
	5LdLOECFgKLfV9dzryjSOJIG0HM9zCNb0ufR4TZ1uMCa6aAYddZgVlt+/6lUTJOBMyPZoxR1nQk
	4C13LJuuKGzQH5oKTruEt1kzO/h0WZbYj4+lpaxkqaomaSPFEYaUoxse8xyxDWD9Vcki9/pmkn5
	pZ0nDCryze+KFLPTsK/K0axIoyAcqRfKHONsmPsyhwUEJJPtfVKw9jBXbBQMRmuktq7kra/huqX
	ng=
X-Received: by 2002:a05:6820:6ad0:b0:71b:123b:9ab1 with SMTP id 006d021491bc7-73ac79c3973mr3029084eaf.78.1797996745890;
        Tue, 22 Dec 2026 19:32:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:57 -0700
Subject: [PATCH v19 15/26] serial: core: restart pending output when the
 port becomes ready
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-15-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.17-dev

A CTS change can restart TX while a port is still starting or after
shutdown has begun. Conversely, if CTS rises after runtime resume
checks for work but before the PM core marks the device active, the
restart request can be dropped until another event kicks TX.

Publish TX readiness and record deferred CTS restarts under the port
lock across startup, shutdown, runtime PM and system resume. Accept
echoes and priority flow-control characters once startup has set up
the port, keep flush_buffer active while shutdown drains DMA, check
write wakeups on restart and DMA completion, and skip unnecessary PM
requests on idle 8250, PL010 and PXA ports.

Release the transmit buffer and power down non-console ports on failed
activation (unwinding Samsung's TX mapping if IRQ setup fails), and
hold runtime power across startup and initial line programming.

Fixes: 84a9582fd203 ("serial: core: Start managing serial controllers to enable runtime PM")
Cc: Russell King <linux@armlinux.org.uk>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-samsung-soc@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c  |   4 +-
 drivers/tty/serial/8250/8250_port.c |  27 ++++--
 drivers/tty/serial/amba-pl010.c     |   7 ++
 drivers/tty/serial/pxa.c            |   7 ++
 drivers/tty/serial/samsung_tty.c    |   2 +
 drivers/tty/serial/serial_base.h    |   7 ++
 drivers/tty/serial/serial_core.c    | 184 ++++++++++++++++++++++++++++--------
 drivers/tty/serial/serial_port.c    |  75 +++++++++++----
 include/linux/serial_core.h         |  34 ++++++-
 9 files changed, 276 insertions(+), 71 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index ffca3dbcab2d..6541c32b5d41 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -15,7 +15,6 @@ static void serial8250_tx_dma_callback(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
-	struct tty_port		*tport = &p->port.state->port;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -26,8 +25,7 @@ static void serial8250_tx_dma_callback(void *param)
 
 	uart_xmit_advance(&p->port, dma->tx_size);
 
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
+	uart_write_wakeup_if_needed(&p->port);
 
 	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
 }
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 5f3f2c8d3a92..8b492913e3c0 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1498,22 +1498,29 @@ static void serial8250_stop_tx(struct uart_port *port)
 	}
 }
 
-static inline void __start_tx(struct uart_port *port)
+static bool serial8250_tx_restart_needed(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 
-	if (up->dma && !up->dma->tx_dma(up))
-		return;
+	/* An idle TCOOFF also sets TXDIS. Don't switch a receiver to TX. */
+	return port->type == PORT_16C950 && (up->acr & UART_ACR_TXDIS) &&
+	       (!up->em485 || !up->em485->tx_stopped);
+}
 
-	serial8250_set_THRI(up);
+static inline void __start_tx(struct uart_port *port)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
 
-	/*
-	 * Re-enable the transmitter if we disabled it.
-	 */
-	if (port->type == PORT_16C950 && up->acr & UART_ACR_TXDIS) {
+	/* A CTS stop can leave data in the 16C950 hardware FIFO. */
+	if (port->type == PORT_16C950 && (up->acr & UART_ACR_TXDIS)) {
 		up->acr &= ~UART_ACR_TXDIS;
 		serial_icr_write(up, UART_ACR, up->acr);
 	}
+
+	if (up->dma && !up->dma->tx_dma(up))
+		return;
+
+	serial8250_set_THRI(up);
 }
 
 /**
@@ -1595,7 +1602,8 @@ static void serial8250_start_tx(struct uart_port *port)
 	lockdep_assert_held_once(&port->lock);
 
 	if (up->tx_shutdown ||
-	    (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo)))
+	    (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo) &&
+	     !serial8250_tx_restart_needed(port)))
 		return;
 
 	if (up->rpm_suspended) {
@@ -3420,6 +3428,7 @@ static const struct uart_ops serial8250_pops = {
 	.get_mctrl	= serial8250_get_mctrl,
 	.stop_tx	= serial8250_stop_tx,
 	.start_tx	= serial8250_start_tx,
+	.tx_restart_needed = serial8250_tx_restart_needed,
 	.throttle	= serial8250_throttle,
 	.unthrottle	= serial8250_unthrottle,
 	.stop_rx	= serial8250_stop_rx,
diff --git a/drivers/tty/serial/amba-pl010.c b/drivers/tty/serial/amba-pl010.c
index 362620b7f6ff..30ebc3e775e5 100644
--- a/drivers/tty/serial/amba-pl010.c
+++ b/drivers/tty/serial/amba-pl010.c
@@ -67,6 +67,12 @@ static void pl010_stop_tx(struct uart_port *port)
 	writel(cr, uap->port.membase + UART010_CR);
 }
 
+static bool pl010_tx_restart_needed(struct uart_port *port)
+{
+	/* stop_tx() masks only the FIFO refill interrupt. */
+	return false;
+}
+
 static void pl010_start_tx(struct uart_port *port)
 {
 	struct uart_amba_port *uap =
@@ -512,6 +518,7 @@ static const struct uart_ops amba_pl010_pops = {
 	.get_mctrl	= pl010_get_mctrl,
 	.stop_tx	= pl010_stop_tx,
 	.start_tx	= pl010_start_tx,
+	.tx_restart_needed = pl010_tx_restart_needed,
 	.stop_rx	= pl010_stop_rx,
 	.enable_ms	= pl010_enable_ms,
 	.break_ctl	= pl010_break_ctl,
diff --git a/drivers/tty/serial/pxa.c b/drivers/tty/serial/pxa.c
index 581048a930fd..c2c6c9563c4e 100644
--- a/drivers/tty/serial/pxa.c
+++ b/drivers/tty/serial/pxa.c
@@ -181,6 +181,12 @@ static void transmit_chars(struct uart_pxa_port *up)
 		({}));
 }
 
+static bool serial_pxa_tx_restart_needed(struct uart_port *port)
+{
+	/* stop_tx() masks THRI but leaves the hardware FIFO running. */
+	return false;
+}
+
 static void serial_pxa_start_tx(struct uart_port *port)
 {
 	struct uart_pxa_port *up = (struct uart_pxa_port *)port;
@@ -716,6 +722,7 @@ static const struct uart_ops serial_pxa_pops = {
 	.get_mctrl	= serial_pxa_get_mctrl,
 	.stop_tx	= serial_pxa_stop_tx,
 	.start_tx	= serial_pxa_start_tx,
+	.tx_restart_needed = serial_pxa_tx_restart_needed,
 	.stop_rx	= serial_pxa_stop_rx,
 	.enable_ms	= serial_pxa_enable_ms,
 	.break_ctl	= serial_pxa_break_ctl,
diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 57f52887e7f3..0200ec3f00c8 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -1225,6 +1225,8 @@ static int s3c64xx_serial_startup(struct uart_port *port)
 			  s3c24xx_serial_portname(port), ourport);
 	if (ret) {
 		dev_err(port->dev, "cannot get irq %d\n", port->irq);
+		if (ourport->dma)
+			s3c24xx_serial_release_dma(ourport);
 		return ret;
 	}
 
diff --git a/drivers/tty/serial/serial_base.h b/drivers/tty/serial/serial_base.h
index 0d50db5b660b..f2920f79fa5b 100644
--- a/drivers/tty/serial/serial_base.h
+++ b/drivers/tty/serial/serial_base.h
@@ -23,8 +23,15 @@ struct serial_port_device {
 	struct device dev;
 	struct uart_port *port;
 	unsigned int tx_enabled:1;
+	unsigned int tx_pm_ready:1;	/* resume inspected the queue under the port lock */
+	unsigned int tx_restart:1;	/* start_tx() deferred by runtime PM */
 };
 
+static inline bool uart_xmit_can_start(const struct uart_port *port)
+{
+	return port->state->xmit_ready;
+}
+
 int serial_base_ctrl_init(void);
 void serial_base_ctrl_exit(void);
 
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 8f5ee692f995..324e1148d64b 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -104,6 +104,12 @@ static inline struct uart_port *uart_port_check(struct uart_state *state)
 	return state->uart_port;
 }
 
+static bool uart_xmit_writable(const struct uart_state *state)
+{
+	/* RX can already echo into the allocated FIFO during ->startup(). */
+	return state->xmit_ready || state->xmit_starting || tty_port_suspended(&state->port);
+}
+
 /**
  * uart_write_wakeup - schedule write processing
  * @port: port to be processed
@@ -118,15 +124,30 @@ static inline struct uart_port *uart_port_check(struct uart_state *state)
 void uart_write_wakeup(struct uart_port *port)
 {
 	struct uart_state *state = port->state;
+
 	/*
 	 * This means you called this function _after_ the port was
 	 * closed.  No cookie for you.
 	 */
 	BUG_ON(!state);
+	/* Some drivers notify unlocked. Writers recheck under the port lock. */
+	if (!READ_ONCE(state->xmit_ready))
+		return;
 	tty_port_tty_wakeup(&state->port);
 }
 EXPORT_SYMBOL(uart_write_wakeup);
 
+static void uart_xmit_enable(struct uart_port *port)
+{
+	struct uart_state *state = port->state;
+
+	lockdep_assert_held_once(&port->lock);
+	if (state->xmit_ready)
+		return;
+	WRITE_ONCE(state->xmit_ready, true);
+	uart_write_wakeup_if_needed(port);
+}
+
 static void uart_stop(struct tty_struct *tty)
 {
 	struct uart_state *state = tty->driver_data;
@@ -144,9 +165,15 @@ static void uart_port_start_tx(struct uart_port *port)
 	struct serial_port_device *port_dev = port->port_dev;
 	int err;
 
+	if (!uart_xmit_can_start(port))
+		return;
+
 	/* Increment the runtime PM usage count for the active check below */
 	err = pm_runtime_get(&port_dev->dev);
 	if (err < 0 && err != -EINPROGRESS) {
+		/* A wake-capable UART can receive XON during system sleep. */
+		if (err == -EACCES)
+			port_dev->tx_restart = true;
 		pm_runtime_put_noidle(&port_dev->dev);
 		return;
 	}
@@ -156,9 +183,15 @@ static void uart_port_start_tx(struct uart_port *port)
 	 * enabled, serial_port_runtime_resume() calls start_tx() again
 	 * after enabling the device.
 	 */
-	if (!pm_runtime_enabled(port->dev) || pm_runtime_active(&port_dev->dev))
+	if (!pm_runtime_enabled(port->dev) || pm_runtime_active(&port_dev->dev) ||
+	    port_dev->tx_pm_ready) {
+		if (port_dev->tx_restart)
+			port_dev->tx_restart = false;
 		port->ops->start_tx(port);
-	pm_runtime_mark_last_busy(&port_dev->dev);
+	} else {
+		/* Flow control can stop bytes already owned by the driver. */
+		port_dev->tx_restart = true;
+	}
 	pm_runtime_put_autosuspend(&port_dev->dev);
 }
 
@@ -172,6 +205,23 @@ static void __uart_start(struct uart_state *state)
 	uart_port_start_tx(port);
 }
 
+static void uart_restart_tx(struct uart_state *state, bool cts)
+{
+	struct uart_port *port = state->uart_port;
+
+	if (!port || port->flags & UPF_DEAD || !uart_xmit_can_start(port))
+		return;
+
+	if (!port->x_char && uart_tx_stopped(port))
+		return;
+
+	/* A driver may have dequeued the whole FIFO before CTS dropped. */
+	if (!port->x_char && kfifo_is_empty(&state->port.xmit_fifo) &&
+	    (!cts || (port->ops->tx_restart_needed && !port->ops->tx_restart_needed(port))))
+		return;
+	uart_port_start_tx(port);
+}
+
 static void uart_start(struct tty_struct *tty)
 {
 	struct uart_state *state = tty->driver_data;
@@ -179,7 +229,8 @@ static void uart_start(struct tty_struct *tty)
 	unsigned long flags;
 
 	port = uart_port_ref_lock(state, &flags);
-	__uart_start(state);
+	if (port)
+		__uart_start(state);
 	uart_port_unlock_deref(port, flags);
 }
 
@@ -286,7 +337,7 @@ static bool uart_change_line_settings(struct tty_struct *tty, struct uart_state
 		if (!old_hw_stopped)
 			uport->ops->stop_tx(uport);
 		else
-			__uart_start(state);
+			uart_restart_tx(state, true);
 	}
 	return true;
 }
@@ -338,6 +389,8 @@ static void uart_free_xmit_buf(struct tty_port *port)
 	 * can end up in printk() recursion.
 	 */
 	uport = uart_port_ref_lock(state, &flags);
+	if (uport)
+		uport->x_char = 0;
 	xmit_buf = port->xmit_buf;
 	port->xmit_buf = NULL;
 	INIT_KFIFO(port->xmit_fifo);
@@ -346,23 +399,15 @@ static void uart_free_xmit_buf(struct tty_port *port)
 	kfree(xmit_buf);
 }
 
-/*
- * Startup the port.  This will be called once per open.  All calls
- * will be serialised by the per-port mutex.
- */
-static int uart_port_startup(struct tty_struct *tty, struct uart_state *state,
-			     bool init_hw)
+static int __uart_port_startup(struct tty_struct *tty, struct uart_state *state,
+			       struct uart_port *uport, bool init_hw)
 {
-	struct uart_port *uport = uart_port_check(state);
 	int retval;
 
-	if (uport->type == PORT_UNKNOWN)
-		return 1;
-
-	/*
-	 * Make sure the device is in D0 state.
-	 */
-	uart_change_pm(state, UART_PM_STATE_ON);
+	/* Keep the device active from startup through the initial line setup. */
+	CLASS(uart_mctrl_pm, dev)(uport);
+	if (IS_ERR(dev))
+		return PTR_ERR(dev);
 
 	retval = uart_alloc_xmit_buf(&state->port);
 	if (retval)
@@ -389,19 +434,47 @@ static int uart_port_startup(struct tty_struct *tty, struct uart_state *state,
 		 */
 		if (init_hw && C_BAUD(tty))
 			uart_port_dtr_rts(uport, true);
+		return 0;
 	}
 
+	/* A failed activation never reaches the normal shutdown callback. */
+	uart_free_xmit_buf(&state->port);
+
 	/*
 	 * This is to allow setserial on this port. People may want to set
 	 * port/irq/type and then reconfigure the port properly if it failed
 	 * now.
 	 */
-	if (retval && capable(CAP_SYS_ADMIN))
+	if (capable(CAP_SYS_ADMIN))
 		return 1;
 
 	return retval;
 }
 
+/*
+ * Startup the port.  This will be called once per open.  All calls
+ * will be serialised by the per-port mutex.
+ */
+static int uart_port_startup(struct tty_struct *tty, struct uart_state *state,
+			     bool init_hw)
+{
+	struct uart_port *uport = uart_port_check(state);
+	int retval;
+
+	if (uport->type == PORT_UNKNOWN)
+		return 1;
+
+	/*
+	 * Make sure the device is in D0 state.
+	 */
+	uart_change_pm(state, UART_PM_STATE_ON);
+
+	retval = __uart_port_startup(tty, state, uport, init_hw);
+	if (retval && !uart_console_registered(uport))
+		uart_change_pm(state, UART_PM_STATE_OFF);
+	return retval;
+}
+
 static int uart_startup(struct tty_struct *tty, struct uart_state *state,
 			bool init_hw)
 {
@@ -412,9 +485,18 @@ static int uart_startup(struct tty_struct *tty, struct uart_state *state,
 	if (tty_port_initialized(port))
 		goto out_base_port_startup;
 
+	/* RX can request XOFF before ->startup() returns. */
+	uport = uart_port_check(state);
+	if (!uport)
+		return -EIO;
+	scoped_guard(uart_port_lock_irqsave, uport)
+		state->xmit_starting = true;
 	retval = uart_port_startup(tty, state, init_hw);
 	if (retval) {
 		set_bit(TTY_IO_ERROR, &tty->flags);
+		guard(uart_port_lock_irqsave)(uport);
+		state->xmit_starting = false;
+		uport->x_char = 0;
 		return retval;
 	}
 
@@ -424,6 +506,12 @@ static int uart_startup(struct tty_struct *tty, struct uart_state *state,
 		return -EIO;
 
 	serial_base_port_startup(uport);
+	scoped_guard(uart_port_lock_irq, uport) {
+		state->xmit_starting = false;
+		clear_bit(TTY_IO_ERROR, &tty->flags);
+		uart_xmit_enable(uport);
+		uart_restart_tx(state, false);
+	}
 
 	return 0;
 }
@@ -446,8 +534,13 @@ static void uart_shutdown(struct tty_struct *tty, struct uart_state *state)
 	if (tty)
 		set_bit(TTY_IO_ERROR, &tty->flags);
 
-	if (uport)
+	if (uport) {
+		scoped_guard(uart_port_lock_irq, uport) {
+			state->xmit_draining = state->xmit_ready;
+			WRITE_ONCE(state->xmit_ready, false);
+		}
 		serial_base_port_shutdown(uport);
+	}
 
 	if (tty_port_initialized(port)) {
 		tty_port_set_initialized(port, false);
@@ -469,6 +562,11 @@ static void uart_shutdown(struct tty_struct *tty, struct uart_state *state)
 		uart_port_shutdown(port);
 	}
 
+	if (uport) {
+		guard(uart_port_lock_irq)(uport);
+		state->xmit_draining = false;
+	}
+
 	/*
 	 * It's possible for shutdown to be called after suspend if we get
 	 * a DCD drop (hangup) at just the right time.  Clear suspended bit so
@@ -654,12 +752,7 @@ static int uart_put_char(struct tty_struct *tty, u8 c)
 	int ret = 0;
 
 	port = uart_port_ref_lock(state, &flags);
-	if (!state->port.xmit_buf) {
-		uart_port_unlock_deref(port, flags);
-		return 0;
-	}
-
-	if (port)
+	if (port && state->port.xmit_buf && uart_xmit_writable(state))
 		ret = kfifo_put(&state->port.xmit_fifo, c);
 	uart_port_unlock_deref(port, flags);
 	return ret;
@@ -685,12 +778,12 @@ static ssize_t uart_write(struct tty_struct *tty, const u8 *buf, size_t count)
 		return -EL3HLT;
 
 	port = uart_port_ref_lock(state, &flags);
-	if (!state->port.xmit_buf) {
+	if (!port || !state->port.xmit_buf) {
 		uart_port_unlock_deref(port, flags);
 		return 0;
 	}
 
-	if (port)
+	if (uart_xmit_writable(state))
 		ret = kfifo_in(&state->port.xmit_fifo, buf, count);
 
 	__uart_start(state);
@@ -706,7 +799,7 @@ static unsigned int uart_write_room(struct tty_struct *tty)
 	unsigned int ret;
 
 	port = uart_port_ref_lock(state, &flags);
-	if (!state->port.xmit_buf)
+	if (!port || !state->port.xmit_buf || !uart_xmit_writable(state))
 		ret = 0;
 	else
 		ret = kfifo_avail(&state->port.xmit_fifo);
@@ -746,7 +839,8 @@ static void uart_flush_buffer(struct tty_struct *tty)
 	if (!port)
 		return;
 	kfifo_reset(&state->port.xmit_fifo);
-	if (port->ops->flush_buffer)
+	/* Stop new TX before shutdown, but still invalidate outstanding DMA. */
+	if ((state->xmit_ready || state->xmit_draining) && port->ops->flush_buffer)
 		port->ops->flush_buffer(port);
 	uart_port_unlock_deref(port, flags);
 	tty_port_tty_wakeup(&state->port);
@@ -783,10 +877,14 @@ static void uart_send_xchar(struct tty_struct *tty, u8 ch)
 		port->ops->send_xchar(port, ch);
 	else {
 		guard(uart_port_lock_irqsave)(port);
-		port->x_char = ch;
-		/* It goes out even if the transmission is stopped */
-		if (ch && !(port->flags & UPF_DEAD))
-			uart_port_start_tx(port);
+		/* A failed restart must not leave a character for the next open. */
+		if ((state->xmit_starting || (uart_xmit_writable(state) && !tty_io_error(tty))) &&
+		    !test_bit(TTY_HUPPING, &tty->flags)) {
+			port->x_char = ch;
+			/* It goes out even if the transmission is stopped */
+			if (ch && !(port->flags & UPF_DEAD))
+				uart_port_start_tx(port);
+		}
 	}
 	uart_port_deref(port);
 }
@@ -1931,11 +2029,16 @@ static void uart_tty_port_shutdown(struct tty_port *port)
 	if (WARN(!uport, "detached port still initialized!\n"))
 		return;
 
-	scoped_guard(uart_port_lock_irq, uport)
+	scoped_guard(uart_port_lock_irq, uport) {
+		state->xmit_draining = state->xmit_ready;
+		WRITE_ONCE(state->xmit_ready, false);
 		uport->ops->stop_rx(uport);
+	}
 
 	serial_base_port_shutdown(uport);
 	uart_port_shutdown(port);
+	scoped_guard(uart_port_lock_irq, uport)
+		state->xmit_draining = false;
 
 	/*
 	 * It's possible for shutdown to be called after suspend if we get
@@ -2659,9 +2762,11 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 		unsigned int mctrl;
 
 		tty_port_set_suspended(port, true);
-		tty_port_set_initialized(port, false);
 
 		scoped_guard(uart_port_lock_irq, uport) {
+			state->xmit_draining = state->xmit_ready;
+			WRITE_ONCE(state->xmit_ready, false);
+			tty_port_set_initialized(port, false);
 			ops->stop_tx(uport);
 			if (!(uport->rs485.flags & SER_RS485_ENABLED))
 				ops->set_mctrl(uport, 0);
@@ -2681,6 +2786,8 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 				uport->name);
 
 		ops->shutdown(uport);
+		scoped_guard(uart_port_lock_irq, uport)
+			state->xmit_draining = false;
 		uport->mctrl = mctrl;
 	}
 
@@ -2768,8 +2875,9 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 					if (!(uport->rs485.flags & SER_RS485_ENABLED))
 						ops->set_mctrl(uport, uport->mctrl);
 					ops->start_tx(uport);
+					tty_port_set_initialized(port, true);
+					uart_xmit_enable(uport);
 				}
-				tty_port_set_initialized(port, true);
 			} else {
 				/*
 				 * Failed to resume - maybe hardware went away?
@@ -3867,7 +3975,7 @@ void uart_handle_cts_change(struct uart_port *uport, bool active)
 		if (uport->hw_stopped) {
 			if (active) {
 				uport->hw_stopped = false;
-				uport->ops->start_tx(uport);
+				uart_restart_tx(uport->state, true);
 				uart_write_wakeup(uport);
 			}
 		} else {
diff --git a/drivers/tty/serial/serial_port.c b/drivers/tty/serial/serial_port.c
index a78862536cc1..36ce49136b6c 100644
--- a/drivers/tty/serial/serial_port.c
+++ b/drivers/tty/serial/serial_port.c
@@ -23,8 +23,10 @@
 /* Only considers pending TX for now. Caller must take care of locking */
 static int __serial_port_busy(struct uart_port *port)
 {
+	if (!uart_xmit_can_start(port))
+		return 0;
 	return port->x_char || (!uart_tx_stopped(port) &&
-		!kfifo_is_empty(&port->state->port.xmit_fifo));
+		(port->port_dev->tx_restart || !kfifo_is_empty(&port->state->port.xmit_fifo)));
 }
 
 static int serial_port_runtime_resume(struct device *dev)
@@ -40,10 +42,14 @@ static int serial_port_runtime_resume(struct device *dev)
 
 	/* Flush any pending TX for the port */
 	uart_port_lock_irqsave(port, &flags);
+	/* Cover the interval before the PM core publishes RPM_ACTIVE. */
+	port_dev->tx_pm_ready = true;
 	if (!port_dev->tx_enabled)
 		goto unlock;
-	if (__serial_port_busy(port))
+	if (__serial_port_busy(port)) {
+		port_dev->tx_restart = false;
 		port->ops->start_tx(port);
+	}
 
 unlock:
 	uart_port_unlock_irqrestore(port, flags);
@@ -64,22 +70,14 @@ static int serial_port_runtime_suspend(struct device *dev)
 	if (port->flags & UPF_DEAD)
 		return 0;
 
-	/*
-	 * Nothing to do on pm_runtime_force_suspend(), see
-	 * DEFINE_RUNTIME_DEV_PM_OPS.
-	 */
-	if (!pm_runtime_enabled(dev))
-		return 0;
-
 	uart_port_lock_irqsave(port, &flags);
-	if (!port_dev->tx_enabled) {
-		uart_port_unlock_irqrestore(port, flags);
-		return 0;
-	}
-
-	busy = __serial_port_busy(port);
-	if (busy)
+	/* Do not restart TX during pm_runtime_force_suspend(). */
+	busy = pm_runtime_enabled(dev) && port_dev->tx_enabled && __serial_port_busy(port);
+	port_dev->tx_pm_ready = busy;
+	if (busy) {
+		port_dev->tx_restart = false;
 		port->ops->start_tx(port);
+	}
 	uart_port_unlock_irqrestore(port, flags);
 
 	if (busy)
@@ -96,6 +94,8 @@ static void serial_base_port_set_tx(struct uart_port *port,
 
 	uart_port_lock_irqsave(port, &flags);
 	port_dev->tx_enabled = enabled;
+	if (!enabled)
+		port_dev->tx_restart = false;
 	uart_port_unlock_irqrestore(port, flags);
 }
 
@@ -113,9 +113,46 @@ void serial_base_port_shutdown(struct uart_port *port)
 	serial_base_port_set_tx(port, port_dev, false);
 }
 
-static DEFINE_RUNTIME_DEV_PM_OPS(serial_port_pm,
-				 serial_port_runtime_suspend,
-				 serial_port_runtime_resume, NULL);
+static int serial_port_system_resume(struct device *dev)
+{
+	struct serial_port_device *port_dev = to_serial_base_port_device(dev);
+	struct uart_port *port = port_dev->port;
+	unsigned long flags;
+	bool restart;
+	int ret;
+
+	ret = pm_runtime_force_resume(dev);
+	if (ret)
+		return ret;
+
+	/* force_resume() may leave a previously idle child runtime-suspended. */
+	uart_port_lock_irqsave(port, &flags);
+	restart = !(port->flags & UPF_DEAD) && port_dev->tx_enabled &&
+		  port_dev->tx_restart;
+	uart_port_unlock_irqrestore(port, flags);
+	if (!restart)
+		return 0;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		return ret;
+	/* A request after the force-resume callback can find PM still disabled. */
+	scoped_guard(uart_port_lock_irqsave, port) {
+		if (port_dev->tx_restart && port_dev->tx_enabled &&
+		    !(port->flags & UPF_DEAD) && __serial_port_busy(port)) {
+			port_dev->tx_restart = false;
+			port->ops->start_tx(port);
+		}
+	}
+	pm_runtime_put_autosuspend(dev);
+
+	return 0;
+}
+
+static _DEFINE_DEV_PM_OPS(serial_port_pm, pm_runtime_force_suspend,
+			  serial_port_system_resume,
+			  serial_port_runtime_suspend,
+			  serial_port_runtime_resume, NULL);
 
 static int serial_port_probe(struct device *dev)
 {
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 078b3aa9141a..a4b6d66ca581 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -109,6 +109,11 @@ struct gpio_desc;
  *	Interrupts: locally disabled.
  *	This call must not sleep
  *
+ * @tx_restart_needed: Optional test for output held by the driver when
+ *	the core transmit FIFO and priority character are empty. Called with
+ *	the port lock held and interrupts disabled, before runtime resume.
+ *	Use cached state only. If omitted, assume a restart is needed.
+ *
  * @throttle: ``void ()(struct uart_port *port)``
  *
  *	Notify the serial driver that input buffers for the line discipline are
@@ -208,8 +213,10 @@ struct gpio_desc;
  *	Flush any write buffers, reset any DMA state and stop any ongoing DMA
  *	transfers.
  *
- *	This will be called whenever the @port->state->xmit circular buffer is
- *	cleared.
+ *	This is called after the transmit FIFO has been cleared, with @port->lock
+ *	still held. Drivers cancelling a transfer asynchronously must provide
+ *	writable storage before returning, without overwriting data that DMA
+ *	can still access.
  *
  *	Locking: @port->lock taken.
  *	Interrupts: locally disabled.
@@ -378,6 +385,7 @@ struct uart_ops {
 	unsigned int	(*get_mctrl)(struct uart_port *);
 	void		(*stop_tx)(struct uart_port *);
 	void		(*start_tx)(struct uart_port *);
+	bool		(*tx_restart_needed)(struct uart_port *port);
 	void		(*throttle)(struct uart_port *);
 	void		(*unthrottle)(struct uart_port *);
 	void		(*send_xchar)(struct uart_port *, char ch);
@@ -844,6 +852,10 @@ enum uart_pm_state {
  */
 struct uart_state {
 	struct tty_port		port;
+	/* TX readiness; protected by the UART port lock. */
+	bool			xmit_starting;
+	bool			xmit_ready;
+	bool			xmit_draining;
 
 	enum uart_pm_state	pm_state;
 
@@ -920,6 +932,24 @@ struct uart_driver {
 
 void uart_write_wakeup(struct uart_port *port);
 
+/**
+ * uart_write_wakeup_if_needed - notify writers when queued output is low
+ * @port: port to be processed
+ *
+ * Keep one-shot write-wakeup notifications pending until fewer than
+ * %WAKEUP_CHARS remain in the transmit FIFO. This also applies to output
+ * retained across suspend and resume.
+ *
+ * Context: @port->lock held.
+ */
+static inline void uart_write_wakeup_if_needed(struct uart_port *port)
+{
+	lockdep_assert_held_once(&port->lock);
+	if (kfifo_len(&port->state->port.xmit_fifo) < WAKEUP_CHARS)
+		uart_write_wakeup(port);
+}
+
+
 /**
  * enum UART_TX_FLAGS -- flags for uart_port_tx_flags()
  *

-- 
2.53.0

