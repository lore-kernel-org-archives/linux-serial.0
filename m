Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012851;
	b=M36mhbaU8t7i2WtYT5983DX91lw7KzM1Xr56yh4ZPxCMsnBXyQmEc84pXI0wZ/rj60AA
	 gphmBOlldMkwqP7wY0N+xI4OWD027NrXihCVhTgCfediUCKvn/ZEyRFLMfjT8sfPJ5mqY
	 7ioKDb/HKLFFcRw3PNQHtrz7iMnGdEqJFXOEZ+ZusstUyeWRZ4h2muAf+V5mb6XErV/it
	 vi7nzOOWkU1IROjkml7gpZrZKEViV/ETYVofu6FWNdCVbN0VViMgnrTlTtl38cI81z6s3
	 2zxBwHPwJO+z4PeQ6k8Rgufeq8XVe3Hf9FWtT/993sOsz5ZSOLd6Goy6jw783baQyiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
	b=QXyYkSNTRp1iG0BVkX1kyE94BUlOopWm2v2mRh3m/z2qRQmS7VN6obl7CnGn79tkOazH
	 BJKmM4SFdNDCsdR11A+ylYgSZ30qbrnARtcXtCdlO/u9x+wDIfHdtDYPrz0rWitHbRmsK
	 aswRIGydVg0FGMf4ADH3UpNRS7/KKa2vIHF1OPwvvOS24Yf41LJykIzznkk3uaVC9Vk4G
	 c68TlOthzfF/K3ww5Wyb17sAKmPpyZ+3ZOqc9AEuLfPyZanY4r9hAnrkN76ZkaQLvxZDC
	 sx/djceYxg7pR4Xcfm/l7Yzr1yW+omizYEX+BvcqrFL3SO1P1YEzIwac2INJRieyT3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jjy+n07Z;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A44E60A2601
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 18:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A44E60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jjy+n07Z
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-864496f9cffso675066a34.0
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 10:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012850; x=1797617650; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=Jjy+n07ZzeR7RC1llC6cyYMwgigXmAy0iSiP5sCZq9KIZjICRhC7Np/JhOGqkpGIlK
         Qv1PHas5DBB7OMuCI/XnjwKNzxo94q3zxuEHBFek4pcnFYghFxmRWeKyCURT2fdjL4Ve
         m0N5M6xWlxbc/3lIcxh1YRhJxxPiulKs3JbAEe3qwTYPLiN9eR1602fwli/Rf9AbymA+
         GiTDAJkNnNqrcWir1BmEFZYmljGo96wZ2C62BUIdGZFJ8LU3pyyu70jXoCOw96NBUx8g
         zFxyQK6y9cCTWWdrgZKtxPmjQMi30UxQYQArV76wtly5L9J7Ci2WAqCtG0f4u9rGO62y
         ugOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012850; x=1797617650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=PQzMcSujj5qAiyybTMkWzRI+XyZEBKoxVKhsPAMxS7hmleMMYgtOchO4BZxifVDzu/
         bc6ptTjx1gBuOuT2kgVRohjGE75o/OUh/FfGQvaDlE2BrAw00XvIo7FuEws9gGUMle4x
         PONRDpjz+EP5RVx47LE4eWghmgmR6R9OqwHR0QKI7IuN8c9ZssuDTLjfFYKwXuTbySUP
         rh344pQpiHfAFqFl0vF6FY8blXiQsLjVD+iCQwG74GtOnrhR3UVQtJMY6rh0PySzD9z7
         mPqKy+m2HR8N3Y3WcEFt8yMIw//3iFIzyCZOKE1t1RAt+8E4tdkUbRg+Hcnsf30ug5j1
         GHGA==
X-Forwarded-Encrypted: i=1; AL+hErFLxzW6shAqf6ycqQOLfPaoZqs5j7ujzCZV/2QLEIGYTAtwSBHTWATMWf7VD1Hlp5wEM2/tUIhOvYRiRwY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lmdkEq46eN66S/lQ4Umfikgx9AsdMfctMw1m+PaWKX35Li7uF
	WmOEFB2OXmbw8CXFTRQXA7uNzA18czFfZ0jjYZATdOfp8tv2SNppPHTp
X-Gm-Gg: AZFdTZeEB1WHZucRbMaUgik9S9hqj+jwX2S0MuMipXBBq2IpTyOT2GAv1ew0jZyt5C4
	Y78bm/3+dZRzbOgNJHoqa/VDMekizXmeQdevFUewysvQAJ3+gc/aoQfkXMpzTLn2GbQSULXczKP
	Mile/d/PCGX7vHtYmWCSPIcCrYxEeIRl5mM5PwhOKLnF7Mjdah+eZsulrFWCabNwcdzr/bQesu6
	ItYA2rYYTEEPOFJ4Z3SADGF0gwgFKko4ZchH1iiiplCTyP9SgFqkmmpV4cVyYu8UHD5DPApbLTU
	RuYS1an7FiaXrAVDDdfEKOSjUMGirq7PEldRPiTW7tzlbbk+f73WyK5jckYUG+ye4XA7XwvcKFe
	HgULOzAFwAh7f+B+GXeYNF3x7ze8kByiLcxwYGuIkFr+4fY/yZyCePUsjMOkRD5eGkK7zZ4x/ZT
	mDpFmzZpryotY6I59gmxYGnCTCSgUaQuQ4TQr7BLIa1BS8dcNqlIcRsLNIr9FeLADW33dJhJwAg
	z51zSjso8Yv+q/wVdBad/HxO8aF9LUSm/CBf2Lg9p3ooo1KbnXyqaxyxIueLx6NC+MH25lc9ZPe
	M8H39Zog8sEf5qX+roACHdoDPWkxnNNPlNxChZcLltsJygPE1YM2tlUzCZgc5vad5nw2uzY95So
	4vtV9KQk4ANem+jkzFVXG5KoAgxqenfvhhdY5BnPR+3mw1qb0BtFDv9pSadCBRFPbFphyEXsC+g
	SOo7IXgUpmTMeWQHm2OnDYN7foaffass1q7Xw/nZ5sKCzk7GtHZy8gxRvslgGS+h7kz8Am4IHpL
	uQ=
X-Received: by 2002:a05:6830:25c2:b0:85f:6f:6c39 with SMTP id 46e09a7af769-8646bebf83dmr42115a34.13.1797012850412;
        Fri, 11 Dec 2026 10:14:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:02 -0700
Subject: [PATCH v12 11/11] serial: 8250_dw: configure RX trigger thresholds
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-11-baf5da5c300f@gmail.com>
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

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index cbaf712afab8..ed1471da648a 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -663,6 +663,21 @@ static int dw8250_setup(struct uart_port *p)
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
+	return dw8250_setup_rxtrig(p);
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -936,8 +951,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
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

