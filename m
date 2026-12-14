Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797224761;
	b=FDhqMkBb06D0hfENpEbX58DelO5lZtw+x5NBQ0WS2tc0ynMRoGWGoRlkuDQeP92EqBXw
	 eCvjV00qhwkZBzJgt/NBkBbYjfQPQbbNd8H5vfPnC0K1kqt/0y85oA1K1QOjgs0neP3ZI
	 1cR7VDyz6jbgHLmHsfJUZLFjTiQnJkVuCkKwZtHvoJfvuCjKXdO/ngXP3tXUaOTYOCgZN
	 L96GOnem9EwJfRbCRyzW12V+RjtiEvJab/QGkCL+qrD+NYpoJCyBBH3gpgHQ2qEjSJY3i
	 Maxn3pmn5kgJdcougRPukum1Y4cgjyUBjXi7PdLLbOqn2/3IA06QqcOP7Mzwx2uFpbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224761;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G6WRE6DO8KiJxHfgozDxmuUXLMrnruT73pmOnWOIHAM=;
	b=gprgx+x9dMEaAPDUbGAVd5qBtecuSJFJv9+GgaQAVie/oE8O1yxi6ms57dNDLwDIQSzZ
	 vAD4kUjhxCYSXVkz7Kx/BgUsG9PjRaiLbnIGPpxtriCGPit22QSrgHjFFMyI0mokivg3M
	 U7bQG0+FAhtA73QTULaOTi7/max96LQB5g6Dpxw2WbmlfoblzOaaNuUAbXwDs2qwNENNr
	 BDcOdd7tmzsoIps7rEgdnGRwdJTBDqYKejeXHEoT0imJL4QP/bUxiU7O7RuZF0FPAbXk7
	 TDOQvFrtcrQ4MRisVMZqxb0wluZ1IS3HitReXH4Kf0cgv8g6soYTtTrROn+MU/BsC5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzsWxQgP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFEC606A33F;
	Mon, 14 Dec 2026 05:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzsWxQgP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224760;
	b=DFSZq8OlPHhy+9sgfu2DqJzp4T4h10b6uGJhCKrWXi1k+DKekZPDdmGcw5eXx5kFYE3r
	 oCV8Iq+1pWXoXafGZDNMwVfpemCXU0SqrlF9kipgMREvw18iuWSutHPcOMoL8UkGZgfx0
	 b9jU+VxuIes2sMrXpaK5bhNI/oy7CUGlw72jUw1Gw9Q08Qu0gumdFA+uIgJWaAZMPk8Uj
	 dZytFYvtOBPWMb8Wkpm9bCwQwjcxBv/O402sGg1dQl5jPtI0Ba+DCEljs3jpwzh5l1OXx
	 Z2ZqVUDdwJ0fVXZvDC+ra5ZHgzfbopJNSISKLZXEz+JZ0coGZJCQ+YpX3MvnpEUGtMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224760;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G6WRE6DO8KiJxHfgozDxmuUXLMrnruT73pmOnWOIHAM=;
	b=HuIln9bI6wSOntJewTKCnqrs4cnlpmpGj0G+kOgemfiYOQnD2J8EIlMsPjRr6dexuffp
	 M5P0Y6Nvw2/cP3iALulbNp3CKS2JYHMFUqHiqdsrCanhv3yO7YHW3uHkRTMArcG5Et5Oc
	 gRd2timl5fyYguFtCjGYPQpbetLmvO8nVo8bGWORSDTdaEPOerggw003xd3yUOnc1HeRa
	 ktQxkus+I7/pBMG96XZy3LWYb6IZ8l6ghBnYhXspddLeF6e8bt7gDEQlao9P56oqAVFyR
	 OmeVk2vZfZZNRdOhmQRt9nW3bn+tH+IdhI85oBIfD2A3y5MuDuB5Xsw4OsMJdynGINA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D73F1F01566;
	Mon, 14 Dec 2026 05:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224760;
	bh=G6WRE6DO8KiJxHfgozDxmuUXLMrnruT73pmOnWOIHAM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OzsWxQgPsxWf0J/QoeEFA1CNltJtQuyi4+VMgJ79K7ZoiwK+8WAGDyL8hoSPHnorK
	 lTmM//+CMe56RTSiTtPIjw0BJQPiaXyRn1f71P9d1Zpc4zrcIeOThMeoKTfh757kzx
	 TYIYS9U8SPqc95ZxaTWsyCXFBDcgOYYWWi5SRBUAxYjyW2wJwOvbIq/fYnXz27xZjr
	 qsQlubIPGDw3xnSDwDlEvCVTUo5+53EpWPZu+TlUOQcVSiJkIAlxaVCs3qoXh6IPGJ
	 UcP1FRJT7WVIhx1tr7KiwagZN3gEzREGCdL7IUANJgLxOtyfwiJXTq9Z5SBFWJfLSX
	 qo3KTIsg84uxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B652753950;
	Mon, 14 Dec 2026 05:05:58 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:05:58 +0300
Subject: [PATCH v11 03/10] dt-bindings: arm: cpus: Add Cortina Systems
 CS7542 enable method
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
Message-Id: <20261214-b4-cs75xx-v11-3-982af5114756@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224756; l=1322;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=wgWvkQO5lEN3NJUMj+Fhq1wKxF+fT7zc5Wvl20P8fEg=;
 b=2/WKJwIx65Q1WmftcPBPPJr/pK5rKAoUEfcISOTdPEiyknyLX6F8f0gY8AvlXQMqoBptMYpCV
 kw2gw9GstAABOYobvm9bo8iJ+BeAkZ6IqHwMm8CCbtyneB8+vR3yELH
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

On the CS7542 the bootloader parks the secondary Cortex-A9 core in a WFI
loop that polls a global software register and jumps to the address
found there. Add the "cortina,cs7542-smp" enable method for it and,
as with the other release-address based methods, require cpu-release-addr
to point at that register.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd..7a394c500d6e 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -269,6 +269,7 @@ properties:
           - brcm,bcm63138
           - brcm,bcm-nsp-smp
           - brcm,brahma-b15
+          - cortina,cs7542-smp
           - marvell,armada-375-smp
           - marvell,armada-380-smp
           - marvell,armada-390-smp
@@ -484,6 +485,7 @@ allOf:
         enable-method:
           enum:
             - spin-table
+            - cortina,cs7542-smp
             - renesas,r9a06g032-smp
       required:
         - enable-method

-- 
2.53.0


