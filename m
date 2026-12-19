Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654808;
	b=SicCHpHMQdJocrjIbrlPfFq978NQMZISWbcJ4s1BsLr+lPSOvr+ODjviMoG/2AYTTHpn
	 vTOfJPYW1Uk35y0DAK0wjFNkIPhFup0yhlW8F+Tf4aqQ4Jh+yhplAcjKoidJBV2QHZ+2k
	 FFmCHJFYLDExDQXmQMW/Yw2MJ7sZjFAHtBZQuxHVrhGqpiBw6r/5QKKpUbWELxzw3vh4Q
	 Ut/+hZjhzHd5ZTNMaB5p7zkCVnSTGYe6ZUizwjueLs+oSFbLdX1LuJQJqiRTl7yV22Ilm
	 7cXSzZV9deb20ZqJzG0YeI3U9ZIXS/u6iCYBWCQ+DqRrYJxCUPz81Iu0Bbf+8ywjuJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bZFgF+3iPeohmqq/9/wO2oKHSEMjsyYfFZAqjmgkiIw=;
	b=yMxVNQTFuuM1HIwTpK6Dg95V1sNbWjJNHjX9e9sgmjDZ8Yiu+Ad0cRnvUgVcaZYU5BYP
	 fjrXplxjLHgrgQFPg+EMIZvnKMYVJ6dL5iFXv730ZjaD9I/zlFwy17xCuOPxW4VrWfNpf
	 pOS7ZaVDKLBweY1P1Hkga6h3M2T7lNh6jgTkSsLs8gkibxYSfN1KpPJowUJdoGfDjY+Du
	 RiMMfKUYX0/W/zea3g1oUCtjPXWIqETpXf3fQB7Bw/B0/wXFO9as1FF3TxUhEJnxj/Hp9
	 vE1bJ7udkq4KS24mTEU0HxTpSug8qlJhjR9pLcOQkzTFmtT8c8J+lYRxoCg3/P5QF0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZAoqpbQ;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D460606A6B2
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 04:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D460606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZAoqpbQ
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-483d290f398so1312004fac.2
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654806; x=1798259606; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bZFgF+3iPeohmqq/9/wO2oKHSEMjsyYfFZAqjmgkiIw=;
        b=eZAoqpbQHlX7mMoX6aAfe5H4w1zOuf5xv6Ul24q4sBJiDia9rKWsafrJ15klt/2VvY
         /YpJU2n78LI0HNrUR6iwbBZLQWqiKrtC96RuBBAWvBpGmNT93j9mPkXeobb7viUO8A0v
         cu1aina1v2W08FD8hvmJ/luyHO6Npb3ZXZ8Ef+FV7AIkhZcsGjEBVtEgmYndEICVsaSa
         9NosbHnzfrhWlDC9gMj7Q1HQB87ZbPSHdqgayKoKDGBGAqyCWIZcCcPSOFuc9jiipwt6
         zEyME+SiUTpngAOfJ/EGJSDFRLZiHjveds8hWThnZgTXOSqfo/0wlDdws5b99m3F8Rdp
         N8Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654806; x=1798259606;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bZFgF+3iPeohmqq/9/wO2oKHSEMjsyYfFZAqjmgkiIw=;
        b=CH5J1JvhrLXGix6jWgBBXfx9+VFBd9k/p4oGbtxuBvRNRYQr7m4rG42tM0dIPJQ2ek
         61XXCUmKglaY4H61kDz4IOKELTTLadJasLMAhmj1qyAUZloeAcdyU0j5v0Ec/9S9Na4p
         Yx+0vEYvEH7/kJUiHkMvZxoRgXX/AAYUZzJ6sX6PzCegCsRnrxd5TYjHWSJfXHnw1a04
         oXNO49wsLhpy5Yw5QAL1MQN3yb27IzNV9bToq5HJRDByPn4dN6YIYleu4u1zj7z26WGl
         MFyXNPayl1fLjlRWo0g+IRaDXtfHC0ZKN3Xi7UyYdPV/Q2ArIK3dhaPK1vHKN+Ouo7/X
         AtqA==
X-Forwarded-Encrypted: i=1; AL+hErEvJ/SPDSkXVSEGb0cWiPc622LVa6ksL7Qr+rTW/gnZaDWL4LUoESfZFXxtFXqObmvGH9jex0V7ibe4tR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrEoJ5poqwD/C+lvpAATjlUyKllyC9kaOZNOW6XDO9gf55Cemh
	tKre5X8NOK6X9osIvTjmoiQJQHy0JlyOXZiuiEW4y3nwMue+Hj2SuIgW
X-Gm-Gg: AZFdTZcm1KBqhqZ1nnd6XeypK2ZWY/+Gbb1ixF6MtluI0zKllEUeASJhCmZ8JH0Pkno
	IsKeQcH0whTleZiJ3a6FwXRF1beAXUd07kF84gXumTtrhtHI6DCZurrOPJcTdHlP/F8+FOYoS9p
	O5T+BOSK0qsefej54O/VoWbCm+e6k7QIRb0wGup+mt9H3EjLGoODUCU/Q/npUOhKwgR3djLUZU3
	Ejnx8fugBYcbp+uAq+5uS3osIEQWTciezSYTaLdEXUxKOMA9kNXqfgsdO4XzCSBLrLMZXnZK+LI
	WNx+m5pHJdqa6BnKcyEJzr0a5RVmERQtruL6vxSOmDvCbsRh8KK5JtRBbIDcVUk3mTHQYJ7GCqh
	/B4dCg7C+GeUqnHc2cNB/PalLnmX9i7J/9Eop5sXNjmumkC0VmMGAV8lMTBc5Z3fSityDmEK3pp
	YiBN9FkIyuE/pSaNdyYPDsgvMQ1Fb2465QuWNfeMU8t8GDwPrXjUChk++N8h/vkhwJ++pQ86sw7
	/fUhxbSq9Mlu4jb+NJXAoznxIip31YxKJ52WaluNXB2n8Ny6spQiFT2EsWUgJB8n7089jbGfBuX
	W86pMiD0kYJU3EfiFkrx5PbojjdVw0nyDO8bnSeRaTltndw6D2C3rVATGUnOZKaZwWPDVIKdz2T
	3z6o/hNLet7O0ToBKtnU2Ig8BV98T3aOGog3ZV7aiW0gt9covT0Um2Xlg05H6Nq9e2vBu1vUtws
	LyonYfeCvV/bB89cVBNjIHxi4/bRi+Dduu//w0+XtjeNdmEma9ym9K8r6D1aZBfTq1ympbQFAU8
	0XY
X-Received: by 2002:a05:6871:3856:b0:485:d31b:7764 with SMTP id 586e51a60fabf-5121f6e9e78mr460257fac.34.1797654806139;
        Fri, 18 Dec 2026 20:33:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:33:00 -0700
Subject: [PATCH v18 10/15] serial: 8250_omap: quiesce DMA IRQ handling
 before shutdown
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-10-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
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
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Lino Sanfilippo <l.sanfilippo@kunbus.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 linux-rpi-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A pending UART interrupt can re-enable receive interrupts or restore
TIMEOUT_BEHAVE after shutdown clears IER and EFR2. Draining the IRQ
before releasing DMA resources does not undo those register writes.

The shutdown gate already blocks new DMA submissions. Check it in
the IRQ handler under the port lock as well, before processing RX
or changing the interrupt mask.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: 9e91597f2423 ("serial: 8250_omap: provide complete custom startup & shutdown callbacks")
Fixes: c26389f998a8 ("serial: 8250: 8250_omap: Add DMA support for UARTs on K3 SoCs")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index dbbba5af69f8..e1fc84cebfb1 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -820,8 +820,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 	flush_work(&priv->qos_work);
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
@@ -839,8 +837,11 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_IER, 0);
 	}
 
+	/* An in-flight handler may still be using up->dma. */
 	disable_irq(port->irq);
 
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 	/* Discarding RX bypasses the normal end-of-transfer unmask. */
 	if (priv->habit & UART_HAS_RHR_IT_DIS)
 		serial_out(up, UART_OMAP_IER2, serial_in(up, UART_OMAP_IER2) &
@@ -1344,6 +1345,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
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

