Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285660;
	b=MMPkucta9pBIwh183zP3vUPrpg2w7dbVQgZ00JohdCOsb87bl7mxsN8j1xc+p4JVsbTo
	 FElTcULwEVWOnJ9w0ZpA9eYWUQ+v4O+KOGzId92kJJ16aQrwI0JM/LhDYV5qfZamNGyHO
	 nRYNRmHToIYlZrVSei7NAWSEQa3MNBzi31hfjs3/fua0Bviee9kqOvPQaLtTuryJbqmuA
	 2To8XeB/FMQO7nUeSk4Pz8B3aCKmdaPfxmxdstKHcwuZeepRXz0Nq1B1GKc+IqAQmlv5y
	 ja9alI4xZyNzTbbPuVhLdNUfkl5fxjflm6mlGWeqe98p6CMomROtcww1+mTsv1z029g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X8Y4h1RbooDYo9WPlA7eiW0Dhonz5nLyHfkjNoC4GOg=;
	b=IPwMudwNeuhBGlrG0n1MmomB3j8fbQYTKIEB+Fo//MQO9aGRIZjk3aVid86cbgjb4LwX
	 UDekAxs/wxl4VDOKTOU18pdB0AA13CnfHsgTxwyVeGyTnVwkVBn0IYS/tM1yLoXim/AV2
	 m/7pF6V3povEvyq3JJ4/VTxewuI5r4kJEJr9l9OhHaC2Gx9MiUJoJgBETf6qmYUxfdHkb
	 Oz0MnZHIJ1M8Nq0Mfh+0XfQVDFq/P/0rm6spOCWCYwYHNoT0rouyhqLadkzAbCbxmK41U
	 Bov0L7661GbnEoRf/kqlCs1UenrNMZPtQ0VAnin6BBhj13Q5EyEVAXqQD3YvKUW/3QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiVT77x+;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0922606A323
	for <linux-serial@vger.kernel.org>; Sat, 26 Dec 2026 11:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0922606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiVT77x+
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso3002263f8f.0
        for <linux-serial@vger.kernel.org>; Sat, 26 Dec 2026 03:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798285658; x=1798890458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8Y4h1RbooDYo9WPlA7eiW0Dhonz5nLyHfkjNoC4GOg=;
        b=wiVT77x+LXXCbmhZ/SRlJH674DB4vRGDPhzGDMLsQVOWR0Xw/MfghXQFDDEygVud2t
         FolZaelUN+0HMbOjcUIzj/DEc3WPJk6+VPkDfPmy+T2ns9fN3PsytF0uaq7KYDBijHH7
         xwrfSDsZigZ9WUULCHMeWihSwK4zDziQ60aivOq/m5vFBwSOtR/gJyu2i0xfdWbbS9NN
         8CSZ2m5+U/WZiChOF6eyRrpj6lFMZd5Ov6N0DC9vFUJ7P+03ZB9MINWfR6p10o03Lxet
         FHnVWCbL5Ul6APx73VUwLg5rp/WupQYfgHfHhbALkBJFKtmsBqOTF2soHIGCVnrTNpKT
         0Jwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798285658; x=1798890458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8Y4h1RbooDYo9WPlA7eiW0Dhonz5nLyHfkjNoC4GOg=;
        b=AHhzaeRXE3p3tZcUVYoJcrngxmEKY4Zya+3k/Z272iDD7dbQGVp2gy5xp0RcyIKQ3Y
         7YwJTaP14s3lOhL+K/lOGe4np3U72QIuOjVvO7s9f3MJi65cIf7sKOFAHOmF9h87rFhr
         TV+Lw6j5ABegSonGOea9OpCmhcA56Y1eA1uGxQmQpUAYMrHkcC5N0RVLtj49kzktIAFs
         he1sqyiSbQun1AO0aSRinpzBw2n2Uq4thDp+XXoBWOqTUI2H+scZ0lvFC2HYfZDpQiDA
         Q+sNKlal8/rYLsjO04ERn3EgvArsEejA2VUyxO3kMhnouAmOvz9asR1mrlTg+4V8sRY3
         yPmg==
X-Gm-Message-State: AB4q+uFdwwf6AJtgJ8OfVZ526mXMr4sd2RCLwOIq9b0J6jYNHP8jxApX
	rCzbc+8RbKRcc6QbgcD53I6wHS7t0yF0XtpqfQqXbeUhmDBNTizL0Qwl
X-Gm-Gg: AZFdTZfv5K5kId5x+573+NNMK3j8b233HzIXifb5f1k+gYfgZjFGakcEzd/8BK/AllB
	V+IHMc+hGe+r4Tb99yRGPwLlQEJNZklqim4H3ZlVOfH6+bm+7+ILNFlg4x1ZXPYnIyNJdqrIbSp
	cGA0RLZWgqjb9b2Kuz7wY+qO8WG3kP5MZy2GkQhXlBp2eatKP20I+fWvnh6tO5fiUamXwv/R0wI
	jhqf3PpB5eoThObgnjJI0QG5T6+qIbr4AZOv8rBlFWN9mc+4pRo9KdowSgl51IISILw6eMusAhU
	3s+0xnaG1lGy/f0J+/CYdYP4ewmsHQcYNQMfzCmUwARKhVXnRCZs6E/C790QOk7X6JJqhgmuCLp
	dur2++Z+NG7Z9EgcFNkbj7QAuyCbQzV5x/9k6UQLZl0oFwi53tF+wzX+bbirtUPhVWmC+kaJVy/
	2ZOE7Tqyg2i/1Yj5xNdIdmYCYJK+m84ARo5mMeBFnwysNjXM+fJNQgwQnLaC1vy7zasFyv126/L
	jR3Pe7AbHOgByTzRoHPCVFm04jrekf2LD3lPslZUFgn8mrKaywrvAKt6+hiP3q6rcNutOH/zt1t
	qLJnPROoCnawfOgjuLMscpJjwbb3VeifD8wrQnMeiqXSH1U2t3IU
X-Received: by 2002:a05:6000:18a5:b0:4f1:5df5:4fa2 with SMTP id ffacd0b85a97d-4f15df55228mr5297137f8f.5.1798285657951;
        Sat, 26 Dec 2026 03:47:37 -0800 (PST)
Received: from fedora ([105.164.155.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm21317702f8f.29.2026.12.26.03.47.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:47:37 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH v2] printk/nbcon: Touch watchdogs in atomic flush
Date: Sat, 26 Dec 2026 14:46:54 +0300
Message-ID: <20261226114655.53118-1-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220182422.29287-1-bramwelbarack89@gmail.com>
References: <20261220182422.29287-1-bramwelbarack89@gmail.com>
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

In emergency context, such as WARN(), nbcon flushes pending records
synchronously via ->write_atomic() with preemption disabled and IRQs
potentially masked for the entire backlog. On slow serial consoles,
busy-waiting for each character while flushing a large backlog can
outlast the hard lockup threshold and trigger a false lockup report
or panic.

Commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs in
write_atomic()") addressed this for pl011 by calling
touch_nmi_watchdog() at the end of write_atomic(). Move the
touch_nmi_watchdog() call into generic nbcon_emit_next_record() right
after ->write_atomic() so all current and future nbcon atomic consoles
are covered automatically, and drop the now-redundant call from
amba-pl011.

Suggested-by: John Ogness <john.ogness@linutronix.de>
Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
Changes in v2:
- Move touch_nmi_watchdog() into generic nbcon_emit_next_record() instead
  of patching individual serial drivers (suggested by John Ogness).
- Drop the now-redundant touch_nmi_watchdog() call from amba-pl011.c.
- Link to v1: https://lore.kernel.org/all/20261220182422.29287-1-bramwelbarack89@gmail.com/

 drivers/tty/serial/amba-pl011.c | 4 ----
 kernel/printk/nbcon.c           | 7 +++++--
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/amba-pl011.c b/drivers/tty/serial/amba-pl011.c
index cb39186179d8..9e597a836207 100644
--- a/drivers/tty/serial/amba-pl011.c
+++ b/drivers/tty/serial/amba-pl011.c
@@ -41,7 +41,6 @@
 #include <linux/sizes.h>
 #include <linux/io.h>
 #include <linux/acpi.h>
-#include <linux/nmi.h>
 
 #define UART_NR			14
 
@@ -2826,9 +2825,6 @@ pl011_console_write_atomic(struct console *co, struct nbcon_write_context *wctxt
 		pl011_write(old_cr, uap, REG_CR);
 
 	nbcon_exit_unsafe(wctxt);
-
-	/* An atomic flush may print a long backlog with IRQs disabled. */
-	touch_nmi_watchdog();
 }
 
 static void
diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index 5f8afaca8866..a6a4e6ca738d 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -13,6 +13,7 @@
 #include <linux/kdb.h>
 #include <linux/kthread.h>
 #include <linux/minmax.h>
+#include <linux/nmi.h>
 #include <linux/panic.h>
 #include <linux/percpu.h>
 #include <linux/preempt.h>
@@ -1064,10 +1065,12 @@ static bool nbcon_emit_next_record(struct nbcon_write_context *wctxt, bool use_a
 
 	wctxt_load_execution_ctx(wctxt, &pmsg);
 
-	if (use_atomic)
+	if (use_atomic) {
 		con->write_atomic(con, wctxt);
-	else
+		touch_nmi_watchdog();
+	} else {
 		con->write_thread(con, wctxt);
+	}
 
 	if (!wctxt->outbuf) {
 		/*

base-commit: 872dff658024d3f51937dc9936755a66aac1237d
-- 
2.56.1

