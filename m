Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996743;
	b=NWwHXwlr77ApVUrWm+1y4HGapmmnFqaHMQGpDmtuhxdyD1GLbzyA9KF4TPuhBAHhrphN
	 gFgFQ7BsuAQ36grZd63sXaSMANbrgvoX0ozHdn6XvtqGeJMigz9jqQWJrpmquZ4ikMrGL
	 DR6orEdnQu3LZlhI9u2vI7myJ0cexG8iiWRIk+54q0eH78BkjK9NoEPCajgHGe4Xq5nIu
	 FDSMMQrcvY6Joif/EvWwuLD1/fptXOvwX9HTPhfVsv77CsR5mwtJvu9mbL3r5bXHWkHhL
	 Aw4OdpJvQPNrGEYKE8DFuvjf0F4+XH5vrxJllEx+RQjYbREcLqh0vrvsIMPtYWk7SKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=BraBdJGAadLRvGJq/xk0jtyUCqCoa0hRgdGoHCGewVI=;
	b=2/+Dfu375cpBRk35Sz+HDLp8ahd406aYhec0GxA/EhOLTky14TsZAyWJUHCekLfqBZJs
	 pvpa6lbUQcO52ICghOo0F1L1hdkODczgg0pok4OYsvuZTdBkUZMLIPKqZqCknQCUbZiAI
	 kGX/KkEdhkI8kia/b8DfukPwJopJOi5TtMsz6uegH6FuzvXWga2ucErNHsqmzJJGLTpgo
	 tD4N2PAdfi2cU3dE2tAuHLbh3JjgY4QTS3M/fGOExii4TQy8VOQLtdYvEFAHz7ESry8mK
	 5WL0VELhf3ZRI9+U6RHvftOnYdjm+fwDZ/1e3eG79PqSZO71CHTeIHxVTHioFibDCdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=flpFrOKh;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DE260A5BD1
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13DE260A5BD1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=flpFrOKh
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8633b750a12so852413a34.2
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996741; x=1798601541; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BraBdJGAadLRvGJq/xk0jtyUCqCoa0hRgdGoHCGewVI=;
        b=flpFrOKhF84HH21ANggeJXwq6ZBnhL+Hdk1DwOqJJx//9iuGfMywj+4ocd1xRSFme4
         jeOBiW4PLwg31sMst5D53sLXAZUHQPA+lYVeeKPEDJQzTIaUPLqkuvxP0RFBF69NuNs/
         qpfojfDj2eQnNWJ4h9zABHVFh15b0UxGXJHih2O4iKykwPyVkk90o7wulUicY0lfAnjx
         qM4oHvWSYmhzaVRs3Ogd+0hcozuZYOiZ12u7UerwB27Fo9r0L+C+xrEgEMhbfKpsSj8r
         oxFkhJ96jfe0G9iHBA7uQsTk6BfCvjT41sh7Bj1hyNW1V2F1NSGGsWOuLEOKTFxTqU+2
         aiWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996741; x=1798601541;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BraBdJGAadLRvGJq/xk0jtyUCqCoa0hRgdGoHCGewVI=;
        b=ppXkAqzh15p4BriGR6oC0TWdpAbBiwpNpZUXlul5hWZAeRPjRshk6G/goCS7RPYwrd
         HEtSvvp2Ff2V6PkQ1JDCknUPVcF6Ici9AcdMzkh2OiOowLCzl16FZmH8iI2jKypBwZ0x
         yLsg0B2pzauyeGQ5UBOs+x23ZBzwzG2nqFeMQRxS+ugvefWbZCZdtta0UnWYf0px22MP
         fOhNmL6HyaSWCY6bGAcbaledt/WEs3QNUq6FefDqGhkU0nJwpAFQUBO8tGn8JQMrIqap
         du4hwt7L1tKcodI5Js0Yoa7zQq8EmRThX9ygWWXfkbQWU0Zf5O4QV880B/P8cuj2oGyG
         Jiaw==
X-Gm-Message-State: AB4q+uHqow939dYz/AOlYwJYycefx8dS6VfhrnNyLzNMryBeGhko+76s
	J05zmU0y1n+fCt0Xa+Ia0oDXVmuB9jCzjJ0DsX1aX0u3v5G4fv3eH/CG
X-Gm-Gg: AZFdTZfPMZXqEs7atXkT8j5t0HYpKOaCuOOP4ZAzq/f1/oDdoTFj1bP9ZCf1fmS+OOs
	KFbykBOykyBuH9c5PM0WEzDplxon3m51fxpWhtWxKH9htzDTNcm7zHv6bFnaBpVeoCacNA2Rk5y
	F1wNAKvlEuGauHIg9k4IKaLcIhb0WIOnlT2KDyeXMeiK+bF8mSDGmSSYok31hlbQjvbXiNxD2Rr
	6xv4O3ftPJXbmy0rDkQmAcULrjGNsC3xjmuT8qBbAz/vOUqvVAiT1Z4JD1a7GKr16U3qCp1IvdE
	okRVievymEzNlyCaKskR0Y78yZsc7U/jzsKFMqcngwpproSz1Z0Nl6fIXMEDwdpTJN5Z2TU79e6
	EuvFkwBorUN5FIWkbDuR7ghwzvKS7tDV9rySq9qp8Tbinr70Fp5V46NsCwy73hVzlIkbs4Mn90B
	d4e8a5ImMEIS/a9Ms2yMTPazez6GYNWJDCq9ghT1TrQHb6DdbI+mgJUbca4ZSrZruiFzlUw865L
	SpE0w2a2XF2nSF9m2/DiqpfFfd0hPrI1BybMaO4v/skFbB+AEXGyjERPOysw0edb4g0imfY33im
	voUZDZEg/DT5GJa0JTWzjvNgMGzNc072zhO8L0bI6vulSzE4UmB0q1Lj6ZwoRcZpgF5F5HAXt3c
	RxP85MGY6Qji522Fme8yRa51V7aKUgq6nxVe8Bw3DeTz7UrE5qz0yVuE7TguCsE9PV28s4RFsmo
	bUMult4lQHX/hwJWEIMwCiNm7RqC2NE+1lRhKLLPjkSL2TkWqiBF675tbzpjVyBkufolPFNSZKJ
	1Wsu28C/e3wszWCx4c/qFXn
X-Received: by 2002:a05:6830:719d:b0:866:958b:2da8 with SMTP id 46e09a7af769-866958b2fecmr400326a34.26.1797996741459;
        Tue, 22 Dec 2026 19:32:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:53 -0700
Subject: [PATCH v19 11/26] serial: core: propagate carrier read errors and
 drop TIOCMIWAIT PM ref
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-11-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When runtime resume itself requires the UART port lock, modem status,
line-setting and RS-485 configuration paths cannot resume synchronously
while holding that lock. If carrier detection fails to resume,
tty_port_block_til_ready() currently sees a false carrier and sleeps
indefinitely, and a sleeping resume can overwrite the task state and
miss a concurrent wakeup.

Add UPF_RPM_MCTRL so serial core acquires runtime PM before taking
port.lock for modem status, line-setting and TIOCSRS485 operations,
dropping the reference before TIOCMIWAIT sleeps so an indefinite wait
does not block autosuspend. Add tty_port_operations.carrier_status to
propagate negative read errors to blocking opens and use wait_woken()
so sleeping carrier reads preserve wakeups.

If resume fails before the driver sees a line change, restore the
UART-dependent termios fields but keep line-discipline changes and
HUPCL. For a speed or custom divisor change on an initialized port,
undo the settings changed by uart_set_info() and return -EIO instead
of reporting success without programming the UART.

Also read port->status once in uart_unthrottle() and avoid duplicating
startup in uart_resume_port() when a port is already initialized.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/serial_core.c | 120 +++++++++++++++++++++++++++++++++------
 drivers/tty/tty_port.c           |  33 ++++++++---
 include/linux/serial_core.h      |   2 +
 include/linux/tty_port.h         |   3 +
 4 files changed, 132 insertions(+), 26 deletions(-)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index b0a6c3132103..8f5ee692f995 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -206,8 +206,28 @@ static void uart_port_dtr_rts(struct uart_port *uport, bool active)
 		uart_clear_mctrl(uport, TIOCM_DTR | TIOCM_RTS);
 }
 
+/* Some runtime resume callbacks take port.lock themselves. */
+static struct device *uart_mctrl_get_dev(struct uart_port *port)
+{
+	int ret;
+
+	if (!(port->flags & UPF_RPM_MCTRL))
+		return NULL;
+	ret = pm_runtime_resume_and_get(port->dev);
+	return ret < 0 ? ERR_PTR(ret) : port->dev;
+}
+
+static void uart_mctrl_put_dev(struct device *dev)
+{
+	if (!IS_ERR_OR_NULL(dev))
+		pm_runtime_put_autosuspend(dev);
+}
+
+DEFINE_CLASS(uart_mctrl_pm, struct device *, uart_mctrl_put_dev(_T),
+	     uart_mctrl_get_dev(port), struct uart_port *port);
+
 /* Caller holds port mutex */
-static void uart_change_line_settings(struct tty_struct *tty, struct uart_state *state,
+static bool uart_change_line_settings(struct tty_struct *tty, struct uart_state *state,
 				      const struct ktermios *old_termios)
 {
 	struct uart_port *uport = uart_port_check(state);
@@ -219,9 +239,29 @@ static void uart_change_line_settings(struct tty_struct *tty, struct uart_state
 	 * then we can't set the parameters for this port.
 	 */
 	if (!tty || uport->type == PORT_UNKNOWN)
-		return;
+		return true;
 
 	termios = &tty->termios;
+	CLASS(uart_mctrl_pm, dev)(uport);
+	if (IS_ERR(dev)) {
+		if (old_termios) {
+			/* Keep ldisc settings; restore fields not sent to the UART. */
+			unsigned int iflag_mask = IGNBRK | BRKINT | IGNPAR | PARMRK | INPCK;
+
+			if (uport->flags & UPF_SOFT_FLOW) {
+				iflag_mask |= IXANY | IXON | IXOFF;
+				termios->c_cc[VSTART] = old_termios->c_cc[VSTART];
+				termios->c_cc[VSTOP] = old_termios->c_cc[VSTOP];
+			}
+			termios->c_iflag = (termios->c_iflag & ~iflag_mask) |
+					    (old_termios->c_iflag & iflag_mask);
+			termios->c_cflag = (termios->c_cflag & HUPCL) |
+					    (old_termios->c_cflag & ~HUPCL);
+			termios->c_ispeed = old_termios->c_ispeed;
+			termios->c_ospeed = old_termios->c_ospeed;
+		}
+		return false;
+	}
 	uport->ops->set_termios(uport, termios, old_termios);
 
 	/*
@@ -248,6 +288,7 @@ static void uart_change_line_settings(struct tty_struct *tty, struct uart_state
 		else
 			__uart_start(state);
 	}
+	return true;
 }
 
 static int uart_alloc_xmit_buf(struct tty_port *port)
@@ -784,6 +825,7 @@ static void uart_unthrottle(struct tty_struct *tty)
 	struct uart_state *state = tty->driver_data;
 	upstat_t mask = UPSTAT_SYNC_FIFO;
 	struct uart_port *port;
+	upstat_t status;
 
 	port = uart_port_ref(state);
 	if (!port)
@@ -794,9 +836,11 @@ static void uart_unthrottle(struct tty_struct *tty)
 	if (C_CRTSCTS(tty))
 		mask |= UPSTAT_AUTORTS;
 
-	if (port->status & mask) {
+	/* A single-word snapshot suffices; callbacks take their own lock. */
+	status = READ_ONCE(port->status);
+	if (status & mask) {
 		port->ops->unthrottle(port);
-		mask &= ~port->status;
+		mask &= ~status;
 	}
 
 	if (mask & UPSTAT_AUTORTS)
@@ -962,6 +1006,7 @@ static int uart_set_info(struct tty_struct *tty, struct tty_port *port,
 	struct uart_port *uport = uart_port_check(state);
 	unsigned long new_port;
 	unsigned int old_custom_divisor, close_delay, closing_wait;
+	unsigned int old_uartclk, old_fifosize, old_close_delay, old_closing_wait;
 	bool change_irq, change_port;
 	upf_t old_flags, new_flags;
 	int retval;
@@ -1002,6 +1047,10 @@ static int uart_set_info(struct tty_struct *tty, struct tty_port *port,
 	old_flags = uport->flags;
 	new_flags = (__force upf_t)new_info->flags;
 	old_custom_divisor = uport->custom_divisor;
+	old_uartclk = uport->uartclk;
+	old_fifosize = uport->fifosize;
+	old_close_delay = port->close_delay;
+	old_closing_wait = port->closing_wait;
 
 	if (!(uport->flags & UPF_FIXED_PORT)) {
 		unsigned int uartclk = new_info->baud_base * 16;
@@ -1094,7 +1143,15 @@ static int uart_set_info(struct tty_struct *tty, struct tty_port *port,
 				      current->comm,
 				      tty_name(port->tty));
 			}
-			uart_change_line_settings(tty, state, NULL);
+			if (!uart_change_line_settings(tty, state, NULL)) {
+				uport->flags = old_flags;
+				uport->custom_divisor = old_custom_divisor;
+				uport->uartclk = old_uartclk;
+				uport->fifosize = old_fifosize;
+				port->close_delay = old_close_delay;
+				port->closing_wait = old_closing_wait;
+				return -EIO;
+			}
 		}
 
 		return 0;
@@ -1172,6 +1229,9 @@ static int uart_tiocmget(struct tty_struct *tty)
 	    state->pm_state != UART_PM_STATE_ON)
 		return -EIO;
 
+	CLASS(uart_mctrl_pm, dev)(uport);
+	if (IS_ERR(dev))
+		return PTR_ERR(dev);
 	guard(uart_port_lock_irq)(uport);
 
 	return uport->mctrl | uport->ops->get_mctrl(uport);
@@ -1190,6 +1250,9 @@ uart_tiocmset(struct tty_struct *tty, unsigned int set, unsigned int clear)
 	if (!uport || tty_io_error(tty))
 		return -EIO;
 
+	CLASS(uart_mctrl_pm, dev)(uport);
+	if (IS_ERR(dev))
+		return PTR_ERR(dev);
 	uart_update_mctrl(uport, set, clear);
 
 	return 0;
@@ -1279,6 +1342,19 @@ static void uart_enable_ms(struct uart_port *uport)
 		uport->ops->enable_ms(uport);
 }
 
+static int uart_read_mctrl(struct uart_port *port, bool enable_ms)
+{
+	CLASS(uart_mctrl_pm, dev)(port);
+
+	if (IS_ERR(dev))
+		return PTR_ERR(dev);
+
+	guard(uart_port_lock_irqsave)(port);
+	if (enable_ms)
+		uart_enable_ms(port);
+	return port->ops->get_mctrl(port);
+}
+
 /*
  * Wait for any of the 4 modem inputs (DCD,RI,DSR,CTS) to change
  * - mask passed in arg for lines of interest
@@ -1292,6 +1368,7 @@ static int uart_wait_modem_status(struct tty_struct *tty, struct uart_state *sta
 {
 	struct uart_port *uport;
 	struct tty_port *port = &state->port;
+	struct device *pm_dev;
 	DECLARE_WAITQUEUE(wait, current);
 	struct uart_icount cprev, cnow;
 	int ret;
@@ -1309,11 +1386,18 @@ static int uart_wait_modem_status(struct tty_struct *tty, struct uart_state *sta
 		ret = -EIO;
 		goto out_deref;
 	}
+	pm_dev = uart_mctrl_get_dev(uport);
+	if (IS_ERR(pm_dev)) {
+		mutex_unlock(&port->mutex);
+		ret = PTR_ERR(pm_dev);
+		goto out_deref;
+	}
 
 	uart_port_lock_irq(uport);
 	memcpy(&cprev, &uport->icount, sizeof(struct uart_icount));
 	uart_enable_ms(uport);
 	uart_port_unlock_irq(uport);
+	uart_mctrl_put_dev(pm_dev);
 
 	mutex_unlock(&port->mutex);
 
@@ -1573,6 +1657,11 @@ static int uart_set_rs485_config(struct tty_struct *tty, struct uart_port *port,
 	if (ret)
 		return ret;
 	uart_sanitize_serial_rs485(port, &rs485);
+
+	CLASS(uart_mctrl_pm, dev)(port);
+	if (IS_ERR(dev))
+		return PTR_ERR(dev);
+
 	uart_set_rs485_termination(port, &rs485);
 	uart_set_rs485_rx_during_tx(port, &rs485);
 
@@ -2021,14 +2110,13 @@ static void uart_port_shutdown(struct tty_port *port)
 	}
 }
 
-static bool uart_carrier_raised(struct tty_port *port)
+static int uart_carrier_status(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport;
-	unsigned long flags;
 	int mctrl;
 
-	uport = uart_port_ref_lock(state, &flags);
+	uport = uart_port_ref(state);
 	/*
 	 * Should never observe uport == NULL since checks for hangup should
 	 * abort the tty_port_block_til_ready() loop before checking for carrier
@@ -2037,11 +2125,10 @@ static bool uart_carrier_raised(struct tty_port *port)
 	 */
 	if (WARN_ON(!uport))
 		return true;
-	uart_enable_ms(uport);
-	mctrl = uport->ops->get_mctrl(uport);
-	uart_port_unlock_deref(uport, flags);
+	mctrl = uart_read_mctrl(uport, true);
+	uart_port_deref(uport);
 
-	return mctrl & TIOCM_CAR;
+	return mctrl < 0 ? mctrl : !!(mctrl & TIOCM_CAR);
 }
 
 static void uart_dtr_rts(struct tty_port *port, bool active)
@@ -2179,8 +2266,7 @@ static void uart_line_info(struct seq_file *m, struct uart_state *state)
 		pm_state = state->pm_state;
 		if (pm_state != UART_PM_STATE_ON)
 			uart_change_pm(state, UART_PM_STATE_ON);
-		scoped_guard(uart_port_lock_irq, uport)
-			status = uport->ops->get_mctrl(uport);
+		status = max(uart_read_mctrl(uport, false), 0);
 		if (pm_state != UART_PM_STATE_ON)
 			uart_change_pm(state, pm_state);
 
@@ -2661,7 +2747,7 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 			console_resume(uport->cons);
 	}
 
-	if (tty_port_suspended(port)) {
+	if (tty_port_suspended(port) && !tty_port_initialized(port)) {
 		const struct uart_ops *ops = uport->ops;
 		int ret;
 
@@ -2694,8 +2780,8 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 			}
 		}
 
-		tty_port_set_suspended(port, false);
 	}
+	tty_port_set_suspended(port, false);
 
 	return 0;
 }
@@ -2960,7 +3046,7 @@ static const struct tty_operations uart_ops = {
 };
 
 static const struct tty_port_operations uart_port_ops = {
-	.carrier_raised = uart_carrier_raised,
+	.carrier_status = uart_carrier_status,
 	.dtr_rts	= uart_dtr_rts,
 	.activate	= uart_port_activate,
 	.shutdown	= uart_tty_port_shutdown,
diff --git a/drivers/tty/tty_port.c b/drivers/tty/tty_port.c
index 4ca4796d1309..6a3da5355318 100644
--- a/drivers/tty/tty_port.c
+++ b/drivers/tty/tty_port.c
@@ -455,6 +455,13 @@ void tty_port_tty_wakeup(struct tty_port *port)
 }
 EXPORT_SYMBOL_GPL(tty_port_tty_wakeup);
 
+static int tty_port_carrier_status(struct tty_port *port)
+{
+	if (port->ops->carrier_status)
+		return port->ops->carrier_status(port);
+	return !port->ops->carrier_raised || port->ops->carrier_raised(port);
+}
+
 /**
  * tty_port_carrier_raised	-	carrier raised check
  * @port: tty port
@@ -465,9 +472,7 @@ EXPORT_SYMBOL_GPL(tty_port_tty_wakeup);
  */
 bool tty_port_carrier_raised(struct tty_port *port)
 {
-	if (port->ops->carrier_raised == NULL)
-		return true;
-	return port->ops->carrier_raised(port);
+	return tty_port_carrier_status(port) > 0;
 }
 EXPORT_SYMBOL(tty_port_carrier_raised);
 
@@ -516,7 +521,7 @@ EXPORT_SYMBOL(tty_port_lower_dtr_rts);
  *	- signals
  *	- port flags and counts
  *
- * The passed @port must implement the @port->ops->carrier_raised method if it
+ * The passed @port must implement carrier_raised or carrier_status if it
  * can do carrier detect and the @port->ops->dtr_rts method if it supports
  * software management of these lines. Note that the dtr/rts raise is done each
  * iteration as a hangup may have previously dropped them while we wait.
@@ -530,7 +535,7 @@ int tty_port_block_til_ready(struct tty_port *port,
 				struct tty_struct *tty, struct file *filp)
 {
 	int do_clocal = 0, retval;
-	DEFINE_WAIT(wait);
+	DEFINE_WAIT_FUNC(wait, woken_wake_function);
 
 	/* if non-blocking mode is set we can pass directly to open unless
 	 * the port has just hung up or is in another error state.
@@ -563,12 +568,16 @@ int tty_port_block_til_ready(struct tty_port *port,
 		port->blocked_open++;
 	}
 
+	/*
+	 * Carrier detection can sleep while resuming the device. Remember
+	 * wakeups across that check without changing the task state yet.
+	 */
+	add_wait_queue(&port->open_wait, &wait);
 	while (1) {
 		/* Indicate we are open */
 		if (C_BAUD(tty) && tty_port_initialized(port))
 			tty_port_raise_dtr_rts(port);
 
-		prepare_to_wait(&port->open_wait, &wait, TASK_INTERRUPTIBLE);
 		/* Check for a hangup or uninitialised port.
 		 * Return accordingly.
 		 */
@@ -585,17 +594,23 @@ int tty_port_block_til_ready(struct tty_port *port,
 		 * Never ask drivers if CLOCAL is set, this causes troubles
 		 * on some hardware.
 		 */
-		if (do_clocal || tty_port_carrier_raised(port))
+		if (do_clocal)
+			break;
+		retval = tty_port_carrier_status(port);
+		if (retval) {
+			if (retval > 0)
+				retval = 0;
 			break;
+		}
 		if (signal_pending(current)) {
 			retval = -ERESTARTSYS;
 			break;
 		}
 		tty_unlock(tty);
-		schedule();
+		wait_woken(&wait, TASK_INTERRUPTIBLE, MAX_SCHEDULE_TIMEOUT);
 		tty_lock(tty);
 	}
-	finish_wait(&port->open_wait, &wait);
+	remove_wait_queue(&port->open_wait, &wait);
 
 	/* Update counts. A parallel hangup will have set count to zero and
 	 * we must not mess that up further.
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 176a1c4262c9..078b3aa9141a 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -548,6 +548,8 @@ struct uart_port {
 #define UPF_DEAD		((__force upf_t) BIT_ULL(30))
 #define UPF_IOREMAP		((__force upf_t) BIT_ULL(31))
 #define UPF_FULL_PROBE		((__force upf_t) BIT_ULL(32))
+/* Resume before taking port.lock for modem status and line settings. */
+#define UPF_RPM_MCTRL		((__force upf_t) BIT_ULL(33))
 
 #define __UPF_CHANGE_MASK	0x17fff
 #define UPF_CHANGE_MASK		((__force upf_t) __UPF_CHANGE_MASK)
diff --git a/include/linux/tty_port.h b/include/linux/tty_port.h
index 8d22c59c6f15..fc9d41b4f1bb 100644
--- a/include/linux/tty_port.h
+++ b/include/linux/tty_port.h
@@ -16,6 +16,8 @@ struct tty_struct;
 /**
  * struct tty_port_operations -- operations on tty_port
  * @carrier_raised: return true if the carrier is raised on @port
+ * @carrier_status: alternative for fallible carrier reads; return 1 for
+ *	raised, 0 for absent or a negative errno to abort a blocking open
  * @dtr_rts: raise the DTR line if @active is true, otherwise lower DTR
  * @shutdown: called when the last close completes or a hangup finishes IFF the
  *	port was initialized. Do not use to free resources. Turn off the device
@@ -36,6 +38,7 @@ struct tty_port_operations {
 	void (*shutdown)(struct tty_port *port);
 	int (*activate)(struct tty_port *port, struct tty_struct *tty);
 	void (*destruct)(struct tty_port *port);
+	int (*carrier_status)(struct tty_port *port);
 };
 
 struct tty_port_client_operations {

-- 
2.53.0

