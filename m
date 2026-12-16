Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388019;
	b=RnLnNy3cy/T3Afs7p/RkeNyDlPouqAvD057O/kmG1UbLp6Pyus5q8JlDuuh0UAcQ3HaW
	 o7aCvNu6I/WawEihbSgflG2TPn5vMu5oxY85P8LGgT73627o25rMvH/vusnrPWWZMtqO0
	 BSL0x4QAWpB53l5XL0J1jQgxGRKTNYy+3aapAY5oO1VnHi7379Jmq6WWiqUUVGR5LT1qC
	 G013VpsHyyePModsAmXLe9R0fBsWrLu79ExJjXcN6TwFdIouJQx4rOfpbWfInew6AC4KL
	 0oSm4ioDIXepIIPLySMuwT+1uiLklN/GoNoLcmr1OqNeSdHH783E6LZV/8BiGWCWLUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ASRiNyTE+arVEpNT69XkRxJde/z1oo4YSEB2HBsSDyo=;
	b=RQnUDhgB56Zxm0uyi2jmZxxfxyTjAr0xp8ALs2XFrJniCUd3udco2XrK6RBsnLOs14iE
	 Fa8p0AOGooll6c3+CS938EB22MyS4V9cerJqOTHR9tZthgpikOLPP2gD7FYChoGGE+/sC
	 CGjZXwNpMHf487XBWOBPXpA7tqVGsXGPCTFL+0ojpqBJoliS3K+gSzbcz+0aKRg6qO6BY
	 D0RH+LA5GAApUJ+3R+E5GI81ht75yjbn80TFV8poISZnvWP3Cmih/KhbeWNoy2dAiOl/K
	 BOqvHXH+I0zIlx+Mu3PKLGPM5YN38bfWVsDygk83REMXUBnQF34bQk4v7Ui1t90Ctmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awxMzyxo;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B4D606A324
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B4D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awxMzyxo
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-843cf077f10so1252054a34.1
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388018; x=1797992818; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ASRiNyTE+arVEpNT69XkRxJde/z1oo4YSEB2HBsSDyo=;
        b=awxMzyxoRmM8zckDNjxi/JEeHLkEDImq0zkCD0VQUwJFVe4M08u+6clvNeUhTkmSM9
         WW0ReL5pxH/FTwZDfLU9tqTHec7zkQ08DX6ddcjqeLwAwRkv4/teQ1gsbQp2N3SxXpyR
         WZDW2BPokxXX+tyuWtaQOR9COCdD8RFMlZ4ClSRjRfG+loBeXgHgvWC83/OruOwhV9mC
         bZuvh3vt7cxY7WTKzCvdx9KvcCeQUBJWUxFN/nqSueFVa93Z8pKMBHW9/PlD39oPYfdr
         pQVvzKdQpVBZjrwW/tTswWyWXi8Po+M9Ld7klDTWzdS4IkPx+N34K37rLTTutmV9ChPj
         2aSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388018; x=1797992818;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ASRiNyTE+arVEpNT69XkRxJde/z1oo4YSEB2HBsSDyo=;
        b=uaNXd/iBbIqxSXDLWxkSiciWb+Phl/jQY2T8tha4rSfXYTHYrf9We7z1xUS2LEZFBV
         h+FgJN9EUDYQ5nccrlp5qVRXAwCwq5AU2lb1us1esFkavkLzGqzFvldJZg9gmgkFduVn
         iOjgimtliqg/XCf8QvQyifj0qelcRM8udMleAPhB2z+w4ylzQDiMyfeHvuWQ4ut68y9g
         I0hH0javcnWSh4NWsJa/iK48xHu8L142NKgcklxARBKI7BhC1iwmC7l1I6SQKo4207YR
         XX7o6VT0Ft3/q2Y0MH+EwoR/WL7u5o22I9YwxwdSEJSVnZDopMCYLUNdlD7FIMdzExNl
         ej3Q==
X-Gm-Message-State: AB4q+uGuojLsET00TCM3tuJM/qCDvAtk3lgf4RJJBv0Tyk0BXAI3tSEe
	GOXb6fh53F1PYDWbJLJNJ42Etsn/cTnDH56Rx7QQree7yomKoWwoqlgqO7lxD3TowN4=
X-Gm-Gg: AZFdTZdR1sDTy8DAMa2KmWw3zLlUTViGHbyHrCCuAM6qRfzzzZEKI1+B/GUQhuGhUD3
	UkCxn2XkHd1Dk7cWHJDECHCCG3dv2Va6WdDfaMQBGY16jhhtCjs4im0J2SXTncx37rVM9Cjmwbn
	f/qBuuTWlBz2V0xBTie5CkxxSEE+4Z1g8y2JHTv2b/UbquGmoeOXBZp6A8JjtT5l1P5P9MZUQ+O
	5uEohqSg1Zp9iMrRoTDEpVwDuZ1lqD2b0nALHrgz3H85ldyHAvOuiikjViIHB6OxRBOGDQ+Xawm
	c9OXRUU8VRboJYF42FKUTOuuVI6Z0wrDn+WBj4CiYuJ9HSi5FaoAaPWlOtw1rhAQQOvSpOmU2ZQ
	TKXqH7ZsxUiNY9wp9f2CQMOg6RyqlMgGVvg5E/RZR+LObpZLFuQicxnfnGy3v0vJ3NmkPhYu9jr
	PeWsWUhPHKA0sinfWJ0gosi8QOltha2or7zD02OlsSrDiY5EmL/r3sp7C36B1Rtw7cp+6o2+xYk
	iqVADwNIu24dJ00PRmZ7dH4dBjInCW/p2opyRC46ho/jSAIA230mQNNaN5mzW464S/hN6xuDTop
	NVRm5AgFu7209vFS/5VrMjYJTs1NmUzLXsZrOgGVPDb2Hs1vKj4FJceeB2gcEOC1Q4/EJcJAzrr
	CgXrPTgDlKpNhWLn2iOB+qZiJZJUaBptG+J9OeHZPeX0EelBfYeI7rmpii/XNItVPhdkbBkZCkt
	iu8jHGewa0uHhRPCVFWo7mRBifmACqafzsC5NjFOhkwcTza8gQb393/0Sw1AW+8SehBZa4XG85f
	zc=
X-Received: by 2002:a05:6830:44a6:b0:862:a48e:24d3 with SMTP id 46e09a7af769-8661cc69d72mr669296a34.18.1797388017931;
        Tue, 15 Dec 2026 18:26:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:47 -0700
Subject: [PATCH v2 10/16] serial: 8250: limit peripheral-controlled TX DMA
 to one block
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-10-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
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
index f05742bc007c..05f07f42140d 100644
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
@@ -134,11 +134,11 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_running = 1;
 	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
 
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

