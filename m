Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569096;
	b=4ImiS2s4lOD58H4IaKRtb11s248aA1OBiWHH8WnsrF6amg6fQURnjsqYxDCNEeLn4/cu
	 SWq85s1UGyZ9Evp/td0RBRap9YGkk+WtamUTxCw5BVmXZzZ4UhCsHiGA3Uff09KlmM9pZ
	 Ou7MJFwQGr9A3y/7R+9lw6pdxtXlNhpskSZvvw4Wm3Pv3FGUqltNSMamxom4ZLuYpJ6pY
	 3JBNGcGNwswjIu/x5284Xjq5Sb9SnnK8j59nkSqlZwLncO/fOMgiS2GuT5ErlPxXO/2FV
	 8kKjRwkrcXR5ikEcT39QRrJrKDdHWOTge8yiXELuyItuwe0K72+OvC5PNN+muPpalSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BBfBnhyBayUzkzYQnk0GxcUfZAE8fIR213DHRagnAik=;
	b=PIJ2iwR9LXRW/i2dvXFxhu1xUfGRwNzxD1Pcgdy4CfgYVBaEIHkQR3uin+B9Gn65SQ2C
	 1KhR7Im+/TcZzffNg/m5SmC29t6T8CwhF3qGPAO7X2r8C+oBz1d98GhgzRtYI6MoXMOf9
	 UVJuOQlAIqDjJn4fSG5tFB2fuLOk+JQcwnzswExWMqbMdj/e8BecU6pR+Y69lHw6YLpGX
	 NhQz1hQC6YxKbN876jersyNN1zw9R/2dXCzVGDBPjibLEbFEpccMknD0uFvKIPgHavm0R
	 s6kLBk7RDJL0tkBoHMnrw0N9oAV7ULDQeMX3eT0eNU+rLCicJkWYtSR0gk9pXvrUaCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X3sQcTZ/";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78246606A321
	for <linux-serial@vger.kernel.org>; Sun,  6 Dec 2026 14:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78246606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3sQcTZ/
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso30338565e9.0
        for <linux-serial@vger.kernel.org>; Sun, 06 Dec 2026 06:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569095; x=1797173895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBfBnhyBayUzkzYQnk0GxcUfZAE8fIR213DHRagnAik=;
        b=X3sQcTZ/b5+nu/W+cXxy4Q69xgU6FIBgcryD3W7i2UFIMNVUJ3OWr08yQ1vAslMT1i
         wMm6fytImwOrf/T/V8YJ0ZSp4VJqv813Y3zlp6hzM9Hhn1fpY/RSh5JpiqbT9Ez9cEFu
         U6YwKvOPOZj9Ev2B8AugfAht5F2kJ8ZN5MeP/zlAJmVmOM3g+jUptMSJuW3rARq28ZID
         X7ILfQlArTz9jmgnjhIdvRTvT3XYfOImFuG0/1NmzFkhp6rTU9IJZu/HLUnliqBrHAqH
         vLXOli6beuNoTwrWF+lPELd102IvTpDZeW8EHuIFHZvXIDskhucLlIeX5Hc7YzuQnV3e
         XgzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569095; x=1797173895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBfBnhyBayUzkzYQnk0GxcUfZAE8fIR213DHRagnAik=;
        b=spCLm5Ij/8VZKAU+RahtqrokOxcuPYeq7746+DOYVNFNu7o3Ie2t+m2+8HzC+nSDPY
         Cculk7PUEowVMmXSvT0WbYld2tyj8whp54ACOmX0an/esrLMxW//dtX+j3W5XY7FIXWb
         YthPP0BS5jVpBUQdoYNLYH5VmDtZ4b1a8BE0NRln/RTGYj/SnPGd1kVXjLAI4CWsrHY4
         Pf+zcBSd6/wd8O6V6B7dszyxzQOrFnaJAKA7HmcQFj3Kdw82leHk2gZq0IHuO0byzCTb
         WD2le/nX3fl352VqcnuHWmxmtGwN4bcGdz8g1EX4DNXi+FPU3ENDCmGlSp57WNq4PTT1
         jONg==
X-Gm-Message-State: APuU4Z8eLoH9k24sXG2xGDFDB8J2VWz2YNZHMXjztT7qNYrSFRbB5vGz
	xLmzyqDkvt4tg1HO75UzESPh7At/nOrWHYHI3pcGxIqD+1es2Ebakf8g
X-Gm-Gg: AZFdTZfVQkZKqBV4+VObYLtSKMUdA334g+LRXLKeewv804kFXBea5gmtfAi/bQPcEh0
	gvIwsLPPOEIUO3mzJSYGyj9047QjYEh1nhTab+MPil1hJHMmfNCv3Ht7R8p4FXqFn74rszK2MW/
	3dgDhj9ir0/v0Wo9x3JNVlrcUcO8H1bNAnWOFALOcvfy08oV7uu3ZMIPV4LPIbj4zJnF8OXuNTC
	XUI/rO9p98EZzX4gLA3dBUgT07r7ZxiFkjJgYXpdwxE4pI0TB/PrafDcNVTVO+6PmktI8yjYx9H
	Jp+B3+jDQpiuyBurK2J8q3/s962n0xyaBPuX5jQ49hT6oOufJQ5AsPXIqTlsILG6IQNnMhboz4X
	f7nVrOY0/SKCzJhXCX4DdJlLxw6mLeilmPfLV1wqcZWiw5Kf9ZuJpZAk8coaVCprN9iz6w/ZNw3
	j/VA1YVHwbfcfr6RNK8yO3jXhAupR8QBLthHG8rFBF/9WNR5eqLp98YFRDUjWn752OIe4TiFzs2
	s4UboJ3Jbwuk27qV7bD/Jp+2S1zjIg/Tj1UkESy9GGfTLx1TQPO4bffMefeWYXD/TklxVzeez5Q
	PpPgHg0lhHajbXwOfSVy/1nSkIntkD5PKqblHaM1kgA=
X-Received: by 2002:a05:600c:3ac4:b0:4bb:e68d:786a with SMTP id 5b1f17b1804b1-4bbeb8bb2ebmr167013645e9.14.1796569094749;
        Sun, 06 Dec 2026 06:58:14 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:14 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>
Subject: [PATCH 2/8] serial: ip22zilog: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:39 +0300
Message-ID: <20261206145751.25751-3-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
converted the driver from struct circ_buf to kfifo, leaving the
<linux/circ_buf.h> inclusion unused. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/ip22zilog.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/ip22zilog.c b/drivers/tty/serial/ip22zilog.c
index 3fb8fdf8a853..96d964ecd732 100644
--- a/drivers/tty/serial/ip22zilog.c
+++ b/drivers/tty/serial/ip22zilog.c
@@ -24,7 +24,6 @@
 #include <linux/ptrace.h>
 #include <linux/ioport.h>
 #include <linux/slab.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

