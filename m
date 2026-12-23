Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996748;
	b=jPAYgiJscbzLkdR/Jw/u2bcXAY9+RF8GhLs7kUodnHcPLUs/gufzoMA9l41pKabgG9uv
	 FyMB46Vegyx2qmVRlgkyaIribPdE3RQ+N7tWGS990bEtyngc5vvwBGQYYc4EKK2RT2bfr
	 PJyJ9+kqU1npjOf3AA8klqfIPgsTWdZCuJnYai8rAAGTNpzFGkGxiFJTd+PGF8hKv4epM
	 FXRMUif3Aaz88bcYLJw/bgheHIQfgm/HFaUA/9LwxNDTFAG3YK+vwYwNkcxxhNyKneI5r
	 Ma+8mqeRj9xiNRU+9US/ADa4C4pOUn3XJHFqyXl3QqHFUL1mUpyKObjkFXv5oVXy6+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZYSyEddoyMETdYRBMwXe66uvmu/zxSBKO5P+pECbYFg=;
	b=ZMH7pkso8Mv7Z285ofPAdt2ExybciyYmOpeqZS5OSsACfRrgHkgmBiqYo1m8e67D+yUu
	 MdVhUJ6Jy/3P1nX8ooc3/7cu15Q0xIkeDnTE/eAWRC/fJSaxWFovyMA5n2v4fDpbEJS5j
	 2iAw4mwiG80nIEHArtuPvsuVMbZAByVj68H160QooFaz1KZ4w1g8XH1YUsAagrdHIe4To
	 MZ0+NO0cP2OiJH5z3hiTztyWYmMz4L0ZTj7b/vGQ0W0mtLj5HgcyQZhW8gvxCfAf4hDw0
	 T2TfiDwa2dOyRAmRpYOQWgsLv3b9OkMECsyay07s5oWfhcBv89+C3Ov5ciTghDotz9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5VzdBU1;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F50606DF19
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F50606DF19
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5VzdBU1
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so811435eaf.2
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996747; x=1798601547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYSyEddoyMETdYRBMwXe66uvmu/zxSBKO5P+pECbYFg=;
        b=b5VzdBU1M6a/aJpyO8e0k7N5Mav/SKbp9f8Ha1xOA8Vrb2uD9TeI74AuCXlE+mbx3h
         +qkWKz3OFbhy+M0jkcCJpYt1ivlS6SbsR18XKY2i8XFiSjywI9dXIJqEHOG7UunEIKtk
         HyXNZCqPwM/LxYcd6a12SSoAkB0nLmX2RMOukTCrZH3Bc4b3jZ/IFL710bZa/yt1bufE
         I+QcyxCnhUeFi8PjY6Uh8VMWHj5OYZsX4fZhS72Fqk+Pgf/aglMxhDOwJ815l7PBLLck
         dD2ObMmYX8Cd7gtzRYRIVDsz8tts8yfOGju4b3J/IFjh/e/Nerj+INo21vspRN0I4xoZ
         v/uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996747; x=1798601547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYSyEddoyMETdYRBMwXe66uvmu/zxSBKO5P+pECbYFg=;
        b=m2J8gdI8e809FRa4oLFv66FgzS+TIPIsnkGDwlOWSpKFzdYHAlFEn6rex4v55Wq4Is
         06JfOl/YSphmBkpqVW/ESmqYrP6ZaMN8gdJWT6vI/W6R8LnaqpOd++pV3JkWoSIJudwS
         Yhs+Q2hj9zuJ3VVq7FBp/FfrEpu8W10na2OtunpH2N93ELsPdlgEFZ0Z7JbXo6+urHnY
         t9FnKNeEpLlVyEl80hSa7UNNw6YfCJzf7SdUL4lUN4eZ8TijYipQYGhPKCPYbO85v3y7
         6ogPORgRKTxsrPoBV0xYrUO9udiwHWeqK7kOmCmGiQndVEa6sZSC2soAWNRtdvWaNWPy
         USOw==
X-Gm-Message-State: AB4q+uFxtkQfFv4qZ6GZsM1LF255hGYW+G+GuO1Eqwxenui56T49cAgq
	OdJvqx8a7qPVQPKPCv8PW4l2bW780j7RMSAHJJY36S0FqDZlvGiREWLW
X-Gm-Gg: AZFdTZcBeVj306oy8BbAjoGaVb6S0b2PKF5vEX0aYOAMPMi4YUu3b4WpCCyHxorisbz
	xMWbgu6N6U8mBHyNxP1vJHqoMf1XELYuVtEoKNhDJQnE4D+cebfvrYkwXM4yJgdXtg77nlOJOZp
	ext2o+3V4T1D3MXdyobpxWXNZQC+ndSpXJuiDj9adj6YOG9lW+3+Liy7iMPuRvZYnVHkqQJF5Xr
	VH1mUX8wPiq9gZRkJBVoQv90/ezit14NOtwQAhG1UfvRXx24mmZaRBszgfQ1B6tuwjUY6JkjpQl
	+2crwDkxxqFRGuQpjAUGAJJkePTGE2rRyYNEchY2pMC+Q90jN9hO68kC9K3+tKhqptRYtKX6SQo
	OSpJpG6LWXW/2x+UzBrfgn9SM7GtNcORJr/eFXoH7HZlQ/CI0pUIizHcoIRnSc4jAJvspe9qo64
	j5y7nayqqlw6zzGcKRWSMUt7xZYx6Yi4neOQsE4FZj9dVQ1jtE4zYs7jL/3FDb5mxaeRsr2Utef
	rbavImfa8VjKrGZTrihtfCUDUmtXT7es/cCu03jATQmeGcjidV2z/GUp3R+VKw3up6yUR1z+pZx
	x66TRdZApWdTFZwBPE6MPenqMc5ROWSxo2h1y7rg3ZvfLguEHI9YsnXG9M8kbPe+jC8fSaqfeQN
	qPTlquDJ1i4+tRVE8cf8gx0ZKeSeItp+em0OGOO6RhQ57d+1kM9Q5pazRDaWFfw24nZGuDptBFd
	ioF/IYREWq9ANv9vSc7Dx2Avzlx0M4OR9qm6ypW+vAmeJduc2Ymf4tSt39t1ghEcYahbFJTvRf4
	oc=
X-Received: by 2002:a05:6820:6ac3:b0:71a:fcbf:2473 with SMTP id 006d021491bc7-73ac505d851mr3411898eaf.40.1797996746655;
        Tue, 22 Dec 2026 19:32:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:58 -0700
Subject: [PATCH v19 16/26] serial: 8250_omap: bound automatic CTS transfers
 by free FIFO space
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-16-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
X-Mailer: b4 0.17-dev

When CTS drops during a long TX DMA transfer, the FIFO can fill
before the descriptor completes. A request to disable automatic CTS
then waits for completion to restore the registers, but completion
requires CTS to rise again.

Bound each descriptor by the free FIFO space reported in TX_LVL when
automatic CTS is enabled, accounting for the initial manual byte on
ports that require it. Return -EAGAIN to wait for a fresh THRE
interrupt without falling back to PIO when no space is available, and
re-read LSR after modem-status handling in case CTS restarted TX.

Fixes: 0a0661ddb8fc ("tty: serial: 8250: omap: add dma support")
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 56 +++++++++++++++++++++----------------
 1 file changed, 32 insertions(+), 24 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index f32d60c6a0d0..d109703ee13f 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1282,6 +1282,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	struct omap8250_priv		*priv = p->port.private_data;
 	struct tty_port			*tport = &p->port.state->port;
 	struct scatterlist sg;
+	unsigned int count = UART_XMIT_SIZE;
 	int skip_byte = -1;
 	int ret;
 
@@ -1301,37 +1302,35 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		 * Let serial8250_tx_chars() finish a PIO retry, switch
 		 * RS-485 direction or release the TX runtime PM reference.
 		 */
-		if (dma->tx_err || p->em485 || (p->capabilities & UART_CAP_RPM)) {
-			ret = -EBUSY;
-			goto err;
-		}
+		if (dma->tx_err || p->em485 || (p->capabilities & UART_CAP_RPM))
+			goto retry_dma;
 		serial8250_clear_THRI(p);
 		return 0;
 	}
 
+	/*
+	 * With automatic CTS the FIFO may stop draining at any time. Fit
+	 * the whole transfer, including the kick, in the space available
+	 * now so that completion can apply a request to disable CTS.
+	 */
+	if ((priv->habit & OMAP_DMA_TX_KICK) || (priv->efr & UART_EFR_CTS)) {
+		unsigned int used = serial_in(p, UART_OMAP_TX_LVL);
+
+		if (used >= p->tx_loadsz)
+			goto retry_dma;
+		if (priv->efr & UART_EFR_CTS)
+			count = p->tx_loadsz - used;
+	}
+
 	if (priv->habit & OMAP_DMA_TX_KICK) {
 		unsigned char c;
-		u8 tx_lvl;
 
 		/*
-		 * We need to put the first byte into the FIFO in order to start
-		 * the DMA transfer. For transfers smaller than four bytes we
-		 * don't bother doing DMA at all. It seem not matter if there
-		 * are still bytes in the FIFO from the last transfer (in case
-		 * we got here directly from serial8250_tx_dma_callback()). Bytes
-		 * leaving the FIFO seem not to trigger the DMA transfer. It is
-		 * really the byte that we put into the FIFO.
-		 * If the FIFO is already full then we most likely got here from
-		 * serial8250_tx_dma_callback(). And this means the DMA engine
-		 * just completed its work. We don't have to wait the complete
-		 * 86us at 115200,8n1 but around 60us (not to mention lower
-		 * baudrates). So in that case we take the interrupt and try
-		 * again with an empty FIFO.
+		 * Writing the first byte triggers DMA. Wait for THRE if fewer than
+		 * four bytes fit in the FIFO, or use PIO for short writes.
 		 */
-		tx_lvl = serial_in(p, UART_OMAP_TX_LVL);
-		if (tx_lvl == p->tx_loadsz) {
-			ret = -EBUSY;
-			goto err;
+		if (count < 4) {
+			goto retry_dma;
 		}
 		if (kfifo_len(&tport->xmit_fifo) < 4) {
 			ret = -EINVAL;
@@ -1342,15 +1341,20 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 			goto err;
 		}
 		skip_byte = c;
+		count--;
 	}
 
-	ret = serial8250_tx_dma_submit(p, &sg, 1, UART_XMIT_SIZE);
+	ret = serial8250_tx_dma_submit(p, &sg, 1, count);
 	if (ret)
 		goto err;
 
 	dma->tx_err = 0;
 	serial8250_clear_THRI(p);
 	goto out_skip;
+retry_dma:
+	/* No transfer was attempted; let a fresh THRE retry DMA, not PIO. */
+	dma->tx_err = 0;
+	return -EAGAIN;
 err:
 	dma->tx_err = 1;
 out_skip:
@@ -1469,6 +1473,8 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 	}
 
 	serial8250_modem_status(up);
+	/* A CTS restart may have filled the FIFO after the earlier LSR read. */
+	status = serial_lsr_in(up);
 	/* RS-485 can leave THRI enabled until the shifter is empty. */
 	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
 		/* Give a failed DMA submission one full PIO refill before retry. */
@@ -1481,7 +1487,9 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 			 * try again due to an earlier failure which
 			 * might have been resolved by now.
 			 */
-			if (omap_8250_tx_dma(up))
+			int ret = omap_8250_tx_dma(up);
+
+			if (ret && ret != -EAGAIN)
 				serial8250_tx_chars(up);
 		}
 	}

-- 
2.53.0

