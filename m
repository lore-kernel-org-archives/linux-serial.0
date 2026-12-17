Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496835;
	b=CksxMLUnNTRYm0uMYaY8A31r+7umG+Q3zzKa5VpGo7Duji05NmhxU3XqpGPPnrCW3N2f
	 1Bz2goIfulMBjVGiMvQ13VPH/NKE6XcLqpb9vSp/UWRZoyodnJu41b2lYdeXkpNk4p2gv
	 Cmk6SCk5G91fn33yIlUrGvP4UaeUS5josiTGpOaj6c0QgnCPfC4T1ggdYDUXrRn7kT+WK
	 gBtke9I+MGIySA4eG/6l/FCoXHTnRYbT+NE1ATe49OfSfbMYkiZ/Gl8Ga1O1mJ1QxHi8P
	 Zm4l+R3gliPdLM6bhxRgTVh0sbBorI8yf16syu++MYzgjrENTEfTLQMTurq30iPTRzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
	b=j2uRmrO3UI3zpmTkHQXL/wnIHuQV+2YYLO4J0LfFVEMUXu9TDEOaOpskzEKlKRP5Uqps
	 9x4PiGQfn8a14b8DlarDmeWNOgDe1tJQYI2SBS9KKqMjbLzkTkOLqdY4qt6A6MKoOhGr4
	 eFByglaOFOos8+IaWrtkcDA6+GswGKp/y4NSCol+FBdaCk9cWq01742aZzSGx+Xgy/Bey
	 0rbl6nseYXx1+nnEcoBkQxZsIMJSJbENhjFQFtU3LjUHkUY5jex17SZSeHxc/BLeTZmNt
	 49GYwmsHIs+J+ChrlNvDa3Eo4NbiKYm4UoSEQwkwronJyfH36bZ/GsNF2dRViSV1WwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOQu2lFd;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16987606A699
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 08:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16987606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOQu2lFd
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so4871705e9.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 00:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496828; x=1798101628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
        b=IOQu2lFdF0CAruywXlrJ6X2GKSpzeblR/YCI3DDBPp70ER+FT696vi+xtAp/a/6mt1
         0Mtoy5Jx9paLJ6ZVwbB4T27g1yhFlvAyjZZtn07BdsKufHeJ5HSBTlGJdqRG1hxXc2OJ
         +QiYUs4R34vTgjroPiwHj5dJgXswIDhNGCLoFXA7HRjaG4SEcIv7w4fyiqyVVqIOYeMQ
         9bg+3RADNjrbHTeCBhw9GlBCXnfLV+TOW9BQPrfWZt3J5d8OqwxFSxAuCejx39MdkicL
         1TfSiO9ANBH/wm91p/TkZGZmVBNVFaDSce140c+Zm5TjhUoLsiY3gc+d9imjKsvJY5JM
         U6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496828; x=1798101628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
        b=QAYU2tG2pDGdluM/bX8qEqeyyn6vutQhqUvnB1sNrS74wkCOIQBiXgiMVNKhDuS7iw
         hTJqOG3P/VjQng9GAk5VMY9R/DXZe+79Zszp+796DRrPgyvp2GYbgc2Xai6VXG+QDH7b
         B9ZUEmPgY9z9hKwITlv1S4sUfFQxfpeT79g5cxnk7soAVvBKLUy75iFg81WqpnDaGbCW
         Lfjik0xx8B//yLtG8/wQpRrGAc91uvMucXCgRadDlBxfWP67+RsECE9CAcjKpmaeH6XI
         PaAi7FtvUdaB86kq4dkGALztfT4dnKo9hhhItpb8W0gyMxtI1mbgVMKtchLj3Nn190Z8
         S3NQ==
X-Forwarded-Encrypted: i=1; AL+hErHWP5OTXEVr+Q7v8j4rt4gAT/9Hmm1ZLM+PhqHo+NPFJUgP5xBlqeun+zIUJ3vcgrw4SQWe3ke00tyx+R4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGltATTdCwUF9oVgeA40QPRPydagop+Y5OC5nEsT9S3YUue1G2g
	5K873WB9gZhcnlZ63jQ4rN2bJWpOL4ua/KmVYQNiiP+F9druoDQx48rz
X-Gm-Gg: AZFdTZdjz9FMJVy1ZTx75jodJJCCSqB8zKQF/1ZPp2zNshzFxwITqNCrTgmKVy20arG
	ptWgP46b8/jh1nLGOE1eYELPaxxAVfLKCrLq+zJmfd60J3DJ+UOrX5FfwOWD0r9qSWrv9LDtEmL
	S5tFrlH1UXBrQcrx4+NDZBfjJqBxU9zkD8KXX5DxF+9CKJ73WrGCpfvIUDdpgc3LoHtfll3qzu2
	Kmp5BUPJrc0NqUmeBk/lSaY1OunuBX5VcO2yXGOWxggh/9IvYXXeGzQX8/VttstQzSPEVJh52Yp
	8TfmEMDV+Nib543vDZYKbZTaKHeq/bRSC4/bKKXeEULgEtORRYsbCPfmMmZMJn3MKryJYQ95z0o
	x3tMqexTlS7pNePoLLBcQBiUwHNstXqdIXdJNu1JXoVafZ/mALcNmgpjcxBlpFvqrIBslOWZZgI
	EUJZU6MoEzlSKzUXtdXfPvz0ecQA67Hep82rTYDSu5/3A0CpyAM/4xWcRnieT+lTZnkP0qc0UrV
	PwFpU789p88FYyx7Su/qVZKP2gTkgoWMwIsEEJDRXhI7lWdfDcZ6ryCyvCLD563JFLUYe2H3ZYf
	FJwNKN+16eJVr1J6tH/vmYJZjPLTc676ZNXCPgQ2cOd8XtW2BlJ8pukrqkIP8DtLSrGJeyXCYw=
	=
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr20249415e9.15.1797496828245;
        Thu, 17 Dec 2026 00:40:28 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:27 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/3] dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
Date: Thu, 17 Dec 2026 09:40:21 +0100
Message-ID: <20261217084023.1714215-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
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

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register: it reads 0. The driver
can't find the FIFO size and the features of these UARTs.

Add a compatible for them, so the driver can use fixed values. Keep
"snps,dw-apb-uart" as the fallback.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index f380cb0237a96..417f55bc0ecab 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
-- 
2.53.0

