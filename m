Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378602;
	b=MtA0kY0nbV889W4mkPg4OE5uRhtQwlcNUFofO8b0i7W5VKaUmTuXXR+L6UuoWosg7EBg
	 UG6yxFsEf8TjJrtrps6WsWl/vg30KCFkJEopYVD72EtlcmbKTe9bfFfzH5ZuaOmyjc4la
	 UrcH1BfSunbU3jzHUiTRylOv0hvPjttCsiVfvaT29iCG7otuZH5ai7tRwLvm5qDDksgFE
	 eJ3yMwBbR/YAT4sNL2twt8xKiEFcKxUUCMKd6K68o2RBFZvEw16kjCQiYTjU0KwPoA99S
	 v961+fb4dPI6GFuNcSNjsg6ZjMK/GgUsxNwAFAm2V5/D/4Av/WieTorISeqqurjNZoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
	b=kqlODv/fxQQl92lsNatgNlo4XG4351js+suVV2brf2xjIFFyjv1OyUGj5FgDuLXSRien
	 ZNSDbKSGqAU/Nx62DFTNK6kwwAJxbEL7NasPQUaqlLw0HxANbSb6dcXniYCeOjWTNaRnW
	 VIAfR32J1dv6A5bY57dT26ZNZ05kFROv3YxG1z4BRQIYbxPgKoMm+RqH3Wl5v08UPi1LK
	 cKF1ko5Pz/3fGJFYuzupGtg6v+tgYgrvYYaf3o3LTgCNAQES0YYn8ma0H51WEJfS875xe
	 GlaHObIIQbL+hLyv17oYNzLj1f4x3Kb1kOC8NEAw+NRylULZWnmLZ5MXutDe7MekDiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x8GuTzdC;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69174606A684
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69174606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x8GuTzdC
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-57728d87699so322422b6e.2
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378601; x=1796983401; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
        b=x8GuTzdCkFg6xb/s3oYf0O/ouwMEIvyDJa4hZiwdSJeHcZIA7qAcC1w56oWPI7ozxO
         OnILzVOvWhfvFhpz2cK9jM3w0UEtc0xJki+SQcrRtBisOowqjdgDA7+dJmYnFMcCcRoI
         xatsbQRfOaQ9Mblfn//Ww4ntjUs6PGAwoi+XtjzPQmD86uej3Gis4rTiUzsj84IOe4Vb
         Y3VjQAxlOW+CIiNVy74XbCTq91k/ZjaLnj2h/bipZVB/PUyQJy4WrJlqOnzAyI2tg1VS
         gUjj1OjXH2jfq+IDiwtd3nrKErSUoC8kYR3gniUOh9BfycyfwTWePy2iH5rMzS/0n34w
         9/ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378601; x=1796983401;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
        b=OJRiC2qlOV2JuvqPb7mkg4688s/3jFTM5j1McozfQrSdHxQm1DxLWv1uU0heqaOeD+
         F/6hywFVyltALbLvIOyqDWS40eCBtaq3gF8MD/jwLWg6zGa+nAdMy/74SbMt762Cl+gD
         jQgAd1JxTEcjgo6vXAammPSfgxB4d4N/Wd6tGBQAHW6if/s0KAoKsNYAuXzw207OOBbF
         u9jpA5UJupd3og2tiQSZRqkCmmaT0p44CV50ZOJPZfwewAVZd9CthF35xrY2cubNzco6
         o1Vma3nWNsQqoeaFTcs1SRmsN3DVY/VkvySGmKSMDmGgz8YbjnB+eYWSzliwenUATMn7
         YJoA==
X-Forwarded-Encrypted: i=1; AL+hErGXlx9acICEzYXQZpP5rpaYKTnkOjNLx+XLK1hrVf+quc6zGvr31mY1de1OrmajiVYziM7/Qk8bSUs4qYc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lSKzRCevl/dMPZT1T+DDAZeNdqKKtYBSxgZykS713DQSjDIWS
	vGcWORYJaRvdqbjUcyIZ1jYOgi06LOzBsAlidmSgMTr6XqGx3JoC+uOy
X-Gm-Gg: AZFdTZcogYyYD+057mMPCrJ5HDrIKel3sevAdsKtb8RMlELIYlLcjDmf43/kQMCSMky
	A34xgGEhlenujxHiw/8uyrzg3r36flXIuH219BdAXdk02kxk52udA8QEZluY97xpF3KPsTVZwaC
	8oBxgmYEABW33EWmFp+N0R5+hb6ueYFixxId6EKE9IyC6A8M2ag0Cm5yXsJjSbYN1ev6hetaMvQ
	NQSKiqRF01mHWIk32nK3KvTfDjPyGRyJALHOjvjUCp81gBtPbuMvuClByJtZD/WyzOepwten4mw
	c3RTB+aXCF6TnMhs+rPizOuym76yXKoCB8cERZPRrlek6ISs87KaK/rPOwEzBvY/3sKStoIGSWU
	2vnyUOjngBIYULo7llGzJHfH8sDnkWjQIuIWHxjZw0Weztc6CAdxoMT6yDSEDSh/k44DU2FYgV8
	JPAjZDVLMRgUwg5XGvww9IZ/BzRnU+y448mO1Ds8vo/RJLHq70JCzvR9j7KCGHVFst3rqtF9/7b
	OS1kYCFuyfUDLkXI2AiBVqgTGFfTbqD3JpfxZNh78OAYBF+Cbx2+Kp19ckF21egKe3yYKeIq2jV
	6EqQ8x+C0MtaKArmtpXheAl+th5JyVGOfdrVLDV0jfp5OlZycgif3oHJ1SzBHTBQblEeB2sXW+d
	Z4Z4/cOiBbRPm3g+9V3QphFM9Nabqo0gDmbFLCYCpqYXTZuWcTSN/h4faWc7IlEe7GpIw2sUINp
	Ko6GhhSa24/1rFn7pUuMfWIE4OQ9ng/dapRwMZYA00UZGEyCVtV7CMw6g=
X-Received: by 2002:a05:6808:c168:b0:567:f784:f939 with SMTP id 5614622812f47-57f2080c652mr1167827b6e.51.1796378601345;
        Fri, 04 Dec 2026 02:03:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:10 -0700
Subject: [PATCH v14 1/8] serial: 8250_omap: separate locked TX DMA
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-1-b691fec8097d@gmail.com>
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

Separate the port-locked completion processing from the DMA callback
wrapper. Keep the shutdown check and locking in the callback, and retain
the existing FIFO accounting, delayed register restore and THRI handling
in the helper.

Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4f672b037102..d18dca27a4c2 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1080,18 +1080,13 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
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
-
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
@@ -1123,6 +1118,18 @@ static void omap_8250_dma_tx_complete(void *param)
 	}
 }
 
+static void omap_8250_dma_tx_complete(void *param)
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

-- 
2.53.0

