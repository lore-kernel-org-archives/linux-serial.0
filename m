Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843911;
	b=Erpo9IfSdU1ngt18JUy4OiR6n4XO6jQbxLgnczxqzg41gCkWBOybnadjdgnvhS1QxN1O
	 84e5kIITxANw1+mVA0qhIGJCjMMErJY8eHOd7C22HlGTYPntO9NoVRTfzdaFneUk0yCCI
	 udXwVi3JgdJxqYL4Lw7QfHhuc/nbhdx9cuQLMyhvykaNCV2PxMSbhj2cVsJW+XYNV4LXA
	 fdjEV54GYabJjWxvg0v/qu4KSrZw4sL+q7XaetDxBDTjE8kBa1ANlVxflLabAsImdJ3w3
	 EO+5fqeBf25aTcTXMfMPQ0agW7kse0mz2b0sKTuf4Be8VuehlY02EBFwDKSds/NkHeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jo6Z3oxfOFACHvoGxiGejTtN8+cjdW1+3jPjc+6d/Yw=;
	b=zUdha39ETuTk3dx3HYB5LNZqXxKENeD/Cwxju8siDfpLn5R3nsR+/sRuQLs7dH6EwNVI
	 XUkYI/RKHyPFxTcvkSOIDQWEc0IGsxM8DA1FEObrKxhcOxT4ltOZQnHwE82HREXHECe3h
	 1xQWoHtYIWZzUazOiUaVLB/R4xFXvYtiNVEzb7FrJZcqZ9lP5iThvHaEH0xUZXRo47UuK
	 zdoHa+m3rV4HKRa4yzX4g3QDGLRE/qlYadN68oQPhRzunzfxQ0cboxlkqEe8UHzXDvOPS
	 5DcyDUS6ry621ueuTY3IiKakXiHcOkvm8xuTuHa8qMZZR4WsXKn1AbybREuHYSQw2CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0R9YCy2I;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82501606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 19:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82501606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0R9YCy2I
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b00573377eso8495001fa.1
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 11:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843910; x=1797448710; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jo6Z3oxfOFACHvoGxiGejTtN8+cjdW1+3jPjc+6d/Yw=;
        b=0R9YCy2IGKrBn4MoWAmrcR9Qlu7irk3o3YXr7R2byb6SFgTDV0yqIAz49wrj7oQxZ9
         KccTezDbrtBD+AjK3VGf6KIrZAy3oV71nHc6bFy8w+0I2maK4lffX8mlgiECXCgQx5ZA
         m9xx9vHUD1nUBv9UggYCw0y5+LLdIeOgZavbpF/Y5+mTLZfY2KVoKb6xu8sFTA5qI5Qj
         1eBPvhiRueV2sFFPxScHxPYLyYdBiBqGVU6TzP7wzJam8KtKMGXj9o4KFzXDwAJwOLdE
         ivwFMPvbA1F0EcN7zwi1WyK6BEsLCalKy9OmHIBzwg2AwGxKzJ8Smh3+PczFQLdZ8obh
         BpzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843910; x=1797448710;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jo6Z3oxfOFACHvoGxiGejTtN8+cjdW1+3jPjc+6d/Yw=;
        b=R8NW+UvDTVbiebSb81fxrZUJiaZeBiWrAYWCRq5FIb8QuSB4pQHO+N0MpMx96Zn6/R
         KdV8GL3QkRdR6mXow0de5BXS+F0cTTsiiUoHsMEkV+IhvYDG0KVAGzdLt8plEhMFRunh
         a5hhuUY3rH/KEIa1oHdtvupmlNFNFRSb+VYWoqKsRRApCUu1tf1nJ4l5KxvwOP+TOBnG
         pszrV3227rswV38/g/JxWVUotH3RWGpHbrll7CYb1CfKf8LDi0mqHZXo2Kp6VhfdQ/lC
         9f+2LN3uMRwIObGhC/v5ggtzRBPeoZ25vcXTMItwbwaOjbhkCYzuJ/HiIee1RS+ignLj
         vjfA==
X-Forwarded-Encrypted: i=1; AL+hErHzcWZYgEc0I/rCfkcy+4k8/c1fXFggb2M4lodMHu/wHNIKyyrIu5Yc/jpN+mR2Nag1jbABWLNRTU//SjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmoCVSDXdKlWJqOmJshBCcyltvWoJJgpRQQlvlW1kTdGz6yQXX
	fzkJhgHVZlbYvfOyDCt30XEks94Q45QHhqudPsNffRp7dtrE2FGLgewK
X-Gm-Gg: AZFdTZdKnk8UfF3+Ar4yjMHnaPHIZ6Tu1JEIaKx0vDcu0h5rCq9qoFyxc4vsmbb4ZQC
	fvjtAdqxeExzTrBuGjp2eHoonx83oVJBZVfoTV6pcmQgBLK5Q8akVYeniZHX1WQPO+K9wdQtcxL
	zhRz1mL9mXsC+yAzGNEPOFJNNoichGiiWQ/mQ5X/ueZ9Plvh9ORhV34t0bER4P2Gek6Ks+kRqNC
	9cndRgwmSsEtlfJk57tBZvTFPB2Q/KzTa89KO1bN+YF+/qMYt5jlsC0p8iMa3yOXKPt9yqhwEmf
	GYSND+ClI61ydXrFTfeI5A5+Ffv4xl7NtSyx3bltBfxsDY5LzcQ3IrhvXuJRs3TbT3OeNwJtC2U
	pcPEwWMKnYWp5P8rd1jZ7wg6fX+O5w+/OYlkKVpfjU+v3XzXIu0MgGnD08NYx7TZvlcl57MYKl8
	UFdXOME82/Al7M3CZkBOQRcG8etXy5OiFATR7P3L4U71Ba8mt5G5EokBQIn8hLYM+be0oDN4CNt
	Uo85Hv2mwzT1n27yoYjMDp0KxJLV7Te90NomrbrwKoUHCXqxScUVLbhG72vVxpfk1/khZANAULe
	ttKxB/yBi6Wk+1IJRIAPj+ISJIHYkD0Wsm83Rcb6TIwI9bL6urLNZS0=
X-Received: by 2002:a05:6512:2521:b0:5c3:9bc4:366f with SMTP id 2adb3069b0e04-5c3b4ca9838mr998233e87.57.1796843909501;
        Wed, 09 Dec 2026 11:18:29 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b461956esm716951e87.73.2026.12.09.11.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:29 -0800 (PST)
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
Subject: [PATCH v10 00/10] ARM: Add support for Cortina Systems CS75xx and
 Securifi Almond+
Message-ID: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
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

This series adds platform support for the Cortina CS7542 and the
Securifi Almond+. The UART driver supports the regular console, earlycon
and polling output. The board keeps its existing serial alias and
console settings.

Since v9 the UART receive path uses serial core to count characters and
hardware overrun markers that the TTY buffer cannot accept. The marker
still follows the characters drained from the FIFO. Polling output now
returns when the hardware continues to report a full TX FIFO at the
timeout. A subsequent putchar checks the FIFO again.

The changes are confined to the UART driver. Host tests exercised the
actual receive and transmit functions, including parity, framing,
ignored input, a full TTY buffer and a stuck TX-full indication. The
driver compiled for ARM with warnings treated as errors in the native
kernel and the OpenWrt 6.18.66 build environment. The FIFO timeout was
simulated. Codex assisted with the review, fixes and tests.

Based on Linux v7.4-rc5. The serial patches are intended for the SoC
tree together with the platform support.

Previous revision: https://lore.kernel.org/all/20261122-b4-cs75xx-v9-0-1fc1b90bd097@gmail.com/

---
Fil Dunsky (10):
      dt-bindings: vendor-prefixes: Add Securifi
      dt-bindings: arm: Add Cortina Systems CS7542 and Securifi Almond+
      dt-bindings: arm: cpus: Add Cortina Systems CS7542 enable method
      ARM: goldengate: Add support for the CS75xx SoC family
      ARM: debug: Add Cortina Systems CS75xx UART0 support
      dt-bindings: serial: Add Cortina Systems CS7542 UART
      tty: serial: Add Cortina UART driver
      ARM: dts: cortina: Add CS7542 SoC and Securifi Almond+ board
      ARM: multi_v7_defconfig: Enable Cortina Systems CS75xx support
      MAINTAINERS: Add entry for Cortina Systems CS75xx

 Documentation/devicetree/bindings/arm/cortina.yaml |  31 ++
 Documentation/devicetree/bindings/arm/cpus.yaml    |   2 +
 .../bindings/serial/cortina,cs7542-uart.yaml       |  52 ++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 MAINTAINERS                                        |  11 +
 arch/arm/Kconfig                                   |   2 +
 arch/arm/Kconfig.debug                             |  16 +-
 arch/arm/Makefile                                  |   1 +
 arch/arm/boot/dts/Makefile                         |   1 +
 arch/arm/boot/dts/cortina/Makefile                 |   3 +
 .../dts/cortina/cs7542-securifi-almondplus.dts     |  46 ++
 arch/arm/boot/dts/cortina/cs7542.dtsi              | 127 +++++
 arch/arm/configs/multi_v7_defconfig                |   3 +
 arch/arm/include/debug/cs75xx.S                    |  37 ++
 arch/arm/mach-goldengate/Kconfig                   |  19 +
 arch/arm/mach-goldengate/Makefile                  |   2 +
 arch/arm/mach-goldengate/platsmp.c                 |  72 +++
 drivers/tty/serial/Kconfig                         |  24 +
 drivers/tty/serial/Makefile                        |   1 +
 drivers/tty/serial/cortina-uart.c                  | 611 +++++++++++++++++++++
 20 files changed, 1061 insertions(+), 2 deletions(-)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20260930-b4-cs75xx-033a2c047508
