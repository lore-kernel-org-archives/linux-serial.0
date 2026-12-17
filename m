Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533930;
	b=tt7Yr6H85Q89YGqVeEhYLT2rkOmPSSqUtsNb5mKOzdZZfembBWqG7hXT1MSvfIXTLMjy
	 0i7hj4uF1grbOyJ8zq6zC/q7TDoOapyKqvSFyucSu4VconaJyxxbmaWdc1npYb9qy64Ke
	 XqtQnSuLRBg5NvHIRfk+Ey3rC37cDtWkpqO+5+N8e3O2UdQ4h+9jKUpp2C5A1Ji52v1Y0
	 bliYPiG3snRY3QFkuA7p+xNyDTEI+TVw56rmBMM2ko4dfY5+MSPGdjpXhh3kISEohsj8N
	 qOw7FCufW64vdeUFXlCKg0C0UbJ5bjKuLjdrctz7xIKmRg6JFh7bwDCbpHGIlH++Qrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
	b=H6BRdxo+me3m7ErWjngMLLQBH+O1zlySIhGoCcDcIH64kp/nNCdT1ukcSlPYwKisBL/z
	 LBSmwKKExJsIbUk6iDxq85hamH0wChvrwkRbMg8K1h7fHOsG95Jkjc91estF8TALVhxma
	 b7Kh29Ac7OgUygFdTrEEMvlp9WXDb2ZxY3tSJRpN4uN380pi5b8BL54L/v+pzLbIFYNz0
	 6DxIq2yI9eMKoj5gzw5i8afcMQxNGLdbZkrgpK3wa+u+3MP1DQQAXIouHdynx2L7nRvMk
	 c6oLniNOtDi5wRhZmOe1eNQ++kfIpIOoPG7rHPPxTV3+Fy7EAUKjupyL5OwMQLjBS+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umE+PdG7;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0F360A2627
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0F360A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umE+PdG7
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8654b652497so667238a34.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533929; x=1798138729; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=umE+PdG70mBnu3vea6twSIvhLIkNM8xjscI7qCa+V/dKAaXBOLI6QUV33oD8jSsCOX
         D3oACvjSG6T/Zdt++2xZ1Db+z6nv92bB3mF/e0gY4F1qYAn3OO1PaKJete5LwhLfJ7Nl
         4TXNol16WRhROfq42OLCT892TT/uXGbQ4WcQuUBYAF853jdOMJ5WcvOZTNNQ2ZCMrfBd
         TbGhhwoTP3nh3lo6/O0XphCRJkFbabtnGwwmVI8N1l7i5bUa5EtmXHXY1ApfD8Wlsoz/
         cBsHK4WC+N4x9Tb9pclCS7hH0pMwjoz1mc/D5mK5/dffecLpX8dqGWf+aN5P3kzCMlYD
         et4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533929; x=1798138729;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=LIcPkSiJirN8L9ZdQAAr8UlnnHOiQqMJnKZv43ojGfMIIxTduloXQ53zYVR5/ofji6
         6V8DFhjmv+ZyUf8iHa5MkrZP+dc6PYrmRNUVB41l8bneOIWdUD1v/TCN3BR7A2ErorNC
         uceHIQc4aCbJO67z3mEloGJsXbQ369YrKxebJ9+iID+jP4VQ2xYnHcOZxEChCSegzelv
         33F5y48iwKzYbne+P6txaid7GWeBsAvUJwD7HaOYj5H3OXtn6mJWfV8BHKu5FLORRhBw
         FZqrbaoVeJD9vzy2GF8lu31T/GzardXwXQw+AS+SqGU4UVfTS5dfNgG8eR0jm2sA+Xec
         Xqgw==
X-Forwarded-Encrypted: i=1; AL+hErFNOvHJFjNNulSYuPtlSja0UAib8jFrYeC4M3WNiHL/mRxVXinquH7hjYLgaaNbwXuGTZPlLbxhykkmXTw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwGKviyUdgZlIr2o/PvnY5FBoNpwZhe3WtorCMB7SVSM5T2NXB
	sw8fzasDyedWfWS5o5NJURBR5m3xtbp4oczcAa7j6+o2nTeAlkc7NyeC
X-Gm-Gg: AZFdTZdKHxtkCZPQf0Z0XOy9NDfuosSlXl5I9fUVYNa+JdoMgDhGOeH7WeaV3w5+ce7
	/cS6J4AbTrH2w+FassqgNhoHh9kUytQfvvDsedyNSbs8VKeqno2qEinysbtSDlikLOa2YxxPHN0
	hxO4b33i11Cy7iFdpNOZIgPbtU8sEgEg8iNV5+17Bq/bbAQlLoDQ0bZQ4FYjUP+P0QouvGCyZKD
	UrxBseEMqIIHeOuSrr4in4uK2flC3TkuWi+o340DrEiyTe26e1gr9KKt96GG9PW7oNZIX4S4h3g
	eWhU+w1SbDD3zjFKPALwVofWRIBeVqw/hqWiyzUtL6LeC9H9Rsh+Rfio7j2t8CVBsjQRdLBHcvd
	aHzD0mRGP0jXt2lwKZDTLftmFSNZ6O1Rmj0Be80wdRcWxIfLVAjWzBACxEVRKUDKOj681aGxHh6
	dxbAz/NN5ZDGAJScNGNacgEP7jqh1JyIt8jRO1S0d6yVIIOYzg5D4zaIAlTCcPo0i8Bn1Mc9uTU
	5s3P7AADlXREgedWApOFepO5EQ6hAcAQNPFRM1Z7TvKjLyzde2s77E4juerJ6Y5CtUPoGehLTLM
	TTutZW8iFS16OiIuLefpzUOYQ+qdezhFnZykKmZib73FDYQnOcqwtCsKPUsobuXITfbm8UzjmDg
	Cgn86NDqFvgONlzt3eDIkvdM3carQPs3o+DsgXabH9RdyqxlJR4wiy0FHDgqXAUZz0WEWM8I+/n
	04GKI9JXTtBcQM776t5TulPFhdGnRhmfsgxCrqajRZyaw1cvhvZJEHgJDhkp73XfJwc+OtpZSTQ
	SY=
X-Received: by 2002:a05:6830:b14:b0:864:4a00:97ba with SMTP id 46e09a7af769-866303d5d5bmr2193017a34.2.1797533929004;
        Thu, 17 Dec 2026 10:58:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:39 -0700
Subject: [PATCH v15 08/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-8-61903c94db4a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The A523 UART integration has different FIFO depths across its controllers
and reports each controller's depth in the FIFO Clock Control register.
The receive thresholds follow the standard DesignWare FIFO-relative
mapping, while the optional-register layout differs from the generic
DesignWare integration.

Add a compatible for this integration, also used by A527 and T527, with
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 35555f3bd309..7ba89b02fcf5 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0

