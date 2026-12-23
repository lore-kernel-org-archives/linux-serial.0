Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996740;
	b=AUubOd4a/bHW9FSwtIxHmUT+9Qmuc3WD2lSbRPh9LFar1gw2bCwdXbshkXC0JqEnt7K8
	 1CUCu1QGEmtMcsqcPT1jbGptFHgCbeNtNVvsEABo7Kdk/hw4PGR7FZILhd55buh+aMNki
	 g1IsqYZL+nOpi5V2crtKAIwqIrIXga1xd6jK+Yia+GOINzdLpmI9yeCfKiWsFRIlrbeL0
	 eXe6xWQpvT80sA0xs/9sJ0GkdBY3pyV+AmoIU/7BsC1vJ1gaQKqnIJsI0Zvzjoxcb3sIB
	 byIv0FuYwqBviwamEtkGERe7cdmeOigrtezw6CtWs5LFG5YZNuaRwXXtPhN6r69GNtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=H6GNJgj7ZQQAXPsy+kWEH8eGydCb3nftR8thaHTKM8c=;
	b=uIIatQvqvIKxNtyU5vsLoV+EYFj1r1+ZjOeCbF9ziXhq724Zxsdib+FiAb+DDbtvqfh2
	 hrxWvn6SH66kZItDMFEgb6+c7dq/byvN0/V4fQH5iU1cU/26EE5W3mevHh4nOkFoVQqPT
	 SAy3xdfV2OSWlvoo+SIih8wO6Fi19ie1S88L/I/uBXjDUMYmM9AacUxqRD2vFHIXDc67J
	 Do3zJWO3XPK29ieMlqplqvO4LXClYNjXMGpPxCu0ENgx6aIpg1VTlaC0hreH0qOxJTk1T
	 zX+l0wXLGrRgg8tPO3QoKZ3/zYLikVv65Qp4G2rLycLfBE8MnWlkrZlE6G9BM+oeTZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=soG4Vxsu;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBF360A380F
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DBF360A380F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=soG4Vxsu
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-7206decfbc3so840471eaf.2
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996739; x=1798601539; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H6GNJgj7ZQQAXPsy+kWEH8eGydCb3nftR8thaHTKM8c=;
        b=soG4Vxsu2d7MF2PH+nCX8Dnhgp4j192pxgXbD7j/aqqwCeLNOqERv3tDs/WbDIjEDM
         xv3wa5SQtMYRwI0Up5BpWdeP7bNUG1FTGtACQzid0pIzk316vHv/3FBgjqdNXx7iGByO
         jkVuOnd3pNxkYj8pWG6NMAFFewX61kisRw2WPAOAFTMUaEsXWSY2OQqxF6AVLB9pD+8x
         hKMs9QbwvnXknXVUUSPGaN4b2jxhsaBEyLnTuPh81EFbx2GSi4FssRYn9xkCGy6voc0g
         cfqiN7Bp+1+KqBZgSxSu+u9qbBzeLgxQmgy4KbMNRJ8k//iPqPHu6UqsM5ULMTpb5vvx
         64GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996739; x=1798601539;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H6GNJgj7ZQQAXPsy+kWEH8eGydCb3nftR8thaHTKM8c=;
        b=hPuQnGWJ4kHltxRqMbfnOnShdxjPRraDlkoTrFc0Oar1DcNxvT3PQCjdw875QQXL4D
         LaoDvL9XFgKjG2f0Di03ELCNa5zNyEGPq9xOnh8rfgFRUf1apV18r4h++JRo9P6/+5Yh
         DsvyvkCWv+j5PShPF33LznLdWEWESeXz/clBLZ2xXjFujaARrSLD4d37ozTUrmVjMQUm
         ELlQBdS3WzUTQi6cEo4o8wInIjpBwFM82yYezcB2XNsWDiw2YCyh4ux05515rKBsIF9F
         hmfYZLqvtGMnuMCKD2smk67PiWirwz9w/tCQFyrDj4HZj6b8efOVMejYVgwLwKdge6iJ
         Dh9A==
X-Gm-Message-State: AB4q+uEzqy80rN7C0tVFB5neoMG1HHDIJvmEaAFqen9JeFNQGCPbsQQp
	wUyjnhqpAB/aZyvv2N5GAYsuoACoEn3lDAYEDhWAEjdFeWrAG8jxjAfD
X-Gm-Gg: AZFdTZeiUOTg2SlLJI5oWw8hLsVJIqBCN1ypCqx0n4nhgNfrD/i+uDXpvTb9ySje27L
	lo2TlGTbDPtKDP4D4WamaTfk1Mm9wUzuVcLibfJyY51DNLJyXKCiQWLQTHiKbPe+WiJTMZ09ZV6
	DBu7rC98ZmOYFJzJzsAUd8atMM8lS337/YWuoC9b0DLoZJpA6JFFPc8gzKwrZgPSTSG2pXORxlm
	GaBV92u+RQnMftcZaSUxTDGbmplpXNviSDpjYimCo/4CX1YIszd/U5hEBv5GpIQkTJnv8aawzvB
	FI2Qlt8LorGruna5ZHv5LR0dyvzZeeWhSzFrQy6/FlMf05LHXJ4vJ20oMS1+ChtLzaIvP4TVaFJ
	Z4pxHPCBHXfA/EBmRGfAiM0WGGyJCgGL8a8OisYtY0IO/s3ExSKJ9EONDOjYl4f76Wo2lyGFoS9
	AG3YuCGr1O4axssh8QDr4z15XQkH/9Kr4ap19GpWOBWst+fThyy3mRfqrwdfSmn8UBE28hA7WWQ
	nlhun4QZg3Jzsu6kuDSGVlRi2FtMyYFi2t+Qt4rX0eR4p0RcOvw1yzKedDpqc+0t9V5DN1DLcER
	FGyGOHCaveRL/96+IdXzX3ftooM8tl2SBjjyNwktgD80aRk5rFirfRZ8I6TgyTULFF5dffr/wDV
	p1fbg2yfJPo9Mk9VlBp1FBK0Jg/uRF767YEv31ixx109aoiU/BhBzvDH3k6Yw5iwIf/2X2Xccez
	7jZAG8rHbI8xRTyGGToLU97MVmc/FR8r3JCXTzJ8PSqBePz30Tx3VVKZ7EQirNg1zBoFDGd6HAy
	do=
X-Received: by 2002:a05:6820:55cd:20b0:71d:fe7a:6244 with SMTP id 006d021491bc7-73ac4b8dce6mr2607968eaf.40.1797996739052;
        Tue, 22 Dec 2026 19:32:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:50 -0700
Subject: [PATCH v19 08/26] serial: max310x: serialize CTS changes with the
 port lock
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-8-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Calling uart_handle_cts_change() without the port lock lets a CTS edge
race with writes and termios updates and restart transmission with
stale flow-control state.

Read the modem status over the sleeping bus before taking the port
lock, publish CTS under the port lock and wake waiters after
servicing RX.

Fixes: f65444187a66 ("serial: New serial driver MAX310X")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/max310x.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index f9898e6f7d59..edd44d5069bb 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -1084,10 +1084,13 @@ static irqreturn_t max310x_port_irq(struct max310x_port *s, int portno)
 
 		if (ists & MAX310X_IRQ_CTS_BIT) {
 			lsr = max310x_port_read(port, MAX310X_LSR_IRQSTS_REG);
-			uart_handle_cts_change(port, lsr & MAX310X_LSR_CTS_BIT);
+			scoped_guard(uart_port_lock_irqsave, port)
+				uart_handle_cts_change(port, lsr & MAX310X_LSR_CTS_BIT);
 		}
 		if (rxlen)
 			max310x_handle_rx(port, rxlen);
+		if (ists & MAX310X_IRQ_CTS_BIT)
+			wake_up_interruptible(&port->state->port.delta_msr_wait);
 		/*
 		 * TXEMPTY latches on the FIFO becoming empty, so a stale
 		 * interrupt cannot pump data during an RTS setup delay.

-- 
2.53.0

