Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012845;
	b=Jz36hT4sni80xJOUbiH2KRP0ii/NinlD5IVKYX4bh9apltUZ5qWrkVtDvSVUsX9vUF1/
	 0f1cBEySpCYYAuBhyahFoPdLfRncSW6ugocyvo2I+Xens9R83oNztu6EN+gJ9c6tsP0Bh
	 5g6KXeWegKEaGI/QWhCXlxcoXLXVDLUSI/WPGCbxHcDQbnuoKwAbWU3ssBiERuXwFzpCb
	 zloxPM4Dyv+gPSiVUHM3sc5SFY8tFXLNptRwJofzsNSrd8ITAgfV4NHqhEq3AizB/2PW4
	 DkUYOwL+eRYpjngDhlj+l9owJ4MCURJf3jv9ihWP3SB1VM9p2Z8L8NxwfYbqwP+l+bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
	b=qIKo03Od3yNYDJg5clh6s+jNXohkXqiEN0fRWLw2P0YMIcuI3WD09yZ4C+ZgoU4LkTe9
	 BYF/0BQA9RS3Uqn3X6NeeXrXuUidQKKuQCWaP5wZeHM7FR5u4xrkSQNurqYAKw1i9eBIC
	 IShKIMIhQSyiKpf1Yq3TkrpPBn9vxU02LwPvEyVh6exAfhmtR8cpqz9a1ywyhbkehSJjS
	 2rAfh0tZkKwQ5E5JIHH6VjcrEjMXesI+MLEUcWOZAV2ZgitlbjEjtySzxBpqKrtj1hxE6
	 8DfdzW+fquaiS2NpMkupCiWh3eRWLUCsIG0Z7Y1pt+ySTkH2OP2TrxPpBmixAG8ighg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYBRE+CP;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEFB606A327
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 18:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBEFB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYBRE+CP
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862aca1ed4dso507509a34.0
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 10:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012844; x=1797617644; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=uYBRE+CP7YWZ29J54Bwv4vvr202G32zq7ktSTm4wJKxek5kkIrf14D4kWTzcGBm+ME
         +zJ3qp/MIayUZOd+jvVg/O5IY+YYpWZo5lQTKD4rWfoWwc4jQmPsAStD6GGdqFGzxaNc
         2GTicmlpxt5R32RyWju51nzcaq9/vUoyTyJmUTMQdaFpuW7zWPt7XNHfElP1769AjmET
         l2siyCfwlIuGnouAbH4+OccqzC53JmYKTLMt/zwrRwzfBSnZV5vOpiI6nCtx9WNgj12f
         FQYbTeI9jyzKQeqdyZAV4NYEKvaH/FP5gLOpuRxeA04mL7pXujg5/lZpgfIxX4OBZSqP
         VCQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012844; x=1797617644;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=O0MtwBPZkTd0O5VXwf/eOcdK3MV9Ev3xDOtq5+dF3JwSDHFNjquGEeOWPMv/x0Xdn1
         /LOAkeW0o08XcO3jyWPfHd/L8elYQl+NhxI/Lexdydr/fab3yDjFoxyUv5dQLLm1wVis
         QMnRrXAVPwQRPDrWckn0Ll9i57i5FpvupF6OxCAd39xq3B8zlZabkU7ou7nx9f/2USyQ
         ZmJwYrP7S6rOnQXPtzM8LuiEJLVjlu69hHN6Z482JRobeobu1xXOMNEffzgvAp5dxxcK
         R6Kp53xeRIBemX1ku/PbAt71unBdMXNMWK3SJ3zZWAhZnElPP1lQ8whXCrnKgoKaJZmY
         qEkw==
X-Forwarded-Encrypted: i=1; AL+hErEP9qmdcP6n2SchMom0mnwktgqgD51Dplt3XX4kWmIO/nb+x5v9EvH/saJeGsWLucGEfBsGaOWaFoIB0NY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Phtw1wTxGNGPDC6makI/FAELQ9A3veS2m84XxAcmCxmVcirp+
	wbFLvHtvaR8AvxQcTkiKbUKRjqFpJ5LQTo0YQOo/IkKeinIpWjLtXn+p
X-Gm-Gg: AZFdTZdVVJXnrLk4ZqKF2TjQHgUQ66Rf2FnC0XxNNX8YXdjjWY22OCU9O6qNeceIdsY
	c34plUabQRFlrJWf/GFMlGCijo7M7UBIBXTzbnOyonX+Dz0z6pkYSTpl3phG16AuHGK6ATbSshL
	F7v1NrOscrakgd25Ge1N5wAkBphASNwNG+Wd+isIuyBVrwx2/jAYIFFv65KSK6f0607jk9uwvJ9
	wGKUQ1gvaVc+G4Vztcy5Nij7ChMt5PVUiJuzxMGgFnvuzOS7TiqNd7Aim8+X9iPZn2vx8pUjKya
	cCGCSsI8q//LysUEA8tdO312mKozoByQ7icZG7a1O5uQvIohQ6IkOIhyfB+Hn+nqOIjcAiv2Rh3
	Vcjm7iSnlLA3Oz6pwiBdIueZhvlyBFGIUhTXWXDtEiQthw5vQG85wKp6V6YzJnNdTi+HoYkTBhG
	qcZIr2PwLfU171pe+HEfK1YmH8yp8Wqt2bjPkUYpbrJk7MgtLfUNPZrfrt1UAxSuPH6rpwyCyFM
	LpLUuFW8LT959xIDpVaN07nAv5y8rDsG1EBSBiBt7LFuD/IruedrvGhhTO59mvFd4Uez2uXp+8D
	FZmqYR6zeZ06cU5nEpQ8BxqZ2e1KFJx4+kOjgciK7MROItTZTMdbDXGKsxG5csEOVk7vd7Iq8sp
	ln7qUwNT8ugNpTBJtkB1gcCcMgcwDsn/krUtJxbhVHAh+JHC/3o8yyPcuDZNYBNe7tEUIS9YGu3
	zB9/ZHp4zhCZxRRQWkPRGoVeHjUqsTsGvKHo5d3tQEmfz10WGDL3ixxUOal0357FkcjwIky/a1P
	u0=
X-Received: by 2002:a05:6830:4421:b0:862:bb95:4137 with SMTP id 46e09a7af769-8645bfb3c20mr3682669a34.12.1797012843720;
        Fri, 11 Dec 2026 10:14:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:55 -0700
Subject: [PATCH v12 04/11] serial: 8250: share the RX trigger conversion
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-4-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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
 drivers/tty/serial/8250/8250_port.c | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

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
index 31d15e52a7a6..cb882a388e02 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,16 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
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
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3001,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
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

