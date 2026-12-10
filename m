Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938606;
	b=HYsN8esSVsqKg6pQP5OK3NE0MXlwArPAcRicGH1Kd5pP43RnAe3h3pZi/tjw8nceEUWz
	 WakAnmGYJS5Y/BiLQ7SHr9MHAcyZ5e072aQVCvwmJWUYT20Rg28plu+kJsdl7n/tRoy4w
	 h5ZMZMLvxg0fbaHDR18vh7wmgSmr3K6VGE0BVo4P31GDI3WCNH1tHk8cKp61TqUh3c3GU
	 imN7xxPyZie6o46/ygGTLMEcCKY7GNUWm2RqlfkXnf6S8Zte1UBcN2s/jlk+bIVPPBkYV
	 IjQxQZYmOsXTgNBT9c/nqCr/pBHrYQhqdegczNygF+LB5/a6YcMaxT+HxI24qk11VNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nw9e4hHwVhnyhyZLM6SKdDaDG2omeQG2+SSukzHZygI=;
	b=RcEBkOkEtI/cIILncKAI+3ROQUTpJKqmVSu4j0malfCeOoujyV8avudidjyXaHDIO4zO
	 v8AEt7Tsw3IK9i8GIMykK+be6NNtTNBODIXnotPvBDXslvD0JB6kHhAf/T0g8FwpMUjxF
	 2RX5BHjQuBriJcanhsdlDO4Z04dyKgjWskOlIT5z6C1nUgQwarriRZtPAVqCpfFyPPAWf
	 xsQvqzhP/smNHcH5DBA5WEmadKfdj8x0PnuOHje4m4i6kRV3RZCZZKomFREFSlBSkKDFq
	 m76QaSU7MK0K7cZ/fFRk3dmiiSYDgKtSVGnlXEp3xhOmFLXx4gS6ncMkhJb3ycTfNKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6CWi11S;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D50606A69C
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 21:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D50606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6CWi11S
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6e560e00a86so49376eaf.1
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 13:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938604; x=1797543404; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nw9e4hHwVhnyhyZLM6SKdDaDG2omeQG2+SSukzHZygI=;
        b=t6CWi11SOqyRkZgYgB7AhULd/hbLfQyN1EWz6zXbuCS0azoQyc5P/VaCPJP4zc+IA9
         WtKD1oLQEq/oyiV9WN+gVdJbvLWlI2VJsQW92TMpgsTePMuthq9SO4eZI93IvtzUOvba
         e9KFhLFoFQIxM76yoVlUQaQol/+ytnmxs4mJYtGezVq42I/O2Ar047XXb6g+lcYfTvi9
         YWjH+FkTOyCaQShz3bVSvcedfZ2wvPSJgvZHXSI3eCr0WlFUmxPxi2Llr7uu/ymLnRC3
         5tVlU6LJbS+2Ga9e9xXx8EqHYXV/PoydBY7hTxRaxE1iN3rdfKljztqlqqYY7qUrkWjs
         Cejw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938604; x=1797543404;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nw9e4hHwVhnyhyZLM6SKdDaDG2omeQG2+SSukzHZygI=;
        b=de5e0K3v8w9nGer15zSfV6cMGBGexwyZO6/8qWYVzEnr702C8MiJf9YU0bGf4ks7LT
         Hh7rNUaxEs+vldw7nMxbu14DgKoHR0epiVMkq2cAjyN8C0psNC28kKt1Sst4QmeqG27Z
         6Po2KpVY40IapdB4wa+kpoiw+degb63BHqSMhtfLAy/G+E+q2GRenNH5QBEBnOAgPiaC
         Hwkj5kxMCyFdC5FufvNLgrQ+NHIdjSYASzN/fEIONXFp2WmpJyuiI8fHpUDwLmCWQSCa
         1+cN38AjHuNgnEThTGn+HI5d127flabWFPxPAjdA5xpPdQUdBYKWkQ5OvF0XfeQGV35s
         8y9A==
X-Forwarded-Encrypted: i=1; AL+hErFzR0OjC2rMDUnFms/w79i457+x6qQGgM1SZewyJEhiNz5oW9yy44wtihjsBonljJ4GIsfYMhpX39lGQxo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9L1DbchLpSIsNszdx+F9sltr6u5ucHeciua4nEnrbfVuQSDsM4
	z/CRBYMx829RFGeqg/pjshCMtRVtPGmNzI6/37Y1XFlD89QKf1ljLZb5
X-Gm-Gg: AZFdTZdiU3R86V4dBxwYLhpV+93zO+H2rzr5qMFYxbCoJRJp7N6/a+V7d6JwK+gYq+w
	LzcOoVDoJnQ3A3MYLCEKpGDruUVWA11TB0kQpPZIZwqdW0qUngPn+UVMr6A5H00O+b0d0CvCl/2
	+nbMprR2Ita3afRTXgKMtXiXUji6tPJESWZnzPso7lKPejdM1ALEt+0kbs74/J3S2ce2s76TM4G
	dzri2QJm22Si3538RwDOLl6AUQNEW+vxnqnjCsEwd4AGXJ6r1QEfYWmwPpRMtsH6I6FdYewHUdN
	9i6+H0+9jyr3D/xDGh99wm3qi7ed9xvdXez9PuKwWzV/d3CQt6X3EAELcZmUc5E4cYjzP2fQ1GA
	kV7Iu/HqwqReuuV11KF/woRJjoNDdOaWxP1p6y/IVijTEW5tBBKH/dBxxfcFTnl+Ybeaxo3Qf14
	UyRzKP6YgNdb0FeUtPeE+gUpNov6Y2PdmmhAjNXCqM9OdWrFROWoaiAX081p7/ra4t5qFKpV6xO
	U5+TtfdUjx6J0VPiExtDHptdzpnEGfQCS67VFTEH1imhJjzRCDwWKjT26tbjeL5O4b0KPLgUPfX
	zWTEDCwu/xZS6ZqJM5OwmGpUsOP8XkYIBBMMIExQWlyutr0aEVW3Pmhvy8ijH+mz+GquwU4RjNZ
	HTbc+yf1Pf6SyUQ/micvvt2UPA9BheBofLHvZWYdph4RJnZJFtb0S/37hAkuaTi3Qva9+WzsbS+
	vxSRH/AAFhdu3aDtZGeiTIVQKPxYx6pQ9s0SN3WSeqi2QvbJ2/RsnqZVr7BFGBQIm8TK67Ntb9Y
	TAm
X-Received: by 2002:a05:6820:1889:b0:71b:7a02:9597 with SMTP id 006d021491bc7-71c4cf62d7emr297355eaf.50.1796938604425;
        Thu, 10 Dec 2026 13:36:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:31 -0700
Subject: [PATCH v16 8/8] serial: 8250: retain DMA resources when
 termination fails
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
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-8-1c9fbfa68c5e@gmail.com>
References: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
In-Reply-To: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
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

serial8250_release_dma() ignores the return from dmaengine_terminate_sync()
before freeing the coherent RX buffer, unmapping the TX FIFO and releasing
the channels. If the provider fails to stop a channel, the DMAengine
wrapper returns the error without synchronizing its callbacks. Hardware
or a detached callback can then access the released storage and state.

Checking the error and returning early would not preserve their lifetime:
serial core frees the TX FIFO after the driver's shutdown callback returns,
and port removal can then release the callback context as well.

Require successful synchronous termination of both channels before
releasing any DMA resources. Retry failed channels after a sleep outside
the port lock, leaving channels that have already stopped and drained
alone. Keep the shutdown gate and storage reservation in place throughout
the retries.

Start retries with a 1 ms sleep and double it up to one second. This
makes short-lived failures responsive while bounding sustained retry
activity; neither delay is a hardware timeout. Report the initial failure
and ongoing failures with the elapsed time and current RX/TX error codes.
Track the five-second progress-report interval separately for each
teardown, so failures on different ports are reported independently.
Report recovery once both channels have stopped and drained.

A channel that never stops can block close, hangup or system suspend. If
this happens during unregister, the caller also holds the serial port
registration mutex, so unrelated UART registrations can block. Returning
after a timeout would let the caller free the TX FIFO, power down the UART
or reuse the port before DMA and its callbacks are finished.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 48 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 768193845734..bad7a0a3e5c7 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -577,6 +577,51 @@ int serial8250_request_dma(struct uart_8250_port *p)
 }
 EXPORT_SYMBOL_GPL(serial8250_request_dma);
 
+static void serial8250_terminate_dma(struct uart_8250_port *p)
+{
+	struct uart_8250_dma *dma = p->dma;
+	unsigned int delay_us = 1 * USEC_PER_MSEC;
+	ktime_t start = 0, last_report = 0;
+	bool first = true;
+	int rx_ret = 0, tx_ret = 0;
+
+	/*
+	 * Shutdown cannot return while DMA owns storage or callback state:
+	 * close can free the TX FIFO and removal can release port-private data.
+	 * Retry outside the port lock. A permanent failure can block system
+	 * suspend or, during unregister, other serial port registrations.
+	 */
+	do {
+		if (first || rx_ret)
+			rx_ret = dmaengine_terminate_sync(dma->rxchan);
+		if (first || tx_ret)
+			tx_ret = dmaengine_terminate_sync(dma->txchan);
+		if (rx_ret || tx_ret) {
+			ktime_t now = ktime_get();
+
+			if (first) {
+				start = now;
+				last_report = now;
+				first = false;
+				dev_err(p->port.dev,
+					"DMA termination failed: RX %d, TX %d; teardown blocked\n",
+					rx_ret, tx_ret);
+			} else if (ktime_ms_delta(now, last_report) >= 5 * MSEC_PER_SEC) {
+				dev_err(p->port.dev,
+					"DMA termination still failing after %lld ms: RX %d, TX %d\n",
+					ktime_ms_delta(now, start), rx_ret, tx_ret);
+				last_report = now;
+			}
+			fsleep(delay_us);
+			/* Retry promptly at first, then limit sustained retry activity. */
+			delay_us = min(delay_us * 2, 1 * USEC_PER_SEC);
+		}
+	} while (rx_ret || tx_ret);
+	if (!first)
+		dev_info(p->port.dev, "DMA termination recovered after %lld ms\n",
+			 ktime_ms_delta(ktime_get(), start));
+}
+
 void serial8250_release_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
@@ -586,9 +631,9 @@ void serial8250_release_dma(struct uart_8250_port *p)
 
 	cancel_work_sync(&dma->tx_flush_work);
 	cancel_work_sync(&dma->rx_flush_work);
+	serial8250_terminate_dma(p);
 
 	/* Release RX resources */
-	dmaengine_terminate_sync(dma->rxchan);
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		dma->rx_running = 0;
 		dma->rx_terminating = false;
@@ -600,7 +645,6 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	dma->rxchan = NULL;
 
 	/* Release TX resources */
-	dmaengine_terminate_sync(dma->txchan);
 	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);

-- 
2.53.0

