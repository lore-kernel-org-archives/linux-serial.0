Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791157;
	b=2a1JTtiTsZQOxIkEtvXgCrLUdPqwRODcTbJqrMFjgKNqJ1borfAw91Uc+a0b05mY7ZtP
	 6jXmWZDerlR4i+PFjWn2PmyQ5pGsnKrHSf3OMZYQd64hUrENouL+XKfB9ZnccvkyOt29F
	 iZFdjNWYAFCIXcT9Ksgk6NvGM/yX50ymYtVk/dXgsu8PnGlTy90W4nN3iCXE88d5U4cXd
	 q3Iusy8II/UHDEwH7wkIo2nU/BqZsQpkAwIDwXZM3PzReDngOeHOwyvMggzwnxhUF7uQI
	 GWdPRs5yTa5m4MTdAm7kFV6wHLSL8JXvFyI7fQ4MvCZNg5EepxJ2qov1GFnIpiSwtXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d4HvcfGcMxN6I3EXLOB9pFiI80k9CNT1FODxzhLojf8=;
	b=0Ufbu4NOnOd2a1hb0KvV+ljZfjQe99CsD7OdWMOLAdzqn2pZQ+QEsQnMyo8IgTUqqLm+
	 TPV6n7MzEQtdQd5w8NCNflky9paCZ5SFvxNciygYSvqr2ZuYqaoQBFclS931Me2I+Sbcd
	 LGQqVbvSt83H4xVgyJ99aDzTB+BqHKX0GELAMX8+uvHQ24CtDJiv1HtWXKY8e9YPiGbna
	 RfI8Nkl4up1XgyQATAPLmhIujF103TEVH8e5tOiyuGcrS92wG5c7KZo7SKeTRb/VmrvnD
	 j8OINR3Fp192znHdcUSqs6Co+Q0qBFIrZl1QsKqAe23Ddl1oxKxSfSthkF2UkjPHipw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hzS8U/0b";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB3D606A32F
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB3D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzS8U/0b
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso4387035e9.1
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 10:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791156; x=1798395956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d4HvcfGcMxN6I3EXLOB9pFiI80k9CNT1FODxzhLojf8=;
        b=hzS8U/0bQ2wZfewH17BkC14uVCwAerY81CpOQSxuCo4Ut2ahyfdBZEDvG9z6aFUgkZ
         ia6UzwPK7ypRyczD7vwRx0lj+bK6RYi4dJ2hRuvx/aLusVkZT76XS3iXw8FbvU2EXkCt
         j0N/0ByUh1s3ijCrI96t0GaHp++5Y8VBA3ofOZ+CKUyss5raLgZ93kHPzKNJS4iXeSmx
         87NlMGHZmF1sA3kA6Q7R/c7I7lDnRbjpuQeNvTtdz1Smc6GZF+33lgkRb1dPKf6HMPvC
         LHGFZBsgkgsuSUc/aIUo2boLTGA/60G5eoDczc0AyLhAWZg65aKGRy1fhfmOurp8gD7e
         Wsyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791156; x=1798395956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4HvcfGcMxN6I3EXLOB9pFiI80k9CNT1FODxzhLojf8=;
        b=MwvOv1sUfmYb8Un6noBgOQtSXtSpheadBQnkBm8piphbBmCqk4WDk5WGIldYPYoaCt
         Rl+qsUiRNkJPs6TGFECK4HlKrkUFoErH6DODIdI9aFzKpznYIwqhhlC5dJO/a7k4x6jO
         mOwNoNbDOmggfFBP+8/h2A4br1k0VcYqrEeFLj6MQkKdBKeLvc7V2U3mIA4nNJWRLs9s
         PfEwqA9Gec8T3oaZrS+mPBUDUEWLukP4UBbG3koGZPGQe47N1stPRI//Fw0YW3V5cWcg
         pPGF/euDNCQUpLMZpv9dDHTxUgIDMtJntwcbBICp6iUlXYfcL0mxBZTxz01Mq+ReX8if
         TS+g==
X-Gm-Message-State: AB4q+uHT3iootgxOxCdTSl263ZFc3aemskhnGEiWjcfy9SdmCqIhs3pj
	M99OPd/AbF3GwdPRwRUeAESS1nK4hiY8vgL4dq20bHDdVsN4dSpAiugT
X-Gm-Gg: AZFdTZd7zaWesB5rEnf0R1cEuYgWx8tAGKgt0D4T7UW53R2vPOOkiHJ2OibMGyggGEe
	f3a1JHaH7Fq/Y2v7Xx5v0+p96JGH+W5uHaauAEzQZsv/GKaEQsObBBtRIldnis4klap6NpvIXYE
	Ih2AGud2zpCpAMyBRmxnupjWrrxugG5G+T8PZO7arM0Df+NsSAYf6kP6gR72o9HeroKxJrefYmX
	3WeDtnLThSiS38UDZpm53g4qfA4Oe36DIQm47OhLO6KJlq+AyLR/d12oejnhJwWqm9/c/UTKQh8
	ZPHkP3PCmE5W8xM6sYgOxPxsjGpOLLdHuH3mGaCDxn20T/DodkdV5D+zIJpqghKuVJg+83BX7+D
	Qlen8aVnL0ix/4dcaMljnFIOYIUSw2t4jX8YbDTS+AsbOiX1BnYgwguMgXuetJeVUFmwcoJ6muA
	aMSbl5ldMkJSQi5v1opY+6xdtkkuQMmXO2uBXdf4EJJenlGZV+1ZC3Wt9nuS81NPSvqwu6FXqWD
	UHnDuCofhZ0MK98T5QCdrxjaOekBTG+Z+1qlKh5IZQpUogixHAdWMObYfMrI344ll6cLitoREyz
	IY1ltmlrfGs2M/vDkkH+q+sPFfzRNZRlxXP8WHkztpimtl2K2A==
X-Received: by 2002:a05:600c:46c9:b0:4bd:c114:f2ba with SMTP id 5b1f17b1804b1-4bdc114f501mr23447075e9.4.1797791155838;
        Sun, 20 Dec 2026 10:25:55 -0800 (PST)
Received: from fedora ([102.210.29.17])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm145804095e9.1.2026.12.20.10.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:25:55 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>,
	Petr Mladek <pmladek@suse.com>,
	Bramuel Barack <bramwelbarack89@gmail.com>
Subject: [PATCH 2/4] serial: qcom-geni: touch the watchdogs in write_atomic()
Date: Sun, 20 Dec 2026 21:24:16 +0300
Message-ID: <20261220182422.29287-3-bramwelbarack89@gmail.com>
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
through write_atomic() with preemption disabled, and on arm64
potentially with IRQs masked for the entire backlog.

qcom_geni_serial_console_write_atomic() polls the UART hardware while
transmitting characters, so flushing a large backlog over a slow
serial console can outlast the hard lockup threshold and trigger a
false hard lockup report or panic.

Follow commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs
in write_atomic()") and call touch_nmi_watchdog() after
nbcon_exit_unsafe() in qcom_geni_serial_console_write_atomic().

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..87c0aff09263 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -18,6 +18,7 @@
 #include <linux/irq.h>
 #include <linux/irq_work.h>
 #include <linux/module.h>
+#include <linux/nmi.h>
 #include <linux/of.h>
 #include <linux/panic_notifier.h>
 #include <linux/pm_opp.h>
@@ -728,6 +729,8 @@ static void qcom_geni_serial_console_write_atomic(struct console *co,
 	writel(m_irq_en, uport->membase + SE_GENI_M_IRQ_EN);
 	nbcon_exit_unsafe(wctxt);
 
+	touch_nmi_watchdog();
+
 	/* Restart TTY data left queued when atomic output canceled M TX. */
 	if (READ_ONCE(port->tx_kick_enabled))
 		irq_work_queue(&port->tx_kick);
-- 
2.56.1

