Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760776;
	b=Dl+phRu17d4G9D+y2xGL9BA21YrNVwlQxLi/97Sc7zqzsvLnu1SzeuqN5k17sxyvjfrn
	 2N6cjBjXQk5D7Bk3f9y+s1Qn5pnyHmLGe4lveDt0xnc/fcrXt5Um5xkohjEUnsaSscDog
	 bBMHpEiuDCnPsGVqZJ9CX6Dr4cQLLdnJZPe/3xCJHUy5XknEMMX5gCv+cBYhxvaoGPicv
	 Gu0GtlbDaG/H20yHHzI2Pigc+eOxyos+o5YGKx1zqyeR++nF9YWOrptr/iuhgGHoij8q8
	 jCuxr/LbTTLfZcKjpcoenHgXW/Oyh3BDjvrTaNheRcsrKcZ1Za1m6NJphMdPKQw6rxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760776;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z1e0npD0sEd6QhvinuNao65VUDwGNq9sosfaYOFtNRU=;
	b=Yh8WCqBvF1hw5mK5x1QY+IYUHH4aNIfilGhnP3AhKIs2DHDHuROTX2N5nzxYjgF8Oj52
	 UasVl0vvLT7jjKImtzYBved+TpJIW7iyQQJOXbxPR8BQBcVQkcmkn0hMvGG5+e9+gEFRp
	 1xXTFyK+AxbKsJ5Kf98MJi+pfl5Zd3u3Rb3ri1obdU6RhN75uL1CGYaiBy1gzCsBRyHSU
	 G2sd6wPLXSyHm/+fCHpp4p8kQRdlbYeJ0zYhGUxk76WtdxL6fIDj1hhIbRqYx2QDMXcRP
	 4T0Rss0mprG3Hv9RPMxeI0DtuwbZ5PNQr9ySMA4t9a3emj3f+P2tOPBFxStIHOEBFyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18544606A6A6;
	Thu, 31 Dec 2026 23:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18544606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 6E75720224;
	Thu, 31 Dec 2026 23:46:12 +0000 (UTC)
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
Subject: [PATCH 05/10] dt-bindings: serial: mediatek: Add MT6763 UART
Date: Fri,  1 Jan 2027 01:45:57 +0200
Message-ID: <20261231-mt6763-initial-v1-5-5511d03af302@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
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

Document the MT6763 UART with the MT6577 fallback so the existing 8250
driver can handle its baud rate generator and register layout.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
index 25d093ae8eaa..78fdd736f22a 100644
--- a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
@@ -30,6 +30,7 @@ properties:
               - mediatek,mt6582-uart
               - mediatek,mt6589-uart
               - mediatek,mt6755-uart
+              - mediatek,mt6763-uart
               - mediatek,mt6765-uart
               - mediatek,mt6779-uart
               - mediatek,mt6795-uart
