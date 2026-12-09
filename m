Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843917;
	b=QqY+x0Kjokrx5h9CgaTo4QNQE4ALVpzRjeHlzGgLRKCRU5tFWw7Llr5/gJNvBs7yXUBD
	 2dL9qY6fQsEee23rqpZZTWoIiQG3J7Dum4Nieh7vWNTz+96XMb3hxgpBV+wHaAn91/pHF
	 jMzsLjjx6zb4FY8GUWYsIgfWYQULmlqxzBR2ydBvi0eGfhywQX0NUuW1fLXfH9e9uavZk
	 DWv6fjmlmJ7NCPD7hG22OM2lfZaXbP2kH8oYV0yUPtmUvCRb2jVaXAZJu2eVInh73JCW0
	 s8KD8baJiElQczJhQSTkK8qVg4tOZVJJLi6HuVaqSnlhxYcRGpeRGxvz9F2FZU++gTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=zk1K2lkx5tORuO63oacd1BxKbcC4IfHml8yvrApAgXo=;
	b=wr4iL4yTREf/WxetBGE/cfiEsJwMBdLBlR1vhH+OBREwOskp2CALbr/0eNndySuiMSZb
	 F2vtWuZprS5fO/ms/nX6k3+8Li8JymD9S8gEXWPVS8cWDSSAZfZN6ydkoIuXSX0n1nXKf
	 0caf4nZ5sdM1mhgKmT1HF8tZ7rJciNIVB7iMttCOr9lGrTOPw6ETmcKQe4vkJ3rL1nnrL
	 UW7vlRCr9My/4jxZUDinekP/xTw4Nwf4eqstUzWxTZF2TYDKDxs5x2rha2zb00rE49R38
	 fPWREPo0V3xGV4Z/1FJqKeCGY1eXFRBpe27uPRQx1+48/B+7O1iGtfpGTypGhgwQ/+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+2f3GpU;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D074A606A331
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 19:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D074A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+2f3GpU
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so946790e87.0
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 11:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843915; x=1797448715; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zk1K2lkx5tORuO63oacd1BxKbcC4IfHml8yvrApAgXo=;
        b=t+2f3GpULJR5m8HXeMZ367jThIxFs5It54CGpW9JRhGq7CXKbeniRdzMlzUAzhbwH/
         RrMlyTNzk5KeDpGuHh8Z0NGfpNu3kU2oTY1fpXmHLCw5IOja1NbYIKyE03e7ZQozKIdF
         UmGUTmr5hk++uZeR+7VjAroddAWXoAlZsiYJUoRh7i+3JklFvmnmhCDOixM7HM3bq+Ob
         7/1gCp0RiS8rkN8W1RAkrbr+nmLjV057KO+fuF2g9OZDXOhAQHVDuXaggmEbcbiVzhqi
         hMpU7WbPSv3O8v8/IdfIkYwe3rPUboFwJ1Y0t98/iHqp1DelO/c8JcswqMhmIVdJ3Kww
         QU7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843915; x=1797448715;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zk1K2lkx5tORuO63oacd1BxKbcC4IfHml8yvrApAgXo=;
        b=bNP64ocgHv3T3OLpffpr5SzPzjClG2ab7Qw7hOOqlA+YBkojYPoDfPO16J6eJOQDZ4
         s8UPJioIcLn8SVlWLPYcVywgkmcYzBIexZ7yPfDzvWZJOjbgJ3nllAZl6j/ewYxL9wHF
         XWtHqqJL37YtRSEwONVH0vSsa+poqtGyXR++TTm7V37m5TcikOjpGjQYtZA6868BIREM
         keVYoyJ1jnNTKlOio1S/4YIORkv+zBWtmWkG2HALEPJNYAt07eE2IPwAU9fJ2liq7St4
         fmVn1xUkyyc3ArGb0M+jDpJuQImpZUWz4fqKsLLjZhtUVXuEXTPDvVs49/4hrzFHwJBq
         eZyQ==
X-Forwarded-Encrypted: i=1; AL+hErHLYbaNqA2XhF7itZt/uIdMxEKeQOirHW1YrcpDOTnzeQmXzNlsNydN6AoJxFICyUrPHiCcuIlLO/tLNDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgxvLxCl+WipfrnP6zpXxk4NdaKQUFW0NNb/idZu3WDDvBY2nZ
	Eb9iArJOSfiCeGc5KA+5haRwguFhbcZr42wrnhLab0EkYYkdDISimmxz
X-Gm-Gg: AZFdTZew0dodj+McmZOhxLtzCuS4z4nQvYQd3TAhYiH8DPllui7MzxtnXF2vKoTOSQ7
	zUcRINBCw+T8RZ5j61EFVS0kk0tt7X9mJr9uFo0PQVWNQ/ExBsHmdrKPGkxb6sZZ7GM0bjIaJAj
	rPMoKE8v410Db7rDkJLQoyYn5KXv+KOOGzOxnmxf8KrPFlijTi+ihUkUExy1fHVB8m2FLKLFN8e
	h8qXR/SxfMsvwS2AxouUa047Knb9CcCTbapubJLy5KW1cZ0p/B/2qOCQ6A7RwIbtqdaGntDsylK
	RpTk7ydO/YiJstFGX54K0cKTLKpbOnYMJzPZSewR2XFEMP+zebA/LBfdpb/nWSOCZq7EWWYY9pW
	W1dajMLUKkpqpwbqvShQ88BOSCtObhF6puqkI5Owuj6AHOtMRjm50ORU0PV1VAlZ6udhC3/T0yA
	eFbEK8nzka1FyE/1G9CaYh34/TOnE2CSTupjsNJy04m5vfIwWsfybZocl3Q5Q3unM8ihkC8sIbj
	kqdOnOQVI5CtNKKFjxg7FGLTzOO+iPIOGHrM3vGX9VyWE9sefHqkjoH9cCTR7DU6C4vyFGtLoT9
	+RJ8bQUiuB+oUGsVw015EB7bPOnJCJu9W3/pC89uS7BnB48Edtf5JjHv
X-Received: by 2002:a05:6512:1112:b0:5c1:4beb:c7df with SMTP id 2adb3069b0e04-5c3b4c99d8fmr959573e87.62.1796843914965;
        Wed, 09 Dec 2026 11:18:34 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462c46bsm708430e87.82.2026.12.09.11.18.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:34 -0800 (PST)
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
Subject: [PATCH v10 02/10] dt-bindings: arm: Add Cortina Systems CS7542 and
 Securifi Almond+
Message-ID: <20261209-cs75xx-platform-v10-2-157c730d7a41@gmail.com>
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

Add the top-level binding for boards built around the Cortina Systems
CS7542 ("Goldengate G2") network processor, a dual Cortex-A9 SoC, and
the first such board, the Securifi Almond+ touchscreen router.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../devicetree/bindings/arm/cortina.yaml      | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/cortina.yaml

diff --git a/Documentation/devicetree/bindings/arm/cortina.yaml b/Documentation/devicetree/bindings/arm/cortina.yaml
new file mode 100644
index 000000000000..1c04b1781592
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/cortina.yaml
@@ -0,0 +1,31 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/cortina.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS75xx platforms
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The CS75xx ("Goldengate G2") family are network processors from Cortina
+  Systems. The CS7542 has two Cortex-A9 cores with an SCU, GIC, private
+  timers and a PL310 L2 cache controller, a packet processing engine, three
+  PCIe root ports, a NAND flash controller and low speed peripherals.
+
+properties:
+  $nodename:
+    const: '/'
+  compatible:
+    oneOf:
+      - description: CS7542 based boards
+        items:
+          - enum:
+              - securifi,almondplus
+          - const: cortina,cs7542
+
+additionalProperties: true
+
+...
