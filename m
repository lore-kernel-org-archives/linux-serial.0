Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533924;
	b=zpaQ1vpaotyZlRdTHQKcikseiuOA7ZK3fK7qi4izMquR9P6m3Lydk9exPltDcJ9fqufZ
	 OnGbBNN/XpJERLNjUnLPZLBbAM6DG1tadpygS6RPvlBc/UuXdmnTp6HYEgXPFzI7RXwZu
	 TwFt/WAzC7NE8+YgkkEU1DEUbiyLQQeeZkms2TFoUBK5yr0betIeHV41F6r1qJ7J9XHJ/
	 ZEPI9koD6dcSi1+fd8WYbyjIbnwXx2SxS7OcM2DSyG4dt3osvBGpgGk1ekxIbvrYYABLG
	 wdJWhSWPoD2acDnJn8VHhjF/rNvTeWmmIudqothIWIPyI/+E+OmnkLzknqCpM7VrOiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
	b=tV4wzq5bAa+lDIqhBpybKYZyL1lHQDq6MIIhI6jGsVUFWiPoF6winANK+EwpABz1n/Tq
	 ELCzkrd7kpNc43PrQv6AKOi558SxmW7G3DO7apVJkgm7hfL56HeNSBJG28ikBS3OdP8Bz
	 e6yVe2qjN5csu8x2LxkYmhgeg+X2I17AvgLfiwAERKtcMIouU4WYcHOPQJ1MOTQ45OFkX
	 hcaiX+7wcjQoLiH8BZjWA3VVqH0U5eAjqAbwzDyx3ltJE5ozDoDC/X5moubDKjnLZFK8m
	 Fg80KBEOn4vlU2IyjTPTyBLEwx2Q6AosnUAF4fQg48R0KzbcNY0ZKmrgJSaVAfCxmOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWaJSKBe;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CDC606A69B
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94CDC606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWaJSKBe
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8651abf0325so688306a34.3
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533923; x=1798138723; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
        b=PWaJSKBeTXmo0lQLXdNVaQoSDsXRXRmd+6Dhc4TuEMGX3aOo0CGtWjT7rMxMHjt0im
         +e4FbeCG0UCbqouAhXilPmMLwLR3v9X/nwG/ETndtcrS297WKRfDkxmx1+b9WnyGTVOl
         SMgUHKkLtXwvfEBDs/iN9qEhlViZNxAnekudWc8T9sDTqLXXD6Pc72ITQrdgdGEeU5EJ
         NcEPTJjvdG0JoAtDd0qK9902yR9X1k93WHX0Rjd/MS/YwCtXuBBFi3ehQrB7x4XfbVMr
         aufh5IGyp56Hx4vdomrQ7/igjfUFaynZ6nQTBLfYSlqLf3uIkpK8kWU2zUY0OY6CEiGl
         L4Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533923; x=1798138723;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
        b=aUd9v1jlc7CjpGAu0DoySrrBPvFVOBG8uXHDFi3ddvJG8uSAvRqDPeLSnQrFJGi+yp
         0Bb8PL96s8JCXuvHZ/r4d5bqWzMUwm3IN5srGcq0CUAgoyoHoOqqfWsaP19x3Wf0IeYQ
         Rxy+CrzVIgKbZGDWAB7ntMPO8vr1XOnO/QqX5unFoSls+PPPHDj8by2kcTJzEIN8wIAs
         9SZ3YfnYwDrLY63kgpjmNv40OT+mMv4YODFMcrRb4o+BAA88o/mwLVtGKbATguN2dWCB
         bZSfNM/kCmgBlABfaaPwcFg2VW3zhbZ89nhufYZg8hdmjeuO//4kkxax53ZuOKXsakud
         EVnw==
X-Forwarded-Encrypted: i=1; AL+hErG2WqV2n11qG72rlzvnIEJAwOJzk6T4YazmY1ESMGVGe/87HP8Wq3i7vHCLKM5d1juHNpw5rvNC3uufcs8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3vTGrpPNSCHM9CS2yYvqRF/dEqoA252ZzBJvXaqHlrP87ovwi
	q9sFGIMPWZqE0kXUvrrUgX6wKheL7HTYErP2Ic6lzCW+OLDWijgjY2FH
X-Gm-Gg: AZFdTZekd5Jw6Y9KhyPLn++ATog09c2xPaS5b5hvTi1RZZUdwYUUHX2Gtv0ALuRAPqy
	gpqVgu/xJabdsbasa+Hh+IXjCDqbCTpEkE7wLjOk3zT0ERf+M2k0wbdnRunLO7OO27L4GKAS6g6
	+f0nxYTP0ZQMVguy9zhRco9DxDPtL69fakqnBzPcWM9w8E/se54qRRRo9NBQl4hSYnhxi6j32RG
	46pJ59nLtcr+xYWsZaKFHJi2CCcz0x72rW1yz24M8xipHdbm6cIHfwnepiEK3aAnTU6iMMzTPe0
	OVCZNvE0IXs5vNjh51kL8ANTJPMK06q7tecvCm/ehyQrGjNGwX5RPlX9RbLYons582rVTak9WbT
	UHENWl2keDohdAV6sr7ARqqrUPFFBz73Ve0LU44s8eMEWGh3GJlo1oqYzOZ86C1sfU9ju1MgW7D
	z1+6OtwfbPTVQxQW5wBqbOxE4he3bmBW0fGMpFzDNa1M+bAdocaDRAVIDn98YPx3Pwc4rmnAOVq
	VOoLpoIkIxfF38u2t+osgnwU4D0zAQnKV3JIeB3ON6kyy9f/dam+GYvtTOCjVBGFb0PC2LlJylv
	1zYTFr4QhFMMJYMccycylJjcWZuSaZ7lx96du67iPsG1H2+ROVZCM+CRpyjy3dXp7eOcsyMOz8+
	cZ8kM5fns9GMOHNOBDgc8lEnmiLnsyfJr7k8rry61VZjVDknKLzRn4twBmPWrWb8yWdSIH3RYsg
	s2mNcTNYpD7rnT6FJmgbkBjX1usnYh9eKXbHRMVEAKWZWeynCsDLbamUidDz/zuLDvKugPcKcv9
	mA=
X-Received: by 2002:a05:6830:4408:b0:866:14ff:2603 with SMTP id 46e09a7af769-866304b6025mr2420982a34.22.1797533923629;
        Thu, 17 Dec 2026 10:58:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:34 -0700
Subject: [PATCH v15 03/12] serial: 8250: share the RX trigger conversion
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-3-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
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
index 1f4f66321d41..c3fef712d42a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -73,6 +73,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 92710e1ae7b2..791100b3001c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3000,17 +3000,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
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
@@ -3018,6 +3016,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_serial8250_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

