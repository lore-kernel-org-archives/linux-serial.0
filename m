Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321656;
	b=XJQNUr8ucxcedG45IpHW3kR620I2yqpMli6QjQT7PwK5+3mRdns5mwq7XACtN5uriZY1
	 2/i+5PeJdfilhRTusI1P8x7QD6YqS1HCAFTuL57jQDy/BYvRYJ7+/e3XyEnSqfQojfqCG
	 YhWvvL9vNfVdS0QPj7AqF9PAYM+Jcs1Q8Cj/btCz2XaNhMl0da0F0jVvA8+3AiDiLcGbA
	 gqVVXwB4OCUFnk/YEr0dL3R4KAKr6AypFeAbo6Ix1S33Qexcl2XxL8xjU8chFR5qi++dc
	 JonYZzDGyHWHYCuzVFMEniELLuXV83uy/fa9BSrq20L4dAq79PJCXgBsXzIEi+JSsNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=LvJAtIaX+Epm1K+bp4IJ+/73MMsLVYKGiZwu1DpOtQo=;
	b=02bUSS1NX1XzyxrAn1dFCLEuhiY8YGG/o3blYV+ZDHiAG7f1yKcZeqUpaJUINsbPKIRR
	 djnKXc8AqcPrAxmIblQ9GW4r+UCBLAPv2rrNjWl1/8G6og9io+wqD3QzevQx1Cv0kwpZ7
	 HVil/lx4WtAp4QCfIMybJEhxRaBvLXdduXkgnp2pBgUzmGy/cQngo+zAMUd1sZmtquUy3
	 JLhJVvYAFgPT0HP+4GzE0hzHVQQ6IcMLkKZrztx96wljT2KfW8nVTSzEKBObhyDMfGUQ2
	 /AajHwaYqSu3oYXVwUJLvkbx+KZlEm1t6QAhjFrTgmOxslIq8956Rkyglj7McwPqY4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvzGUQBp;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A5F60A263D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A5F60A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvzGUQBp
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71c590bc244so249102eaf.3
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 00:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321655; x=1797926455; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LvJAtIaX+Epm1K+bp4IJ+/73MMsLVYKGiZwu1DpOtQo=;
        b=VvzGUQBpQkXUrkzPNcad55XBneWdRhlqRyDCzxnDY2IikoGdcUBcP25DTkGEcfpbmc
         kj29182EhS4HWEisWepfTDwR+ARMkoNeGDOdbLmnssJpQA4c9Cz2/6c01n2SIZRzhvfb
         QN6BUY5ruAdtw8iZHjWxACTJdTAfOOOnyylkFHG624SJnMw3qKYvSYfkDCOIP9H3TrXT
         jLEDOL+L1gLzI2FPa8NpQRUpn7YrLddkB1PFfenHSY7zynPbIDC53MLHe52LAqHqZUd4
         thc88L2JipWwXV4x7aPN/6hOrCgc2a0SeCIPsehRYTDOAgMuerWBEo2ZwU24+tSdNr1O
         89Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321655; x=1797926455;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LvJAtIaX+Epm1K+bp4IJ+/73MMsLVYKGiZwu1DpOtQo=;
        b=wl1tidmoM4yIz3xhlTVrfAouCd9nLRZF306F7jrMnS/1NlQOWi+5s9v5BdNZ4JWYB0
         1bMNEjOFUeBFfvncZApBAqoLggJg9R192k9fr4v1uzh7EJ5FsFQqmpSnLR5FUg21o4+2
         VsJvKbUzYQ2ES7eD+Z9BxQZZwfVdyNj6FHZsvafwYN+8shUdxjW6cJeQluFpBMaNoZe4
         Q+Oknztac6yyVRSEomZy4FMbZvyIb5FG0FfLFS3d70QeW8hWR56vRTfSf01OGGMPwFMg
         qvx/vYaZ6JgqsXBmvY+RVgv5wRryWr2YTX4h6sx7gTGBqC9GgvVAiyV5Wte8cd+Y1gvG
         nIWQ==
X-Gm-Message-State: APuU4Z81W/D5/WjkZLojRnJhbvTiInUI/NnCFzBL+3oyW/uJgy75yBdo
	zOxEi301hOTkLFlqPRNJrJh4NSCxgKN7AW1uiFNI8tlKHo+sweuLCdr2
X-Gm-Gg: AZFdTZf8samHaVDXOhs/mk5a5CcjvIop3tZe1sdtvRLPjzfqKIR445EcnIu9GT/3o+X
	ipN+vcel+X7/4M+3bjJs1iEMeK/3qeOEFYPL6k1dovGDP9SBpbcEsdvsD3O0WJu4YA3dJLvnFrV
	Ob8mQkcHOUzkHiowUu41hSjDlwthz2fX9mwFdoiFrm0I0EMk/EoR+EYd7n8+xI01+CFlWBvVfz5
	3bhgpHibRp3X2dftjp2u79iABWVF5sevat9d5XHfPpH9rwJSUCNzLO5JVhAceDL4+svBlD0YWT2
	fvSwXhhldgshim9lHXk769J9OS8vwY2DW0/A3eC/Bj6aZ1N6bcqTLNFWwesgxgxleUkDf5KrLNC
	6z+H2kyDsYqFuSAldATt8TYzuuEJCKCRb0FBhHrs0rRVsLKLccqJIZb/4wxTIiQuaSin3UfZT3R
	RxF7+jF/ayBZEDHvjOW7Cn+vDMQcZ2v8ZsIjkROSP4TadyfvVkEBhokc5BxuFafrG8UVwQ0/Kzc
	syFiqJyJRQUcNLtC2L21hs77dHB3x44cMEWPvvXSULU7zk7iBPvZ3Kt4BBXQ1lUx0BD//N7U9RL
	Tg8lzVBu6hXZYN5J9BgDxHXAgl45w4mfvm9NJ5f47adINtpUO16aylzo9H8nU8oI5N/bH2Mfdw7
	BgKTR3vBqiCrXaT55Zr096t4V7aRUKS2bt0U9ZT8HHe0npvTTIPmxpyBMH3SGDbn+5ke6j6hpzx
	NAjlR5RU+jt6dMKV/SV4gpLzZ/1TPQCg8k43HZrPm6MjxRbXbg2q0AW57P2cUsiUjJQrnmpQYFh
	CGJ
X-Received: by 2002:a05:6820:2207:b0:71b:df4:1b35 with SMTP id 006d021491bc7-71c623ae440mr7390945eaf.49.1797321655098;
        Tue, 15 Dec 2026 00:00:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:35 -0700
Subject: [PATCH 10/16] serial: 8250: limit peripheral-controlled TX DMA to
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-10-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ferry Toth <ftoth@exalondelft.nl>
X-Mailer: b4 0.17-dev

When the transmit FIFO wraps, the Renesas RZ/N1 UART can signal the
end of a DMA block too late. The UART is programmed with the sum of
both FIFO segments, but the DesignWare DMA controller uses a separate
block for each segment. A transfer can therefore run past the end of
the first segment and stall before completing the second.

Prepare one contiguous FIFO segment when the peripheral controls the
transfer. On RZ/N1, the DMA controller allows 4095 transfers per block.
The only longer segment is a full, aligned 4096-byte buffer, which
takes 512 eight-byte transfers. Limiting that segment to 4095 bytes
would force byte accesses and a second transfer for the last byte.

Synchronize the buffer and arm the UART after descriptor preparation
succeeds but before submitting the descriptor. The DMA controller can
start a queued descriptor while handling a previous completion, before
dma_async_issue_pending(). The TX callback advances the FIFO by the
completed block and submits any remaining bytes.

Fixes: 59449c9dbdaa ("tty: serial: 8250_dma: use sgl with 2 nents to take care of buffer wrap")
Cc: stable@vger.kernel.org
Cc: Raul E Rangel <rrangel@chromium.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Ferry Toth <ftoth@exalondelft.nl>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index f269fba5cae1..10e224aaef02 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -92,6 +92,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	struct uart_port		*up = &p->port;
 	struct scatterlist		*sg;
 	struct scatterlist		sgl[2];
+	unsigned int			nents;
 	int i;
 	int ret;
 
@@ -111,9 +112,10 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	sg_init_table(sgl, ARRAY_SIZE(sgl));
-
-	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
+	/* The RZ/N1 UART signals the end of one DMA block at a time. */
+	nents = dma->txconf.device_fc ? 1 : ARRAY_SIZE(sgl);
+	sg_init_table(sgl, nents);
+	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, nents,
 					   UART_XMIT_SIZE, dma->tx_addr);
 
 	dma->tx_size = 0;
@@ -121,8 +123,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
-	serial8250_do_prepare_tx_dma(p);
-
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
@@ -135,11 +135,11 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	desc->callback = __dma_tx_complete;
 	desc->callback_param = p;
 
-	dma->tx_cookie = dmaengine_submit(desc);
-
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
+	serial8250_do_prepare_tx_dma(p);
 
+	dma->tx_cookie = dmaengine_submit(desc);
 	dma_async_issue_pending(dma->txchan);
 	serial8250_clear_THRI(p);
 	dma->tx_err = 0;

-- 
2.53.0

