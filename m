Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843927;
	b=YsUsRC7y75gKyr5q8Zv1PdvpKNoZGR2c0exjWPnzWF3pFSi2n7Yj3o4yOlmdFFgGOVC1
	 6+W1Qb+ke7aXkXC4a8aJbZmXfBwrqrWiz1GVoH184tfli8A7yQe/8bhyNIlpK+ywDSwU0
	 awpe6qIq8n99jgdo0s3LVG0ni7GFSVcDIr22Wyn2m9HmsGZwTc7z1D/HrHlm5WuYwn1r/
	 mwdEEGQbmHsRWanQd3D7CSS7koL6LxDsTESTLoGUBFEPUOHx0ZDaNYqei6ZXbG1Ur/ebg
	 ZVfqPOkOm/PpLq0nOrWvmgjsMlavSztfKho1K5D7E9MbsZDaPdL+IesuYXHgzOBerAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=4fI6y/TGA8Dnaf+ELtF+o/yQqHfxJ+d/CPfV0/I8bzY=;
	b=QVaYBksKEMfsgErBNy2F/zv46h4fWtuqLjf5pltBV8he+13V1lErOZtSgV1GWpHC9PzR
	 YNxr2YMlOw4pA3SG0k/xkKM1XcDfV7MKbmrm2uWGwhDclLgawQoe4Ex6zcxznq0A0G1GG
	 LUV27vyX/hU4fD5BHqU+5hWNItaoVcdufXTDywXbRn9SIcV2NZfPiN2O9mLGevyIs3Ajo
	 aIbBHrIehO2bkcRHEENYGjQJxuVFzHQSi8jgEbwCkkUKu+oqyC6s2lVUgD+iBQCnL+Ggh
	 Px/Efr6TbQXkpCl6eAIZO+9AE1q4AA4HXWTMD6jzbgvel5Ur1A3rJ2pfVQrug1mZ9ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wV7qHca+;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE4A606A6AB
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 19:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE4A606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wV7qHca+
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so880506e87.3
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 11:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843925; x=1797448725; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4fI6y/TGA8Dnaf+ELtF+o/yQqHfxJ+d/CPfV0/I8bzY=;
        b=wV7qHca+5HJsFFLkXqchU2gLk5Z0F2L2KFnzsfIuZV1mn1L7WGgMKTbJ1JPsf3x0Lo
         TG5muM5i8KiXonpKwYpi7J6ZipIlQK2Nn7vbzGldCcpaa07daU1dZq9Ul8BDI3i/29X+
         C9QnCHZd/15QjmIJFSYH6eUQkEftkWzX8RjBIyRHFKofDQ7weGPJ4IER5wDv7HFKYCyE
         QG4/anvwaLSv1Wo2hx9YL0V3ZL/QIQI5m2lAAiP69nb6T72208JPDGuicR7z94ATu6uD
         WLOv4TW9A9QCNN0JF/Ry2aBX4/4QjwjFJ+rzaKccs7VBoE0ja2fyP7Sf/U09qocVEq2L
         O+xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843925; x=1797448725;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4fI6y/TGA8Dnaf+ELtF+o/yQqHfxJ+d/CPfV0/I8bzY=;
        b=VukUMrDFumsxC6Y0Juzt71AA778Yh2owsuI/HWP4f2gKuMcJCYiL68RGGj3fFO2HYV
         uzm5SwcOf2IlQhJkxi7iz0mPytijN43eKA12Vn9Z1OsDPnmMZdUioE0HpEMYWNJIgNZR
         VHg/BohXCplfZCQ1aNgbwbSfwLQZ0AJlObCZaQeAKjb2jqBWMz4B4BifkROchu202gZ6
         E6ULJegH6AMboUiIGKuakcHxzFGPyN5rnRaNAJwITxni9ohfA5aLvpbZ5uPB7IrLOuq0
         ObJQNdYGcrKkIiqKzp6GfoAQ21SOV8l0zANygAM1Y9HDJZGngrhwmOMC5xJT01rMhhEJ
         q8cg==
X-Forwarded-Encrypted: i=1; AL+hErFvLsyhLBPRugZmvnL+WCf35zjTNMVdNlt6CqwnQ88fMYcoph3r7UGDgbsqwljZwhaCHvLMqSOP7gLdroo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6K00HBxnaAdxhJdlC/Fm/0VS4lJRWOBdgr/AjqpfnHKxoD80r
	cRwL/eFSDBp/9b/xmnC/4OYfJWNfa/IO1/U3WOIo8xC5abJlmHaxsEqE
X-Gm-Gg: AZFdTZcYVYi4S1HLDrVnURxxA8fj/a++STnDYyTZeyBNB8vvDoWI+qKJKEntvsFwDZ2
	D/vZLpEZcea+LyNjUFJGMDEdHzZjdzAH1bSSn/I/nJGmkXADDwiY8w0WVFplkeRRJMGxpU1+FRc
	31ymSLmpmtRkautsKqVdsdcO2hdmkLPI3ck/VeyDo4S+rXEKrncv/7v1QmWAJgWwjd8+14lq72W
	2GBBqivP7mqTo7JlLCecD4P8iTSWmybwVYyDrdJJwHc1tAkoKet9SO4N5juGKMIbxkj0SmZoOr0
	eY+gq1mPpJ22rcFSS5aerap/yefWRQiu1CkPL3+yXRSyHegj2VpqXO5XPI6OIhCe8FrbsEhp+uS
	aDIxHnMcQu8D2ZeIkCuipYCaIZLpmPmOIiPJ/qYeCieHeEETFBEWdYwqYJipvjwsrgoFF9Ut1TJ
	fTCl+7bWg22x5ZXx3526QLdh/sK+FMpEfXoDy/0Jg3PMGuSYIOK795YeLRj2fcqXiI7Inkmcc9f
	XjZkXF0NSta+DWaU622bwuygLDU6OxO++WOJQf1FwLg9Hi8xtwRwiABY/OUKQ61Qcmj2fVWi6PY
	MRax8XWONTv4egrz6sDiU7U2/XUAlBTkNuvCQIczBduvy1wqvTz4hGQ=
X-Received: by 2002:a05:6512:1103:b0:5c3:9c93:4a2d with SMTP id 2adb3069b0e04-5c3b4bdf961mr885113e87.19.1796843925155;
        Wed, 09 Dec 2026 11:18:45 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462d1e9sm719681e87.83.2026.12.09.11.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:44 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject:
 [PATCH v10 06/10] dt-bindings: serial: Add Cortina Systems CS7542 UART
Message-ID: <20261209-cs75xx-platform-v10-6-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Add the binding for the UART found in the Cortina Systems CS75xx
(Goldengate G2) SoCs such as the CS7542.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/serial/cortina,cs7542-uart.yaml  | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml

diff --git a/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml b/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
new file mode 100644
index 000000000000..62f80d7220b1
--- /dev/null
+++ b/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/serial/cortina,cs7542-uart.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina UART
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The UART found in the Cortina Systems CS7542 (Goldengate G2) SoC. It has
+  transmit and receive FIFOs and a 24-bit baud rate divider running from the
+  peripheral (APB) clock. Other SoCs with the same block, the rest of the
+  CS75xx family and the Cortina Access parts, are to be added with their own
+  compatible string and "cortina,cs7542-uart" as the fallback.
+
+allOf:
+  - $ref: serial.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-uart
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    serial@f0070110 {
+        compatible = "cortina,cs7542-uart";
+        reg = <0xf0070110 0x30>;
+        clocks = <&apb_clk>;
+        interrupts = <GIC_SPI 6 IRQ_TYPE_LEVEL_HIGH>;
+    };
