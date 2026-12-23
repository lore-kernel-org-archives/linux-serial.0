Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996746;
	b=bbQb6fmfZqBJu4t/JK4boc7FMd9HcRvYDitQl7R7bmgOo3lG9vaWRuQcOVgGNCwRfGlb
	 j/B7bwJfW3K5KqS/BEwvSeELRSQ9QjaN7UcPSQF74+vG4bjk8RSG1sBw22oimw8RfuDtg
	 KTl4CnNu0ZqevYo13Ol8DZOJLC05LMDuLQrA4MGZSwcNQh0LzhYhnqLWUHOTPywjZfV7u
	 YHbJNCilLmYX5gnLurwwhTvQw5jrjzEm1XbsE/VzFQ/Kf3o24lSB02xBGhaI3yKHsqMwe
	 eEMz7S30yC5k5XU1XRKYV+cG+5/D0yG6gCcrDbRpfx2y2/lZ2dX2udL4qNe7CNf5xzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=r1l4BKfjWiKOxzkcbWm8xoLHa1xt+UegRdl/16YVBq0=;
	b=PpLdgbT12CLax01S9bPp9WhqWGTOK3ImcPkfkl5DKqSOOnZRG0N4ZocRJpYztJuydus/
	 sTw/MRdTZ8V7B0f3G7RcSuGirCETckLDFIWVNLRYkfL6fCHn+vzm24Ow4sBMzGlCTzT+Z
	 8jufKXW/gmh3aBf0UyLuA3beXWXShlqrs22QdTalbQkM7vIjXJc/tMNmL0HxJ4tFhDpqq
	 nyphxqHSp19oBlMnfaU1yALoQ5G2NG+3s5nPhqDSIrycvKg97AnVlv1Ta8Ya6xby+9Hz+
	 il3Wzj3kO1zb9TyGyObBTUBRLV2ph9hFhpVuP3DRu+icQ4e1s5Pr0PrXDR2TsvKdvgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9VUYmYn;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FC660A6F6F
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3FC660A6F6F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9VUYmYn
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8654be80da9so929204a34.2
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996745; x=1798601545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1l4BKfjWiKOxzkcbWm8xoLHa1xt+UegRdl/16YVBq0=;
        b=V9VUYmYnY4l62g6QemPznCec9qTRzXIW4phbP7YRkU+Nf5V+aGr+AtntwSPATgBBKJ
         u6nYQvTlc9D4z8Cd9BFhGvbMds7jaQd6KY3EuJR6A3/fpv4hJTiQxEHb/fevH5+6olep
         1OdxH6HQ3lZrOxh9wixjdUJ1mo0HM8xIsgnmtLVAhPvwYZoWsoB25rX/DPqucugNFGcS
         zXVYJ+dJo2IIu2JaVBBCi5esFnH4UlRPNk1XqbdXz1thAk99K6/RXO4TZSjCL4jz2iiu
         xA64swNnu9RqEG1guB2lB8t/GEWkj+ZNBWb0G63sY7BbFuCACVNyKgTNkxMjwexxNFsH
         a22A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996745; x=1798601545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1l4BKfjWiKOxzkcbWm8xoLHa1xt+UegRdl/16YVBq0=;
        b=K4LJL4JucFLIKdrbDAyEGfIgwA5xc7jSu14sGiApHDiTbvX+wl5bDLQs6fLVwh+k/6
         wTPvjKw36wg2mP3G6oWwpwEOoR3uZI4qPreGPjNOpNsISTxdEVqD9rv4TIG9ZkMSObxJ
         oHMoD+xHWaUdNgCJQRUNvXYIV2j8ux51l0kdSSUikC0459rWQQk22dV/JZQtAJ/8V/JS
         KXK49KVW2c19RJeq0vH1Isfw2Kj9mBWni03EsaItp6yFcUNMeddgVIGBvZmLvMdPvv0a
         Pnzpl7ycQjlYpYurm77tzlygftuQyvcKXQxjUwNAfQ3sZSz6IZCt3AeXawUf5vrt190W
         +dYQ==
X-Gm-Message-State: AB4q+uEhneyLiNV8p7xUBrOp6jMotyspveIXDKuGe0hO+RDvYc16bGvR
	bBQshtJj555dd6LP4cQwXi8KSNFWMUq/HLihjJd6nWNgB/lLN4ok+kBX
X-Gm-Gg: AZFdTZfYv4Rv49O0wDX/Ylt+L8YxL/BEKpSYXY0CG7a4YK1XSrzNNEUx3KHHT+aXmjr
	0SGgOrVxLYyxo8Pujgb1gq9mjtdKAkTxv4ksDjwbEqAghmCFV8UMT5qnWKoLf4p8EoFmvmjCo3f
	vipfjiyTuEWSl3+/q/Uo4GMem0yfBvUca1KTxCjq456VlgJXABNJdT1AXRcQXReIQBodm3rqbs2
	wHtLzVc48pKYdCyR8woGKJF/IZerFr2a0t0gFdUwneIEWkUaFBBocZlg7mEPcfrSFm38rFq7JaB
	g7xvVDJMQIyfMRMi/DFK93SJ7KN7Zy4Knja7puJEFvuE3RSH2PVlWmOu8g6v+vO74ACubOGcC1J
	RPYryY8xfpANQTmySBRIne//8aoGZuL2T2GTRa6jht1lcc3UKVvwE2c29iaqSYt8gkR2d0SEbNP
	SIqSWxK3AdXaURV5p6WqAUjB6CKwc+Ljh9WMMHdXRcNV0nk7d6rVr+asqeIfUVOQXtIPwEu8B9K
	+YUkePzMEmc8iz3zrY4F0NkqCZQGrlpaCiOOF47Sxsvp6ewfQWpzTMptdZEQBuii27azbt2lvof
	soW+1uRiq7L4SJEzmGFqXh2iNWuMBt0KtNGj2tSFswNWA9KrHXBNJoehHGklOyalKHlt++8dEFn
	FMIHwk7BnS9itfFOmJo1nVCoURHGvAKA/Yz9oGG2PBBgZCwvDn4uyFEEGHq6cAPzRZdmAXLpIik
	qCJy51vL5aE6uKscvoN7eMeSxFPXugC9JQZOzQeVkpZSwYOkXT0u1eqp1wqIaWztAK3qJBaFtE/
	5M=
X-Received: by 2002:a05:6830:439f:b0:81f:acdd:bd0c with SMTP id 46e09a7af769-86683ffcd54mr3648132a34.12.1797996744837;
        Tue, 22 Dec 2026 19:32:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:56 -0700
Subject: [PATCH v19 14/26] serial: 8250_omap: quiesce DMA IRQ handling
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-14-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Raul E Rangel <rrangel@chromium.org>, Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>
X-Mailer: b4 0.17-dev

In omap_8250_shutdown(), clearing UART_OMAP_EFR2 before disable_irq()
can let a concurrent interrupt handler still running on another CPU
observe changed timeout settings or submit new DMA after shutdown has
begun.

Keep UART_OMAP_EFR2 untouched until disable_irq() has synchronized
in-flight handlers, and short-circuit omap_8250_dma_handle_irq() as
soon as up->dma->shutting_down is set under the port lock.

Fixes: 9e91597f2423 ("serial: 8250_omap: provide complete custom startup & shutdown callbacks")
Fixes: c26389f998a8 ("serial: 8250: 8250_omap: Add DMA support for UARTs on K3 SoCs")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Peter Ujfalusi <peter.ujfalusi@ti.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index bb5dbad7901f..f32d60c6a0d0 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -956,8 +956,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 		port->status &= ~UPSTAT_SYNC_FIFO;
 		if (accessible) {
 			serial_out(up, UART_OMAP_WER, 0);
-			if (priv->habit & UART_HAS_EFR2)
-				serial_out(up, UART_OMAP_EFR2, 0x0);
 			serial_out(up, UART_IER, 0);
 		} else {
 			up->lcr &= ~UART_LCR_SBC;
@@ -966,6 +964,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 
 	/* Stop retries before synchronizing the IRQ; neither path can rearm it. */
 	cancel_delayed_work_sync(&priv->irq_resume_work);
+	/* An in-flight handler may still be using up->dma. */
 	disable_irq(port->irq);
 	scoped_guard(uart_port_lock_irqsave, port)
 		unmask = omap8250_take_irq_unmask_locked(priv, true);
@@ -973,6 +972,8 @@ static void omap_8250_shutdown(struct uart_port *port)
 	if (unmask)
 		enable_irq(port->irq);
 
+	if (accessible && (priv->habit & UART_HAS_EFR2))
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 	/* Discarding RX bypasses the normal end-of-transfer unmask. */
 	if (accessible && (priv->habit & UART_HAS_RHR_IT_DIS))
 		serial_out(up, UART_OMAP_IER2, serial_in(up, UART_OMAP_IER2) &
@@ -1455,6 +1456,8 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 	}
 
 	lockdep_assert_held_once(&port->lock);
+	if (up->dma->shutting_down)
+		return IRQ_HANDLED;
 
 	status = serial_port_in(port, UART_LSR);
 

-- 
2.53.0

