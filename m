Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391755;
	b=L2q9CqfmqZn8W1CMcliSkTHRBoQe/lrQxxLFe3lqIsQvSwZNNC8T6EAUaa3sqcv1NZw/
	 agALSjaRqFb+choVXT8SLw52iGPq30tefXVpgkaUlO4pi4oA8rZeNnk9vMDTQ2yYWZkgy
	 3ClUvj7Jqh/l+NjOsR+FxTVpUsI2pSdQKHYKREx39IT89CZQdvbxDA2D9oeP3IOi8UjfQ
	 9/jYlZ4zfFIgIISNb7zAlG0jIjnBLyUm242VYxyBwu/MAPpxTZ0ARUhKv8vOnb0gexEfb
	 incDNEcIh7AiGxzb38p+rZUIWI5PXeNstOiNqjAg6HfFTuRrNo3gviAtu7oVsgcVtUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
	b=G0qv1HDf4AjVO3nQZnR2gfYsFE3JExcfbUlMLZThQE9soj7sWqX/jSQLXwV/qHlmM2ei
	 +43FIE9HXuJQCdVOAzfMOoSdsxUIAgag+OAY5KOoma3FlOKj3dI1FfPX/GsGk9QIuMd0H
	 AUTaQq8P8uN0yVDou3+HL5RaIyYLwPIGMJuw0G4Dcx6t5T2GSC3D9E10pyxyx5+ydR56l
	 5tEQcMIMYe5WXBuk7yUPwKca+PeQPSAlC8xGW2UzU5qHtNgAXMbGEJR1lneUYdcOVZY+/
	 Yd8IaeINBKs/29i8nt7J1vgUP/1CnMt5VqCpR9gWiRhTLNrKQ7dVM5uSFUJ0FfteMTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMyjr46W;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EFF606A334
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 03:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EFF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMyjr46W
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71dff013abaso481935eaf.1
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 19:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391754; x=1797996554; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
        b=oMyjr46WG3PIZpK0XJ0CHd4ECOBQ433p22nmZ2gOjvUVGIQM/IvGSb9JSqSgdgtZoE
         L+6bvkI7E+LvUxJ53cBdQUHEUfeUHG9QIvBoXITzgyd9rR6sFbrDx9nThx23oloG4Dw8
         DjLHAF5CnjK+rcBWZRkbS2KHabUlevnXZYP3tzcHCbgaGpWm2vnmd6LGS6Amaw+req6h
         uAf1CfL7nC9yDuirnef/Dw8c5b6Axf4+DUJMo67sTI6kk4jHsKu0CZpAsh2Huw2Stl9i
         ZhCEiAqadeQBFrn1qY9xRAX72mBAXeZ9MwZ94KMy5QFi0Fv6tm8uah/5X4Wj0Auk9BtZ
         6EaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391754; x=1797996554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
        b=DiU2uR5x10pmCWIln7XtEZWVa4RTCSZuRF+/rdlyRdAhVJSVx+C1Wu6AHLngJrINk8
         Uda7fYcZ8amYqgYgUdrZcdNuCDp4JgLw5yc8HLLgYaluU6a+y3DbQGLXPQh9qICTa4vF
         8ODmCKUzpvHFFxwfjdbKOyO2RTlePFHfr6qfINesjTL6Mf1UqtgB+XA4Psop8ZJ4djrv
         EH/YAE/Tl6hH1vb9E8DQPNnqzM6/lno8D9yWTPvCl50o0PFZw2KArM9oY9SmNVhE37yi
         2bfUeESiMMvjMLmCwlnBpRUKpH2VVVI9wSnDPgm4yIwYGlnMAGwiYFEffs5ME+0EfYmE
         tw1A==
X-Forwarded-Encrypted: i=1; AL+hErEiNtiTNWIkt+11RQOiaI+RBM1MjORWmjgVNsADSBdKI2pZNPQkhc4MdymEJ5RAuD4NWrrfXdU5di4vVmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9D0Uqno1BQRqcqjYr4mtP5euMRLwcjNUozQYLxd38MLkncKK3
	uwKJZQgw4sZNXaJOaYkY3bFSTNb1yyRJVfN5neOwmk3i2nJTwlzLqLpu
X-Gm-Gg: AZFdTZewcVsLqFc5WL9ZZnxQ26DtDLzvE6QM6fWKQrCSs8fe47bsvFp9vlru5MDskOx
	IPXAAyCpM+00iV5OGB743TSgx/VOw8zkL5O4SyecX2uW8eKCErXhVtZdS2OG5LA19M310RhT6dy
	wDZ2KsKoH2GpU11OEvLDOM/G2FLd2mVkBQ50gKd0D7kgBFFV9U5q/A3kzKBnIgnmWX3oYsPZeFq
	pu+Pqal1OvyYoYFRTC2mdXPSdAkG9yEynxStLouCrQRKzoZ0B6Xgk+9kjHtz7RLt3CG3efEXJ6D
	Urwu5H8CbV1XkL/aP4TqYxauZw83H8yPpwm0jS5RKhZalLgA2su5Ag9aLxpyui884t6V1xAhahI
	AI6kI32Jiux+jWeX/zkt2tZkSGdkgW0bL3oy5OM8qFAF+jzF6J8n76ZRyL9gg0njCZsgY+eCnFH
	gIaoPp7C/tn80HW2oYcMxgr8lZo2V5Q2muDzg/K4tQiUOpAwCk5TxRulic8YQsyNzNjho6xYLy2
	n0W6qBZi7oAq6ppsJ7g/YWRRRly4uO+/B5BGPXvoyXQ9/zlkrMU8X1hfi5rQ0GWp04Qm8p5VSo0
	NtoWFfdgdNNrV7AOvtlutOBSVAOkgPMq61kFarHRTsUTvYHvBhf1qPNwtnYTXF2fL5G60sEVNcz
	eUZSh4gsDdCRKg9D6DQOoH4qfHR88uCdiAmdgBQq0vOSpTXN8RFxBgS+ELJEeCqOhIdkq1Ss23K
	7E1sjp68x2X4bQ1KUGMkKjJMOHoGhVHZcXK2zINVbRaIT8BWJdYvI3qobCOS4rEcIwGN+Vo1gTF
	Zg=
X-Received: by 2002:a05:6820:4a14:b0:71d:ffa0:b7da with SMTP id 006d021491bc7-71ff1e307f5mr585245eaf.30.1797391753926;
        Tue, 15 Dec 2026 19:29:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:03 -0700
Subject: [PATCH v14 06/13] serial: 8250: share the RX trigger conversion
 helper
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-6-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 1da89dece800..a546c2c09807 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -74,6 +74,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 39e86b3d6eb2..9aefdd227251 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,17 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (!conf_type->rxtrig_bytes[i] ||
-		    bytes < conf_type->rxtrig_bytes[i])
+		if (!rxtrig_bytes[i] || bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3002,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

