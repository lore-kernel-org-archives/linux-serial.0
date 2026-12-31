Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761277;
	b=LDYUKadM4G4dzbnXa+GaR4f3zlfmAYThUl9FQc9gvWrHJTFS4OsFYbaiqUfF1bjt5KK4
	 Vr/vuUUjKn/OZmgyfZClsMZRKn8/3mOLgMzBMSwqy/L22jc/hEFUOUEEdXWDmm/sliCDi
	 yThwJzZHsKdoaUU63ljQjpd26qvKhE5jiMi3CMyjp+bz9HrnA1X6ooFE5feVqi33arSz9
	 PtVJ3LhCFnbfeAdsTtuQ9n4cx5EzU+ne67nGPolP/QV7H7q/hrNzpK3ZdY3JwmcsIU2b2
	 dxIt7IW/yZNTP7s30jh0xGEO+7bW1wFU1fq/tEsFHBCfGE3onBYx0Q3CnjogR27H5sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761277;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qBasr5x3uyhB77lZoEK5+xL2V7ofINpOyARUs8PJsYk=;
	b=Gt8R/HDmH0ycv/3Bh3QMoedCTDI6DRPgOcO0+sRsX+0BC/lQmINpRW+FtxjAEhZaABH1
	 fOSWtVCUKqg5dzFzqYMsA2c+yrnThBYJ3oLFrNqib3UvrFlqr1VkFRXGYTwP6tXYHCmqB
	 nqps95xlpScK5UwnKKOPaUF3/0xrts+Ol6RpzSr6b7iNvRArc/ToJDhiBh8TkcM8iv9Dx
	 /cD51DDiRSr8aaVO7cyz9EWEySOPfYwzJjP9Bh69L6YjxJWskjXjpqHG0ZvSCxrx+ROoa
	 ku6QQv/z8H5E4JQS2hv2iNVEsCCmd2cgXovF2MdpqoRJF83Ehj0yRnhNiS0Z0OB0/GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D09B606A6BD;
	Thu, 31 Dec 2026 23:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D09B606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id E0C3F20228;
	Thu, 31 Dec 2026 23:54:33 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-serial@vger.kernel.org
Subject: [PATCH 3/7] dt-bindings: serial: mediatek: Add MT6877 UART
Date: Fri,  1 Jan 2027 01:54:21 +0200
Message-ID: <20261231-mt6877-initial-v1-3-f92ca163cf21@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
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

Document the MT6877 UART with the MT6577 fallback so the existing 8250
driver can handle its baud rate generator and register layout.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
index 25d093ae8eaa..e2b753a63cd6 100644
--- a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
@@ -35,6 +35,7 @@ properties:
               - mediatek,mt6795-uart
               - mediatek,mt6797-uart
               - mediatek,mt6833-uart
+              - mediatek,mt6877-uart
               - mediatek,mt6893-uart
               - mediatek,mt6895-uart
               - mediatek,mt7622-uart
