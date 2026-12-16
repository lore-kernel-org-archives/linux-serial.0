Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388018;
	b=Iwr47tRIJR7QilKU7mI8F7MeoRAFhfkv4De7aT8BjNhZp5XEGqaxnL2JG+AxV7+xuXfU
	 sLsoGWMCxtO/3QsDbzNDkOXVi5c/dznTvVWhkQhdvpy8WXIXQ0tXNwUHVl6HfiSCnxK9x
	 jMDJSV1ArE08ntu7NLsYRpckhouTUlFCZilph+Q0j14KBxEv5dNIPY4gSm4Oc/mpe5KK4
	 kkNfXVGghkw9vsK/pqB39myVqNgmyoEn0oHWW+NlNGKFuCp06Jf2v+2U5DZaJmLd5cwE4
	 2qwUAmdXUc2X4KS+kci5UDQbZyI9VbLulLzMV9gre+MyRZiIXJFrqQyZNM1GtDTrXBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=gRfQUPUIDU0MY1+O6e4iKNWtXV6o2RVcyZemAVJibGw=;
	b=iZkn7yS8+n3OANIAYwc/ZmFBQQvpgQn0AmEAKsex5ui2MLF02aqUsif9U/N1jF8CC5i4
	 pBUuhVh9XDbTt697C7d9OPKfo9TyDwBXRJy1dc0Z9EoXqgYtB6bIPUeFpWeYG35gNGs6C
	 rc3xZXCTdj36quj44cT33QXvN9lBg61fweB5iNT+qt2BG2ahvgU9/5ktZ150rnIbbA8GT
	 2vHQA+mXOaR8JnvffWnk1xdigQQaYNiLUuEonwFBOHQkzb/iqOkb2J3h9NQlxcjJlH/k8
	 4rZpPUpFbw32uh9eU4DezvPbiWEJGXe1nzlZEfOA4xdVEA6QaljDhJs4TFpBhAaLF7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myWh9FB7;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB04606A33A
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB04606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myWh9FB7
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866146dc791so717911a34.1
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388017; x=1797992817; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gRfQUPUIDU0MY1+O6e4iKNWtXV6o2RVcyZemAVJibGw=;
        b=myWh9FB7iD0ykSQqEOlu0yIo7XhNhZUNCSXzGA6+M9fEHsXm8bvLS6rJ6BEYA78MB8
         y+Czt3Kc6HUnp5A2IXJCBfdTW7NifKzPk+C3KlmwLAJAg4oN2H1+Oz4QenLVAVyA5NLk
         UFa19uQeYAlAiOZDhzCSEGyqz3x47y2CdpkeEoCV+F7dz3+jZkliMDOlCvFMDfsAenLy
         P7hcZRSF6JlFwjGjrdFmakJZ8OoREIc2I109wxSnL1G5H6U6XsTOGiKKGjKbP7By8Q5L
         PYrwwhk1/Bl8yPpMaMHA9iJsOiW2OHastHr5v2wZYQxtqd3Bv0HuC+mAytY8QOd2Imo0
         y+DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388017; x=1797992817;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gRfQUPUIDU0MY1+O6e4iKNWtXV6o2RVcyZemAVJibGw=;
        b=rLJ0wB6tizXUx4hwWOZn1uK3wGyVqfEgFScIK/hb6Ko2rp9oZPBRpB+UskJKotle7U
         CHk4mhCGLhNiC3ggliQ/5Aa8K8ODmXcdFMQJ+7BK96/kUirgWNNqc1SN1IpAHkCIDA8Q
         ip1Xjfpw/B+89NGMGAkKZN/9SvZ24qABY/KFB1Vw1+kIR8QDOcBEurcVzjuDfg9N563u
         blZps6vvRRpCbOab7gD8dXj9EwF7dUlOeInxlOAEUH34Drum4EK9s58yQxMgUuCpIYGB
         F1JDhsmYPLAou+hsxVTCh6FQr+WxKORU0Wfr2Ba7FSMrZvSj8bzG1QqZmFoH0/ezrRyp
         wfWQ==
X-Gm-Message-State: AB4q+uE0Dyn7SNEukM47ButLjFDebKAE9ZrGQjrp+/Y+s1E8XM8n5ugo
	HqVL4sCgTroOKLCqRKbeAXXA8xbiywA9KNjm3gmzRBVJCD+jZXiAu74t
X-Gm-Gg: AZFdTZdMefC+OzAc6FhiiHb6DFU7xwhnHpORex8DHfju3QfH8P1ntBgXOB9/AMsOdV8
	gQc8oj9jiD6dRwAW6Ws1lihZvo5qRKahb8GQKMVobwnTBvqdajUwbYZ+nAhowMihp6u+6OGGVVj
	NAz/jGeJmQwC/FYtqHNhEsgaNTQnKWlwlgP6s6GeMlxUQ/wsnF06pSVeYWZlVM8WKVN1cCJ0ee5
	bCoG9bN+XLNKKRdQ2+xFBS/bUZmxrRUMCukX5kcXC41vXEoM5Es1YX5W0zJAk97bxCZhoMTTwIM
	1/UOLXG5zWWncQEgcATRVhV0YGNVzQwewFjdLzRP76Zy1799BVwP1bfZ/ZSL88x4jQsWz6HMN1Z
	Rf0omFdM0AUnAu3i7XYaEWjAv+8iilI1qask/WS3fdGGHAnS6TXD/z/awBWl3wtGFHZZrNM8+fq
	4KhmuKuAj70sXZMRM5h0J3M00U4T3AzhYUE3TeZ7naHKVktrlPe93sZ6eFdWS0GEY08dLuq3OJv
	xytuzJlHU9mxtjgEA/LPKyq75/WlgPuSkBmmO/QjrWhVPQjXr2+j839qAzgm3+kQsXw7m6cjLYh
	CoIy2LiAbUMJ/3HpAW9xqYhgkzSGFOzzLh2ehDuvJ/w4YKTEBcqMFURZ3VQm23/4MR3PvKyOarS
	xeJLNuG+KMO5W6rU6oyTa+n37u0gyAp8SgCZYqBMZOqH0uIHkQmazPXLpEfOMyrl+7Ejmy0//QZ
	0w5uq8S+CChiD/Hq8qCn/OlLunjnByekwsEeRUqLuai6RRnSWH7hZawBtWT4ku0416vWkw8cy8u
	Rg=
X-Received: by 2002:a05:6830:a8b:b0:866:14ff:2619 with SMTP id 46e09a7af769-8661d618b97mr390912a34.17.1797388016985;
        Tue, 15 Dec 2026 18:26:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:46 -0700
Subject: [PATCH v2 09/16] serial: 8250: calculate TX length before
 preparing DMA flow control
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-9-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Ferry Toth <ftoth@exalondelft.nl>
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
Cc: Raul E Rangel <rrangel@chromium.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Ferry Toth <ftoth@exalondelft.nl>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index ac2b430320e5..f05742bc007c 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -111,8 +111,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	serial8250_do_prepare_tx_dma(p);
-
 	sg_init_table(sgl, ARRAY_SIZE(sgl));
 
 	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
@@ -123,6 +121,8 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
+	serial8250_do_prepare_tx_dma(p);
+
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);

-- 
2.53.0

