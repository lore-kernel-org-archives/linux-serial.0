Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388014;
	b=mbxRJcMdrfwHx7pCNg13D/F76hrZROhxkPyd+udEeIhyUsfGJDNdO6A+nLggValRAIMc
	 w1GMZW+irXTXcPShODewtplxfXswj7VDDX1RhJkGut81hDMaW6qQu9iNfqIFFfg0g4ra9
	 Hx6Jf97knKubPod3+gKL719bzdNbd641zF3Yejc5R9VDc4hvGRdF/N7kLIEZht42hOjih
	 VrKOBpnX9ab1OTDexk9FWhHFQwo71jgvbTYzxNg1dHgAkUsmegnvWTh+3qF85wu9EUNDC
	 19+W8QJ+Msol1kKJTSAYBdlF+GXzZVmBfHsiBDB1xde1qtkhXd2sHZZDaVgOaA2BiwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=g6QwwMyT6LJeic5RAjKVkDVo0He4TJIw6rk54p1k/+4=;
	b=MK4FyqCXkEQwuZynUckklHofeOzXol4kw8M5ZPH5jGwI/Loq52HhczX2mSNZXm0Py09o
	 jNsXRZRKPmWMsH703dV5Mc6mFNFho8f9TM1g1sV7f17OL62VmFxU91YapbrGWTeGwPz8j
	 PrzixjGUfkMf2EUWTfm+E3DjFFuWPa2LGlpffRK8ADAto+PKqnpnH/HeMO45asSS4s7pL
	 dNnIqugohk20w0IMnv8u8+ycEE4Y1ybUeG2iGyQH6qrUM/wKZ6K62XOMcgu/GygCaC/iV
	 PFGfRD4kUunc0eQNJQnopvUPI/K8xiH3DX300NdtHSMWBulpoRq3Z+m/MJtX7DbZTPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPulG3qh;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB103606A692
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB103606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPulG3qh
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8479f46ecd8so644999a34.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388013; x=1797992813; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g6QwwMyT6LJeic5RAjKVkDVo0He4TJIw6rk54p1k/+4=;
        b=xPulG3qhh5rGXHg2BbXAZ8pR0antQu+nnyNjk0nwtFd8LqV5At92Bkkkn4xO8dcheX
         JaEjFJFyA1kZMUqo3EzFPWywQFLTxdziBB/8L6Wr4frt3zL+RJwNUl7Ng4cUhd/LvBd9
         fqqki3s3r5TA9dupF5bmpHfsbo+01ag7rfHusXJRdWkY3jnq8c/hzw0Z0y/YDQvotGLi
         ERAyTa38+W4CW6mwDkl9lrGgI6zkE9CX81fAG3YhpTq8de+Eg5PModxPmTo1oBEQnR6y
         lkuv/feuxBHaa7DdFmBBshsVLolCSoT3I5p7ZYG16cq3/FokFNa5S+NYdVn1ftzqalax
         69qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388013; x=1797992813;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g6QwwMyT6LJeic5RAjKVkDVo0He4TJIw6rk54p1k/+4=;
        b=PnAzbn0hiIKFrqjXkpG8275mWIlzYugGSuYNIq+nnxqzVIh/GZSKwuVe0goz3meO39
         rkt1XhDs6smoIqvTFy155qxL45LqIum+TjnrRsqWMUXgkWdakbeHbzm31iRcj1io+2oh
         KUQJnmFc1w1EW0ipwFh2O09gXjWY1IhBTmZJkvbcu0nuK/mVRVK0ofkb+U9MqGVpvHEw
         566srM+21UToAvO0pNQDtgTAo7NqTV1WLg79J1m0GO26YdwvnqLbH3ojwGgPV7m/0U1z
         jVt7IMBF4tU1sJjmpJPAhprC/c2Z1LNPZfYgw5ci/CtyjiuHTGxpuTbl7jwkHdsUWujs
         2T2Q==
X-Gm-Message-State: AB4q+uH3o7Dbc5W1nEuu1W3KEfAqCXrbHTjwNpJnuOnb/MQ9Ruvk2C6U
	LyDom76MC/HdfYaolrf2326mPk7W7FKucXH9EMvZvDSber/ba+KZ+Hct
X-Gm-Gg: AZFdTZdqPEoht/jiBHrPn8aimCcbnbOQAyYbn4pVyewH1Ioby2l4qqfbQNkbiQxhf3t
	IaUoVE0KjWqZUq/Pc725QkrraafyGi57LZBQSjhiuHbqvCgqBLmZI/T8PBK7MPVJq+WnLnlQR8Q
	3OgCvM/GNZwpc7BCtirKTTFTrfimhRXmlhg7PqQj3apTV1nZTMzO9mhBN3qNwj1Zn/TqXV7QTv8
	uyP3aZ9Uzas0eUwcE3A/1DmWDwP306iOBEbqRH9ftLU0KK0Y11y6wxdNsUYcRjVx8q3KdVsahSB
	EvkTe7HZlWXHGCsEMsmKM0RXskgAnjPGwudZozm9S2YqTL8XM+qcx1RoFpJaD0+pgahTDepXgxH
	M5xQN0E0jyBRtc6YXSnVNC9+z5U84HYyaMR2ssjTZORaqxXkMvocbk0AaYSnEQ1O+1KspRXSKqz
	TVztRkyKF+a31Qpcwwtzix+f4xqHKuEezhFHmJ/oXoXvSICfcYHF5MkHqLTgaRV50EjKbXSPugU
	BMnjB6AzsuztS4aOZKVd2OoE1WGJZH+V5ahACc1jBjhu0ppTojGYCm7imXRkyBSt57H2BLCbWbX
	kG6Xj3WhTGRg6JPJ6ksQeAKpK4Wf6B5+RWuEsOvWTYFnPnbCWdL5DoFDx5JRlMZTXugZHbzyl/Q
	gyOU23T3bd14nqH6UrEmNrmJ3S+iULsmfkA2vwUeOumhw3oXMTq/X/MlY8ERFe3YJ+pJ4MwAjmv
	FYQGQctpp4yKMuIs5DJJqURlzy7CUBVsuuLNQOhJLESdxS/Yc4unrCSshk8EC0qBjbLmQX/5i8K
	DM=
X-Received: by 2002:a05:6830:719b:b0:864:52bf:5824 with SMTP id 46e09a7af769-8661cccd773mr626912a34.30.1797388012820;
        Tue, 15 Dec 2026 18:26:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:42 -0700
Subject: [PATCH v2 05/16] serial: 8250: replace both RX trigger callbacks
 on registration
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-5-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

When a driver registers a port over a matching slot, rx_trig_bytes
can invoke the old driver's callbacks with the new port's private data.

__serial8250_register_8250_port() removes the old port directly with
uart_remove_one_port(), bypassing serial8250_unregister_port(). It
then replaces only the callbacks supplied by the new driver, leaving
any others in the slot.

Copy both callbacks even when NULL, so that the generic handlers are
used for operations the new driver does not override.

Fixes: 8a6c543cf8b3 ("serial: 8250: allow UART drivers to override rx_trig_bytes handling")
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index a052b0917dcd..2b221cfed8e0 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -833,10 +833,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 		uart->port.set_mctrl = up->port.set_mctrl;
 	uart->port.get_divisor = up->port.get_divisor;
 	uart->port.set_divisor = up->port.set_divisor;
-	if (up->port.get_rxtrig)
-		uart->port.get_rxtrig = up->port.get_rxtrig;
-	if (up->port.set_rxtrig)
-		uart->port.set_rxtrig = up->port.set_rxtrig;
+	uart->port.get_rxtrig = up->port.get_rxtrig;
+	uart->port.set_rxtrig = up->port.set_rxtrig;
 	if (up->port.startup)
 		uart->port.startup = up->port.startup;
 	if (up->port.shutdown)

-- 
2.53.0

