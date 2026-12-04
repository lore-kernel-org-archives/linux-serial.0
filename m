Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378608;
	b=VEyzgqizRdAKU8SQsjFNfCn3MBtN9HWGByht/cl99CYKIj5/qdx3ACg8p+h4YQB+W61W
	 YqwTxaNde8zdRC7r4Ayn2iAoTm3HKNggbdphM9wBHrOYNQqTfvCsjeUJ1WQW9l1SWJ+VW
	 VpuZtpF1LIX/wPn9ea+PR2EsEjzt8zgA4Ct9VlMlfjbjqJGcl8vSiqUQ25bt80spasnMp
	 TwI9NbgkPRURa6AkR5T0gPBh8qz/OprwvBd6bcWGghGO/U0h6/MTWG9CdSGU0DgOZcIpk
	 +/G1UTSea7Hb/2YkQrJg265J+YwNGrvGeKd32vNzS5w2Buo5PZb0hbn4r+XvDdx3pnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8JWDW9mst+xMefWJ5yU0vm48caQYfX+fUYS/IM/RK4U=;
	b=Oai6tkW+sMOaBenOId7dIPIUCaAxqm0nRzRRqAnFE+WTnyJeJc4EBopc34O4kKo+vfq9
	 kPtdGh9J6CmtrNwHpBVGGHeRAA1WqEYIyFXj2mAiB5pKPEPT6bd1cdfZrP2PvYz8j+UEJ
	 +7k6rIV/37qdklOjP6ZCqi84aZg96Sex4Oj86rEbDKvkhaJntHooQa/M1GlXDGmQBREfU
	 DhYAiendHiLZNy0lVFDwrDmE1qkFJ/HGUHVGO2tXq/dxxCZ5c7KCalnpn/7apAz3SlT+w
	 0rWvTxLeZfOEZuR4XpAooilwsHshR6YuOh2Du42RAzMrJRyyR8jiEBfKWHPXEvS7Cfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHFmanJJ;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CE7606A69D
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44CE7606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHFmanJJ
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so336771b6e.0
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378607; x=1796983407; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8JWDW9mst+xMefWJ5yU0vm48caQYfX+fUYS/IM/RK4U=;
        b=AHFmanJJmcOSqdg2V3FjgoAu15FudUu45+a0kT+JlYmJo9mkVjeKIBqF3li1RNYlFl
         y2HkfjlOzJ4hwUkb/6LO3L9zd5BjuE+w1+7tSWCIbBl6v3pv8TXVxr+LjQZWe9VYJcbM
         RCj3/OVR5Ek/MSSaizDCaMsMhy7CakgpfMLwhXRo8lTQ2qApLNa0G08hWisUyj6EIsR5
         vBxR9bIxzaZ8VP60zdcXdQUkW3YnKmxqeJ/gqdq8/ZN8XhwJg+buF06EsTUgqqszSl4U
         sIQxha1rG8Rq/+mBSdascX0HcymxNsa4dlCSBoaBN+c2y49tsZgk8phr+L/JeVjQusOq
         5sSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378607; x=1796983407;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JWDW9mst+xMefWJ5yU0vm48caQYfX+fUYS/IM/RK4U=;
        b=xtSoNCmDuf0ocIkndOWIg8tm0F2hbUwC64MPro/KDSWO+Z+Y+raTHkQzCSLl0rr9RU
         ze+ihmOmG9GbzFa96sv1BXicWJG8vImXnFqfZKclv7CPavCVSnr4JljPgDPzrMz7sCyt
         5q+E/2KGPehzL7/UOTLwN5+Y7I3sRsu3FSlJchOlsMpWdxTlvP2CQAlXOamCCEDX5dVq
         5wjyYEHGZjb0e+WZ1SRXaR0Az7Wrl7rl+TIw6WEK69jyKPUJyRBkqNsNRl/ZFmBgA7bX
         j1EGYlTcw/u7zIzPVC8h+U73V6nWcDUpW4O1t8JJ0f2hfRBsDm+7lfOejGBLqn+sRsNR
         SxfQ==
X-Forwarded-Encrypted: i=1; AL+hErE8BpqvFGqp4htmhx427jIaLe6ZzOlVEnOd9spUoeHkLY59Olx3DOhDvzOSWMOdqpOoqj05zPaPlhNWyYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ClRGUmP9ute90K5+0onPTGH3Ac9o6OMQ62DlATJRoRD9syKw8
	v7MavAjry1nv0a8eXeQCZOB9vjFu11lrVSxlDNoj/JBAUv0xPfuUmD1F
X-Gm-Gg: AZFdTZcfd+mzHGAehUWiwT2d8L8w4gxp6xHaj/yoVnuAbQJesLiRTqg8bNf2idgdDKl
	sJPdtNXuU4oIJvU+VkYKC0zEuWLvKpetmqPftXOr2m1H29Oe7A4hVt+gkpdT/y9Su1dw4TOHdfH
	K5guVub9nRKc+d5NHpWKuuX/ik4+3H34BDo2UJ2ROY2JJ/vnmHigENWynmeDFd06cJcq6C5n+D2
	l8/eyiNwW+R9iSo692RxIGAF61rQV0/1nMnLExx3R5+ugSOio4vxTMRcidGjnTwJD7JIA6oxcL8
	SBfehSLGNDTdL2NXAvQc1zgWBfdQ+iAhz/7junFulz9ppKEn+1qfXjNtBjgM5UMMNr75N5qjzKc
	kiyisWgzpv9o4odUEpqt/afc+Qc1cKog/fzlXqHFVdyKwRFobqxQ1K2dfjnVIdZL4sqJgxCNO9x
	E9vdmwqQuf0c8xDXE9NcioleSCTHrkGeEYw+1yW8mhTBtiC1xVPFecIJGD0ucX6PxVbcIurVj7I
	SpyfiWUm8mK8EfnmD/7SaNz0odfMiil5mKqDjdfGKpUiHBxomTeLMvpK7Kx3U1Uilx994mgQvve
	UbJLZH1Z5uy93erbcueTb0EloWG5RZRusl5VvcgQa+RX9hgJmvB+fAPc2JJENQsay5yxLphiajB
	xKFFn+0+R1+IgK8FBHJ6DWPWoXh1zmwHhz+315MNiv28bbBquyQjJtgb9uc5r1isRgr3kcnTOZB
	0GLyJhWeSEg/XYG3YGwBS9pZYQ4cSHrAu6X/m0CdYpR/h8rsGe2HNbfQnD
X-Received: by 2002:a05:6808:4fe4:b0:573:2541:17fe with SMTP id 5614622812f47-57f20706156mr1530057b6e.25.1796378607229;
        Fri, 04 Dec 2026 02:03:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:13 -0700
Subject: [PATCH v14 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-4-b691fec8097d@gmail.com>
References: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
In-Reply-To: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

disable_irq_nosync() masks the UART interrupt without waiting for a
running handler. That handler can have observed up->dma and continue
using it while shutdown releases the DMA channels and clears the pointer.
Synchronizing the IRQ later in serial core does not protect those accesses.

Publish the DMA shutdown gate under the port lock before the final RX
flush and interrupt masking. Have DMA IRQ handling check the same gate
under the lock, so a queued interrupt cannot restart receive processing
after the final flush.

Drain the UART IRQ outside the port lock before releasing DMA state.
The lock excludes competing RX processing during the flush, while
disable_irq() also waits for a handler that observed up->dma before
acquiring the lock.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 5e8a5aafdb6d..12a68f295b51 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -771,24 +771,24 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma) {
-		guard(uart_port_lock_irq)(port);
-		omap_8250_rx_dma_flush(up);
-	}
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
-		if (up->dma)
+		if (up->dma) {
 			up->dma->shutting_down = true;
+			omap_8250_rx_dma_flush(up);
+		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	/* An in-flight handler may still be using up->dma. */
+	disable_irq(port->irq);
+
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	serial8250_release_dma(up);
 	up->dma = NULL;
@@ -1330,6 +1330,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
 	uart_port_lock(port);
 
+	if (up->dma->shutting_down) {
+		uart_port_unlock(port);
+		return IRQ_HANDLED;
+	}
+
 	status = serial_port_in(port, UART_LSR);
 
 	if ((iir & 0x3f) != UART_IIR_THRI) {

-- 
2.53.0

