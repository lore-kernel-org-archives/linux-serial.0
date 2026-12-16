Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388017;
	b=GUTi+9N+UYv3Ip8toepe9jpPHE6SJTM2JqaUbSZqI70u6rZ5QsBF3BiiAIzy1YB7jI0Q
	 wVO0etqmxlbFVce9RQTHWkfYUGtZhDIw1tb1I/JvSmA42LNm6NcsucXGaGomXVxAqnItT
	 4UtZner/lIIvU48hsNRmhOhZo31j8UDJOu6HHIWVGQZpLTx/XJiORf+aZRJUL33qU35SG
	 59AxNa2jadmWmQ0gtsCmuyy78m0xsL0rlpfBQGIHA20NveSvUgLdqqTgszix5EgJMvhuk
	 DhPkk9cyb5sH7xQezhRzoW/MuASbyt+Ap51lTokHpj0tfuHyp3+gd07QTFY4hZrQzGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=2xzmGvzfck8vAVawO/l7V5mNieVMeowA0EKb1SgFVcU=;
	b=kv/6dI/eOmiH4dgaILPVWL/lk5rI5i2DARJOeO9lyS4qdy1HtXv32mLvYB1YZ2gUDXbd
	 TknO9rtrA3xuZZ7N2bmBSXX9ovB/rw5sRyUsx+Ih/tj93qFySsLbycKu1TubrMj3k5/iy
	 qCiFjQFW05pNJNvmLgPkWkBdXYaahlISfPAXdirt3n/vW2H7e9EAWbKzeOqgF18qek+My
	 YV0gzTrEMveEp7b0fScmPddMVxjwkLmk+TnV8rBM9cD+0jzEr7wME6YiHt+TXLY7OqU11
	 lEZBEJXPmb01gH1fZ12GQg+cvNp/Rhj8eWbYhb4pJMs8e2pD0gLYGQ1RGnI5KmZQ0bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WsoOycM;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED8B606A33A
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED8B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WsoOycM
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so838753eaf.1
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388016; x=1797992816; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2xzmGvzfck8vAVawO/l7V5mNieVMeowA0EKb1SgFVcU=;
        b=0WsoOycM8qdAiWHo853iSchJp6yLUqPwf7ZGCC7CWpabVXA+nVu78cudtY89XwkBfX
         jjTUCIkArHdHBVmgd9H6+S8b/fgh6sFLA8G3r/rk6/SCDv2Oog6XErsx3pH004dPkpA5
         7/HMzEwa51pjmQJeZa1mpeZhNCYQLyp9vB9OZ7Z/v1uoSPYcD9ZoA5nHDAoJHRxAjUgI
         zfajwDygpgvOeTwM0gQFEut7AmNtrkfNgJRfg4AaVmKoZZZCoLT7JOl245gBI30CrQA1
         Yr/TOgKPS0O8KBogliJMEwKcU+I5mAwxFg1E5M4cqLee71Dp4mkVbv9QVnNxiR0HPhQU
         56Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388016; x=1797992816;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2xzmGvzfck8vAVawO/l7V5mNieVMeowA0EKb1SgFVcU=;
        b=kE+LdoPeLXEZOEbC7nZhQ+239XjIp/iK2SoiW7nbN1QH8/3COaq4GmROxfLr4BwU9r
         ipiqCkwsa4tKsMd75cwGTxlVtUpbv9ROBUZx+H3SBK+1+TtZELFWkUrIYIOI7XeR+ZN8
         VsCg+fvZ65JqX7ABaWpLUdkHQLaMzrwNx10g8NeAvbNcd1YA6n8MayN4fo4nL8blEujD
         IJOWh/Z19O/uAZ6fZfG+N72JQWEP0PEDd04Ktl1qj20wJfPCV5LQRkteOv1uaHsXDHkR
         Vvf/+z5TdfnmTiagGSumizj2fNkx55LQ4AShYS+RJB7IJO48XvZSnKZr38BTrW/mn8Fz
         AoUQ==
X-Gm-Message-State: AB4q+uHIYFSPuGznK2tAB83I38SZve4NCK2DxS/iRQuwqmCU/ay8iFJx
	+1J5elJz9Uy+vDdwzOztbzu/5VrLMgNWqMrbhXs+WAfiaKkZfTuh82dO
X-Gm-Gg: AZFdTZdWG0fvAVuLx9OrkstdC+0C2AntuBrRcD69VfQGTX/QrjG6JfNXBngKTLDZy38
	lXV9128Srd8xlQIqRUCV0xp9N+VGf4kVKZu18qUQQ0uJ2yE+8ikcfXqitHuSZ7D9B/8wqsUM/zH
	PpGlRPmPiFkmpeHiBZpa77XgdWfs53WzXhuAHl9WVKgALOWuW0L57vQtOeE51ABl6KJeE9hejke
	fRLyEQNK7b9JXnp0evI9z66GSMWDTtUEKRufm2FURr8Fx2ZUTq23SrHkB27wbSdnknkeBRWutjj
	XH8f2j9JJMS3g72BiKDjdih4x/i8t99D3j4zons6EeGmhTIzjoHXNZ9xQ8csn+7+llCjBLsIZdN
	aXriomGzv7UPpqiMewwq2sgqjZW9euRshz/6PJow7QYLoKMZi17D7utsvHvJaAPTQ+t39Pp/mBy
	NpG/xGH0X66RC5rqH9Hbqq5B/bVtUaTVWnW7/ilxt8cxIjyJHbAJqT/kUMTZI8bjInQjD2jjRs7
	W5e2PT8V7atzF7exAuNPyJgy2HM0y1u6YdKfUFKRsI4KsyAtJTZZu8qb5QfkgLeqeNSYz/Y4zk7
	+/aDXvnsXowKdr8dMPFFm2B33yE9lLkz5w1ilmc56TLyu2uTgkyRdxsqCnvf9OwfyvmPk7rwD1j
	BeKD/ROCNnqVnAl/RX/emRAjz1EfKkJgE/PKADgkv4RTMlzvucrecxQQmzBA7df9j5KWHs2NIui
	ZycpRM4savfMQUlT6NXWFQicN82hdk/aqvWMFiZrMxD70KBP7QDBkwaVAUBgBFiZbBBQ7pMBFX5
	NA=
X-Received: by 2002:a05:6820:8183:b0:71e:ae57:8d23 with SMTP id 006d021491bc7-71fedf8d448mr592039eaf.24.1797388015885;
        Tue, 15 Dec 2026 18:26:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:45 -0700
Subject: [PATCH v2 08/16] serial: 8250: check DMA channel configuration
 errors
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-8-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

serial8250_request_dma() checks channel capabilities but ignores the
result of configuring either channel. Those checks do not establish
that the provider accepted the requested slave configuration. If it
rejects the configuration, startup still selects DMA and later attempts
transfers on a channel that was not configured successfully.

Return the configuration error after releasing the channels acquired so
far. Both the common and OMAP startup paths already fall back to PIO when
requesting DMA fails. Check configuration before allocating the receive
buffer or mapping the transmit buffer, using the existing unwind paths.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index a0d4dfd19aaf..ac2b430320e5 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -262,7 +262,9 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto release_rx;
 	}
 
-	dmaengine_slave_config(dma->rxchan, &dma->rxconf);
+	ret = dmaengine_slave_config(dma->rxchan, &dma->rxconf);
+	if (ret)
+		goto release_rx;
 
 	/* Get a channel for TX */
 	dma->txchan = dma_request_slave_channel_compat(mask,
@@ -283,7 +285,9 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
-	dmaengine_slave_config(dma->txchan, &dma->txconf);
+	ret = dmaengine_slave_config(dma->txchan, &dma->txconf);
+	if (ret)
+		goto err;
 
 	rx_dev = dmaengine_get_dma_device(dma->rxchan);
 	tx_dev = dmaengine_get_dma_device(dma->txchan);

-- 
2.53.0

