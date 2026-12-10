Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946576;
	b=ww+cWbOWDqWYhLS6uOBb0HU6W/+ud5kxUr5KJgxQSsfFjZuWTln32XWBKm84DSYmvHOu
	 o4Izn+ix2d4rjY3hdXjazBfQHqH0ch9uXC7pKfh0PybPkB0eyFi4+5lRwK9y0j+PBguSa
	 s55/pl3kfkUm/eyzm5OYAQWbD/qPOeiBCagXYFa3wip3dha8EMpPRZq6brDIZu1MtL5iZ
	 100qXvvVdujAgNHyYad3p3MCVmFSsYT4Tva7kzaLL97s0QAt8A0IHSbSne1pck16DZyTP
	 DY/XB6Cdd4DtV2Wl/6kKvuYnksj47NJwTTqyV8MSWxx7l6IymNgQNaOnjkFvx9KHD1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
	b=INuoYr/zzIUXsBztXQl0CHYo0XnDSiXf7AIRAVxSn8Xn/5vjxGs9nYFo0ERZx1bfA+r1
	 Sbm3kfVlGEns384/7JezCDk2vXbZz2gzkprmr82aHiXw5qXdZ09WmOs1/yHhtdjTkuHMr
	 RJhZygnYRbHMesNPg1nRrM7wgnKd2NPoiP9bdcCWG3/PM2rEWnbY7wMTIWyWhPKcBPVz0
	 Dxss9HyUGc7KIS2Qw9riLFeh0UMbJEgpUtb1KD01m06V1xJLTTF6h78am3HptcDiujPKH
	 V1Tbm7YVWZ/x4T02eZ7xp7p8Lm/lIBBBr4XUTA785fhI4l9mxxYIotSBwWKyOzXXNIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiO+infS;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B8F606A331
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 23:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B8F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiO+infS
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862b98b2e47so206094a34.2
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 15:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946575; x=1797551375; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
        b=HiO+infSiNFU/D/iyf4lehXRk7wWqGqo2NelxtuZSJhVKBkLehhAUTXMutGHJi5Ob2
         BWGcmtBzzkLsy5Leg3bz1kOTBvI8JL/TQ/TmpaMF66u34h8kc7wSEaZK6xxCmcrAXui1
         nLmew+OtzS+15ecvEjw24d89F1wgpUqG8ou3UtjyodTQbImpxbtczBPx+p0jkwtL3Qzr
         z9X1b1YKjPOpOJROUWFgFqJsrmomoNOr4Jquub/Yaekk7kiiBNPdYIlouB+QjEM7oECh
         eOHJAhQxZItrb1Xdi5zX+fJR8t5nPHkqtAikY/F0elaJUEFZQ3AJLWfAUosqNqlvdnGF
         0vBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946575; x=1797551375;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
        b=Z3AdP8I9rHxjffov9OSNB0OpSPgdX+QAX+aaBKxnlzIYtV/54WrTpI+MB/ru1OjMEC
         EfF3hRk0jYTDt1//KtxxwmDiVZJMDYk54eV4fllK9NavDB1UQc0OFvJ0kSyA1N2nLT3z
         n0/PZNB4vg3GwJNEZI5UZmZ2wdsmDna8UtN5dgeScc/FuyZykhCtk73JI869fL2v3QOT
         6zUZjXC1H6ZhWaqOkrrdcf7fWF7o0MvF5LK1JGnURD4hcZ8pITOtKvQbGiaPF7ieHwJO
         O4qYZy20APs2NFYsum4IVk5dbvSmKk2eWgNsnj7oDH5t/zp1U0oOFwInSNlYb2uHn5Cp
         ZVNQ==
X-Forwarded-Encrypted: i=1; AL+hErGw8+p4n4Et612EX4xqXGUpOw6x6ZWeQEyHqgrVEW4USEDy8/s6nTDAVszqTC/ORCQn8e6c4z2oib4Rw/M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7jfSEvM3zuFVrUrBz8epLRhi4SvRmYKFmxgJZ8vqZJOTAOVIU
	RlWIiPR4Q8WCOf+hlAkKTfIvBhgFiKPSkwG4YHBMsEpr8Kq1nhJElizw
X-Gm-Gg: AZFdTZcGiUtTMS3POP+nQ9oZzK72Dqks8L3GAauPh9UDOBxG32RCnh4phZRbOpDr4uB
	l9zm+qMHswdckkibMmLfymXfTzbIIAP6O6mLJVedGWhGoj2t9kpNMxB55XHkuVw5X17qynvkHtM
	wJJcWRLfBtkBs73kETd1jDF2CPMa8WMvgEN/Zhli9bHv3DaE+7TX7wj2RBzIQ0eCQ1Q1mZUKTEZ
	5A6rowTEk4EmTkZMyFXmHfQco32p+twsOMaeJ/DWRV/tdGdkzc1e5sm8IYKrJ+Kowjo99qNKuea
	MTo1WdXGqZCVs3l8wkP38AfFHXvCu315qKYwzTneG0d2NnqtGo7Ltcexv8LDVIyTLBl9WF8uZxr
	23R0KQOK8Mc6miuU9mkjuarNK8VheTXR9Tfw55HWmcko3KsjUQ5E9HZMpxqvW1yAUXThIb3r/W8
	IcXO3JzPs483AvyefQ8DWunmq1dwXlL81ezOxNnDQsCvqqyTJkKeq1Y+Ibo0C0m5XwTWQIIzeWd
	VzIU1ArprBdKB6D2M1ZMPJ1XJRiU3oG3zI2YA9hjhYxO/iWRL4HGry3GVHBfoM3ewPOZ5MUHJVg
	9wB0wNLCvpoZYuKmLjlLYTXIgb3prXGx22lcEoTSAuDDR2vgCRKpubup58orMwZiF3AZ6jLkJ5Y
	01n2W4l339PqR6Mi35NChsBVE9+dWURlL/LpHrD+lSZCfK9KDThLp2ZVKi4wIFtld4XTEQD2xoz
	qAZqq35VwA3ToO73fV9qVhXlYuF84Hq3AiEvz/Bxe6Sc2Zc/zaqB1WHwpbdCbafKGeg7TPiuGfz
	aeD
X-Received: by 2002:a05:6830:4424:b0:864:440e:dd47 with SMTP id 46e09a7af769-8645bfdc592mr1249536a34.22.1796946575130;
        Thu, 10 Dec 2026 15:49:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db2932dsm356619a34.12.2026.12.10.15.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:49:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:49:05 -0700
Subject: [PATCH v4 1/2] serial: 8250: calculate TX length before preparing
 DMA flow control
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
Message-Id: <20261210-submit-serial-8250-dma-tx-length-v1-v4-1-e955a693166c@gmail.com>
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

The Renesas RZ/N1 preparation hook programs the UART DMA block size from
dma->tx_size. The generic TX path calls that hook before calculating the
length of the new transfer, so it programs zero on the first transfer and
the previous length on subsequent transfers.

Calculate the scatterlist length before calling the preparation hook so
the UART flow controller and DMA descriptor use the same transfer size.

Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
Cc: stable@vger.kernel.org
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..2dc47adafec0 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -110,8 +110,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	serial8250_do_prepare_tx_dma(p);
-
 	sg_init_table(sgl, ARRAY_SIZE(sgl));
 
 	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
@@ -122,6 +120,8 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
+	serial8250_do_prepare_tx_dma(p);
+
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);

-- 
2.53.0

