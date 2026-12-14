Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219055;
	b=JXdAq+dXxjN7N6JcCHgkhwjT9z55lhpjvSwzF3LTuHSjTfOop6lfEdxpo+mxHdOyxJ9E
	 2cfBaPW2KzsJ2kFbUMdUgBrs5NAl+pskJqlogH/mlGsZGt57JXy0XpIqZ28w2LsUPgDhP
	 emW0x2pXAoXFUPMEj3Pc3W9mwp55CGv5RrFlF6cQL46UcRjoVvq55jJXgL+4aM5eq9XVa
	 kfo5svEHsCkQQPEQzz2it4CV5xhH1kKkGXAX/iylR0HAsjk55yLSvbpFOnrPF63fVDwuq
	 +4zuKF8AN8UY7BZioweLFij3XV64u8D5xueObCUeaHgouFgP9v+8E6K7kzvGi3bIl7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vBlhJzHXxnZgUIAWudaRWhvSSxjrvAAeYedJb8Wchag=;
	b=w3pYC3RHRZ1U2awBeQnb7WcqoUiJXLtE05RwHmZOWBGQxuUm85SQUO75YajBaa9/zE8q
	 0Gc//+FUxg26gBO0Pu1eTglJ89xnim16m4kpAec7EO9KJESOLXduqV9cqdPCBRnFvNzAo
	 CbnkTePHk1nR4YtWpprddrBKjLiQp0fWd8skQThwIEYNL5q6IfZFPxSm15mty2RIxqMgi
	 UkU8RPEBKVqGhFA7bI39yBsthrDNQYAa+J5IskpIhylolaU26ePP+pQ2VksqTqWliJjXN
	 2Ixeuov1NshvUzY9Y2XVfFqAmphKBCFQbDvFvLs34yMmMii3FWse4yR7T6h+QBMYajQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ktrCa9Dl;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546F4606A33E
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 03:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546F4606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ktrCa9Dl
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4d113bb814eso2526294fac.0
        for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 19:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219052; x=1797823852; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vBlhJzHXxnZgUIAWudaRWhvSSxjrvAAeYedJb8Wchag=;
        b=ktrCa9DlJt+jflAhp+qkhgGQ+J7lVuSCpORBHqf87SSbECRtrjlSOe3gbcmVc7WXzx
         /Fbm4VwazYlNTwVb0x4a4khzLm9YShA3mtgOpbdnEi0js/+hg3UpctqEoQaDJMlrOC78
         MPGJRZpq7MoYvfFhVbwnKelzs74TmkYbPYC6hT1u9dmzl2VrPbzJY8ZQTnzzoV3QyM41
         27pBHSkkEqe8lcWGFvvsrH10oCOjo0dhv3dp7ir4diSYQI1lvnsg4u4lKlRG9pa9M1nR
         csY/hvh90OzdGi8sZS5D337wxiyXkfj203i/oWmT9/pxy3OiPMBueD4lnrKW1ApMTeOy
         4o3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219052; x=1797823852;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vBlhJzHXxnZgUIAWudaRWhvSSxjrvAAeYedJb8Wchag=;
        b=OvP/oQp/vSSap8NEjl5TfBWlz+k4Ep8jEvlBSMvQD7U0HGcbVGaHGiWEEaAIxgroYB
         ofo7fAW5FY9yGjlNkLM8iUkwcoWVjVpep/jTGLNlScekTPD/l8meNyVOoST1LhcJooC3
         y1GLpM2japjje/kODr4ezqP1/brsLNvfYY+CDTDamjh8kbs616/w0O3mzaJfKVDaTnKv
         ZTAQgPyJGMR8dxjue3TcqgZqe1+S35SzcIgPpp9Z9PIRSybKsvGWyChAAbzsXNBM/r0W
         +2J+m8lxJ278R8H4us8AJfR0+KFiUwV+g9l+6hcblErmTUvnXuYmfRVWnpSm8JmaMvge
         hPjg==
X-Forwarded-Encrypted: i=1; AL+hErGmg8SZnpaytoBjbGTUgGmFuUF4Gw2jJCxlvCHEbFCMBo3S4nSJJiXsVEFB+GTT7F0tuGwqbhV0aJVVaow=@vger.kernel.org
X-Gm-Message-State: AB4q+uErX19i6HpWYvgOm1euXbei1WEsdVxaP44GmaCiLT6mdtB2Dho3
	PT0mEKk7VzS1XXwQzUnl50yjLkamOGl1ypZLk2sN+HWc6rnBPPnyo1qs
X-Gm-Gg: AZFdTZdv8gpF+TUhqt/cCwJiiIIFVmEsuiTIUYpv3Q76P1iecLZT2xv65w/v0d79oX4
	Ft9aHT88giDH3Nkw2HzMS8ZtwqCouNTW2mFBN0Fuk8Nkw51n1Z581GGsvHz5RN8ri+yFZlJTiXc
	9C4+S52lyMQAms8+Ksxkhgt+T5+LEwC+kOMhJi7laC0pkeQCpH0K7wDo8c9k8PI98zRxWOUdxIf
	xLehEkaviP31SuHLrKV6IOr0mUe7HlSrfdj3Ffs4nXlYbDipWJ2oKdCdekefRmKffapZKQFgCgu
	PozVgrWSWngTsVIJZPBUmla3aL+7bp06uADjgZejiFFlBfRkaphngcgTnOf2tY2ld+aSKX1osHN
	FeB6KaFr8GI79qeAG75GfkGhsW8exzvi6UQSvmzZWruL/BAhvVErmLOEnGwzGIZSCgH6gzNg0uf
	KDm/JvDFx/nkOh8YRRq1RjaYbDmd1UUXfY6AI/l9DY4lK0OVWxStxO+z5Zg+nIZzzxh+9/GroTS
	OOXm+QYjhv0WxNEoyyJUTRIrbgtBlQEO2L0Lz16lYcu8DEkdPljBXcmTuKnMfRuMsgbvmqS/1v4
	LQtVIrfjeFr+00GdeJ9HYdZeJwFA+tODTU9YxtNBoUI9GrS/h6wDweXOR1HRlG2ORF5GNR94/0M
	B3dEqVcCj8vXUT5d7XAI1cjzmm56MmK5jWpKJFFB8x+3H3IYD1ylrqXU3DB+Y9szvRbCX9mbJl4
	Kv2RRbK2n/rk/2fJ+AsjuNyy/rjFzaJHIQO2rrS1lmfKJK1l8j2DNSqQqrFzWcqDTafpXTWwOM/
	eJk5Q==
X-Received: by 2002:a05:6870:2394:b0:462:ef7d:2a4c with SMTP id 586e51a60fabf-4fdb2fae58cmr5091086fac.8.1797219052303;
        Sun, 13 Dec 2026 19:30:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acc8ac9sm4257419fac.7.2026.12.13.19.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 20:30:45 -0700
Subject: [PATCH v5 2/2] serial: 8250: limit peripheral-controlled TX DMA to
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
Message-Id: <20261213-submit-serial-8250-dma-tx-length-v1-v5-2-954aa7c4fabf@gmail.com>
References: <20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com>
In-Reply-To: <20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ferry Toth <ftoth@exalondelft.nl>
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

Fixes: 59449c9dbdaa ("tty: serial: 8250_dma: use sgl with 2 nents to take care of buffer wrap")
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

