Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996744;
	b=D3MBFg21UF4qX2TVfVz8J0C9j6b2m6xNe12uMTtmEJt0mdukwEe2Gbc2KT3PJLG6gnbj
	 VVLdBUA/xlXHuChFpDPZEi0YOvU/tWUSICRLMzrzMlEHY2OZnbVzXrS/uyqvlW6qmbilk
	 KqhBErgI5+GmtKo+IgEi5tiX0uUrl5BTZLzc18JO+7gaEJSvslvW/ZHoYOuagTJ4y0w29
	 jbcDPEpwZlQ+xshnP2zUSX/cInGfhdmEBUi/1yzOEdYVjasUbiLRw9RZm0/aGXtEu2yvl
	 Fk5sPrVhu+lXYBGadTL9EdesZ5JjuF3ChDKeoSl5RU2Bncqew0XdriWpL70IliE8rrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=pQoEqyyy8IyJ68566Nt0iLaJgxYvwnZCyXdNWZV0E30=;
	b=AhhWCfp5ZIVSDpn7weQ2knfGVC04Y3zhZF4H7mnGRAc8ICOPnVrece803iOT2mJecsl+
	 hR4U36UgMFotAcl0AW36KJNG77h9SKN9ay7EKZ7J0CmMbKkz/VfgrauMrPii5BmbOfMx2
	 QD56hA9zvaig0id8PANteKuUBQD5AOStng9jakRmP+nb6rdgzxr72dsUrbupUux/SnZXL
	 uEDpGpkJ48wvb2lHpTQZ4EV9zzqi/QhtdoeKVt7gMwKqu1SXez1w/60WB3OX9GU8UOTm8
	 JYl6OzJyFm93ced5qasmd2tq9IgwXMAOXRctcMCRIg+kerwLwHIEszwwx/E4rdTMMyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Avv4WYiR;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B983960A6F46
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B983960A6F46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Avv4WYiR
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8650c6922d4so655404a34.1
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996743; x=1798601543; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQoEqyyy8IyJ68566Nt0iLaJgxYvwnZCyXdNWZV0E30=;
        b=Avv4WYiR+A0uY/lf2ONejGvPNbW5D5KsjHCqTq4d0Gwa+9rXA4Y0DiHvciM6JyFoUl
         57fKeLic3NU2EOg2va9FqANZJkxO5OmDifsHsdYceVKxve7wXU7q0qMejuEyqEF7FQ/O
         jNHhsg9r7PsV9eyvdCE1KBIEFmPwX3aQVehmnmivKBJCaL669vaj3zA8hr2sTKRbhM9K
         82kTRsxFoYEGKhnHbetyG2MKu+pM2a7QDN1PynAGRbUR1vuEgPyvpodhi9t8CIs+jCYl
         acVFXTGGykQrJO3tIK2FGde6tLUHktyhQ8PL5G7YzQEc5unJpAZEqK4SdBLR39vYC7US
         6kkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996743; x=1798601543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pQoEqyyy8IyJ68566Nt0iLaJgxYvwnZCyXdNWZV0E30=;
        b=xA21A7WB1ROJZ59QyJuY6zDCgxBcMaY2GGUDWSCv7/RA+yOgkJJ6M5GwjvOUZJAeGH
         LBIUrvCxMi7UNTKqnEmCCVmaeQ3GjU1mBjGRXzG3ZvfOBTcLoIJcD6EQy+tNCRhcwYv+
         qe/qFepD7fTsLuvo1ASRaI1kEOnXWxJ3fmtCt0U2EdCuIpoarEVl1w1zwAvDgyVYcQIs
         lsDxeoX9osDNXbEHbNdyd8Uur3Iu0+IrZQsazDcVJaUA3ku6fTaEgAoxlJEcbKYwntxe
         LIlE3weXtfgoIbT4StbXtvzda9GJJ5bQ5pkPkS52u9QirlUTpokgnsg2SyvR4XWOYF0/
         3RpA==
X-Gm-Message-State: AB4q+uGmhhNjb+KZnqu14cWpGOpMcAocGsRgfzOv/yiIIXXutGQYHgVW
	24XuqyDjTjwgGrbdO/hTZKye4vxFFvo1eR9BZZCu4L+9/lUeF+uhMjwm
X-Gm-Gg: AZFdTZeJEHC+iB1b0kfpn/pBmOrVgYgGngbAbubgKU9kFnQpFwCqhvS7QziHELqfb0v
	6j+Z+QI+RpvF7ocURouaqirItuzPWlQVyZ0+tQdIFSqjLoeCSjboZ+ubPyRoo9BCDVkyDnSFxyT
	31/K0IQbcM3GKGntRbQS69FH0AScdRYuOZpsLsjunc92hSPAJLvp0Y0ZQ3xt8y32xRl3CwCFkw1
	e1HHEd0FVzOlXa9FR0lkCV9/a6dF4v3jPfe+S+Rj1V0aRrtpQfqQlekTpG0jxTAWh50CWFvQFRd
	Uuh/IzCy1gofK5phZPQWMf3hasaVCmwJf9iKv6DlzR7U2+kZtkiSordFPCH+I8aVgAKPtiR8W1s
	/iVrJts32ZZ1lKU3XgTFi7mPeljFq/Q0SDdl7b3AIL1QxUahDxd+GglZT1vVpW64ABN5m2DbM+0
	BBIZPOaTlM1Y6FYb0acf07IJnF5W2rNOOc05+ft4gSWLLTIwbZ4cSB3ZKH663/9DDr9uNB2IOli
	I8SI3tPiwc1AeTbVTuHUUszWy3MirVYY/M6zJH3nrbRtRz6sKE1pYWZtH1s0ReY2+KDbqxjePab
	P7DyyoSzpGiNM8MsHlAD9zJkTTILzP6HeGlqkWVlWy/5V5Xn6lZEQZXVJsNd6z8uS1ySqHRmBJ7
	CLauPElRm9HJcUg6emCFtCFXbf+60d05a2Bcdr0WGggx7qZa8KIoZlQPtnRwnLpzCXvtnaNyPfe
	T1zw3HmZDRIxSV1/kSe1wxmxZ9MpnbfQTfuwhsjM9Rhf+vAGX3A1zVUt2q1eDHj85rdWUKLemUD
	ds=
X-Received: by 2002:a05:6830:a14a:10b0:866:8a69:a73c with SMTP id 46e09a7af769-8668a69aa52mr1992469a34.31.1797996742785;
        Tue, 22 Dec 2026 19:32:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:54 -0700
Subject: [PATCH v19 12/26] serial: 8250: separate explicit receiver stops
 from temporary RX masking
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-12-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev

Half-duplex RS-485 transmission, software throttling and overrun
backoff all mask RX interrupts temporarily, whereas stop_rx() and
shutdown stop the receiver explicitly. Conflating these lets RS-485
turnaround or overrun backoff re-enable RX on a stopped or throttled
port, and dropping the TX runtime PM reference before the RS-485 stop
timer fires can suspend the UART before turnaround completes.

Track explicit stops in rx_stopped and temporary masks in rx_throttled
and serial8250_rx_backoff(), draining overrun backoff work on shutdown
and backing off retries on transient runtime PM errors. Keep the TX
runtime PM reference held through the RS-485 post-send stop timer and
update 8250_bcm2835aux, 8250_fsl and 8250_mxpcie to preserve explicit
RX stops across temporary masking.

Fixes: 6d7f677a2afa ("serial: 8250: Rate limit serial port rx interrupts during input overruns")
Cc: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: Ray Jui <ray.jui@broadcom.com>
Cc: Scott Branden <scott.branden@broadcom.com>
Cc: linux-rpi-kernel@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h            | 27 ++++++++++++++++++++
 drivers/tty/serial/8250/8250_bcm2835aux.c |  6 +++--
 drivers/tty/serial/8250/8250_core.c       | 42 +++++++++++++++++++++++--------
 drivers/tty/serial/8250/8250_fsl.c        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c     |  6 +++--
 drivers/tty/serial/8250/8250_omap.c       |  7 +++---
 drivers/tty/serial/8250/8250_port.c       | 35 ++++++++++++++++++++------
 include/linux/serial_8250.h               |  3 +++
 8 files changed, 102 insertions(+), 26 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index cbd793e4c41b..b24da2dae5b6 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -215,6 +215,33 @@ void serial8250_console_tty_busy(struct uart_8250_port *up, bool busy);
 DEFINE_GUARD(serial8250_rpm, struct uart_8250_port *,
 	     serial8250_rpm_get(_T), serial8250_rpm_put(_T));
 
+/* Throttle, overrun backoff and half duplex only mask RX temporarily. */
+static inline bool serial8250_rx_backoff(struct uart_8250_port *up)
+{
+	return up->overrun_backoff_time_ms && delayed_work_pending(&up->overrun_backoff);
+}
+
+static inline bool serial8250_rx_masked(struct uart_8250_port *up)
+{
+	return up->rx_stopped || up->rx_throttled || serial8250_rx_backoff(up);
+}
+
+static inline bool serial8250_rx_blocked(struct uart_8250_port *up)
+{
+	return serial8250_rx_masked(up) ||
+	       (up->dma && up->dma->shutting_down) ||
+	       (up->em485 && !up->em485->tx_stopped &&
+		!(up->port.rs485.flags & SER_RS485_RX_DURING_TX));
+}
+
+static inline void serial8250_mask_rx(struct uart_8250_port *up)
+{
+	lockdep_assert_held_once(&up->port.lock);
+
+	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
+	serial_out(up, UART_IER, up->ier);
+}
+
 static inline u32 serial_dl_read(struct uart_8250_port *up)
 {
 	return up->dl_read(up);
diff --git a/drivers/tty/serial/8250/8250_bcm2835aux.c b/drivers/tty/serial/8250/8250_bcm2835aux.c
index 8624c46ade64..9bacbfcb2d55 100644
--- a/drivers/tty/serial/8250/8250_bcm2835aux.c
+++ b/drivers/tty/serial/8250/8250_bcm2835aux.c
@@ -91,6 +91,8 @@ static void bcm2835aux_enable_rx_irq(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 
+	if (serial8250_rx_blocked(up))
+		return;
 	up->ier |= UART_IER_RLSI | UART_IER_RDI;
 	serial_out(up, UART_IER, up->ier);
 }
@@ -113,7 +115,7 @@ static void bcm2835aux_set_autoflow(struct uart_port *port, tcflag_t cflag,
 		/* Restore the throttle state lost in startup/resume/rs485 paths */
 		if (bcm2835aux_tty_throttled(port)) {
 			/* let the FIFO fill up and de-assert RTS in hardware */
-			port->ops->stop_rx(port);
+			serial8250_mask_rx(up_to_u8250p(port));
 			/* reclaim an RTS lowered by software flow control */
 			if ((cflag & CBAUD) != B0)
 				port->mctrl |= TIOCM_RTS;
@@ -162,7 +164,7 @@ static void bcm2835aux_throttle(struct uart_port *port)
 {
 	guard(uart_port_lock_irqsave)(port);
 
-	port->ops->stop_rx(port);
+	serial8250_mask_rx(up_to_u8250p(port));
 }
 
 static void bcm2835aux_unthrottle(struct uart_port *port)
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 38835378d525..e7e9a585dea6 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -849,9 +849,25 @@ static void serial_8250_overrun_backoff_work(struct work_struct *work)
 {
 	struct uart_8250_port *up = container_of(to_delayed_work(work), struct uart_8250_port,
 						 overrun_backoff);
+	int err;
 
+	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(up->port.dev, pm);
 	guard(uart_port_lock_irqsave)(&up->port);
+	if ((up->port.flags & UPF_DEAD) || !up->port.state || serial8250_rx_blocked(up))
+		return;
 	up->ier |= UART_IER_RLSI | UART_IER_RDI;
+	err = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (err == -EAGAIN || err == -EBUSY || err == -EACCES) {
+		/* A failed parent resume can keep returning -EBUSY. */
+		unsigned int delay = up->overrun_retry_ms ?: 100;
+
+		up->overrun_retry_ms = min(delay * 2, 10000U);
+		mod_delayed_work(system_wq, &up->overrun_backoff, msecs_to_jiffies(delay));
+		return;
+	}
+	up->overrun_retry_ms = 0;
+	if (err)
+		return;
 	serial_out(up, UART_IER, up->ier);
 }
 
@@ -862,6 +878,7 @@ static void serial8250_reset_slot(struct uart_8250_port *uart)
 	uart->capabilities = 0;
 	uart->bugs = 0;
 	uart->overrun_backoff_time_ms = 0;
+	uart->overrun_retry_ms = 0;
 	uart->lsr_save_mask = LSR_SAVE_FLAGS;
 	uart->port.membase = NULL;
 	uart->port.mapbase = 0;
@@ -875,6 +892,8 @@ static void serial8250_reset_slot(struct uart_8250_port *uart)
 	uart->rpm_tx_active = 0;
 	uart->console_suspending = false;
 	uart->tx_shutdown = false;
+	uart->rx_throttled = false;
+	uart->rx_stopped = true;
 	uart->port.console_pm_off = false;
 	uart->port.serial_in = NULL;
 	uart->port.serial_out = NULL;
@@ -944,6 +963,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->tx_shutdown	= false;
 	uart->console_suspending = false;
 	uart->port.throttle	= up->port.throttle;
+	uart->rx_throttled	= false;
+	uart->rx_stopped	= true;
 	uart->port.unthrottle	= up->port.unthrottle;
 	uart->port.rs485_config	= up->port.rs485_config;
 	uart->port.rs485_supported = up->port.rs485_supported;
@@ -1023,6 +1044,17 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	if (up->dl_write)
 		uart->dl_write = up->dl_write;
 
+	/* Initialise interrupt backoff work if required */
+	if (up->overrun_backoff_time_ms > 0) {
+		uart->overrun_retry_ms = 0;
+		uart->overrun_backoff_time_ms =
+			up->overrun_backoff_time_ms;
+		INIT_DELAYED_WORK(&uart->overrun_backoff,
+				serial_8250_overrun_backoff_work);
+	} else {
+		uart->overrun_backoff_time_ms = 0;
+	}
+
 	/* Check the type (again)! It might have changed by the port.type assignment above. */
 	if (uart->port.type != PORT_8250_CIR) {
 		if (serial8250_isa_config != NULL)
@@ -1045,16 +1077,6 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	if (!uart->lsr_save_mask)
 		uart->lsr_save_mask = LSR_SAVE_FLAGS;	/* Use default LSR mask */
 
-	/* Initialise interrupt backoff work if required */
-	if (up->overrun_backoff_time_ms > 0) {
-		uart->overrun_backoff_time_ms =
-			up->overrun_backoff_time_ms;
-		INIT_DELAYED_WORK(&uart->overrun_backoff,
-				serial_8250_overrun_backoff_work);
-	} else {
-		uart->overrun_backoff_time_ms = 0;
-	}
-
 	return 0;
 }
 
diff --git a/drivers/tty/serial/8250/8250_fsl.c b/drivers/tty/serial/8250/8250_fsl.c
index 3578d70594ed..b2c261b7941f 100644
--- a/drivers/tty/serial/8250/8250_fsl.c
+++ b/drivers/tty/serial/8250/8250_fsl.c
@@ -74,7 +74,7 @@ int fsl8250_handle_irq(struct uart_port *port)
 
 		up->ier = serial_port_in(port, UART_IER);
 		if (up->ier & (UART_IER_RLSI | UART_IER_RDI)) {
-			port->ops->stop_rx(port);
+			serial8250_mask_rx(up);
 		} else {
 			/* Keep restarting the timer until
 			 * the input overrun subsides.
diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 3b2c3e7b034e..3a31bf33f6d8 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -319,7 +319,7 @@ static void mxpcie8250_throttle(struct uart_port *port)
 {
 	guard(uart_port_lock_irqsave)(port);
 
-	port->ops->stop_rx(port);
+	serial8250_mask_rx(up_to_u8250p(port));
 }
 
 static void mxpcie8250_unthrottle(struct uart_port *port)
@@ -328,8 +328,10 @@ static void mxpcie8250_unthrottle(struct uart_port *port)
 
 	guard(uart_port_lock_irqsave)(port);
 
-	up->ier |= UART_IER_RLSI | UART_IER_RDI;
 	port->read_status_mask |= UART_LSR_DR;
+	if (serial8250_rx_blocked(up))
+		return;
+	up->ier |= UART_IER_RLSI | UART_IER_RDI;
 	serial_out(up, UART_IER, up->ier);
 }
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index b88e0db5718a..0dacc039d2bb 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -694,7 +694,7 @@ static irqreturn_t omap8250_irq(int irq, void *dev_id)
 		uart_port_lock(port);
 		up->ier = serial_port_in(port, UART_IER);
 		if (up->ier & (UART_IER_RLSI | UART_IER_RDI)) {
-			port->ops->stop_rx(port);
+			serial8250_mask_rx(up);
 		} else {
 			/* Keep restarting the timer until
 			 * the input overrun subsides.
@@ -822,11 +822,12 @@ static void omap_8250_shutdown(struct uart_port *port)
 static void omap_8250_throttle(struct uart_port *port)
 {
 	struct omap8250_priv *priv = port->private_data;
+	struct uart_8250_port *up = up_to_u8250p(port);
 
-	guard(serial8250_rpm)(up_to_u8250p(port));
+	guard(serial8250_rpm)(up);
 	guard(uart_port_lock_irqsave)(port);
 
-	port->ops->stop_rx(port);
+	serial8250_mask_rx(up);
 	priv->throttled = true;
 }
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 92df792a2f92..a3fbdaab6025 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1285,8 +1285,8 @@ static void serial8250_stop_rx(struct uart_port *port)
 
 	guard(serial8250_rpm)(up);
 
-	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-	serial_port_out(port, UART_IER, up->ier);
+	up->rx_stopped = true;
+	serial8250_mask_rx(up);
 }
 
 /**
@@ -1306,6 +1306,10 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 		mcr &= ~UART_MCR_RTS;
 	serial8250_out_MCR(p, mcr);
 
+	/* Idle reconfiguration sets RTS only; no TX disabled the receiver. */
+	if (toggle_ier && (!p->em485 || p->em485->tx_stopped))
+		return;
+
 	/*
 	 * Empty the RX FIFO, we are not interested in anything
 	 * received during the half-duplex transmission.
@@ -1325,7 +1329,8 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 			 */
 			lockdep_assert_held_once(&p->port.lock);
 
-			p->ier |= UART_IER_RLSI | UART_IER_RDI;
+			if (!serial8250_rx_masked(p))
+				p->ier |= UART_IER_RLSI | UART_IER_RDI;
 			serial_port_out(&p->port, UART_IER, p->ier);
 		}
 	}
@@ -1352,12 +1357,13 @@ static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t)
 			stop_tx_timer);
 	struct uart_8250_port *p = em485->port;
 
-	guard(serial8250_rpm)(p);
 	guard(uart_port_lock_irqsave)(&p->port);
 
 	if (serial8250_em485_consume_timer(em485, t)) {
+		/* Keep the TX reference through the post-send delay. */
 		p->rs485_stop_tx(p, true);
 		em485->tx_stopped = true;
+		serial8250_rpm_put_tx(p);
 	}
 
 	return HRTIMER_NORESTART;
@@ -1446,7 +1452,8 @@ static inline void __stop_tx(struct uart_8250_port *p)
 		__stop_tx_rs485(p, stop_delay);
 	}
 
-	if (serial8250_clear_THRI(p))
+	if (serial8250_clear_THRI(p) &&
+	    (!em485 || em485->active_timer != &em485->stop_tx_timer))
 		serial8250_rpm_put_tx(p);
 }
 
@@ -1515,7 +1522,7 @@ void serial8250_em485_start_tx(struct uart_8250_port *up, bool toggle_ier)
 	unsigned char mcr = serial8250_in_MCR(up);
 
 	if (!(up->port.rs485.flags & SER_RS485_RX_DURING_TX) && toggle_ier)
-		serial8250_stop_rx(&up->port);
+		serial8250_mask_rx(up);
 
 	if (up->port.rs485.flags & SER_RS485_RTS_ON_SEND)
 		mcr |= UART_MCR_RTS;
@@ -2443,7 +2450,11 @@ int serial8250_do_startup(struct uart_port *port)
 	 * enable until after the FIFOs are enabled; otherwise, an already-
 	 * active sender can swamp the interrupt handler with "too much work".
 	 */
-	up->ier = UART_IER_RLSI | UART_IER_RDI;
+	scoped_guard(uart_port_lock_irqsave, port) {
+		/* Backoff may expire as soon as the RX shadow is published. */
+		up->rx_stopped = false;
+		up->ier = UART_IER_RLSI | UART_IER_RDI;
+	}
 
 	if (port->flags & UPF_FOURPORT) {
 		unsigned int icp;
@@ -2503,6 +2514,7 @@ static int serial8250_startup(struct uart_port *port)
 	if (!ret) {
 		guard(uart_port_lock_irqsave)(port);
 		up->tx_shutdown = false;
+		up->rx_stopped = false;
 	} else {
 		serial8250_console_tty_busy(up, false);
 	}
@@ -2654,8 +2666,10 @@ static void serial8250_shutdown(struct uart_port *port)
 	struct uart_8250_em485 *em485 = up->em485;
 
 	guard(serial8250_rpm)(up);
-	scoped_guard(uart_port_lock_irqsave, port)
+	scoped_guard(uart_port_lock_irqsave, port) {
+		up->rx_stopped = true;
 		serial8250_quiesce_tx(up);
+	}
 
 	if (em485) {
 		/* tx_shutdown freezes active_timer until the final drain. */
@@ -2668,6 +2682,11 @@ static void serial8250_shutdown(struct uart_port *port)
 	else
 		serial8250_do_shutdown(port);
 
+	if (up->overrun_backoff_time_ms) {
+		cancel_delayed_work_sync(&up->overrun_backoff);
+		up->overrun_retry_ms = 0;
+	}
+
 	scoped_guard(uart_port_lock_irqsave, port)
 		serial8250_rpm_put_tx(up);
 	/* Console setup can resume the device only after shutdown is complete. */
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index e0094ffc6155..eb792859a665 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -134,6 +134,8 @@ struct uart_8250_port {
 	unsigned char		cur_iotype;	/* Running I/O type */
 	unsigned int		rpm_tx_active;
 	bool			tx_shutdown;	/* TX stopped across shutdown */
+	bool			rx_throttled;	/* Keep RX off on RS-485 turnaround */
+	bool			rx_stopped;	/* Preserve an explicit stop_rx() request */
 	unsigned char		canary;		/* non-zero during system sleep
 						 *   if no_console_suspend
 						 */
@@ -180,6 +182,7 @@ struct uart_8250_port {
 	/* Serial port overrun backoff */
 	struct delayed_work overrun_backoff;
 	u32 overrun_backoff_time_ms;
+	unsigned int overrun_retry_ms;
 };
 
 static inline struct uart_8250_port *up_to_u8250p(struct uart_port *up)

-- 
2.53.0

