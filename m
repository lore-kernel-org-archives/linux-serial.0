Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451774;
	b=5iTqCiLfERP8NpKU0zZhrXo+tGl5edJHUSGEAN6N4UdJR0SZ9R4iwjZ8xfgwsJBypopM
	 3NmwdINQkN5r4sQIe52+ZoNw5EPbxw5UjJZPs+cRVGd+ljQK6A1CSNejjYT9+f64fskD1
	 EKnODs5MWNbl+qxOVcR0siirUCZY0ARPhp1fiOXe3VKI91ctlmNZcbau9AQpoXoi4BYaN
	 xoekVtCCxdlQbOKIuWewIDbDFNaPDwJOYTuvr51rcYWiekAhXvWgps4mcTR0BCkjy1DtD
	 nz42XR9T8mBf2IPTx0YD92RFHb5JegsrmcpfffzS+F8iVv74yq+ZDp6yI0iWt1yzbuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4fbnlzcqpMtj1YNxW5hZse6ACxwvKedDOvzETyHXVGA=;
	b=lVban6eFFEeIWnV8mJJM3DhvawVJeEfLukBCsM1+eCaAegOea1ddXIFXMvck0jFnp2n6
	 232tTiDmg0DBiWLQbhWnCyIxLcKhEo0CmctkTfn9KF7nZJAMmDdW2HPQ6Gdb/fWVkMOcE
	 M9Yv77ebbNVfCVTd41/O5ygiV7A8Ip9J+ag348MYTj9E6zP0r1/v1wcFt8g+GDRbfSUr6
	 k05XQWebck8IfXiU4XagegYF5ShmnMG+AeZ1w/buUc8ivgSCp+/IStY/78Wy7la2iIUEi
	 vH9gJsEnUlMS9UQyDW59d0/PQqL1BecdVL/XiuSlyDoxwlKQ5L7PKokYhSpQXnTSW6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7ZCuU0p;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3F5606A6A6
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 20:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E3F5606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7ZCuU0p
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so430775e9.3
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 12:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451770; x=1798056570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4fbnlzcqpMtj1YNxW5hZse6ACxwvKedDOvzETyHXVGA=;
        b=Q7ZCuU0pAvMfYF7yy2eAle0H8GNUb0QpfkpeMXQDGzBkt4nemzC8BZ2EVoyTmaV3+i
         k9blFUuliNc5ROLGoGlsr+eQpW9nxO31D4Wh0gm3U5cDuT+P/d3yOWd3Q70nVShF53QI
         o8d6hgYuVPYnENDG4na91/gEIq+1QE8FhdWlG1HxE3GedgbItbyl+N9Ce+BrCQdWgrw7
         Fm3Ee/y8SHzv0a1B/auc42KSmNptPryk3weT1L05E/fqrTHX3tpJus5ZLsXjG7F3tuYD
         b+yF27S1FVBCKk+uXKCNkpYiiLuW5ajW1pJHx+5nicnKBHD/zyXrxzJ/IrjkFQ8eHWmI
         7f6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451770; x=1798056570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4fbnlzcqpMtj1YNxW5hZse6ACxwvKedDOvzETyHXVGA=;
        b=rd7utFHO5v7IzwbGZh1EIBqrGOWXPIhFRTyYhDTktWeFzPDqMjXoue2Of6E920QuTk
         YhIcuZLeAxG0J8Qgpd9cxnklVwmOh28ERXob/M81+h2PAVK+t494aeNisMEeByYniB/7
         Zv6Dmk/NXcKK18bQrufPJ/8OS02H+0H3m5Dv5FU4jPHHxhhJw8FARcsOi7nbV3xr5ePh
         tUV49luVkmbXJOhQiV/Bkd3JjyKQW1G8H9Iqo3ZKuFV1Jd/XJYNunmx8bzmMiUnOgGrS
         UhoPuaxncfVr6YFHur13fEqTl/ni+/UpcBM1vmFMYhEXFCycOohoCkISCfgEGgHiVdEK
         mHHQ==
X-Forwarded-Encrypted: i=1; AL+hErGhwFXIbOzY19HGqkGmYrsmG2cJ1rK5LWVlJQAyXWskG6CAa+vML2dC9m7XOB/OrjQ0IrjPM4fO2YOhCJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg8fDj68Wb09e0PkbZSP/xzDClbRrCcvTVyRAt2iMkWcDjwOBB
	zQeK7Cz4jahYzlo6oG4SEbPBM9FyPOUJiiWVsURdEf1JERJootWKvHeC
X-Gm-Gg: AZFdTZe/t8aJpfRpDQuFaPftLa2sNZcHkq1IE7XHl/GqHOsB4t8ZTR4rUgvm7wJrA6B
	hSMPxzyVv2ChUUoY/8HCg97ZNU91F9JnXytqfO6Pwqe4j3ItVijbi38bp430KXzFtfVVjyr/qRP
	XpMRQeriay3j4zVg3B9J1JsHyjcHd+6qHNUPvlbT2A2S82AhAteZozhPrOMk6fTb5yHp0NMsENO
	mrvgoIuUEfwmnHULLUFeFbJ1MnqAgt/tj7hDnIyub/l/rbRKNSmJ1PMTU4z8p3N+eHUZLTMFLQB
	Rxks2imZ/G4DnYo02iAyIHAh+ZzqQ/3Kfm0v9gbytl5WsfKMAhKmG7nailxDXQha+7wltT3WjZ/
	5N/qQTHylxi89rE7n3DOD2Vfc22tHZ30ue3Ig7ECGy7YkJv3xjVwOw8O0k6yuLF7XY1innJjVZe
	jJpxFUliW6xabS8byOfSCvZOHKpLyvrlzU9j8Rc76yY6t3Mv9os2DIUia/AiOzUbbJl7/pm+Kkq
	DRtDpetnCYTIovEp/Yi2nKddPB9qPVE4u0ki7MkDoIqcEUZFVXY0NzcEIzEblOVbemyIUkQ5dwt
	Co0d8KypewH1HL6dVgEJLNYcZhEm419DpW3qjAeIorQvsoohXiPnS7HUDkFtnUVK1rwRyZ8/y0h
	qmQpLCDZF77tl115FnA==
X-Received: by 2002:a05:600c:a44:b0:4bc:549a:d61 with SMTP id 5b1f17b1804b1-4bd936b2679mr67101245e9.12.1797451770244;
        Wed, 16 Dec 2026 12:09:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm151299855e9.5.2026.12.16.12.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:09:29 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] serial: 8250: Keep driver capabilities in autoconfig()
Date: Wed, 16 Dec 2026 21:09:27 +0100
Message-ID: <20261216200927.3603489-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

autoconfig() clears up->capabilities and sets only the bits of the
detected port type. This drops the bits that drivers set and that are
never probed: UART_CAP_RPM, UART_CAP_IRDA, UART_CAP_MINI and
UART_CAP_NOTEMT.

autoconfig() runs at registration when the port type is not fixed, and
on TIOCSERCONFIG for every port. For example, a DesignWare UART whose
CPR reads 0 loses UART_CAP_NOTEMT at registration. The em485 code then
waits for a TEMT interrupt that never comes and RTS stays asserted. On
the Allwinner T113-S3 the RS485 transceiver keeps driving the bus.

Clear only the probed bits in autoconfig(). In serial8250_do_startup()
and serial8250_set_defaults(), set the bits of the port type also when
only driver bits are set, as after an early return of autoconfig().

Fixes: 5ff33917faca7 ("serial: 8250_dwlib: Implement SW half duplex support")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v2:
- Keep the driver bits in up->capabilities instead of saving and
  restoring them: no write outside the port lock, no time with
  UART_CAP_RPM cleared, and the bits stay on the early returns and on
  PORT_UNKNOWN. (Sashiko review)
- serial8250_do_startup() and serial8250_set_defaults(): set the bits
  of the port type also when only driver bits are set.
- Not changed, on purpose:
  - UART_CAP_AFE, EFR, UUE and RTOIE stay out of the mask. autoconfig()
    and uart_config[] also set them, so keeping them would carry the
    bits of one probe over to the next.
  - TIOCSERCONFIG on UPF_FIXED_TYPE ports still resets the type,
    fifosize and tx_loadsz. That is an older, separate issue.
  - UART_CAP_NOTEMT of PORT_16550A_FSL64 can stay after the port is
    moved with TIOCSSERIAL and probed again. The only effect is an
    RS485 stop on the timer, which works on every UART.
- Capitalize the subject and add () to the function name.
- Link to v1: https://lore.kernel.org/r/20261216153555.3036905-1-angelo.compagnucci@gmail.com

 drivers/tty/serial/8250/8250.h      |  4 ++++
 drivers/tty/serial/8250/8250_port.c | 13 +++++++------
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b43..899f901de6d36 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -93,6 +93,10 @@ enum uart_port_type {
 					 */
 #define UART_CAP_NOTEMT	BIT(18)	/* UART without interrupt on TEMT available */
 
+/* Set by drivers, never probed: autoconfig() keeps them */
+#define UART_CAP_DRIVER_MASK	(UART_CAP_RPM | UART_CAP_IRDA | \
+				 UART_CAP_MINI | UART_CAP_NOTEMT)
+
 #define UART_BUG_QUOT	BIT(0)	/* UART has buggy quot LSB */
 #define UART_BUG_TXEN	BIT(1)	/* UART has buggy TX IIR status */
 #define UART_BUG_NOMSR	BIT(2)	/* UART has buggy MSR status bits (Au1x00) */
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90b..6b384778a4496 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1092,7 +1092,7 @@ static void autoconfig(struct uart_8250_port *up)
 	 */
 	uart_port_lock_irqsave(port, &flags);
 
-	up->capabilities = 0;
+	up->capabilities &= UART_CAP_DRIVER_MASK;
 	up->bugs = 0;
 
 	if (!(port->flags & UPF_BUGGY_UART)) {
@@ -1190,7 +1190,8 @@ static void autoconfig(struct uart_8250_port *up)
 
 	port->fifosize = uart_config[up->port.type].fifo_size;
 	old_capabilities = up->capabilities;
-	up->capabilities = uart_config[port->type].flags;
+	up->capabilities = uart_config[port->type].flags |
+			   (up->capabilities & UART_CAP_DRIVER_MASK);
 	up->tx_loadsz = uart_config[port->type].tx_loadsz;
 
 	if (port->type != PORT_UNKNOWN) {
@@ -2306,8 +2307,8 @@ int serial8250_do_startup(struct uart_port *port)
 		port->fifosize = uart_config[port->type].fifo_size;
 	if (!up->tx_loadsz)
 		up->tx_loadsz = uart_config[port->type].tx_loadsz;
-	if (!up->capabilities)
-		up->capabilities = uart_config[port->type].flags;
+	if (!(up->capabilities & ~UART_CAP_DRIVER_MASK))
+		up->capabilities |= uart_config[port->type].flags;
 	up->mcr = 0;
 
 	if (port->iotype != up->cur_iotype)
@@ -3225,8 +3226,8 @@ void serial8250_set_defaults(struct uart_8250_port *up)
 			up->port.fifosize = uart_config[type].fifo_size;
 		if (!up->tx_loadsz)
 			up->tx_loadsz = uart_config[type].tx_loadsz;
-		if (!up->capabilities)
-			up->capabilities = uart_config[type].flags;
+		if (!(up->capabilities & ~UART_CAP_DRIVER_MASK))
+			up->capabilities |= uart_config[type].flags;
 	}
 
 	set_io_from_upio(port);
-- 
2.53.0

