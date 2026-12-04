Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377960;
	b=IcXNX64pejkj5G/vxyHg75lhGz3Wn5xETjPaj2jf0EnoWm7Q2XX+eVMF6l3Z7YmQjdoN
	 rx2Iyd0WN1NsWcjopNMDoi4kavhG8tz7ymHeNdwyVO2zKK+XExja4TW72hnKRH2dk+Tyi
	 x/zurMqbwwG4JJS/J7zX2sewbJ3mqvjdU/7itJFHQWHpJ8nvJCJZMxDpPmlI5y7fpyt/7
	 0uLCJR4NsAKgP0YCxAEv8nvLpOrBmGkUVvtCwq7xxSHY65xO4vGEFQcUfBi5w4nUOlKjR
	 anyiC0N8h+2uUBaRiuf6f+lu8wenPVEE2hS6njgIrJ+eKXYvKEdFdtw/Jbhb+RnuX4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=TQv+Vpnb6180RySOMr5oQQb4UWLH9emnpD4XnUl56kE=;
	b=WnZwsmg8/Uo9jUT3Pwh57+nCe+KZ/DLoq/PRauSiHFukA/wb9pP0vGDyWbBtEJH1OsCi
	 oavUnOp8P69vA43efH5kJwy0R/8oFq52sOgdbDfildqrpD6xgdYVtqUtSFgiZ6le56aCI
	 UIjfnTo/jFMlAsI+5i1UQXRLj0xJt4EMDoJWN+GE+3h4RnCDb0UEiHlhEP8hHPFhsW6aL
	 JJtAGePVzE2SwF3eIPlMKU0UxBc8h37l1bXQk7kPJ8sv8WUEQDRr6nY/7eS0GeAsYLau9
	 GEnkLExW4yVYqtx6EB3+yAOK7sVkJNRLmF/tA8cYDPEmMGKSn6T1itSsBqW6SzfRV8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOmaXFtC;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EF1606A322
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 09:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45EF1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOmaXFtC
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71ad099391dso352008eaf.3
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 01:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377959; x=1796982759; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TQv+Vpnb6180RySOMr5oQQb4UWLH9emnpD4XnUl56kE=;
        b=UOmaXFtCM4Lb9WotL6rh0U81RtQWlweQnANGwX7xOMyKJ2WBOZ92tY4xraD7wP+git
         ajv33OmuvAxyOTi5Md7GHby2JaIL70q1kJbjhocJJYX68AmnervMQUNsNftA3+aQCAJB
         BEfmBgSXuA7elp2EZRqlcEpyTTDUYpTnzTghHRauabvtdVN7d+fGKeCXCWOnfHv/V8Qm
         r6ZzCNkGxq38NenPk0ILr80d5f98ZVVlWXUeSidkqD/Dlw9MKLcsY7MER6sqmKTu1Q3j
         CJX3Y3DsiZJ9VksIaFH8sKfwLodhzNLQlF7rD9ZtoQJwk7+LmM2+5Ee+fFU1l8oQfEgp
         7ZBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377959; x=1796982759;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TQv+Vpnb6180RySOMr5oQQb4UWLH9emnpD4XnUl56kE=;
        b=CZu5VOZCjINzAXIIQpXvszjkwFOirHy/eZrvhh3FZ47RwPQgQvvslUquf6tv6Vb9y6
         QUhGOmPJ51gzA9jc6GgvWPVLg6dylnSTLbfxZAlH4e1HpGkWIWmtFnw27zmodkbAoQzF
         MlGz8ifekiD1ZKGTwfkb7Li5S3eB2udoY9K22UiKa+jn/xoa3SKv31DL6tIBQWlCVkCj
         H8TlKJJ4EKIeyjAMXeRJl4luc3TPnTy9NWBFBWJUvRGlVSGFwFKso7IZJUIIv2osswz5
         jDHXNwaOp0QhwWwdSzIR88TUgUxg8zS+AQcsS8FRhg2PQ9U/cWcNCQp7957yLsDh/wa0
         iQZw==
X-Forwarded-Encrypted: i=1; AL+hErGUvFOP0KTzhyAVIlJ3W6I7FzmWbrUPAHrSYyMLbVIWEwmPgB2azCILX73Gjmc4nPEXtNmJBvuS+A6UY0k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9g8WCN3TmKN9OQTY601nRri9PA+zrhFovPKquR8GKf+uo/dsx1
	+WZ9v8Vc+7ZiSFl1gSKcajI26AyxNSeK1xtWlpxeRekdmfWrMrh6OZkaHdU9KzSmWzo=
X-Gm-Gg: AZFdTZds3hozY1hQ+mfHxBcdQLjnrK/km7o4n/WUosSLX7d04mvk38XnY/x5AcDcA4P
	72rzoJ9yev8/L3/i5Y9BqkLHKcTZvemk2qFeIrA2Ias/u01n3zGUGTcyjsNphI6Rqi35q8MVT+r
	/scyY1xeR2yIYdziRA7ggsF/qK4nT9B9ycWl5cdYkYVOMAcMfShafEtsteZF626a07C1PtzU832
	tpxK8ixL00sMM6HmEQefRrcJqdWlm0CFGBnOv3Qm956NSNthhQX53hTZY+UE+wXJfrOGNxRwRT5
	YUDP+NGyQ03NcHTWhnmcZjWpbA4fUMkVqE2jRASxVNNsDNoB83hSM60Flx87gReUbRLVzBYE1YF
	Y9gzu05mbjqE156en388yz4vZHM1TV9lQdo3nGKwWaYvEtPJwsspUVV02p6RfzMGCWuGxEUTmnw
	YaPXhzA0hgyGzTbS9DuZEU8l+RQSGICAgbUPQIid1VAsoq4OjopNXrf2pTPjdpZADdcMhqxwKpw
	JsyyKnKV0HeqG/M8Hp3WaDmqJEwsHwXlEB3oLD7ITGahRtXmdCpo5fFAthHrNiPzXjwOyM6VFau
	PQNpmWjlZwGAOPLsYT274ZQ0DsGFkLEDmOxgMc7ZMZ3R3mBQ4Td8ddwWpEER66GaDwxM2dSl1VI
	uSk9pdr2dIAw8exe3I6tKeo+yjsWCncoD2bNXEAz0pjHOGtf4wC6WvMAxqB25b5LUYDsxWUZAjf
	QGK2NEOV+fDRGJXaPSHHCraIileAqY4in79+g68dlDbeEHX1/hHKbhspwBxfxH4+iEVJvxp0Tmw
	XbKvA==
X-Received: by 2002:a05:6820:c752:b0:71b:50a:711e with SMTP id 006d021491bc7-71bf209fd43mr898964eaf.44.1796377959135;
        Fri, 04 Dec 2026 01:52:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e67dbsm1724462a34.7.2026.12.04.01.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:52:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:52:30 -0700
Subject: [PATCH v2] serial: 8250: check DMA channel configuration errors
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
Message-Id: <20261204-submit-serial-8250-dma-config-errors-v1-v2-1-fbfbd59a41bc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WQTY6EIBCFr2JYD/LT0e5x1feYuEAskWkFp0Bjp
 +PdB9pk9pPA4lUVr77HiwRAC4E0xYsgbDZY75KQHwXRo3IGqO2TJpLLWnApaFi72Uaan6mJ3mT
 FaT8rqr0brKGA6DHQTdC+utT1hQ9cf/YkuS0Ig93fm77aUyerb9Ax2+eJTgWgHSqnx1yK8cnSp
 Q72mNujDdHj8026iWzzf6h0BNW8vla3ay9gkHczKzuV2s+kPU4qhJ81fUM8UU+qiABNMca4hIY
 xY2P5AHQwlR4NW9aOBT2zybp1Z2cjzzCDYB5jDlEmWfyFaY/jF26OBDl4AQAA
X-Change-ID: 20261021-submit-serial-8250-dma-config-errors-v1-d536630f0c9d
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-config-errors-v1-v1-1-c067587d1ef2@gmail.com
---
 drivers/tty/serial/8250/8250_dma.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..d6cda9a121c2 100644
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
@@ -282,7 +284,9 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
-	dmaengine_slave_config(dma->txchan, &dma->txconf);
+	ret = dmaengine_slave_config(dma->txchan, &dma->txconf);
+	if (ret)
+		goto err;
 
 	rx_dev = dmaengine_get_dma_device(dma->rxchan);
 	tx_dev = dmaengine_get_dma_device(dma->txchan);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261021-submit-serial-8250-dma-config-errors-v1-d536630f0c9d

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

