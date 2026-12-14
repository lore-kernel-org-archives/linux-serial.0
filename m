Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797224760;
	b=YJXywPxGLejjZe9ryWcYQzqbb1wH/Px4Cz8RfKKoxEkMdgEOX60DKo41iQDHTLsB8bTU
	 eQzOH9n3pANUfqDz2W7aO1Ja/7H6vyFZEkilnZDj3SxwYpKmpRQop1iF+WgJxY1g7SrUJ
	 41iz89LDbbj2Nf02ubjNQSWR/gPxT3RJxpd6cv+1DagUQ5vtuyZFwLjXduspvRdXEJm91
	 3elZBvGY0G3DkAIsQ+xaMBpSy3W8kCzOyx2RudKogy1KtIs4JbCUGmNfljM/0AECqcz+k
	 b1Lf2KRrwQkRgOrPCt82yW9Te2Vk4/tCQs4DKYX35qMrk7kniAptgyWJXrr8AAoUp0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224760;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YqfpwDv3huZwBFSt9yEfTrLSXVrTSUBDyUWIdBGl0Xk=;
	b=U6FzjOCA/2BaQrwWTQVWkmgQFZKFavZkj8bqYcxhhpRuN+dlLXSco8SIlDQxGoxUStk8
	 kKOnLpkK+TIT/ARlauOgS/CvaDzeDrxlI0LfsyTFT/m4vRWPrV73b++cKn5wkU/dYx1xA
	 wB6dtFt72IwDAIXx2wvFcjmGNddLdm8GgnZTlHCyAZpGBh+DcO8h/ZUR5M5k8at80pS+3
	 IP1b+4/1e5lDK7hYjvqZnHzcx5V669934sqZB62X//zbSC0RwXI61RWc26LK97NENkF+L
	 u5l7ON46oepzJUYPtQk61yb+WNhq65L4GHobe6+N8jR6byFG7pzFuchND7liAmHrWVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqspWwTl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E46B606A330;
	Mon, 14 Dec 2026 05:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqspWwTl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224760;
	b=BJNe44NtdcgZVntVaKGJmr2VyF1eNQI7JYicWpFi69mIEK/llhSFg8XCHwGf+I1kVXTJ
	 RTmi2+qxO+QUEVOo0sq3xGZ4SauMu/0xdg54l3t7qAWXmr9PcY3eiLGxv4xBW7hD/0xO9
	 LJ57JkuEOCOucbplvGSNwLonZXeQ3kaOYlCcuCtVphVL/fNMPqAepJMKabpDZs9pKvf2a
	 QjvQdIDEIm4CrGJdOyb0j7rfM6B/UFLqosDIWU4hUn5gaiGK7X8xdNDsk41f910s0/oN6
	 PXdmX+JT9TE1Qp3sYx9cfw8u6JPd2mkotYE5GhGYplWRX5jJeFrM2wG+4NEFxpoJJxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224760;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YqfpwDv3huZwBFSt9yEfTrLSXVrTSUBDyUWIdBGl0Xk=;
	b=OF8DlBf6jgu/i/kJ3SbJjHSiDodas/JTU3uCMJJPWdsRmj/iqb7ozZC7aepNcLgFPO2f
	 K2/787ZOPLYpM6+QluEZ6HhgL/ngkqSdIF345FqRlM18eVuDQI1/xo+ivR5uCwJNXt8qA
	 Hl4FIt2GeCYV3bJUC4Gb0lTr+EzfUpccko50c22FXis+S4+Rqqr/30RhrDj0LPv1Xokq2
	 H7S57Gskk9MFNual7bPWHrW2AEff6e1qBtXRaDJgt19fMlvfjP/XStjNmVfIKHJYCk/RE
	 DW0X8Qwa7z+f5dh3vO17nB+wS+rxb6YE6mZYcad1SThiKu93n+zbfGtWoSuhzJFO1FA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE4701F01565;
	Mon, 14 Dec 2026 05:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224760;
	bh=YqfpwDv3huZwBFSt9yEfTrLSXVrTSUBDyUWIdBGl0Xk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kqspWwTl+PSkTnI5hPqQeY+DZORUUEiDSDtbFfwgRCw+HboDupX2Cs0SaUD8oQeUA
	 gCj/ySrvcE5CUPgsTRea6zw3D6kKM4uSUfhXvyjBqOA5Cfj2W3c5XYrL85VM3AyiRM
	 s/sQvWwv/yTEyDCsc5MsqIooIkg0vTguePJmODoXb+Cyuo2+oEJB1lx1yq0SFezGQW
	 61etlgJcywwWf9/syeiDoEfXRBvcVkSnFb4QcBl/6ZhTBup6ObVFzV6EuOchLH1Ys3
	 CqiHaff8aJULfL0dE6CpQtJJ6c8VrnqpNiNxTjvYmsCdXztB2lG19McnzEDDQRisu5
	 lgNL9QS2iOEtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 54C0E5393E;
	Mon, 14 Dec 2026 05:05:58 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:05:56 +0300
Subject: [PATCH v11 01/10] dt-bindings: vendor-prefixes: Add Securifi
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
Message-Id: <20261214-b4-cs75xx-v11-1-982af5114756@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224756; l=950;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=jw6q4OM2XfJS8C205cHhttrp6TraYJZK3GAqBQ2u+1Y=;
 b=3Yg6AGWvA7mzm92MRdiNGUwD61lzafi/hVMubz5UuokWU3pSvjnqI0mdtLfBQnwXqdbal85Ae
 +t8wRLQlNWDBA39HLvA7+BGGfTfaCzjsFgcTjyt822pjpRBkh5BNDoY
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Securifi Ltd. makes the Almond series of touchscreen Wi-Fi routers.
Add a vendor prefix for it.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..f1f764ddb741 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1499,6 +1499,8 @@ patternProperties:
     description: SDMC Technology Co., Ltd
   "^seagate,.*":
     description: Seagate Technology PLC
+  "^securifi,.*":
+    description: Securifi Ltd.
   "^seeed,.*":
     description: Seeed Technology Co., Ltd
   "^seirobotics,.*":

-- 
2.53.0


