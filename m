Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791176;
	b=zqQLlxE/ILzjPzhSJ6fQG/RahJ5cZ/88M8R/fur/20GFG+3fCduLu7Krfu5sS7Smg2/m
	 I3rpDkBi2XakY6DBORSN3s2mT1KVlxPZI6eTpkH/Rh5rMHFpSU1sWp0cfZArlFDGvUIMD
	 lzpUCF4rcdle0Sp5kYJ3o/qJMdWVjab7M0HqV5cjHbhZwUBbJER+FE0/skUQN/PgAxZcO
	 DJ/8wLIgf/aNBjn9erEu8UUvZOfOkopPXSPcms3woV6cW4inVwVpK1YQA/83cCoSaX8Du
	 6Tx1OZuYZcK90UvHadoZL57qwLaV5Jh6iC6vkwpITmGRmT1wAKeQaKTcxl8hOkR+VzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RxiqVKiwAK+X4ygKvq4fhgQOtxcyTjFwZXEOXdYzCtw=;
	b=ureO6FBDS/L95FXSvUMbKmLheA/cQii73PObxrA+OZJ3SxYa6vafGV7Hpr62Vhlxqa7m
	 htj//jw5OgjdWLdRfGnoyRrmIKFbh4RrKEChqAZTMaBw5Fw+U5AUhtkOEGM+s/CszYIXP
	 L/q73RWUtECh39shTX51Fp4hkpF7obpEiD2iccHkMTpRXgKmMbd0FV9u6T7BJamMdRyFu
	 CDM6kuKmXXJA/gFEpFq2rBapxN6aw/6VgxE1/gYrtvT9c81VDUAOvDRMaAdv1pT+gmgwo
	 Fmmzg1c84eUwHSE2f+TKqTsn/s19vXSOMysr8OKK0guix4zBEww9a+Jl/wZ13EZOKcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CleLPcoV;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E727606A332
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E727606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CleLPcoV
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso18783955e9.0
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 10:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791174; x=1798395974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxiqVKiwAK+X4ygKvq4fhgQOtxcyTjFwZXEOXdYzCtw=;
        b=CleLPcoV4oOlk67Cr59MNz9CsgLVBYqMK1R8Z6YMutzHB74qo72luQe852DdAFhkDy
         0EtPxfJrDtptHu7noo5adPtejhLkXAlqyg0F3gd8DA7fE1RdG8WnUnxi39MZz4xhLJxg
         +3YpE0QXca5eW2V2mljA8yZhFB6B0Hx0QLUKIurjqXi61byWnHPHxYcW4f9/xLHmbk5u
         RLN35t1g1fp/uUdFKC1yqT9axeDT7j1gyHxxpcsZrrY0U+f/7DloMo/jQxzwWoM7E8Ph
         Ew+0W3QQaZPKLhR+yK7DIS1fYGe+m1FPwM/GEmn24r9+hWppoRTg9Vli8Vs3nNT9ha0Q
         0e3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791174; x=1798395974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxiqVKiwAK+X4ygKvq4fhgQOtxcyTjFwZXEOXdYzCtw=;
        b=fhkW5oZAiflPxHp9E7C6FsEwtAu1SoO8ASqucAdA8aLc6t+rK+DJcQOucO/bMtBmD9
         EL4gEnT1Y0637O8FpJtuJZoaQ9ZH6WMxybxDdjBU1qEgJQsdZ5X7utknK77hsD7SxcSw
         Z+eLHDBHXqDrqTLhw2Y6AfsDYgqNa0/kx9EkTk8BzB4tn/xy9NCj+HYlWxBtbUe5zouP
         a08gScnA2Gods24RRa6qaw90Gu0FzenSVasRS632Y/M472yYWe1uTiZV7l/ls2M90eT9
         z/LUk10VoT61OXq3MxaFOnhsiXcxA9eVk3yMteqJUHNPCTqyVgKolTagetjIAURCmuDh
         0myA==
X-Gm-Message-State: AB4q+uGc7+Iz/oTcPi7Ww6hE21ub4n+X6iQall18KNsFM9yaegpXB3qD
	zHhtRRQonscxWrjjwZOOAigOZELezhcvru9B2LZZkc3J8EM4ARcf/BwL
X-Gm-Gg: AZFdTZf/EZxLm8IxSJhyLWVphA7jZwFQe0WbasDC/wCDHv/7g45MnVTzc2uIqIfbvYn
	Hol+E/dZi5p9gCOj5kf0pow5Rx2g6LE3/zAPg0zyfc+B/i+BN570T0WMbAIxtvZn0uPlVjb2SX+
	u+4gR/wBBAEPq7uGnUrBENweaEt3FlaVdsd+37Y1deFFlnsDtwyHAaiHkRbIQ5Q1eMBgf/Qjqsi
	hLfaVOi21nRGBa8yKseXXFkPXfV78JldyBQK1M0d5jaPqjmQF95oKvmDtjmDtIYWv0QdKR7UKNF
	MNSqgVEz/KBnBvyKen1BWuy7yq5VbaZM0A/JlsJWo4O4YZbcjIivGypAOWc7i0ab2MbLM7JjNAL
	sd+RQdM8glmgjI/kkGQhMPJC6ntDqzytEby6yAGG6WjYLq/7Hk4fwjwTKmme1Y9ArHvgN4N1d8g
	AAYKbp396TVxHIQlrfnQdSr5SlB8jPAUQGX4QkaWeyZBkod1MXXXXcW0cwI1gJKMRKBSp6lZyVy
	YDHHL24iPuL4sECtVZ2Rnwau2A6nK1oBiuW4Q4wmpASKZDTBDcyZEk/XFVhyvVp1I12y8Gvl91c
	EjDanJPca5ighPXAUUZzWH68st9QWskx29i4CRXcPC5+KVzKCQ==
X-Received: by 2002:a05:600c:6385:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdbf05ddfdmr31358005e9.2.1797791173956;
        Sun, 20 Dec 2026 10:26:13 -0800 (PST)
Received: from fedora ([102.210.29.17])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm145804095e9.1.2026.12.20.10.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:26:13 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>,
	Petr Mladek <pmladek@suse.com>,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 4/4] serial: sifive: touch the watchdogs in write_atomic()
Date: Sun, 20 Dec 2026 21:24:18 +0300
Message-ID: <20261220182422.29287-5-bramwelbarack89@gmail.com>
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

In emergency context, such as WARN(), nbcon prints pending records
through write_atomic() with preemption disabled and IRQs potentially
masked for the entire backlog.

sifive_serial_console_write_atomic() busy-waits on the UART while
transmitting characters, so flushing a large backlog over a slow
serial console can outlast the hard lockup threshold and trigger a
false hard lockup report or panic.

Follow commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs
in write_atomic()") and call touch_nmi_watchdog() at the end of
sifive_serial_console_write_atomic().

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/sifive.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/sifive.c b/drivers/tty/serial/sifive.c
index 44ce0567e364..4e8ed05e0412 100644
--- a/drivers/tty/serial/sifive.c
+++ b/drivers/tty/serial/sifive.c
@@ -35,6 +35,7 @@
 #include <linux/io.h>
 #include <linux/irq.h>
 #include <linux/module.h>
+#include <linux/nmi.h>
 #include <linux/of.h>
 #include <linux/of_irq.h>
 #include <linux/platform_device.h>
@@ -832,6 +833,8 @@ static void sifive_serial_console_write_atomic(struct console *co,
 	__ssp_writel(ier, SIFIVE_SERIAL_IE_OFFS, ssp);
 
 	nbcon_exit_unsafe(wctxt);
+
+	touch_nmi_watchdog();
 }
 
 static void sifive_serial_console_write_thread(struct console *co,
-- 
2.56.1

