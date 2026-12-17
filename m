Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533932;
	b=4HAAqv8wDjEvcNOKPdWHBAKTBDAn7qNfCejOMJImG9sOjBlv/XOE+eiKa9LZ/vCUcPU7
	 +A9GRHh5lGQSoQS6ocwhalFmDj/7dHxCvjAl0VzfOXWMv+vJJVGvOx/FkCTcWUHp0l8SI
	 uQuBJ+GAVqbwYlFfiQI9r69wf0+T2orD5yyafOKfuRo5kCALSQv7cFflpovTZnwYs5cbh
	 bTqztrOo3MvNmvx5duzeGKY+0RfXZDnVjMI1QrdrNe9PIIWfNG+NJjaGPmradpI4HvzTi
	 8xxf7fZUPjVWgyICQLYlBrgWa7Qn653ZvIfEffRhevIzBlxHYjeIrO9EMAM14Tj6i4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
	b=QeavXdnrMP8GkBBbGaPZaLEREtOYP7pNw8N8JyN9nfoxcsEvruydYFYHA+4xK9t9V+iR
	 Ea/RFozfwszzdTXW/RwlcKazJOBthFgnsW4f9Fw05QNvx0y/6Rg+oJNr3pZQCKucWPFUp
	 2Sogzdj7IcBputrM2fVNXF/YvrEETHc7+HF2xzlH5KgDeDM+dxAU0uLsZwN3iSDNoTgjx
	 MHsNal1ojYvtYNcCNRtzjhNSdj7UOu2aNDaz2H/r4FS+sQ3ZtlrTD7wWtlDWXNiJxl5UU
	 vbnnaC6iDW7j2hNSsEIrY7nOiYxTn4x6pDS+f+xIV1asfaXhFW8qG/GELIbl6CSPalA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kToR25nX;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07EBE60A3809
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07EBE60A3809
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kToR25nX
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866154e7ca4so497983a34.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533931; x=1798138731; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
        b=kToR25nXEPtfG8PiLhVOEpVjdAGgaj/und3rnJS+ZOvc39kXrXy45Ow8VkTFL6ALxx
         nA6ld2UJ2eW7Gihc1XBHH7qT2z5pkvtCC3qo8mpu3m2wGUkIEMLU0hsCjSOLeaIb+9DX
         +2Q5J+XsrJ8X2i7V6p46kU8eNf6I5JZSqAtHp/qhIrJRUvnuze7w/ZBi4++SnUfwVcAF
         t81da2dELndsS3AxbnGqm7KzdZVZrZPCmbkz52Tx3FEeTrlTPaTRiohL86aFCSH3YlhO
         cKyAAdYi1eJd9ouzC+znyTjBj/suIVueAOX2on8OfV3nJD5TVZjIrn1EMCpMx4RQXIro
         Csng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533931; x=1798138731;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
        b=xAbCN4assvULCyQCZylC60Ph5yObJFEjZI6g6FHa+fDLk9KO/CjORhyAFsisU4TtKe
         6wO0HdtUqpVSxHFc96sc4gFQwZG6VM0CXt8DuScBGRWmJTvI+gNcIaEsbCwAVGNm8+si
         He1YhQ23KRBOQr2k0BuBXQpMP+zCjkJDLQybq4jE8aVLCmYk2FDNAffdkzPxnagEnT4g
         h2+ixrDkW2j67f3bENsCPncDpnePPH7XrQdOoQBiyQNPGjX++cxk4E0F676QWAt00r9O
         mrZOQH9qo9NihLhh9zdEwOjLNF6tJd9D9X7fEDI/6DT9I8a67nWncSED341odxviuI3y
         P01Q==
X-Forwarded-Encrypted: i=1; AL+hErEAkZkVsaYNOCJQBPRY/9hcMAEIAH6wi5bj4BDNa6tcaNyqAbHKFDkCpEQe8L3jtlGvpnM4TQ+dzGqP/cY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBtoeJsT6JuSqrt4nb00U0NNgaQixHoCcHb7jP/aFtfEYjtkxm
	fFjgeGAgKJI+Aw+Ru0jVLy2YCLNi+VGibmVgxawFGlw6FAP4M02HiIGK
X-Gm-Gg: AZFdTZdCBPOOkkDUeMZ7QyV4qg/IrOiqJJQuRi2xHl8pLgLU5W0TaO3ML3oG3Vi29yS
	wsWIPZprOD7y3YfqoWAmDi2uUH+mWc5tIGpgm3BqSuGzTWiQq//um+/k9WfoywJANEQ/VbasXhT
	DdKbwAEMEMG2AEbEV0/uXormwH2TiX2K+Vn0vRkeiTFSFWGrDN6EX7NUerKkwKvw5iDSt0dvwyE
	5q98OjlKELfgNPQt962thmj1Dw2iUNIDNH242yvvDnVEcWxXLMImUlHx4aWQgiJazBrU6qUEWQF
	oHMm9nLXsahqOLNI7hLlXSiBlCKMgDU6o+m0Zogs9FK55qN5PMnbPxk7HRWx4FMV3UodIefU40X
	CDn5qtzkqxGCs36GQiTTTrXrHJHgyVUbtLqskCKYnsRIOTtp8wtt/NHNYaGus96qCtpm/Q+ZZPa
	rJXSbZ3x7HHrPETUaL3mItPhPx3w2f7QEK9h5eVAbfVUW3crDog5uLy2dBEg4exdKQpJPAF+MUd
	J+FHTv0uU07CrZT+rZ/Vihjnr3Fzgxft1tjSuaImjSMOv0chWODjlsmh4U/v4qw3Jq4Ees81U4B
	yXVGbJQCZmPN2ul2OqSV4ahJlo5IdNtCaraA1V0tY8TjWNWs/R19Ub5LA8RxUL7PC25tYknnKAZ
	AUWi8xgpxIQ9UinkOKoOocyGHu7ubxg1Uih7XmWrZ61CZpduhiDIrAft8YNGtoClcRBYU4dIz7f
	nVchi7dyvrliyJkqb3wmKMjZX69gAlYyJ+5k4UlsYUJmxqAzeenpBvXRlhV9F4WrDpqvQMOxDun
	soVC1F7xHQ0p+XbL25iBYsI
X-Received: by 2002:a05:6830:411c:b0:862:c3f1:6353 with SMTP id 46e09a7af769-866303f6e67mr2264941a34.11.1797533931118;
        Thu, 17 Dec 2026 10:58:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:41 -0700
Subject: [PATCH v15 10/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner D1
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-10-61903c94db4a@gmail.com>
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

Allwinner D1 uses the same receive trigger encoding across its six UARTs,
but their FIFO capacities differ: UART0 has 64-byte transmit and receive
FIFOs, while UART1 through UART5 have 256-byte FIFOs.

Each UART reports its FIFO depth in the FIFO Clock Control register,
as on A523. The D1 and T113-S3 register maps omit the A523 RS485
control and address match registers at 0xc0 and 0xc4, so sharing the
FIFO depth field does not imply compatibility with A523.

Add a compatible for the D1 integration, also used by D1s, T113 and
R528, with snps,dw-apb-uart as a fallback.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 7ba89b02fcf5..1e41fb8d359e 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - allwinner,sun50i-h616-uart
               - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart

-- 
2.53.0

