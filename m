Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796112759;
	b=asfk3ItenCN1dLNlOYNYolhPXmvZfo5G4DQ7guoIb9aM5VrUhNMoxoMo27wi3F4lbaDT
	 g04i7JEr38I7Dvqi9MuZCxB3mQPy6T2XJh4Vb4oMjMTbVVUVSw3ldOdl/ML/b16z6Psj/
	 AgUbNB2tB0aK2y/99iogVpmoVpuFz90eSIa1cHb00vXfrakBTuiaYglFxHdOX1cBzeZml
	 pkK66It9F5VftrxESHDiPiI8+Iz6mrxDwjpO8nTp4tFAWGz5qf31ol+pIkDLmW61UAZsb
	 XiLiSZSXoyyh543bpmsm5i8Un+adThGiIGDEUtcNKn5lPf6SK9V8uPlbPnrSVml7Z5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112759;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qz1QtPkZzQxpDV+V3XkexvmYhAW94TiG7oflAx4lTOY=;
	b=rMkQ0HcF+KN0sZ2Zj+ORwmzw/liNXPU5cWB1DY5b8eL/MP/8nnCZtfVlI62ZjGTdm4ht
	 2LRmvgO2VV5St+KTf+fgTYOzeYsIrJI8otu0hzflQwZh48v6RYIPJyRYVCAYAuiRSfo53
	 4uY8bz6QxMsJi1eElb0XgI93Yvu/o2sLxteFgt66F0mI5D//zlCPdWWO/cvjDwD0Ieqkp
	 NAkaG7Y30U89fNYXicePte97gjxmZeDvhwk0F9W9HVMA3w2H64eCQPJ+eUsGxxN849Dvv
	 9h36GzeNd/NXMfj8KTEOlhC3fiftEDDk5YS7J5HkPfyxLY+jba2j6NOOZmIbj27lq3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="atnm52y/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18BBF606A31A;
	Tue,  1 Dec 2026 08:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atnm52y/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796112758;
	b=of/ryAyHOEHFW/mC++NNUIdlise2sHcVgq5pyUWS1+v00cdqzKH1CY/c57fj7pQKerq1
	 yjprMKKD/VkAJGVaAWwFuYOiWXEmvcaVa7q+/Vf2IOGrPSeREZSDSC0a18RwI0I7iT3RX
	 Tz3Yuf5LfNyO+YUZulqBYXVE4i8ySVJf3NbrYH9Kze982rHjHcRH5+iR+Cyp7FWxWvX/y
	 YgWyL7s1hF1UOwoannh9DRhwk39ZPXBJYFC3zut7DL3rTqTLsWIbv9zPtfuZZI3YqZCPp
	 5tFE2Il0oqId5EdRVSIFGh1NDZDetd1OLtndifK47/Ma33EsDRjp3C96hqbVkvmAPFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796112758;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qz1QtPkZzQxpDV+V3XkexvmYhAW94TiG7oflAx4lTOY=;
	b=hh7dHX79qKVdpC8SzOAz4krpLplFq7uHcAKnZR/wujn0QNwW7q8qRrbsVOB5Af4LN0NR
	 O4eL5oX+aErFger6IzBtafK5a5Gsy7yRZreygpdRZfMdFb4/vFqBH4ROh75Cd618kdnr1
	 XAxsgDzjArmJFNyM0NBzVHiVfe09uMD5/0E1rlyrWLafUHxZ2nMt7rnbar1OuOK/AbgIO
	 5QaMR70qejIk1IqIx+hjkezhK5ZnV63DrO+waMMZ7p8UQan2wWHtiPvNx1zX1BGGQpAJi
	 /YKIHU3xEH7GROOvo3RjCLYMKqsEIJpvszT1uBtU4zSmIf09URkDqOmqg+JJmVHjQzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 07E851F000C1;
	Tue,  1 Dec 2026 08:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796112758;
	bh=qz1QtPkZzQxpDV+V3XkexvmYhAW94TiG7oflAx4lTOY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=atnm52y/xgJrmaR9UEpJ4VtU1ob4myz8JoHRgILIY12umJse+pVjYCOGljDoaLWH6
	 ralnYpW9CuPBO90bGfY/l3y2A05aqTZE4V3BV4qDJ4zcA+3Tdj99cXsUVkipcAeb5u
	 Wr9lfQ7wj9IaRgk7qLSuDEQK9NK/Gs/sfh/If8XQUSWmQehn6EAPKeapGRehsub9kt
	 WnDKS5HFz2CQeeEn1WRATntlvrPJg5RS4iy2VTCQZtzAYe3RtAwlnA8P90CKNpHXsR
	 SAjv0hXtVYeRTCIYfeml/NAe/30tYVRdcjiA50ocyPE4Wy76Hunf6X4KtS9oauyITu
	 Cf8EJXuWp9shA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5904C4EC55;
	Tue,  1 Dec 2026 08:12:36 +0000 (UTC)
From: =?utf-8?q?Kry=C5=A1tof_=C4=8Cern=C3=BD_via_B4_Relay?= <devnull+cleverline1mc.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 08:32:29 +0100
Subject: [PATCH v2] dt-bindings: serial: Move rs485.yaml reference to
 serial.yaml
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
Message-Id: <20261201-pl011-rs485-v2-1-35dd1fdf6d97@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAx4DmsC/22Nyw6CMBBFf4XM2ppOBdK48j8Mi0oHGMMrLTYa0
 n+3xa3Lk5x77g6eHJOHa7GDo8CelzmBOhXQDmbuSbBNDEqqGlGhWEeJKJwvdSVqqhAvRnfGWEi
 L1VHH76N2b37sX48ntVtOZGNgvy3uc9wFzN7/ckCBQlrUUuquNKhu/WR4PLfLBE2M8QvtgXaeu
 AAAAA==
X-Change-ID: 20261121-pl011-rs485-6e5113a8faad
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Radu Pirea <radu_nicolae.pirea@upb.ro>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Markus Probst <markus.probst@posteo.de>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Michal Simek <michal.simek@amd.com>, 
 Fugang Duan <fugang.duan@nxp.com>, 
 Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
 Le Ray <erwan.leray@foss.st.com>, Lino Sanfilippo <LinoSanfilippo@gmx.de>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-stm32@st-md-mailman.stormreply.com, 
 Matous Hybl <hyblmatous@gmail.com>, Miroslav Ondra <ondra@faster.cz>, 
 =?utf-8?q?Kry=C5=A1tof_=C4=8Cern=C3=BD?= <cleverline1mc@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796112755; l=7558;
 i=cleverline1mc@gmail.com; s=20261121; h=from:subject:message-id;
 bh=iTqo/8pQDWBBvJUe6G3WuyxVv+MfwUoIsXhpdFBgl6Q=;
 b=Po2R+TDADjVGsmYS4ZHLEjrJt6X5w/+QZphlDRRE6itdrfhsJjLN2LAS2VjSpBDfumCCXGw+w
 tde8oeOodibAZ69r9ZTNbZ+3G2HcEuKwv0Yvdbr+Z2kTARBFFNE1kwz
X-Developer-Key: i=cleverline1mc@gmail.com; a=ed25519;
 pk=2UEUVmQyfsiFZkNS7dkgFg0rUmhbcMIytM6NYhxFt/Y=
X-Endpoint-Received: by B4 Relay for cleverline1mc@gmail.com/20261121 with
 auth_id=1594
X-Original-From: =?utf-8?q?Kry=C5=A1tof_=C4=8Cern=C3=BD?= <cleverline1mc@gmail.com>
Reply-To: cleverline1mc@gmail.com
Content-Transfer-Encoding: 8bit

From: Kryštof Černý <cleverline1mc@gmail.com>

RS-485 support is not specific to a particular UART. The rs485.yaml
properties describe the transceiver attached to the UART and how it is
wired, so a UART binding should not need to opt in to them, whether its
driver supports RS-485 or not.

Reference rs485.yaml from serial.yaml and drop the now redundant
references from the bindings that included it next to serial.yaml.
UART bindings that reference only serial.yaml, such as arm,pl011, now
accept the RS-485 properties; dtbs_check rejected
linux,rs485-enabled-at-boot-time on the PL011 UARTs of a BCM2711 board
used for RS-485.

Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
---
dtbs_check rejects RS-485 properties such as
linux,rs485-enabled-at-boot-time on PL011 UARTs, although the driver
supports RS-485. As Rob suggested on v1, the properties are not specific
to a UART, so reference rs485.yaml from serial.yaml instead of from the
individual bindings. Thanks for the suggestion.

An AI assistant (Claude) helped write the commit message and this
cover letter, following the commit-message, find-fixes and stable-tag
skills from Sasha Levin's agents branch
(git://git.kernel.org/pub/scm/linux/kernel/git/sashal/linux.git agents,
d8d07dd58c62).
---
Changes in v2:
- Reference rs485.yaml from serial.yaml instead of pl011.yaml and drop
  the now redundant references from the other serial bindings (Rob)
- v1 subject was "dt-bindings: serial: pl011: Reference rs485.yaml"
- Drop the Fixes tag
- Link to v1: https://patch.msgid.link/20261121-pl011-rs485-v1-1-0d18008f4a12@gmail.com
---
 Documentation/devicetree/bindings/serial/8250_omap.yaml        | 1 -
 Documentation/devicetree/bindings/serial/atmel,at91-usart.yaml | 1 -
 Documentation/devicetree/bindings/serial/cdns,uart.yaml        | 1 -
 Documentation/devicetree/bindings/serial/fsl-imx-uart.yaml     | 1 -
 Documentation/devicetree/bindings/serial/fsl-lpuart.yaml       | 1 -
 Documentation/devicetree/bindings/serial/maxim,max310x.yaml    | 2 --
 Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml    | 1 -
 Documentation/devicetree/bindings/serial/serial.yaml           | 2 ++
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 -
 Documentation/devicetree/bindings/serial/st,stm32-uart.yaml    | 1 -
 10 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/Documentation/devicetree/bindings/serial/8250_omap.yaml b/Documentation/devicetree/bindings/serial/8250_omap.yaml
index aabacca2b2fa6..b3c1596873349 100644
--- a/Documentation/devicetree/bindings/serial/8250_omap.yaml
+++ b/Documentation/devicetree/bindings/serial/8250_omap.yaml
@@ -11,7 +11,6 @@ maintainers:
 
 allOf:
   - $ref: /schemas/serial/serial.yaml#
-  - $ref: /schemas/serial/rs485.yaml#
 
 properties:
   compatible:
diff --git a/Documentation/devicetree/bindings/serial/atmel,at91-usart.yaml b/Documentation/devicetree/bindings/serial/atmel,at91-usart.yaml
index 375cd50bc5cca..efc9cfc586ae0 100644
--- a/Documentation/devicetree/bindings/serial/atmel,at91-usart.yaml
+++ b/Documentation/devicetree/bindings/serial/atmel,at91-usart.yaml
@@ -127,7 +127,6 @@ allOf:
     else:
       allOf:
         - $ref: /schemas/serial/serial.yaml#
-        - $ref: /schemas/serial/rs485.yaml#
 
 unevaluatedProperties: false
 
diff --git a/Documentation/devicetree/bindings/serial/cdns,uart.yaml b/Documentation/devicetree/bindings/serial/cdns,uart.yaml
index 11292de42c67b..3c90c71fdb26f 100644
--- a/Documentation/devicetree/bindings/serial/cdns,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/cdns,uart.yaml
@@ -60,7 +60,6 @@ required:
 
 allOf:
   - $ref: serial.yaml#
-  - $ref: rs485.yaml#
   - if:
       properties:
         compatible:
diff --git a/Documentation/devicetree/bindings/serial/fsl-imx-uart.yaml b/Documentation/devicetree/bindings/serial/fsl-imx-uart.yaml
index 9c6dc16f88a6f..3d66fd55f645a 100644
--- a/Documentation/devicetree/bindings/serial/fsl-imx-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/fsl-imx-uart.yaml
@@ -112,7 +112,6 @@ required:
 
 allOf:
   - $ref: serial.yaml#
-  - $ref: rs485.yaml#
 
   - if:
       properties:
diff --git a/Documentation/devicetree/bindings/serial/fsl-lpuart.yaml b/Documentation/devicetree/bindings/serial/fsl-lpuart.yaml
index c42261b5a80a8..6e1cd91ddd015 100644
--- a/Documentation/devicetree/bindings/serial/fsl-lpuart.yaml
+++ b/Documentation/devicetree/bindings/serial/fsl-lpuart.yaml
@@ -10,7 +10,6 @@ maintainers:
   - Fugang Duan <fugang.duan@nxp.com>
 
 allOf:
-  - $ref: rs485.yaml#
   - $ref: serial.yaml#
 
 properties:
diff --git a/Documentation/devicetree/bindings/serial/maxim,max310x.yaml b/Documentation/devicetree/bindings/serial/maxim,max310x.yaml
index e598dda4d13f5..efa7127c6e73b 100644
--- a/Documentation/devicetree/bindings/serial/maxim,max310x.yaml
+++ b/Documentation/devicetree/bindings/serial/maxim,max310x.yaml
@@ -67,7 +67,6 @@ allOf:
     then:
       allOf:
         - $ref: /schemas/serial/serial.yaml#
-        - $ref: /schemas/serial/rs485.yaml#
 
   - if:
       properties:
@@ -88,7 +87,6 @@ allOf:
           description: A single UART channel of the chip.
           allOf:
             - $ref: /schemas/serial/serial.yaml#
-            - $ref: /schemas/serial/rs485.yaml#
           properties:
             reg:
               description: UART channel number on the chip.
diff --git a/Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml b/Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml
index ab39b95dae402..880f7adefd1aa 100644
--- a/Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml
+++ b/Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml
@@ -82,7 +82,6 @@ required:
 allOf:
   - $ref: /schemas/spi/spi-peripheral-props.yaml#
   - $ref: /schemas/serial/serial.yaml#
-  - $ref: /schemas/serial/rs485.yaml#
 
 oneOf:
   - required:
diff --git a/Documentation/devicetree/bindings/serial/serial.yaml b/Documentation/devicetree/bindings/serial/serial.yaml
index 96eb1de8771e9..ca62b3a606ed3 100644
--- a/Documentation/devicetree/bindings/serial/serial.yaml
+++ b/Documentation/devicetree/bindings/serial/serial.yaml
@@ -19,6 +19,8 @@ description:
   where N is the port number (non-negative decimal integer) as printed on the
   label next to the physical port.
 
+$ref: rs485.yaml#
+
 properties:
   $nodename:
     pattern: "^serial(@.*)?$"
diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba8..f669262f81521 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -11,7 +11,6 @@ maintainers:
 
 allOf:
   - $ref: serial.yaml#
-  - $ref: rs485.yaml#
 
   - if:
       properties:
diff --git a/Documentation/devicetree/bindings/serial/st,stm32-uart.yaml b/Documentation/devicetree/bindings/serial/st,stm32-uart.yaml
index 2ed526139269c..6f5598d139c77 100644
--- a/Documentation/devicetree/bindings/serial/st,stm32-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/st,stm32-uart.yaml
@@ -78,7 +78,6 @@ properties:
     maxItems: 2
 
 allOf:
-  - $ref: rs485.yaml#
   - $ref: serial.yaml#
   - if:
       required:

---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20261121-pl011-rs485-6e5113a8faad

Best regards,
--  
Kryštof Černý <cleverline1mc@gmail.com>


