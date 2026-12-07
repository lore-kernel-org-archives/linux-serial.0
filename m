Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676383;
	b=t9SGowjmMtGb/lnNKO3VjIkV+1uLj85DeyPIQxAlHzOKm0ylZQj7rlVpYGBWdehqx4US
	 4j4jIX3SpV08Splk6Pn8ClNlBtyfghYXkmmnsFJE09x1wF+g5S447xVFsZ8Whyf2GwAw7
	 cpd9I7+WlEFROHCI6f7ATkGDy5zNwjyohusG9wCyiGJczyMYI2nIvJDf9sU0fIRK0Agio
	 TE/5FFOykXE/5g9HZ/0UzhIzZJ/97Vy+as7QL6E7LuAvVLJOpKDTvfh7PgrpPm9a+cq6G
	 VimGlPKCXMrL6njkh4uXdPR80eWZjVU4HxdwF4j+mIdy0yhZR6IeZwhKQYnNzXpNZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
	b=TLqC+vovP2vln2Lxg3mLF5xlWEHySzPkqT9sVw1STpHotTvgcmXbhTsw7DUthRSbt7Q/
	 McwNpHZK3gUQiapbtiLXKyzYMNrFIxXcxVm4LcsIuXUrcDnP4PYGjiqqIN1PxGh4Tklh1
	 MNub5JfS7WcVZcGYhjSTgMqoXxgdmvNR1b0Xdt9KMyjbrAdKA+cluhpvhe74dIpQQWbeh
	 UKlbWabLzLVgNwBUeWXUJ2p3khK0f25CI+/kKUL5W6VjK39W9UP01FeBU5jIh8gZtF/OB
	 GTFyi1br24LVCffLhDG+pbPNxh3VFQ8lVO0Ch3r9nNwCPbj5SFWK7BFge3ZoaV9Inkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhVkxR5A;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7850F606A32D
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 20:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7850F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhVkxR5A
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86408192288so201842a34.0
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 12:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676381; x=1797281181; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=IhVkxR5AQ4u2KcqYk4KxlqkrrxLh7RHuEq2lstzms9zspSI+JwAPnjRBNVLMoynuI4
         gEhb5gUy2wBcnXvmdGuS/0ip3sVpgj+YRKzfgN32VcRGNgvWZ4lPHh1im5eGDpMSnRPm
         VL4pTT6WvcGGl1VKdUZFs3iCrGXOaOkcr6ykAk4gD05/+9vf3bizpLq3Jt1FHqgqu2r6
         XdLsNm8/wFpKDpQi4fLGX+zADwS3SU3TILYYkj17Eedx45Oabujv5YvR/uwFl9ZGC5s0
         fMqO0Fbbe7Zh9bmwqXkex4/JRGK434zD413J/0Ja0RshcyklpEpjBqiuVi/Y7VdhG0R/
         ngig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676381; x=1797281181;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=25Q8u0b8+VTX8WuGPXkLK+/sshMCFkGOMKqzTg2Z1DvH0eHYx2y8hH6Y6xdWRw0dXz
         RtEQrOhneYCZkE0XXNPa+h7mZ+eE5v1qWKiDzQPjpIphD3RgVYBtq0wM5JZNCDI8OGrS
         f4aQnsOFtwSr0QQgdk3wzbYp0FSu6+0J3DfZfdYQfLqfMlaGcV0udWnk6/EsNSk5NsRs
         OarEkLd5vcGSNHzw1vrrEUmwlZCrRgkVIb187C4+L+rTJ9nVVIpI9EsC0XCO6oYAfDoZ
         gXMBXL1Hll7/lnMqlB4eLXDCEdO5GdA17rrv8z77/6AmUmAhg01pAMLaj3a06JT6xxzs
         dcwQ==
X-Forwarded-Encrypted: i=1; AL+hErGZcZQa5FiCamvZb7bVr4HilevjejR0NYJkkkmqeL+xsSDpLKNY+vAb/SgmdZ2sy+d3Eo5IZ/b3y/xwefs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LVhuuBndmF3fg82OfK9DCbBZzh6sjKw57ZzAawXlPX3ejI477
	k7GxzxdLWvKKh993fog68imLMn6U3EEif88wrfRYLAVZ/Vq/OqCXyV/Z
X-Gm-Gg: AZFdTZf1I+QKJEaQD2N8NU/I+L122KuEnvPEa/XKw68cC7+GAfiKWnwWiB0SyEh8swB
	50LJWSvqCsR+CDjNETa1vPm3n4uGBCA/VJIJw327Dam96bckc7yZwFNdsJcKGf3D1RHfGEJVm8K
	SRYkKfE2VF+WuWJju8WVS8lHEP2A77BBTtwQ7q+q1scUQy1jtJm/uC7+bDOk1LrtEJUbDixuswO
	/3BLH481SgM4wEy9PNBWsiIZqtXlmbiLew4XnmJdOhRcteHRFc63VAYVrLRb/ZpzEYlzJdIDzCx
	VbLQgEq7F+bj3KEfmyyH9M0BZfH4ypSDN6RsZY4WZ95VjIan8XUU2IXD45poKK/10LMCWrRBn6+
	dH4z8OeXPvtbY5VYj6mOgdAu37o23e4UXmiuvARquDn25r4p3hJGH3BgIQzjGSdqFyyO47o6B7U
	Nb8+3cflsDA5eoWLibGMY81nIqLzer7DL+E+0cIkyFoYAUwyjiTJkgBQqzWJfHt4jR4mVp/Wb2G
	NaI6qFvc5/ad1heiDTljtmpzGOPwI9Dv1zckGabTskzBoK9ixRPAOrErtFvxH8txGvdMkOT+1zG
	gTUOv43e0Li8Yr9dvcgI/+iQCYAKj0O/NVlXNw65we/UpEkDoKNV3jbdyp3pJ2g2gu4+KOT3BbS
	e0EuRTcqQZwJupwgwcOopcR2kIbqPUnl7EIN3NcjRlpHWebbQEsywAcsDSbjZp0Yykmok6W4M3S
	irauKcijLvPV0hvDhZ3BA953vS1lW6Kzpaavq9yYCqiW+ldKfZsl1dK0M=
X-Received: by 2002:a05:6830:4ac9:b0:862:c9e8:5781 with SMTP id 46e09a7af769-8642a1eb6famr654113a34.1.1796676381407;
        Mon, 07 Dec 2026 12:46:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:10 -0700
Subject: [PATCH v15 1/8] serial: 8250_omap: separate locked TX DMA
 completion processing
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
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-1-89aa2d4c614c@gmail.com>
References: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
In-Reply-To: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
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

TX cancellation will need to finish a flushed transfer from process
context with the port lock already held. Calling the DMA callback
there would acquire the same lock a second time.

Move FIFO accounting, delayed register restore and THRI handling to a
typed helper and assert that the caller holds the port lock. Keep the
lock acquisition and shutdown check in the DMA callback.

Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4484bc25df66..f89eaf9962e5 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1080,17 +1080,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
 
-static void omap_8250_dma_tx_complete(void *param)
+static void omap_8250_tx_dma_complete(struct uart_8250_port *p)
 {
-	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
 	bool			en_thri = false;
 	struct omap8250_priv	*priv = p->port.private_data;
 
-	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down)
-		return;
+	lockdep_assert_held_once(&p->port.lock);
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -1123,6 +1120,18 @@ static void omap_8250_dma_tx_complete(void *param)
 	}
 }
 
+static void omap_8250_tx_dma_complete_cb(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	if (dma->shutting_down)
+		return;
+	omap_8250_tx_dma_complete(p);
+}
+
 static int omap_8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
@@ -1159,11 +1168,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		 * the DMA transfer. For transfers smaller than four bytes we
 		 * don't bother doing DMA at all. It seem not matter if there
 		 * are still bytes in the FIFO from the last transfer (in case
-		 * we got here directly from omap_8250_dma_tx_complete()). Bytes
+		 * we got here directly from omap_8250_tx_dma_complete()). Bytes
 		 * leaving the FIFO seem not to trigger the DMA transfer. It is
 		 * really the byte that we put into the FIFO.
 		 * If the FIFO is already full then we most likely got here from
-		 * omap_8250_dma_tx_complete(). And this means the DMA engine
+		 * omap_8250_tx_dma_complete(). And this means the DMA engine
 		 * just completed its work. We don't have to wait the complete
 		 * 86us at 115200,8n1 but around 60us (not to mention lower
 		 * baudrates). So in that case we take the interrupt and try
@@ -1202,7 +1211,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	desc->callback = omap_8250_dma_tx_complete;
+	desc->callback = omap_8250_tx_dma_complete_cb;
 	desc->callback_param = p;
 
 	dma->tx_cookie = dmaengine_submit(desc);

-- 
2.53.0

