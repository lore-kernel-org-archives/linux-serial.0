Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391763;
	b=ssOLtght3lrUCezshjk0HZCR3Zr+tT/VgL2GQfAh18fCRZgbEV6aMQoPWSREJUfxPZp/
	 izAcHgAKtfQePUZyIWfzKcGFdCMpBlL195tM0DR4dbovEXin+XGCEEmDhf6unk+pa5qoS
	 QW0i3aXObDseOa7KB4/bgfBvES53JmEEBlq9Cq34NDsoPvKs6BV6I9ehwztwBoMwTNXWy
	 VeryNH+T/qDxxmpknzK048BPKB4hPqvaCui9CT0iWIEpyvWuQY4zjEh2EiI34Y3VyMePA
	 dJoPO07+GNoM59K1KVb3sqpdHxlgRbmrPTxdzNuuZYaB/E6b3Fx3QS5C4gx7NvimAvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
	b=WAJK1xbvdhpOmoj9MtVJAiBuZlBzP0oozl+Wdiln0zL4bupMZIUZbEMVmznvx/h4GfVl
	 TagNP0JKyjlnx4EbX/1kRnqC1nfJRW1aYlvECcv0wOKq7+67f8ue+L9010tYJ1X5T+BMZ
	 XtdmmKy7i1ZoUKVC53xTBM18GJLNBuQiSOExj8YG8wc+fkHfLL1i1uYQHYHMMJjXgQTzd
	 QIphGcQthmDwiEcLLJMAKA5Nk6fV7usYKjYABYTl28uaoV4WPIK0wa13Sh//taOqqBEvB
	 nGjsGLON9HVZut9++rzHkb/u28VJ5vRRL9EIXTtEba9fNBLy2nKzOB2ng5KxECnHqtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFXNo6Kg;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D48606A326
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 03:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D48606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFXNo6Kg
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8652e4a214bso1225995a34.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 19:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391762; x=1797996562; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
        b=iFXNo6Kgo9Ga4v8r03/lLCdkwWajFnhDXvoJhI5MbnK5wfe2GgkuLWclMkHXwv4akG
         NkegXRQE48/GIZYhFLBaKhZJP6P2curEh3xECY10Hx2JshHliIQfWOSUEJk4WnbawvAC
         k0K2SQWotOoRdlUKcYXCFQJp/fWmPVODKBokLHlmk2ghTk9dMoXYyPlCStWe5EXy+sJc
         RxwKCczLUePwDtPh2DddG7wH99L8I0BocAkEzXafivkiqzjAQvrvVGnqZnTCDeSfXBHG
         LndoveTEuTuUUKwGsxDKInIlxEQWHQ/MAjSh7IYcizfKgCwIuxFGxj8WqDLEvsmsJtao
         pGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391762; x=1797996562;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
        b=D5u0KyBd7FHFzzhkpEUxQxtgSI4UXWkYqHMUY5QSo83T+jptz9prGgGRgPCO/qm0U8
         Uv14P2ELtwpJfBqwo111uo9hBz4CSUijixPWcasU7CB70oGivy0uejrRo/PE3ckaSOOk
         i0EPD1zYdKx0Ke2xWoIc81TrODtr/ycO1zUuS75FK91O4HXbipy9Gjf9nTuJBDoy5HUP
         STQj8/GXoRdPYjHSFdjKFfw0GCkmW1sONeUNcOIhN2SkXVW9/diUoVShhB0uDzFth6n6
         nSxmtE9ajBbIPfTBSkMD6pWoXs9lDD+Wfi3L1qWKECWPKfKagrXwyP3BMI/u/qKLA4hu
         1c9A==
X-Forwarded-Encrypted: i=1; AL+hErHy1xF04RbrS6wa6DVMSxG7p/81PREYU9OmQe2L017QRuD1Y4LE8BvLHCPaJebWRnDARNbvv12YVy60dBM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRGTrdvs9AdVDouCcEpGAD08EYeuHznafRljVLdaS0pRUnynkZ
	ag/F4NPzfSHX0jB7MspqsmFYG1v0emJyoBmMb31y1tvDDI63AGGmsmCZ
X-Gm-Gg: AZFdTZdW4h1yr+a+0icyjax4o22uNP6agI5q4JWsGW8XFQgvp/5rvAW9u8U+6CkhtXF
	tWfqstLHq3qi2iZe98CPua7Lpm6PbOOgOQ/4xz2z9zRsdYeBaW1I1fuvO99lralFZsBE808f5FR
	vSJQzKueplNj4dpw/qLxFvSQ7g8xp59vGGvG/poiXMrJ9CcF58fqOMZPSUZpLZatAKyQfVv49uF
	EdQFAmj7UiCovYPliAW3Vounvdzz4b6z81CZxWC7Cg4IgQuRoS0FDV8OT3yMTleLYnMCvYWEyOD
	mBf3Wd+rnGnOjTujDlQbr9wtImOUTJHQ8YgGVj+Ye9IaYbPqV8HuqZSxW2ZvxsiOOMzabTWlssG
	HO8x+dmUuh1XgIz9OUVk8NeEXRBI5UhOadF/DusAgRNh/qf35ll6RTBzSdwFGKnscxu5jB1YNdo
	S//qmJMs6SNbvjqhHWhWc3I3SlFw+GK2lz8a+jEjc3wAhSbYqB5LkNd1ODupCOObq1JtGvExLCi
	2//VBugO3I5ReZkPJ3AnYKhIQwXcbkrQfR0kAE624Y5ugAvVb8ESPKS/FxuJZDf9i8rnKbuFB3B
	+RXUtZLwgj5TEefKmmivZjOQDRg285xNA2NDOxvPzs/G5YvzkgGyGEtjLvWQywhXVwDejtkcVLr
	bMYWOlf5Hx9InsIGWOm5xNH/Bi3LOS6cPdCavXPGxrW6V+Z+9CN/QaGDkZJE1TYTMAGyOrAJ+f3
	ymUyR6uNUs+teldKtTHPjd3Ib3z02vIhftFHsVvx84YPkpooAR4KUz/WF93ZP82AD0O+e1bsf0H
	ho=
X-Received: by 2002:a05:6830:a8b:b0:866:14ff:2619 with SMTP id 46e09a7af769-8661d618b97mr465283a34.17.1797391761834;
        Tue, 15 Dec 2026 19:29:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:10 -0700
Subject: [PATCH v14 13/13] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-13-5236b215cfdb@gmail.com>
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

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Firmware can supply a depth for which a trigger would be zero or too
large for the table. Keep accepting such ports as before and skip the
optional trigger controls rather than failing UART registration.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 4937b87683cd..1c953b7520aa 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -737,6 +737,28 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_octeon_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	int ret;
+
+	/* Preserve DMA selection before supplying the fixed FIFO depth */
+	ret = dw8250_setup_dma(p);
+	if (ret)
+		return ret;
+
+	p->fifosize = p->fifosize ?: data->pdata->fifo_size;
+
+	/* Keep the port usable even if its firmware depth precludes rx_trig_bytes. */
+	ret = dw8250_setup_rxtrig(p);
+	if (ret == -EINVAL) {
+		dev_warn(p->dev, "Skipping RX triggers for FIFO size %u\n", p->fifosize);
+		return 0;
+	}
+
+	return ret;
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -1017,8 +1039,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
+	.fifo_size = 64,
 	.quirks = DW_UART_QUIRK_OCTEON,
-	.setup = dw8250_setup_dma,
+	.setup = dw8250_octeon_setup,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

