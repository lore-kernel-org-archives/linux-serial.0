Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219052;
	b=wJVjAU3lO9JrTYn5ffdo9YoQQTErDb1Y4FRAgk9vmX7zvssTN3QPUl97b5hRZsaKmfxt
	 dV+S3BcQIZCEdQ3f9lbhLH1G/dh3qGTD85YzMW+MSCyRQf02ijs6j1+vFdcFTucNJeCGH
	 BsoK/KEVULwe+EWa23JVFuYUgd08e91UfgPnbJPmwYRrpvz8Zfa2tGTH4Dbev3Z4Mw+Zt
	 bkOf1Kj+sGywOTnuS8khQwwjNLpt/O6yt+n9MAYwCPvlYkHHlF6HxWfSpht1KHFonQaYT
	 KtnWiBHio71PWxraZGbopBgowUTib0hUbvoBBJPXJmUK3ZCEAJXyPEpJSi715C4USrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
	b=QX/dOmWQmrXXgaP3ce592RMeVNkJyokokDMDfNnuAbva1jkB20W3mrCsbuapjMRAPI+b
	 jp2LL2gi0hnm0t9EtwYQramelMjStBSE0lca5eqp58fcg9JmIkQFaJ68vhj+36POHk1Ck
	 IIj8yWx7egCS0HfJN6U6j11UlIs1YxbCPNuKcB37F6o1pmOuheCVD9gRqjhzcxnGDs5Ck
	 BsC6/T477MJf2Z6neP3deOkkWl9ZSGhOQnh/4yyNV5u9Y+Vl7YRkJx0q2F3pRipK1PjlR
	 MdEM5hN+hCycnAmE5D0ozXgv3JgwwlucWJllnBCHXsaviVZdY2gRQRNNfRlsYl2EmGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGKUMK7v;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E404606A33E
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 03:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E404606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGKUMK7v
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-48ed188ee81so1565731fac.1
        for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 19:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219051; x=1797823851; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
        b=lGKUMK7vpITC88jWT8ql0muuR+AzMZ/pjzekHVha7ixFkgOAcFXxyJxEP7Ugi3nF0W
         S/WpD5Zbh+jbukUT+cC57bGVT1dudqyXdw6hD2MAT4RIzUybe2fzazPALy7Pphxfkivi
         i5XJJn6O6qLoqZNuob3jQqsaiVFpn2AkAnYZGvS07rjmyhXdx/KjaB9fdHA1Juo2wpl/
         MxtgwavY9182WSVZP5GNCuNBd1AArgHAzNSxsZCwr5DAk+pLBLOXD18MU6AvyvPQiTK1
         pSl2Rlx6dUFwxzNaAjMeRu59Orh8e5NToTjp6vK9yPOwnNpd6/SHzHDPeflvyTzhmAvX
         1I1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219051; x=1797823851;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
        b=z1QXa1POzw5jJQ6escYfCoUvKxIgQfdciCsBrUdcHpzEJ3YkjYJUWt1ZJ49yakO50s
         DMr60noinH7F+gCRhLggCEfxCVKUlMM2PJ7JCZ2x1FMwQzBXrAqsvVGs3IiPGNClylh2
         Vh+CSMr99wy334M7gTLsn8EgYWNkYj4dPLFNlG2C7EA40BmX2aaKm+MzQKZHRFhxAq9N
         laY0klBEkZVDHqWxPanwmprHGsEg3SJhP4VZRx2wKJQ3XHkuB4vm4WAC7WUhpRPhwxc5
         Bi/PwZn/RZHxoULrvmJfPuEmE4r5wPYPfnwAEPwLQan/8oHdMh9w/+i6LUQyYip4vA2Z
         6haw==
X-Forwarded-Encrypted: i=1; AL+hErF5e3AQe3HD5ZIJahejKckikQ/XkO/wpgisV0S/Ht9YA41i2C6Ul6CS+W9RJuzZ2O+eM2rv3sLuocxGZVk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oBu7/aRIsM0LsJEIAUA1lt5czbDg5uzm+xrMKUeREeKxrp/N7
	7dnpkmoSpeKDN635cZag/W8UoYDP3xBCFB9rBfuzEtvOLK+1AyHvZhdc
X-Gm-Gg: AZFdTZcHd3O4dwq8M4C5N9NMwRYH64qpsSIzit4eUMTo1FFLELaz6mlEdysqNdO9LPR
	ZlrWeLpBMuBNsD9f9fccAB1HkR4SN3TwS3SBqC8dNmwrtwiJkltQLC3MNJf+pHkzlH62/TpFKJE
	PvROJS9+rUuO+3V5QYwaqy1LwjhPQB42GYvpUVKoIZJlwn0nC6YBXfVs8kyxcsh23txiJv4xcf8
	h9qebcjGEreHHvgH2BsoxLoj5XBIo2GYW3yjGNOol7BmJsDUP8byfAN+RXDaBkO8UHhXpjRVqqf
	uNzwu0JwPGDTJCGKUT86S600H7FkpmNagfSVxPFrh9P0ulDQmUOHVfDoAV2LCVtZHYsFsUl8hUO
	btYevJeDH6EHjOOzjSxB7kbx9O9a6F5beEF2b7I6BBGEfD74e4jbyc6tU2BIqq6Y066lEw//Ati
	YJ8G2eC7yIkXtmDvEuHdcbUha4PqENs99UtRiLO0vA3Z3LDwAvYendDaUphRoVkMDMeVrstiU+o
	QSC9blvITPf9hLpI4zHTHSHQ+7mLvHkkchDwsPL9Wr+v7OSFKZhDS28IKbl2pyJFyUIvY3yE3s0
	fRCVcLeFzFWBOPBRMXwp+xnrsehJJ50VASd/eA3RwOAIMWV1Lfr8vCpU1aQ9hoYS2jcdRt0cX+z
	tycWdO0kB0Jjq7w/8/Qedg7112BN/CFHE43c0UiDWN3OCby9tIjbX7RVCa7U6/FFV9cVxjPezM0
	bzW+2EkELqRGjfgS5tee980oyO7TjwKqalgrWLWP9VqxngTLjDOxNVbebxfX/I1Be7ZBEPHhzLz
	oDE
X-Received: by 2002:a05:6870:80c7:b0:4a6:d647:9bb3 with SMTP id 586e51a60fabf-4fef62255bcmr4637612fac.57.1797219051313;
        Sun, 13 Dec 2026 19:30:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acc8ac9sm4257419fac.7.2026.12.13.19.30.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 20:30:44 -0700
Subject: [PATCH v5 1/2] serial: 8250: calculate TX length before preparing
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
Message-Id: <20261213-submit-serial-8250-dma-tx-length-v1-v5-1-954aa7c4fabf@gmail.com>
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

