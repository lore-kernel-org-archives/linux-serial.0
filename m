Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845905;
	b=IyWYTGmjbqNlwJSlAdq6mFJWbxlYMpAe/iBHl2gS7g0h62AGOH2MnM7ESHgEoksAUxXU
	 aUyKiA0lmzPruDXFTuO8IV9EbwONYLhKyiMI5Bl/BurCrmQMNC0mwZkMqJYDqtk1e6JCA
	 ZFvPPdZ5G6Xj7AfLQjrzhkFyWoX2S5FWqco+RexORdcqOsm3F8On3hXJapFzdimx0y2Qu
	 05YrLhPVSFonxV58vzva8eU/MPr/j8Wq/dqVU025wh7hc4VpMwtxrC6VyOESIySyCGZPY
	 Ik8ax3cYL4xspQmWQOvEwPohaWo9H4xxOB05/o5ZRNL38yOMzlOZzKe2wIhpR8XT32w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845905;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pLkcyr/0qdDNBoy1yeE57Fvojcam3TCCH2y6clMB/KM=;
	b=uXyK40YWvhWm3j19bOecvQHyEfsWUMSgIV20cHdVKmbC8eSrRgZAW1gsPleNMrqnWOUp
	 zwAWSvUpk2nAq7eYyOe4FIeO3sQ0sTJjRKLYHIs/qsO/0JNcARDpolzGZq0oSvavyn1JZ
	 3VL4aft9C93a+gENIcwr6Kql0rHqEHpf5nH5fXK60ETt1xmCC0hEBwTCLGs48EPwVEdhw
	 G9zQMnVzZbEXclVjNPg63b61r73bs0i0qRpuN2zJ2/9XKn7PMDqoDxxzv3Zv4dlBRRYVh
	 mFkSQkSvAxbkbJ7z2G+G4l5o/q51Vf4Q3nJJpiBJvUZVhrGoREZezsKofloFSOd1RUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5n7OkoT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFB3606A31A;
	Mon, 21 Dec 2026 09:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5n7OkoT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797845904;
	b=q1w5oqN8Xm7pTky3x9HpVMgRS+afzFM7MLwP7e6T7BACe9tmU2GIftj6sXANEpvIl104
	 TqLAM69mU/tLqUp1OjwcmuJGwiKBqYbnieu0SFSAAzMzhuZxPSk5wNxnY3hGrnjnJ2cw8
	 nPI1RcInxeJRzLkqha46+186kDYcWxklQAwoPdOY5atksHa7unjV9R1/OFHOaqTHOiOPw
	 iJD9jv1xXulTp+47mGzvthQ5uBYBvfjdiHWfl0gWJ6g2raDTUbuzS69c3jHvov6TifVEv
	 N1QR6SNXBshR/S/xEbpAVrNLDaO7N3biNGshSrq81ph2yXj36N/5sQmRX5fnat4MQvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797845904;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pLkcyr/0qdDNBoy1yeE57Fvojcam3TCCH2y6clMB/KM=;
	b=X3j+scCxZ3WaFrUSYqL8Wpb25UJ+isfiC87/LA31ulgIxqVIxbUrnoORUOREvQRzHIeR
	 f3lYR32OQkNnZa2rjp6TQenU1Cbvv2dnhdBBDfUdWorpxdLShGBNWVb1ncynkiX590HY4
	 4psFKU3Icn0Im8jqRVaClnsmxE1SQ0pbz5qLIgKhL780MZxM5HHclQjU9O9nS2Md7QLEd
	 3tAA5Unj5yLt84scOUqAv7ydgMi0ygzZEYMyZeBWAJr5MjsXltvOnVf2/H6ipwctVvtKx
	 MdkP9isZ/bKIWKQ7vpmdqSjS8LsQgzfLtWTf/ZDpFuBZHIceqqXTFzRLFC+A+K5oPAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 519A21F000D9;
	Mon, 21 Dec 2026 09:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845904;
	bh=pLkcyr/0qdDNBoy1yeE57Fvojcam3TCCH2y6clMB/KM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=V5n7OkoTIpdKEoH2q4HDz93vw/iE5j6jmXp++nvksdPrHShiowEfnP/KUNwyhkUy1
	 f7Yv3Cn3R5AWh3D6uiX2TlkgzGhCcbqgLlarCEo6ZrapnPIYRs2MHnOIn74+rhd1eX
	 Ogm+zshR1olcAkrYStXO9tG0ZBclKxDIKw41O+R8D5klxSPpOE+VyKHs+k25JqPBLY
	 2NCXDcTqucdv9afcWT0UaE05K2mELcUQVFfotrU2lJEIzHPIm0dGYMruGqDbtxaavd
	 yFY355xKDYwG/a6LGbfIsF/4AtFkwmQI4mszY+x8jFPmRLn36wfHw2gEPWSvj8RIsI
	 3XKpsnD/z9v3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A38FE56148;
	Mon, 21 Dec 2026 09:38:23 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 09:38:20 +0000
Subject: [PATCH] dt-bindings: serial: amlogic,meson-uart: Add Amlogic SC2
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
Message-Id: <20261221-sc2-uart-v1-1-8e735643e1c2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAIvzKGsC/yWMQQ7CMAwEv1L5jCViCCC+gjg4rtuGQ0BxiipV/
 TsJPc5qdlYwzVEN7t0KWb/R4jtVcIcOZOI0Ksa+MtCRLo7IoQnhzLmg7083z15ESKDqn6xDXP6
 px3Nnm8NLpbR/MwKbYsicZGpTK4UzJl0K7nl3hW37AZ7+qKKTAAAA
X-Change-ID: 20261221-sc2-uart-5d385a5ccc2c
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797845902; l=1794;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=huqfURNs+2fqXcKXBNHOA/X13vwoYqZvcCPoDF7OoH8=;
 b=XL971UlDl9NvMYmecj0Yx0hRueo89Fpv+PUgAfuZVzOR3JuwWI79ftMbn8x5wjV1RKwbhXkd0
 0oUC0WcN8woAe7z78LanacL1rtEavrR2dG8iS6g8ZawVt/OOfa4453i
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

The Amlogic SC2 (S905X4) UART supports the same divide-by-two mode
for the crystal clock as S4. Use amlogic,meson-s4-uart as the fallback
so the existing driver can select this mode for baud rate generation.

Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/amlogic/uart/meson_uart.c#349
Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
same peripheral register map for most blocks. Mainline has no SC2
support yet; this is part of a set of small series adding it, ending
with the SC2 SoC and Jio JMSC200A board device trees.

Testing: Built on next-20261217 with the combined SC2 series.
The revised device tree has not yet been booted on the board.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.
---
 Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml b/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml
index a2702319685d..037d73e38c29 100644
--- a/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml
@@ -60,6 +60,7 @@ properties:
               - amlogic,s6-uart
               - amlogic,s7-uart
               - amlogic,s7d-uart
+              - amlogic,sc2-uart
               - amlogic,t7-uart
           - const: amlogic,meson-s4-uart
 

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261221-sc2-uart-5d385a5ccc2c

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


