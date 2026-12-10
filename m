Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946577;
	b=dUemUVxwSY5JUZ9cKunCf9hDdjmSwvdvgGxmICnXKFbiCSRD6/ojQ+4JA84KOeFxQo1Q
	 01jcyNDGkM+NcTejE13mWaEJqm62n4acDj03WbtboJUE1hKAcgn6t1LUKsrTkNpEEcFGq
	 Eu3Ct1wbtq9llO3Ad/Qol4Fh1+QqrZ9vjgbvxYf6iCfGTWBR0voMFCarJ2SfIFg24rxrF
	 pIPPTIvZ36RHp5epQ4vTTkg2emlc6aCVgv9wW7o3gvZNhiaZ4tdpmDK2vhG6hlHlPLpj5
	 /Zyh/uurAtqPEwh8PQar1x0U+He9GIuQ3ElQmG5tlV7UJ634G63dQEV5PNEOrQ+LXtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RANLf9W4p7c7JCLeEs3lcxf1oeLbrz7a6ugGN4Shmi4=;
	b=XhukFqp3G4eU5S7WKY6xQR3db8/qyOHPJsbWb3h8wkD2kN+ZeFZBHiLSRz23Di4b+JCV
	 i4T6YfLEaAXdzG+ntxLvypjI2nqlg33cHqTwuv+TQ37CTUJ1iM89GssfrYs97d2PTXOn5
	 QmhlhluIBXSmgnGptTC3VlaDYYdyTCYzVJPXJmSgAaYhEf0QEcbd0H83CkyHOvSZqV9vu
	 VA7MHfur0/8/aHI8y1QtPoQqu8huCpa2/b0ypp6l73m6e6cqBpW6mdcStYhCJnor55Hvq
	 4t6FUW2c4WVIaWjIeloakZMrEaEouBOAKCCJqy8oklloWmQs3GiAGLuZOu+XEl1BqYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyARVUgM;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5EE606A682
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 23:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5EE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyARVUgM
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-847ac7ccd85so55973a34.3
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 15:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946576; x=1797551376; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RANLf9W4p7c7JCLeEs3lcxf1oeLbrz7a6ugGN4Shmi4=;
        b=UyARVUgMo68wjJCTTmOwcTjDfV+FSFDeCI4sx2Ao9D/gZPMvE6RgkdA3iF53sU6pGR
         U5SYON/LDDtww/WeLBqEkVGCI14iLff+7iApabhbxT8fa5nmkeGWZMhMHgApBq+rVdbM
         W5kIoNU/Y1TIxxudVXAMFKp+/JLbABEsB/6OjO0hfwOMPP5QzYrB+fE3bYDwbmFENpWP
         DuxfywK/Rqz+YkYJt4Apj7nKdafvzIhJA1n4euEWmAti7Qw2vzEhH18Do2BONWxYwcbC
         RkT/GW9yJ2GnBMktNtDwsChE77eT9aeO1uvGEPa7+KESwNDOEc0Kc+zm2AyayDk0GL/Y
         fKHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946576; x=1797551376;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RANLf9W4p7c7JCLeEs3lcxf1oeLbrz7a6ugGN4Shmi4=;
        b=2t+noqUyQiYpCsthym7ornKiF4aZlI3iqCGHLzpzJQJw/sKW0JLZBX4RY0nBdjMe4X
         MawvDbPvWcb7MwdCnJqJvWHFYzIQCOPzeGDbMyZA3P0O4x0ZyyU9hFqrHtTtRoGPgZCG
         bQNUX8yStKsWSHGoisGqrfSfj1Ikoji5V+S3HRdqAAgpf5ldQY5e3GrXlH7Bl1a6H0MW
         wD/y80thaWcPY5YiW+6IHlhLJZAkmpVxHhw1jnIN3ETrtwszllEIKeQnlCPmxIhWc1M1
         y2IyMBQGHdtpnl++Br7N88AeDjvM05mwBW3n+Yjg42jpIYJHOZ13jMxaFUVveJf5JkRU
         I+TQ==
X-Forwarded-Encrypted: i=1; AL+hErFc0KS45ctr3DWFhkyIyNXQeerlON2l7aNIdi/175wCqAyRP5eA4pikqGLlALIUjyZi7bIhkGE5VUdXWUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8K7KFd0WcrF5jA/kRDIdCDIMRVjD97jNEgK81OTEYnXopcZiXi
	D7qXtQh/wLFfhPsvAame7620ILz/Vo8jccK4xTiq+o2o3+/Zs1pz/yb1
X-Gm-Gg: AZFdTZds4hAotPta6bzLnYjz7FLxRh/Akt5R1bs7zifzmlwXqLaLuaYBEnR4SGQdRow
	ZucSmaWKgCPFh5S+pI/mKPrKm+CvYWRr+dEQ/A7BpuOrLL1EEsFiijnIioUkZ8AwPECnu2f/trq
	/lXqSgN40nSJHM+BljpaWvlq7zGbjBPg/FAHQjzoLVS58Rt2zybbj93bLzrQZwdL1XbFIctXmfM
	oL56yDdLnz76mNqhZ5k/yoT80XROLo0h+1gzGgOJZTAXOy/sjszI2NeV61vOs0DFs06WDJhahOA
	X8yPPJEdMjHcmw7oSqmYum4WV/8Z3Hd8MC0ODSaepxxXJvvtnPQRW4FKqOMnRecYUwNE/miyO0f
	qL6/q88z7k5/5/8PYZ2NwjWbTYztjFt3pCFgRkrR0bWIjb9HevMqjwz+sDm4RPO2hxHjS9AraaC
	mD9cGEcG0MPTQfFSj3IbX97z1S62/gU+dsAcMFuuBkHHswxYWsepNUFhnWGtafG+ke6glts6vVo
	Wuc7VVu6A8T4Pmnd8NRpYPIyvjfyrQ8wJUY6rMQlCfoxtEZazYs6Uu0JktXmdE6a9P9Fzx+AubX
	W7Nj9QBvo3ekGIOSUUtN18do7vbnFR/vJoLbZN2E+Y+7/zsZ+fRuFnhcbiE912Qxqm6xDKWvsjZ
	okJ9kkWn26zGZ3WoIH6ADtnaHaoCJvZJRNTMTyrRwTMRVaLqEmH/ssLtx2nFBmjHhtBf38FwFhS
	0JDjUxClrd6QFV3jXKpzMMaTruGWA2isjx1BRzbTfFSR+A30BNoVwNrlKx44PQ3jGGtuE8wr/ld
	84=
X-Received: by 2002:a05:6830:43a7:b0:85c:4897:f2fa with SMTP id 46e09a7af769-8645bf9e31dmr1373337a34.28.1796946575917;
        Thu, 10 Dec 2026 15:49:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db2932dsm356619a34.12.2026.12.10.15.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:49:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:49:06 -0700
Subject: [PATCH v4 2/2] serial: 8250: limit peripheral-controlled TX DMA to
 one block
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-submit-serial-8250-dma-tx-length-v1-v4-2-e955a693166c@gmail.com>
References: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
In-Reply-To: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When the transmit FIFO wraps, the Renesas RZ/N1 UART can signal the
end of a DMA block too late. The UART is programmed with the sum of
both FIFO segments, but the DesignWare DMA controller uses a separate
block for each segment. A transfer can therefore run past the end of
the first segment and stall before completing the second.

Prepare one contiguous FIFO segment when the peripheral controls the
transfer. Limit its length to the DMA provider’s maximum segment size
so the controller need not split it into smaller blocks. Arm the UART
after descriptor preparation succeeds and before issuing the transfer.
The completion callback advances the FIFO by that block and submits
the remainder, including any bytes at the start of the ring.

Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 2dc47adafec0..a0330c6e3b39 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -91,6 +91,8 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	struct uart_port		*up = &p->port;
 	struct scatterlist		*sg;
 	struct scatterlist		sgl[2];
+	unsigned int			nents = ARRAY_SIZE(sgl);
+	unsigned int			size = UART_XMIT_SIZE;
 	int i;
 	int ret;
 
@@ -110,18 +112,21 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	sg_init_table(sgl, ARRAY_SIZE(sgl));
+	/* A peripheral-controlled UART signals the end of one DMA block. */
+	if (dma->txconf.device_fc) {
+		nents = 1;
+		size = min(size, dma_get_max_seg_size(dmaengine_get_dma_device(dma->txchan)));
+	}
 
-	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
-					   UART_XMIT_SIZE, dma->tx_addr);
+	sg_init_table(sgl, nents);
+	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, nents,
+					   size, dma->tx_addr);
 
 	dma->tx_size = 0;
 
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
-	serial8250_do_prepare_tx_dma(p);
-
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
@@ -139,6 +144,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
 
+	serial8250_do_prepare_tx_dma(p);
 	dma_async_issue_pending(dma->txchan);
 	serial8250_clear_THRI(p);
 	dma->tx_err = 0;

-- 
2.53.0

