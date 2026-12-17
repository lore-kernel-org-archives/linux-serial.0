Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533934;
	b=CPVpZS8Gg1uT2/lr+CzteaPrAOMwnsKGTvglHkbK2lnE8jicX5iwZAwIOz4Q4XMHM1R1
	 S6rJpNC3MT37b7uS9aK65ZScBpMnK1uWB7XbEkJOk/eb2+MTpFtFw4t78A3ZSGxucPVdR
	 ZC56s5at0KjlPzV/VcT18dYMo4C5dPndhAlX3OQYOAP9cAj/dCWKb4YtdP/27u73T9D4F
	 W5IqfOWGbyCZo5Z54jxTzI/3en2z3+3ppcjkfstXtxacxQdEEPlrP6ps0UFULoEpKxkrm
	 ytfOTs380b1D2pPZlfNzfX7Ui2YVmb3BPQ6JisSV1jDOrb5x1Eo2ss+rLIo246objVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
	b=wor8XjqeYu/UJvTuJLuGwusx+Ktr6+uVqtCWszP/D9oAuZWN4bEdS+85r3w3ilRLcrbW
	 o5quQqsn00todzSali4NMxUq0UObYGOOOQ6ejwbRM7KmkgdGCZzm4ZLCWTQ0qDValzKXZ
	 1b3DCmGKy+hzQTHt+5WpTbbzKSwyTTf5GHHu0IhjjHOAi1l9b22hFB24lcXDzcPC8S4Wb
	 MT4AjnRG/yWfYVXMO65rYnHdtTFfy4zmJDSqcaJKO0QFjXgQkTB/aamUupeY7DRDfqFMx
	 llO3/fJF4vQx0v5C4hh/6I1yTMVfrKyCEtJnt4odJ3hRUHLMPdTyQRrGEGgZkju+TuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfS90OeU;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACCE60A382D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ACCE60A382D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfS90OeU
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-847ac7ccd85so902835a34.3
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533933; x=1798138733; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
        b=lfS90OeUrIwMqtxN/yUhOvGg6oTeLBRyz19ByME2w2MEWVbkR6SMwRzFV8Kv0we3nI
         DM8GfWcAOb4lQT9knaopIjMlRp7NqtBx6MnQ5sUpKex+sYq/Zip2csgEjw6xKiOO7kq3
         CwW60g7ImvFDXv1HTJ5ng5tUPOunYS6/+Vx1j5DxDsYYaXR2RuAMepVsciZbAOGHabor
         nx/hI1MzinjWd2NhkZMC/4mmPmLJhv+lVu+2CvWiYsM3bMP5c2B3r65iIw38sllDOYUs
         uRMBXYE/0yUfgAiBjtzWd4qj9Bkf5vwwkBil0p89bGvvjW9RypGlC8UZDlAO834cSPIa
         q8Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533933; x=1798138733;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
        b=EdvO6Ecd844eqYU9vVwTa+XktzMZ2Y7LMjuQlKmHcOftqL2ZHiODt1pTkWOEjbRz0Y
         ey9OqCiRtdV40uNvwDFZmTvopcvcvTuixRwxIt4ukJY9f6U/FRKde55Kg9/Y9ZsIh1Fp
         Lr8I3bGkUXn2mMgWeeMTEWyolGsLE6FXmyXN1EZBQp6UnphAMTTciy2g8TDq4Tohj/7c
         AmteeZEGZD1Wox4J8FHbxE2ubd6byq/Cmfp+NLyST7Lv/NuPMWMKzBaBWhyM6r9u8+UO
         aCr6uo+yPTvv5zPoH1wi2p3co1VYn4213emaDDJY7nO4TrSDuONq9HxspQ4njkwWcWP5
         RYXg==
X-Forwarded-Encrypted: i=1; AL+hErF+wtZN04U3I0voHv9PB9YiTUhQmYceoyHXPZSa5PbuUE3ZMAqfHoRXrO9YUXM/Hs/zg5xDuN8isIhjHmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDEm8wmpT/8a8h/N0h0JHPPsBewNNbUd9ppS0W0H5H/L8Y0aic
	xFf2CivkAMWDoPgDutTxhemc8bwZ7cQuknxxSrPGu5uHtGV6E47yG2N4
X-Gm-Gg: AZFdTZdoZxENMJVG0/NV6f3DEpSFPjcIxR6h85sgD7CaJTzYYgqXgLGZ0tShYl2nKaU
	XAxeGjZ7K6hARdPqAcNmPb4Gh29FAxKH8RBHSktMw1Kk1XNW4O+3VCIEo7escv2oaiOF+JVydYz
	Hs82i159sO/vP4DR8nXebbkBbaDjUBKtQeHo9cZyZmkXyn5nncwZP/RRresjrx2rfKZzk0Ej85J
	Lf2x4kIDwvnssm8y3rOGcOtVROz7L/NTrCoA9iFnd+skPij8YhyIG6RjT7C+crTo6zMoZUpklIA
	mCUAqeiytr9PUfO6QaGVekkRdM0DDSEktjm0NcSNwfg+bp7SEWaOP8UiOC0tMyHB0K8wp/8YByL
	jEJTOH+jdrEMgRWJxmfidwNMQ1ftXQRJ97cOUGvhYUi6VcoQlWR1uBr+0B6qikWBiQYp0NB0cP/
	q6WDBV/IEFaxE1BW0YeTbYJ+C+yZuOHLRQHPmAuJ89mY57unHLRH2WwYrE+/DSbhlPSzpFPdFEL
	I1LW6d2LWkTUp185YS5AmCUSr1XLrx82F8UHL7ckEYq/sO4Uh4U6P71L56x1nsgX74rNHyn3ZL4
	ViSHdy8oa/2JQFs2XJmSMmTkiU4OPa+CsNJ1/YA7hRhIF1QlTt5ydRsGdN0LhX7/eR3/WzANwz7
	/3uFgzhdJ8/vHBHUcKU1vH9S5olIjajGwBytc3viiDQL8ksOjIYsV5DlWM3NKAyVxPo1vMHCMx9
	iKlB881T0raTO+qcjzibLMEuWyl/HquYlKn/cK1Opb7ZOjP0Fg4vHCcFsyW1IAD4G3cHtmIfRex
	z7a
X-Received: by 2002:a05:6830:91b:b0:862:e9e6:6297 with SMTP id 46e09a7af769-86630421af4mr2196251a34.18.1797533933256;
        Thu, 17 Dec 2026 10:58:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:43 -0700
Subject: [PATCH v15 12/12] serial: 8250_dw: configure RX trigger thresholds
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-12-61903c94db4a@gmail.com>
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
index ac93e47f152c..0723f224aae6 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -702,6 +702,28 @@ static int dw8250_setup(struct uart_port *p)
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
@@ -982,8 +1004,9 @@ static const struct dw8250_platform_data dw8250_sunxi_fcc_data = {
 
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

