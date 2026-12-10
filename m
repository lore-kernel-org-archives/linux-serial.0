Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894637;
	b=HVpVosDo6oA6JFfoztfBQAHXKMykUX386A1rTvtu5n32tP9uR2+0i4TqenDZjZ2zmo/B
	 0Ou9O2qfqQff+1pkwFopTPP2HHAtkEUHKL2XJdJo6fR/93ICoX2jf8nahgQmqAtCv9SUT
	 KuVXhkzMJrmN3dwU+PofBTS3d0qFnROGf/oQEvN0rhaK+sVH1nW9D5Vj7PcglZRfVDdbm
	 zDOpmIQioXO7OQGQWXw8W6uPYT4c70/5WZ28/kYRraMXjbK0c34qu239QRa5hKoqxGRyW
	 3woFH4MNDxlq7WgbfQgPpGEn0403mnKYCXmOJfg7iCw96+0UvEkOZEwZ61y5G5Bmy2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
	b=WLLa32eUH8Ld0bjg6ZB+7HUcKUJ4S+GzZ0Sb+kAEA13sstLZMHbTal/xrNYLuB6AnYnb
	 o5lYtpQ/1gw4ryZkiKL+Eh4sfjd7CQu0WMbrZnNCLCqrGNbYN0dGA5NNJVbAJlf4sIGKH
	 f9cf0IB2a+/JszeIkhun44HrAzBwQllcNIYqdVM666nuF0RUghipk62cUZH/VWVWydXXV
	 YKgX4TGm6MdmumZcUPnlEZQmx8aH9FficBvh0r845ZXCoRQjkOMzZlE8wJuMcoMu819D9
	 aG3RVEEQkg0dkOvLb3JpYSAZSn4y2wwuHP+Q2SrU+h+QiF+efmHJNKv/s9ICOkTuzlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb6RpI4i;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6781606A6A4
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 09:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6781606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb6RpI4i
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71ad099391dso819836eaf.3
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 01:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894635; x=1797499435; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=Lb6RpI4iB3tDSMSKk2cPm4jdb7mWIhrMZfKTPRRKUJtZKUHtRAHk0wtCRuYUoKhLku
         ab7a/09DVYEONhQkFiye5rQDGqfzJqf86U71elF7GGbnUgaH3KI8bsQqo12Sh+FRyt99
         56RqEzwnaHyACySm027NxoC2lRYSqICRqbVBHChSmu81x/XKN4X+fZ9kcWWm5Wtk5+r/
         A5hzx+NO2rXcvL5j8qhoRGw/Ic7jO8UmjcnXeEIJGTNC1tbB8Oqj3FV6Ip1Eb+RIygBD
         eW3loSNWCMJXBxUaCTqXdALLTpH73Q9S6xVaXslqsYfivLoWGNfspeuRmvU44jc2OiKV
         CiCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894635; x=1797499435;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=kM2tCh+u20+1epWqDOaaUhQlunZQpYDatQtLXvizQ9r4487yrSGmzlMrKK9XPiUWsE
         2ll9TokvNggt1MKLd6dgdYLiFkO0cZ/DlsZZY6WI3ttH4hwgWSuDLsptm2D0dBpvVi3S
         ann34/m72akQYhvmkI8f9LrAA4apS6BBhQ+NYYci4ZhoUXJayvN2dNoLfNJsGEkRpogT
         hUEqnaeviVd9K5g2D6OoLzX95A1Qj2n00YLl2oW0MvaxkzAS7lysLDhzjkZAnpDb7iR+
         25Qqhxwx3ZmVct8XmAdRWMQLPc4W364adP6tej4JpBpsWGf+WYA59JO2U9cMNxjay97I
         9v3w==
X-Forwarded-Encrypted: i=1; AL+hErETDLDcmKbrRWkFUxdqvrwrDma8RoeTuNMgeLqJewRqiPe1ok1MyTRp1VhU1LLvMb+00dmB2hKLj8ITI4s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XBQb5gcBFGdOak5ndrh8qIci7FqCXw55BWJMcI9c2MGGFTx94
	yAeNQWRyumR9OGJhX6BsYwffgnAex5kWtKU9dkzIcr2mhNw7I+rGwpFoPnLMahsu
X-Gm-Gg: AZFdTZc3KF13bYpXxKhM9ScYLem6KWrjc6gOn53z9KyIrbjbSsU4lrslRpqWOFjwV3s
	j6/JNIS1KsBgD2s7BifTO1NZmNALk2h2D2ZNLzIkM/ydrH9VmCV00uNWBhg/Kn3iBlaGVPkLtUP
	+p/pLx4qHo4l3J9Kl/NmzL6GrURNpWqz+gJhr9Rgp5j1/S1YkpN6Oj4BN5cXkF9u6wHTBq1mcHQ
	2Lwyb+IhKvH3zsuaPTfHPDwV1jut3qfEjXVgQWdP3oPP8RZT6Q96jS+xHyybiuJj/X3JoBE6tCT
	TPttidheuicp4DDkQ2Y4ZGx8ezQiIiQTVIdjAYUvZqH2g+Lx0FkqiKjkhizu2h+6BQxfLWEBVCM
	5qKByx9bNqruNtkqg7ER6q4t8/7PLU/SOYXgSsof8yGylhcLTStTXNQX/zkEaP1PPcYjn/BhaEL
	Z+R2gQeK1D+Q/4rnxnftaBmckaKLpolrygXcPJFC6Vzcc5zJvytiNp4SgmogRalBi/Zz8n127zz
	LTUJBY2OulZn0Sw08CUTxhHlkQP2uaEro3+dN7qSqsJdxSbKDqdIe0n+UCkV/UfYmOFtvAFnU3k
	GzrH8HrJlizY7vr7yKmwR/DugcKad2MazDs82MuT0g46Y+fAUyehHgT/DS99TucD7gBGJGlhLi5
	1qLll8fNK4k/RUOEPYxJIOpk+of+50VcD43OfpbY0u96/C5/6jv3BgSGh+OCb4HiU46Cnb/RPmW
	kDiP1jceRjdP+4OJA27Qb2Y5xTIiYRyr2dol2CjSYvYfMlutR+JEQP0eWoT73H4ubVJARJlKEP9
	4M=
X-Received: by 2002:a05:6820:5709:10b0:71b:d1db:4af6 with SMTP id 006d021491bc7-71c29cacf87mr2766038eaf.83.1796894635704;
        Thu, 10 Dec 2026 01:23:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:04 -0700
Subject: [PATCH v11 05/11] serial: 8250: expose RX trigger controls for
 custom callbacks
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-5-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index cb882a388e02..15fd4647bb6f 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3121,7 +3121,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0

