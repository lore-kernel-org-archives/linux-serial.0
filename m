Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996734;
	b=BUnCp5u3qiX8bWqvFGghrgNE+HNB22KFeJgxpJOzm/Bok9ohFbqvLPTT1zdkQqlHP+bd
	 lRWEzWfDpFXG/qVMwPD6A3AmXEkZZ2SWtadLMJgHNdurQDEKCZvC0fvzuUICHVHcpdCa6
	 4DpR1e6X13r7PY+t4evOumEfZuS3CJC6FH1PjcPUHoeaSBXrF8y0woSsLycOVOsc2G/K/
	 qfj1yr2Fzo8VAj5FhE/pzOkCkEbkH0lcx1acsdDnesN2NkBBEVI16hi8HXSPKF7tjdWhO
	 MzQOuqSwpTu/W/o4rc6onrWRtKzUHy+SxA1O8Xo3MTC/uzz5jjbsmhs9ZAJ9P+kKNng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=j5KxPpP5Y1lBjNJLQtZafQh0D2yEIPUMEQCZgiB5S7Y=;
	b=xVJOyv+RAUFQt0NYmM5Pw3YdZzEO1DpX7tg2Hkv9KPVnA9rYCHLEbSwa2vZYzuYm8mM2
	 Xx8a6awER5ADcefAbIoRxmRj8OvkImNxkovSiQ9OdwknJ4k0bnKaIMqJ1/PWdSttyqEqg
	 zTmaV+ORopQNn1QivT+eSQAQJQJce3d67Gm4EqnZ+qUgYWJsep8S/vCFEIre873OiMOmY
	 bw3SC8ac1OfBSMHF0eIJfY++mBsxyl+R3oZIGDixFJHIdqJSQgCtVYqId46eReMJxLvdo
	 Rjk3cYa9kFeSg9on8ZE2BMN1GQ03x11FDaW1ZQoPIDWe5lQpHDLIrdWEuVVoDECgo4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSnl0rdT;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50359606A6B8
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50359606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSnl0rdT
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86288992de5so1078252a34.1
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996733; x=1798601533; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j5KxPpP5Y1lBjNJLQtZafQh0D2yEIPUMEQCZgiB5S7Y=;
        b=uSnl0rdTiiGSFFit67SpLiegZdzRQtTqUtdqOc4RF2iaSAw87dDWq8JThDWx8+YXKg
         8jGVqofKVvRD+mw/BIdSi5Z3dziK4CCX+LYZIjWwNh/BSdVNgJMNQSN2y+8tODP/wG9E
         P7wQ0CGOml/U1FWjACwCPJQcwTStgfOZUKq8uUXWGaNtuCN85bZ1JpGtH8/CaKGy7WNt
         umWeL8q4d6mTJ+fW+FfGGL+jF891Y/ZFtjTyO8ilDqFHe967kc1LcqjETv/eqz9/CsWb
         hOGuDRZux2AhALhLYjPbQubnymhBwXLFt7+2UI0y3CBDcMZSK21/WoWbQihNqlB6dd3M
         d5bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996733; x=1798601533;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j5KxPpP5Y1lBjNJLQtZafQh0D2yEIPUMEQCZgiB5S7Y=;
        b=nxKaR77g3lpQJu8Ad7TF9v6Af23J3YVADLsk2klotpY/zxGwCTLkjls3kYcGsgcD+k
         RhTDsafZPhWigzANir7PEW5R/CRdBtsyB1Cz4O5DVdKi9BOhJVod5SzYlBew69TvZcKk
         jJdtWi142FQgcl6PI1qCwYyQjT/aX8vTVaY2Od8Y6Smbyf/vMQfWXe17A6jTedi31W1t
         eSWjnxv+9sw89tYtUkwom/qi9mYOFPf3/AO4t/9Sxy5/lXaCEUq/OnkjJQ7MzpMNuHiF
         CSAPMxRm5ZrfefBUZf0o84smb1AA6awVa8ltR6SdaBtMJbTk2Zt8/df/MC0Eoi2tpwNi
         NnaA==
X-Gm-Message-State: AB4q+uG+08MNc2ubqn6jl3e/vhA4WD8GLRGL3tSCm5Qgfbtjip+zE7LI
	dD2Up5Ayl9Qy826i9ezSEyTPcx6uEDIXXJG5Gv4r2dBhX/8LF4lu7Kki
X-Gm-Gg: AZFdTZcCIbYXIVJ0XDaHltw5aHlKT5zkJnCTqE+hknSK+4D2DMpe7qy/XgvB6PoVX0N
	sWv/UXhV7hPrEZIUZMLTqKXBqTN3gqKE1qxEpCj6DM9AVojvx4aT+imtO0osU85uu6U/XVyLRzr
	W5AYyNWqn9fowDaSuI+TNUPHhYXGJ3un1oLP+lQPpO7FOexzaN0byUHK6QJtnbCdaC6Kz6GrHPA
	B+MZ6GVXZZCMhg1GDC15nHVNmCssvycKHSdy3lpmBSKpo4EJlbFH3OVfBe8gPTjE2RNmSIPOoKI
	yG6HTKAYMaUoCaXAB3G8+GcxBpb3bt4ab6VOW2NoDr1QtDGXaROhI0XdOlEyBu3KS0sjHTGxHF0
	gKQsXBJV9b03e2NTrcTWf/JW84hqHxq9N4kJvk47qlo4Pvtywo8uV5Qg2bBUNpKfWlvQvRGXMYb
	Q4MJPVoxvA5HFHqyVVE2L13ExeV0X68Rbl1HQiRVkjlmkEEpGLYrfksqKDu21WaqAolQtGqjp9b
	Q4sm8YNGVCD2qLJ8CVEPIXtGmN6mI3LP/As26rGIt3Lhmc6LJ2naT9w0rFlw7zTbyKu3IAJLwkq
	NlR/+f4yLcr68XebZehpzyD00j8Y0+ltw4KbDOxaFmWcLOVQSIN1SyPUzm+JPmuQIczCukwqQjd
	3AX0hENXNOIhRZjUCanbdUZmIIkJzDh9XzzO9mEtWu5iZN8jN1yn1dK9XxJupCP5CwWkvQXpkVx
	3yaO8flQADvEvA2w+MJ0ZHtM3i1E/u+Wk/fHG4/LH+6XJuvc/ZT4pdxpuofxtoo3BIsNoqBa6l3
	pg2
X-Received: by 2002:a05:6830:6414:b0:864:5334:70e6 with SMTP id 46e09a7af769-8667aee66dfmr3977715a34.0.1797996733244;
        Tue, 22 Dec 2026 19:32:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:45 -0700
Subject: [PATCH v19 03/26] serial: 8250_of: defer clock rate updates and
 refresh on resume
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-3-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Console setup and serial configuration paths can change clocks while
holding the tty port mutex. Calling serial8250_update_uartclk()
directly from the clock notifier takes the tty port mutex under the
clock prepare lock, creating an ABBA deadlock.

Defer POST_RATE_CHANGE handling to freezable work that reads the
current clock rate, and drain that work after unregistering the
notifier on removal. Refresh uartclk explicitly during resume before
serial8250_resume_port() restores the divisor, since the notifier
worker may still be frozen after a clock change during sleep.

Fixes: 32f6ec282fb0 ("serial: 8250_of: Add clock_notifier")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_of.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_of.c b/drivers/tty/serial/8250/8250_of.c
index 9d92668d7772..bcf42e391ef0 100644
--- a/drivers/tty/serial/8250/8250_of.c
+++ b/drivers/tty/serial/8250/8250_of.c
@@ -21,6 +21,7 @@
 #include <linux/clk.h>
 #include <linux/reset.h>
 #include <linux/notifier.h>
+#include <linux/workqueue.h>
 
 #include "8250.h"
 
@@ -31,6 +32,7 @@ struct of_serial_info {
 	int type;
 	struct uart_8250_port *uport;
 	struct notifier_block clk_notifier;
+	struct work_struct clk_work;
 };
 
 /* Nuvoton NPCM timeout register */
@@ -68,14 +70,21 @@ static inline struct of_serial_info *clk_nb_to_info(struct notifier_block *nb)
 	return container_of(nb, struct of_serial_info, clk_notifier);
 }
 
+static void of_serial_clk_work(struct work_struct *work)
+{
+	struct of_serial_info *info = container_of(work, struct of_serial_info, clk_work);
+
+	serial8250_update_uartclk(&info->uport->port, clk_get_rate(info->clk));
+}
+
 static int of_platform_serial_clk_notifier_cb(struct notifier_block *nb, unsigned long event,
 					      void *data)
 {
 	struct of_serial_info *info = clk_nb_to_info(nb);
-	struct clk_notifier_data *ndata = data;
 
 	if (event == POST_RATE_CHANGE) {
-		serial8250_update_uartclk(&info->uport->port, ndata->new_rate);
+		/* Console setup can change clocks while a tty mutex is held. */
+		queue_work(system_freezable_wq, &info->clk_work);
 		return NOTIFY_OK;
 	}
 
@@ -312,6 +321,7 @@ static int of_platform_serial_probe(struct platform_device *ofdev)
 	platform_set_drvdata(ofdev, info);
 
 	if (info->clk) {
+		INIT_WORK(&info->clk_work, of_serial_clk_work);
 		info->clk_notifier.notifier_call = of_platform_serial_clk_notifier_cb;
 		ret = clk_notifier_register(info->clk, &info->clk_notifier);
 		if (ret) {
@@ -338,8 +348,10 @@ static void of_platform_serial_remove(struct platform_device *ofdev)
 {
 	struct of_serial_info *info = platform_get_drvdata(ofdev);
 
-	if (info->clk)
+	if (info->clk) {
 		clk_notifier_unregister(info->clk, &info->clk_notifier);
+		cancel_work_sync(&info->clk_work);
+	}
 
 	serial8250_unregister_port(info->uport);
 
@@ -378,6 +390,10 @@ static int of_serial_resume(struct device *dev)
 		clk_prepare_enable(info->clk);
 	}
 
+	/* Notifier work is frozen and a wakeup port may still be live. */
+	if (info->clk)
+		serial8250_update_uartclk(port, clk_get_rate(info->clk));
+
 	serial8250_resume_port(port8250);
 
 	return 0;

-- 
2.53.0

