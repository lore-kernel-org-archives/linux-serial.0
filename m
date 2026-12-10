Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946652;
	b=lSr3yZR8NiN9mfKnq/tNDPVFlAn4kF2RhwkOfhEp/5YgDQmnF8MGrzqbv6Bk4edg/dFp
	 UObqOgZNGOE6rXiStxJ3ArptIqNi833D7RmBb5+OSO/1+R7jqMdLXXkwY6QlLXzu5rNWS
	 pMuJ9wAvsMJjpd6Ypxh1QydESWr120KLJLPqW2qTOS5xcMTkcA2soHEV433q1ERUwQXBf
	 qmYN+LFnXSmfMLPsKkLXy0tZXiWngg2abxAKCYFcM2m3B5JuVKPKAeJ9F4e0OQ4yqh/e6
	 Rz5lBLcbCXnBhTlV04aKitppquDgHQk0i77KBYqbvHt5FTExY5RvBGchKA9C/AAUnsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KhhlEcZilwGog9CPIcVVLFf3X2+K0QPCtsh6cKX8uGs=;
	b=SVR+cXE42tHaoc9LdgORJV9LLDtxDr/COs8s2JT5WvfDwbOmdgSX9Eil0UK9MNjQCvuQ
	 hxLQWdlwoLstT7zTG2eyQ3zdPv2W7AsQEx/zkyxCcunlXXpJ8yuRsUqOQuoZ8hmuP4vL/
	 aSHbjNlFDKkzIaS7eP/Nv20kgak3ZNfnU2eS/bChnGgautEAfRnlZDRD+2v/9IhA60Dzh
	 ycS0ocsKKBDaptx1/Hgu7a0+hmTWJucvPVl6KO+rnUBF6zx3JEtUCsZhvcfHKURkwLAO/
	 u0MakVlU7NTg4mAL6NhpAVdCWM+DYYvKUJU/2HTex2mUX/GBvBbaSVrk5WfxClz7uIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jaac7Y9A;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA42606A325
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 23:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA42606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jaac7Y9A
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71bb0f27587so269546eaf.0
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 15:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946651; x=1797551451; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KhhlEcZilwGog9CPIcVVLFf3X2+K0QPCtsh6cKX8uGs=;
        b=Jaac7Y9AmNl/w/n4JtGNxkQX5ZAydD6m9AXYRMsMdUikE6NYTLg3oXostqm19A/fkT
         hmqLzsFSHrCx9TLZlioouXJTiVJLgZyuJZCsXDgr15jKFixW/sEyBql++5tCPvrnYDlr
         S8JCyqFEab0iaCFxTFgeUiYvL8nqvyfCOR0Ew0le2IKEKQmzRQ6FI41nSTZ8ivZMjv7g
         DhlcD77+PNDfCCP4v9j4xrZCbpx0eNEv8fWA/T5kQ5IQio27t34PKTl/IZchNDo4nvTg
         MUgQzExNhzWOck28M8wvpSE72lDFI8mL0ZdKtE830zELqQpuNrTColB/qfGfOJPzjZdq
         3EZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946651; x=1797551451;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KhhlEcZilwGog9CPIcVVLFf3X2+K0QPCtsh6cKX8uGs=;
        b=ICpygnc20DO7IPK9Hl45+vRL47mK11PN0wO2Uufodfk+/VoKpgxQyAcVTtDcymO/zv
         pzT7WSQxvewfpLqBD71mR2U7N481aTz1mKykkkbBjfUK2KIef/uF3vOaFg9buabsk5nB
         G8I7jCSApUCOWipQe63R5EqeATIWtYh6SUtFIzmP0Ft28harJQcy0qS8t0ZmgGk9Xb70
         zY2SRVmnqsNI8AY8MaBWG9CBuxeVAnxbHztRb9Z4pQQFcK29vQkai89ck5NrvEW3LI7y
         vuhzyK7e6hIdCOMNvotY6IftOfeZhKsqE1jd5S6zW+vOmSJLAGHw7X40bhQel/cAWksH
         3Dvg==
X-Forwarded-Encrypted: i=1; AL+hErFRmybSvJMhefLi91/gW4D++q8PjQX3Cul3jKqRgLOfZIVdyBXuDvzNwCcZzKV14mWTwEbwlIZSGT+jSR0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wI6UMi0GzHOGodKR5fZ/hwbLJWAR8Sd4qYJ/hv5el5od9ZZwv
	22/tXGx6N6dilUYMEcorz7fNavqd6lDThXwsUtaU3qwe4K6KChJYRP5A
X-Gm-Gg: AZFdTZeMtS94nuPth7nzdsp2yyL6tVnlXWCsuwula+C2y0zwsSG65kePwErRB47+5rf
	pFWBn/Ruu/xVRzNM1uHAcLLjugxaa8luDXpfg3pVfSuT2qr78WiD7LVDqhT90Fx91qzN3k4bpzj
	GRPY7ekGFAfxhuel2Jpxu2xKhZNxjs/Juf0nUl/d0maumtwYV76fef/xB7NrSE2nhX4AZAqjWAY
	ez+1swMWChehsZOH+gbEnenn5/Opi4NIxfi/QLAte2H4YNfInf/gbA2jiu5rmGdjJKeKC8HqAJN
	FgArzUB4KuFWKP7M4mKSk7t0RxhVDUuS4Ta2oVv5ktP4TXAbnOwkGrp4y1oU1UGzWvpjNJOOnpH
	GGQDUCJQkQRLOcD26y/w8HsqH+M9HbQ8IKOALJK9RKp6+zQcFAm/bjJnKAfkh7o14pe/YvwbK8W
	Pj3sKECEMQr4GuzlscOKZNRaY71/hnB+tky7msgnZ8VZzP/CGveXt39/n3TjK5tdz5SH228LOe8
	hO+7WrR0mhz1JKN+kLBHVw8cXpwgB1Js06b2oC3eYT4x4RJVVgySeLO5yCDkS4ZNVehQS9n0N+S
	DcVuoPLBlz8OsN1OyMN1eMfrdvQYfsoNRWakLJ+2lKWqi+xT5A0M5170uUzoQB81DP8h5ON7kWK
	CHPWVFEA7hr50SwaLDR9fC4TmvPtmOLIGLYYRkM/7o7jKD6Nr5Wd1E7r+yYzWsFvFPQIrT2swn5
	AadyG/7HD4gcm1VX3n55GuxUPze1ya6583TWSIwiTS0vfSrOD4zURahXsyDwbtx9AT1+kxKwMHf
	GI=
X-Received: by 2002:a05:6820:80ca:b0:71b:85a5:c1a1 with SMTP id 006d021491bc7-71c4cf4b829mr551533eaf.44.1796946651177;
        Thu, 10 Dec 2026 15:50:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d6396e4sm452752eaf.12.2026.12.10.15.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:50:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:50:46 -0700
Subject: [PATCH v3] serial: 8250: release the transmit PM reference on
 shutdown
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
Message-Id: <20261210-submit-serial-8250-tx-pm-shutdown-v1-v3-1-4b7771301ee2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WQwW6EIBCGX8VwLqJod9VT36PZA+gIdBVdGK2bj
 e9eWJO2xzaBw88M38z/P4gHZ8CTJnkQB6vxZrJBFC8JabWwCqjpgiY846c845z6RY4GafwmBlr
 x14ziRueRer1gN31auua0k3VW510HVX8mATU76M32HPN+OXTgfECLkR07pPBApRO21fEJ8c7Cp
 RY2jGVtPE7u/lxzzSPmnxuFk9MMqroUvSikrN7UKMyQttNI4kYr/4HyrPwjlAdoX/C6OPGqhP7
 8G7ofPh3clpAqHuYPn+gAmkQjzr5hTBlMr+AsDOnkFJsXyXw7ssHYZWNHIfYw5UBddYwlDTL5j
 uey719382X9xwEAAA==
X-Change-ID: 20261022-submit-serial-8250-tx-pm-shutdown-v1-db9091dde8f7
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A hangup can disable TX interrupts before the transmitter-empty path
releases its runtime PM reference. The UART then stays powered after
close. If software RS-485 is waiting for the pre-send delay, dropping
the reference alone also leaves a timer able to start TX after shutdown.

Block new starts under the port lock, invalidate the RS-485 timers and
wait for their callbacks outside the lock before the low-level shutdown
can release DMA or disable the port. Return an active transmitter to its
idle direction without enabling RX interrupts. Release any remaining
TX reference under the same lock as the normal TX path, and allow
starts again once startup succeeds.

Do this in the common wrapper so it also covers OMAP. On removal,
hang up the port before freeing the RS-485 state used during shutdown.

Fixes: d74d5d1b7288 ("tty: serial: 8250_core: add run time pm")
Reported-by: Raul E Rangel <rrangel@chromium.org>
Closes: https://lore.kernel.org/r/20261022152019.1621716-1-rrangel@chromium.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Drain software RS-485 timers before generic or OMAP shutdown.
- Serialize the final TX PM put with CTS changes and allow TX on reopen.
- Link to v2: https://patch.msgid.link/20261204-submit-serial-8250-tx-pm-shutdown-v1-v2-1-f32936284ef7@gmail.com

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-tx-pm-shutdown-v1-v1-1-0e894afa3bb8@gmail.com
---
 drivers/tty/serial/8250/8250_core.c |  4 +++-
 drivers/tty/serial/8250/8250_port.c | 45 +++++++++++++++++++++++++++++++++----
 include/linux/serial_8250.h         |  1 +
 3 files changed, 45 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index f79306d2f558..5b1b01136008 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -941,12 +941,14 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 {
 	guard(mutex)(&serial_mutex);
 
+	/* Hang up the port before freeing timers used by its shutdown path. */
+	uart_remove_one_port(&serial8250_reg, &uart->port);
+
 	if (uart->em485) {
 		guard(uart_port_lock_irqsave)(&uart->port);
 		serial8250_em485_destroy(uart);
 	}
 
-	uart_remove_one_port(&serial8250_reg, &uart->port);
 	uart->gpios = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..2bd00507fc47 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -653,6 +653,8 @@ static void serial8250_rpm_put_tx(struct uart_8250_port *p)
 {
 	unsigned char rpm_active;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!(p->capabilities & UART_CAP_RPM))
 		return;
 
@@ -1375,7 +1377,7 @@ static inline void __stop_tx(struct uart_8250_port *p)
 {
 	struct uart_8250_em485 *em485 = p->em485;
 
-	if (em485) {
+	if (em485 && !p->tx_shutdown) {
 		u16 lsr = serial_lsr_in(p);
 		u64 stop_delay = 0;
 
@@ -1536,7 +1538,8 @@ static void serial8250_start_tx(struct uart_port *port)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo))
+	if (up->tx_shutdown ||
+	    (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo)))
 		return;
 
 	serial8250_rpm_get_tx(up);
@@ -2400,9 +2403,18 @@ EXPORT_SYMBOL_GPL(serial8250_do_startup);
 
 static int serial8250_startup(struct uart_port *port)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+	int ret;
+
 	if (port->startup)
-		return port->startup(port);
-	return serial8250_do_startup(port);
+		ret = port->startup(port);
+	else
+		ret = serial8250_do_startup(port);
+	if (!ret) {
+		guard(uart_port_lock_irqsave)(port);
+		up->tx_shutdown = false;
+	}
+	return ret;
 }
 
 void serial8250_do_shutdown(struct uart_port *port)
@@ -2463,10 +2475,35 @@ EXPORT_SYMBOL_GPL(serial8250_do_shutdown);
 
 static void serial8250_shutdown(struct uart_port *port)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485 = up->em485;
+
+	scoped_guard(uart_port_lock_irqsave, port) {
+		/* A CTS change must not restart TX while the port is closed. */
+		up->tx_shutdown = true;
+		if (em485)
+			em485->active_timer = NULL;
+	}
+	if (em485) {
+		/* Both callbacks take the port lock. */
+		hrtimer_cancel(&em485->start_tx_timer);
+		hrtimer_cancel(&em485->stop_tx_timer);
+
+		guard(serial8250_rpm)(up);
+		guard(uart_port_lock_irqsave)(port);
+		if (!em485->tx_stopped) {
+			up->rs485_stop_tx(up, false);
+			em485->tx_stopped = true;
+		}
+	}
+
 	if (port->shutdown)
 		port->shutdown(port);
 	else
 		serial8250_do_shutdown(port);
+
+	guard(uart_port_lock_irqsave)(port);
+	serial8250_rpm_put_tx(up);
 }
 
 static void serial8250_flush_buffer(struct uart_port *port)
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index d55bce4d4709..5583c9b47e9d 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -133,6 +133,7 @@ struct uart_8250_port {
 	unsigned char		mcr;
 	unsigned char		cur_iotype;	/* Running I/O type */
 	unsigned int		rpm_tx_active;
+	bool			tx_shutdown;	/* TX stopped across shutdown */
 	unsigned char		canary;		/* non-zero during system sleep
 						 *   if no_console_suspend
 						 */

---
base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-serial-8250-tx-pm-shutdown-v1-db9091dde8f7

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

