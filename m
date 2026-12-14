Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797224761;
	b=lf+FyDMFVM7d9dZ6QJcRfTukbUG5k62m+QlbOSdU32c/BCKD/+6YmYmRalTREPLz9CxX
	 zoDHfbinL1AmtwBlLCw2uC4ejDI2AGwWlwgrGNb9ZeX7w+nmDEW6gifbBKM//pJ8hzOtk
	 MgYEVGEu+VySg6LQMfQgW4xTid7U4oT9x3ILYmYDsDHkPfqHMq2iE0zfOxlz96kZj1aWu
	 E56NAbctHinFawWIGlkfUtLaDaVN4i9E9eTtBWY1Eiy9Ks1PR6/BPOEnQ8XGRDPn+cHbQ
	 cpMAL+WJ2NGNvZFw/kDCiyjMz5IzDtNMEHURTU8kvJKbzi+2/V9IJJQc8bJrrxTRZlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224761;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jyKnuesEkb0nw0stsM81XRPG7ulZYWVBEpm95EAW/8U=;
	b=m95ezZBi/qvZpO/axEOjlU043ORhpcElMynyT9BlqHZia2YjDuqEb7la8t/Bv/izfbck
	 FdwgyiszcQG2H0yGlaizdnhp4H7cNz1RAgpbmDGqZiRf5YgGJMOPU9rdnyQR6OcBH711x
	 RpPU4yl4Au+5c9ykE0KsOGldMvwOwaoVHWxB4mYqBJk+reh0548BLINWPafPADiij8wmn
	 e/ht3bEW7dKyly35C7CjIVgJzPqNhc/cBNvBk8x5AFti10btfyEbWPvNJS00/Xrj86ywa
	 QvyGZRIePHIlllLNJ/6laD00dMV76DqWsfonmSfm2J08B978T81o00J1DyMD8afv5Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB1qz5J8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CA4606A68B;
	Mon, 14 Dec 2026 05:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB1qz5J8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224761;
	b=3gnssNj9uNgcG9mEliD56Cu9d2f6CvBUojQ/mywqMHU7CkkJ7a5j8VxE/0QzxvoETBKG
	 1AsBfsYqFujgM8KulfnuD7Qj7M7InN5rRB0cs/1hA4jrDUSPEu8mGrdKGqn6D4r1dNx8r
	 LVWkSdbhwxNstcbu2agr/TOXpxF8RQAHvi2TQM2BZbzAl5638BNl9tD0dZ/gGsvxShCI2
	 JNe5tiL8MneXpFreExNnOYqLRO4pv0WCwVlF9CUsN5JYtmEvPD9zt+SFfdStNjyPYxytq
	 B7rWsJZvauA4lQjt3KbthmTyHuFk3tjHlZS+2mKkXcu51Y1kUAOHsi9V/GU3WhDhCyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jyKnuesEkb0nw0stsM81XRPG7ulZYWVBEpm95EAW/8U=;
	b=qumIi1Zedg5K0ZxdwOXr/0iBwbdoElnafL4Z45hBFfGj1ky6YOWDXU99Q/taU6YvBMjE
	 1Bgdhfd9QIPxtXDPgodVuucdLY5a/2i2jABRR8Q1lk6TBq7CxTjTjhUC2ewfnFmNj6wrh
	 dTpLQvOuPG6YdDNJCRP/woe2EN6fyLVs1DepXg7aYOQc9rvmUYLUJTX5TM2OC7r4iG/V5
	 /1iidZsfH6OUrzSdz5lvL7XUv8Jy78yZpycHwGqiBTn0q2NNZi317E1xA+PgTZcOfkaCP
	 W9WiaR/KoU1hdylYEznAv7GuC8jnAEGjL1Yn+bQuCzsTq8dZXDzsHidSdVlghjUn+4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F9791F00936;
	Mon, 14 Dec 2026 05:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224761;
	bh=jyKnuesEkb0nw0stsM81XRPG7ulZYWVBEpm95EAW/8U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nB1qz5J8kIttkpMwswRIIn9145ZmkJLJ6mz8tDmG0qBpEljujhCiEyOOe+ULVBZNU
	 tkfipnt5sRx5MhUbAxcyTLoQu1hxJ+CrHbPXIMd7PmkTDmkEEe27/NeVROPJnOYM+3
	 WAc0strMhz0W82cyvrM40jFGEjUlxmLhs1qD5YHS5OvUw6A8EyHeqDNoCUVquqbZ8q
	 BsrX8Qz3O/n6iPtAgf8CFMfQWkl2ZEOmzrwEUjf7PZUVT237Tkrrmfl4Z6ktMiLpzT
	 PIU5Cdk49pvVN91q8tjcbGiTFs26GJpyIW1i/ZYuhmf2LRfj94dnCwXoAtg04ubTgF
	 e5/XzSBpAPqew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 836C75394D;
	Mon, 14 Dec 2026 05:05:58 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:05:57 +0300
Subject: [PATCH v11 02/10] dt-bindings: arm: Add Cortina Systems CS7542 and
 Securifi Almond+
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
Message-Id: <20261214-b4-cs75xx-v11-2-982af5114756@gmail.com>
References: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
In-Reply-To: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Drew Fustini <fustini@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Jason Li <jason.li@cortina-access.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 soc@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224756; l=1652;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=RFdYRqz4INbswFi1IKEmEhlQlIRhWtiFVfBysnoFQ8Y=;
 b=SoptHH8o8cn2+DmWaz8A4ge8FrYVwXziqyqXYFgQubeb7X2isvPELpUqwfA1yXGT/I7Uyt8JX
 l/SFfiGMQyKC9OJ6cHDTqkg5TSiLvyrKW96L1lD6xRZEUcWyvpKClQB
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Add the top-level binding for boards built around the Cortina Systems
CS7542 ("Goldengate G2") network processor, a dual Cortex-A9 SoC, and
the first such board, the Securifi Almond+ touchscreen router.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/devicetree/bindings/arm/cortina.yaml | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)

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

-- 
2.53.0


