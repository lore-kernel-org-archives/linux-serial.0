Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378403;
	b=ADt8vOWMF28rd9qpUcQJM0ONeW69Y+swmKebKLP8pM0iapAeAUMQqF9BYs2CRAP3ooos
	 AeKSWE+3GSUBby0LpVUzzM3mKr72Q2mZ4UZPwN7MlIqW4fe9w5WmBQXMC5TZ0xCvsMQ8F
	 AFzpY3AMAWSnMo89q4cLIF2UW6Mt5EZ8Aq+sUG+v8SH2XdBI8pGFok3Z1SCBwN+2roH+Q
	 nNvn8xP1Ze52tcFJe8kLSVWgXUSrrRLnNGtul3FQ8gDc6i473z2wINLKmGIIwSBppMFPK
	 XQaPlYhHckcW5eR8tPBeqxuw/n4Lc4tjh9hP2lDd48919kJ9uv5mL/Xysom9+JcQi3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=A/flKEuYe0XtAd4MZp5TDukl4eASrfEzX9Ou6bo3+i8=;
	b=tYSF/U/Dioql4u3CcV6+hGgOeZRqT9WIbmOyvRx23N2J8s2jGKZf5BMBBeiNesEyM8qD
	 FFsOzrue9BRyrfHlwJfJmMUVXlLmTyC5oxL6/yLaNRqu++XtQ4W1JUh7Wsed+73aJQlTq
	 BqU+j5+ColvdtcM9DLMyiqTkSHK1c2ZqG+sibMX6+eDPD5p9OoPD2hlERhTWahyn7jWIX
	 ArFZtXJhLKx7gMQyMPsXYaz/rNhb6olUQ4MuCUQZAYDq9/qhAKpVIIV3axX1tGX1bV4hv
	 BBjf1eSdRXutof+WefSpJRJLbYRJhX/8zU8bhatBXUFv9rYIYZUySmYK38DW5VVUWKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWyEPR1U;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DBF606A32D
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DBF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWyEPR1U
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-57e468d51b1so335580b6e.3
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378401; x=1796983201; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A/flKEuYe0XtAd4MZp5TDukl4eASrfEzX9Ou6bo3+i8=;
        b=SWyEPR1UKgED0TX7qfc14dTiXxquBnGhDk2DnX/PyWea5IB/XlTnIAHqjhoCyJGumE
         PbdZyOFLav2048X85ujht3Vh9VtMbmKmtZCAllneeaFqEy+c0rX1ZiLPfkOJt1sPAjur
         Bm110uqvGtBxCF2xjkFKCvdsf4qH0FQqrrPF+DBpoLf4oCEqXxhvytBtaMrUKVvB0ZMA
         Qs3POZXVDo5WDEJKeNyMnaskFXJ+h4HzRPJjgL3ShZ/kHaus5exlNV0hx3T4K05aD+4e
         oyU1XVLHRHzpewe18ELQm//hsjQUyxYbRC6+KDF3V4eVALxwaPU490GctBkOaU/w13fq
         bDEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378401; x=1796983201;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=A/flKEuYe0XtAd4MZp5TDukl4eASrfEzX9Ou6bo3+i8=;
        b=gWl2LPCxi7PcXQcn9mh1qAg3tQvY18JBVxJIKoZ+ihVVq61WPRjmvVhH8lOA4veOe+
         AgWAIPm3jncVnzy9FTMzFMgwm/+pg3/BSUbZQHC69IWblzE1N/iA5C3RCNKL4fT5Haqp
         0r7x6h31e7/IeVTVNkBy+svfOxHAHLQjJI9wwDc4fR/QX+NtaVy+mieGNmamtUnjUrPH
         7S4zLSOKrAwrgsQm1KKluI1QHTDMm/AUI+SJ2NsN/QqLwuSQlfEwsDu/kapYLCwHcbCZ
         ofAXbxbH+B1U2nDMdhMv+QrgbaG7xOA+d+1MRmmJkyhEOq4wrUrkTbXkWms2DmPy4F96
         kQDw==
X-Forwarded-Encrypted: i=1; AL+hErFUu8wR01DNrEYP7ZVzAn0ud58PspZMxvMMi1f2Ff+dt4AEZKu1rTeVvMEsgRXTc3kgrX43TUNLeANXGS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lnr9qw9PETj3HH5mLPQiSKfObZCVcenZ0oW97KSeVtMMpB8w5
	2VH3g9Ai8Xg6NVO3/7ACjZmrRpZc4MiNLms58WVarbnskpwQGPUsDusQ
X-Gm-Gg: AZFdTZdb0jv8yW73roN6ZCrKvplGJ7abt5MQMb0Be9XTl+28R/qskJolapIFxddI0JI
	D4+ddBr6LJNGpf3Sh8Ftl/d4A496nQgep7nDHjpkkNFF89KtXwJPiW6/3NW4wDqvV9GhTdyZlEU
	914jyuAdEz+rYnMLYQIUQTFIBU1Lme69NUUx7xahhl3EmWpbzequVwXVts9stwk0+8CatAyLVNF
	UjXA4aVIScR4R5IiOXFi0qmeL5JN6dlscMdtO438SLhWzbfS2gK6lBp7K1EGrBgm2Zj5DT/Fgbf
	3Ho29y+9iSU18p+e785l7NJbWg8MsU0vdrOOMCnGY1p9WrifQmA64prXD5CtJvdfrnO6ZjVEROI
	eg1hJXJSltVpkuGVB+auUX30fvU4wcLbEiqwSCUMWYjRyIb+YQyoTVHazQ9xbeONQwIPHduLJh0
	/xyp6Yi2NrgmXq85mYsP6qYeXvp7DBhz1QRimmkZ13M0ycdcvoe7LEBVO+7Og91YYzKqIjU/SJK
	kNnRCLbYpOIcuhdn3cJRktKOhXD6HLmp2elhOVijB0j0FdnzISWZLnbm6Ndq3YQL0wvsSmfTfgD
	Xgz1Eai3D1jOcCj+JdXbPpZI41pkuddR1KTv/9qT0XPL5SpYvTBLnprkU3QTcMpwSFFhLnNqyG1
	9a17qorAYmR5WlA/nrGafvBOsrHQUWDPw5K4sjSRy2x7rr67lsUD5ddxDdloYHkAz7qr/fg9Nzq
	IK1NJlL3u04W73SixvI/mbReWDRyFxhSmUhpV14Z7XtKTktnA7aDHU3Q==
X-Received: by 2002:a05:6808:2211:b0:571:b166:3d76 with SMTP id 5614622812f47-57f20713088mr1243428b6e.29.1796378401505;
        Fri, 04 Dec 2026 02:00:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6f8c16sm1242937b6e.13.2026.12.04.02.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:00:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:59:53 -0700
Subject: [PATCH v2] serial: 8250_mid: lock RX DMA timeout flushing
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
Message-Id: <20261204-submit-serial-8250-mid-rx-lock-v1-v2-1-7c773895f58d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WPTW6EMAyFr4KyrglELWVYzT0qFiGY4EICTQJiN
 OLuTQap+0r24vnn+fOTeXSEnjXZkzncydNioxBvGVOjtBqB+qiZKERVFuId/NYZCpDW5Ay1+Cj
 AUA/ugHlRE+wliFJVFdZFP9QFiz6rw4GO142v9tLR5BtVSMZpopMeoXPSqjGVQnjwmGDxCKk9k
 g+Le7wY9zLZ/AcnRmTqbnKIQNWt/7xrI2nO1WJYe148Dn+2+Hq4IC+e4BCbbAxh9Q3nmkI+obM
 454vTfN067pXhM9nt4FcjzXDtUE9jws+jzP7eaM/zF5K+TV5sAQAA
X-Change-ID: 20261024-submit-serial-8250-mid-rx-lock-v1-21c66e80df80
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
 Andy Shevchenko <andy@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Raul E Rangel <rrangel@chromium.org>, linux-serial@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The Tangier and Denverton DMA timeout handlers call
serial8250_rx_dma_flush() without holding the UART port lock. The helper
pauses the transfer, copies received data, updates RX state and terminates
the channel. The DMA completion callback accesses the same state under the
port lock, so it can race an unlocked timeout flush. The IRQ-chain lock
held by serial8250_interrupt() does not serialize the completion callback.

Take the port lock around each timeout flush. Release it before handling
the UART interrupt, since serial8250_handle_irq() acquires the port lock
itself.

Fixes: 692aa1905679 ("serial: 8250_mid: Read RX buffer on RX DMA timeout for DNV")
Fixes: 4831e0d9054c ("serial: 8250_mid: handle interrupt correctly in DMA case")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Previously included in the DMA cancellation series v4:
https://lore.kernel.org/r/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261024-submit-serial-8250-mid-rx-lock-v1-v1-1-2b9afdf869d7@gmail.com
---
 drivers/tty/serial/8250/8250_mid.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_mid.c b/drivers/tty/serial/8250/8250_mid.c
index df721418e97e..81a1081abfdd 100644
--- a/drivers/tty/serial/8250/8250_mid.c
+++ b/drivers/tty/serial/8250/8250_mid.c
@@ -94,7 +94,8 @@ static int tng_handle_irq(struct uart_port *p)
 	/* Rx DMA */
 	err = hsu_dma_get_status(chip, mid->dma_index * 2 + 1, &status);
 	if (err > 0) {
-		serial8250_rx_dma_flush(up);
+		scoped_guard(uart_port_lock_irqsave, p)
+			serial8250_rx_dma_flush(up);
 		ret |= 1;
 	} else if (err == 0)
 		ret |= hsu_dma_do_irq(chip, mid->dma_index * 2 + 1, status);
@@ -148,7 +149,8 @@ static int dnv_handle_irq(struct uart_port *p)
 	if (fisr & BIT(2)) {
 		err = hsu_dma_get_status(&mid->dma_chip, 1, &status);
 		if (err > 0) {
-			serial8250_rx_dma_flush(up);
+			scoped_guard(uart_port_lock_irqsave, p)
+				serial8250_rx_dma_flush(up);
 			ret |= 1;
 		} else if (err == 0)
 			ret |= hsu_dma_do_irq(&mid->dma_chip, 1, status);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261024-submit-serial-8250-mid-rx-lock-v1-21c66e80df80

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

