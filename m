Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321655;
	b=At9JVw535N6Pdagf30tRU2IaLnHBomTcg5+DUCfPeuiSg22fEXMYbg/JCBTKXGBZ8MjJ
	 nRHKGge3RZ3X9WMnOtFkAO7DK3j2O14KVbpomzoDUvop7BMe4kzk4s1xXfEOOq5z6zmZ0
	 CkGKOsnv3NRqd+NZel1mFIYhp5uAfOcBHHcz+X++chBSdwXWTkYQC74qOgWvYHsA0sO/G
	 FDDY1m6C/lIBhDc3ymymrruTmbeA51zghhJgfRyh+SRXqIrAEeXDrNSijxOyFu+vKU62i
	 PUonj9G9HEs4lDGbYehtcBY+fOTrDE3bZS4z6HPwHDchPZ/ftaHrp2XatGH3yTQeOzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=qJJw8s9lFMyFW/tbZvDvYcaAlc5A3TQn4StkL7XrduM=;
	b=kiM5RLOLvqcUFcXMt4p6LTWV3b7rYMm0cOwN3Sit1qswn4Jof9ie2O8yNPUmNL9rmH1J
	 CT9GulZpmG6hrQWLkoh1EkqmKpQfhPeiVAWww3EO3eBBVo/cTV7KSUL7KqS135o2iiomc
	 JjxVM1eaTP7jYS6ngj+BiTobmZFfW4g9HVBPQ5BPddo/Eq6SmdI4C7aHp6bh6VZ72+W3O
	 5YgZNcCXx0lB41o5IUs/69sqZVqapj2DzCmJx+GrJdkFAnYa15NwXilyrSNsQ++n+JepT
	 ywA/s3kbj2woY9lWlDzM/7DXy5NoWqGhzXklZiW3aws1Kub9RJkaGl4LQkx8V1FAmJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OuSpxoEh;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EFA606A69A
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EFA606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OuSpxoEh
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8649b7326adso264420a34.2
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 00:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321654; x=1797926454; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJJw8s9lFMyFW/tbZvDvYcaAlc5A3TQn4StkL7XrduM=;
        b=OuSpxoEhHni1U3E6iVBlCX7xkywadtdlo6NxFVvxS7E3ZNA8YDCBwkSRKGCyIDxv2L
         yWCQu9Vy3C8rS+0lKGKl3yZwPZEKGkQ0RdtKrEHZlwLkXrbAYUdSWYP8cNsdeMrg22F2
         O/FKYWyCd4PpzenwO8CGG8ynlTZaocB3+g1wHb0zwd7mvdrqqxDb9Sjeqlg1Nqhr4WEw
         lYJejoZBGfLr4fgyZFhIkLZmNIGvPm/olkXwkr+WMrsBCkzsScep27BZgis0ONzojdGV
         uOqJC8WkVkhnPoIJnpaDss1V7ebpc9IEHj+IGCAhP8t5ghbG0IJtNI8p/t751f5TTnQX
         OHuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321654; x=1797926454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJJw8s9lFMyFW/tbZvDvYcaAlc5A3TQn4StkL7XrduM=;
        b=24gyl1texsDFJeuG00p3+1tZ+u6HgNEk6OdVNJUxGL+v68oBwvozvfVDmhW4y6ChI4
         U3ZB4u295D3+V77MbCb7dJxv9c8KOy817xrxuviiRWHfs6YFCXAGCdbSXx5kI+p+jD0q
         MwQs4c/c7uXoRkIu+9RsJmCKC/IzOFxNI+qG5piaRJQooUxw6Xz4Nu2M9zX7UeXo0dB0
         DgIbcA7KeEW8LUKUeSYRk0aVdd1GdhMDAk62CSAc4P2k6wL6eRr4p4YWyCZuQeaWFSq/
         kfxNve7zjXOQaxySM3DtmuU77zzdUOx6NafsXP2LMJvK6wNsAxWrVskiHzOYubIUMy7C
         V3dw==
X-Gm-Message-State: APuU4Z8NWX5hxyo4CB8nn3CCCrRR9PuU+k8+2VzqQbH4LB+yA4Zzth0g
	YEPzXOeeOPkauQA9XVkiD2Adcw229YT24wQcbYtXBU7yeylegCkU/oCs
X-Gm-Gg: AZFdTZffs52nUqzwlXkGh/9kfs8C0no8s9JbiTeMicOWnIIaCHEemBcsDODVWwDOn4u
	UQKJVv1L3PgSHix5U/jwVnHXQCoSDLsGkRnavO9UgOz13HZji2wC5iIbEp/lkCz1SIkzX6lZRJl
	x55L1hPGoZnhbXOH4H75aHy5OwDndz0XNy9vYFnTD5q24/gbn+ILtZUf1Ez13tbwVMtvyYGN3UV
	csHh9oyqkF5WP+wRj+W11w2g067naBKeO00EpUpkKlrmEHf/emGYf+2XT50QehlVXZwrzlTrzJP
	PPdlcwg1VK9wqN4Q10o0YWwkIikIXfoGV7jBlv3gGCwAE80HZRn3uZLDSZq8E8b8aUS8ZAWLTBf
	n7JEdwf6oDasiF1IXSMBO/8ClnLO6rKSFazdalAGnMCmiwJKCCiQd/2f1XpFoQraG8iImwe5Y6k
	xRcrnd6AsAu+UF89Xs4kYGf9jC1U6J+d4daFLrkGTIOkH2A6yRpFx1K+A2QBhCWglCM6OB46c7L
	7Rmog7aGoFNQhKhJ2I/LM57O/Q0Xw7uC7EwfPhUaauA/hPEPlZXa3sMDjyM+cLrVaex4LvmgidV
	Mp01Kq4yfy7gnYLQaWyL9pQ07idRdhynyx/FYHOp5pTgTfwm8Kc5ynFxhS4RVNhXJ2bnZfcuB/X
	bjoQiW4SLVpUhhvLFqee1Zr4l26TrixpbYMb8czKi9WBt4IzER0H2p2/9HZbbBiOGGfVRwamL2e
	IEzg1iUSvDyDJ43FbdBpjgHApbWmQhix9Ls1V+8zjEz7BYqFrNZ1pbIjeP+a23YtMeLRRz8mJ5S
	o07
X-Received: by 2002:a05:6820:c91:b0:71b:1324:ce4 with SMTP id 006d021491bc7-71c623b3e94mr8408581eaf.34.1797321653775;
        Tue, 15 Dec 2026 00:00:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:34 -0700
Subject: [PATCH 09/16] serial: 8250: calculate TX length before preparing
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-9-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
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
index 711d5e4c0ec8..f269fba5cae1 100644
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

