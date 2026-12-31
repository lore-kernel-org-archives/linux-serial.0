Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761199;
	b=5tPKg2brtGdCIrUUBq+Uhs9zudxvrvqp9ng/qzfQMMI7UPxHuKX34TqvGrTiahl7sXjd
	 L6nsPJtDoaHTdU1J+QEn5WFWxip77EROSa4No7yLmcwmco6HNP6VtfLTfR68S+zRFbsUP
	 9Px6SG5MJx3ky+C58WUEdtLKVWJhupxT2Hj5Ghbjzb7RbkyzAxiY4HgIj1QzrfTCaKgBb
	 E6nF0lCVhG2rXIgJGDQkUKmc8RCqVrdhh91S/FDBHZgn1s/E7fUsY/DRYQ4OHcj+UOEme
	 2m1MwOmJzamoq1ehCAdxBldCQtKMaDf64e6WAxB8lm31ecTaPINb28elNsoHudMEqcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761199;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4xsZWaej/eQUvYWCXBHL+FDsudvXkzucM595IZ40Cn4=;
	b=masO4/CsL4zBhXNvhG0POOgWHfwBsFwlCJoo3RwLz0NgSN2UpKS6snJvwk/g3wnDzjDd
	 TS1sBH+rW5oo6xUm2S+EN1/F1EQ/Ye5UzXugkMmFrHV7Be8RDvNpFNQOWm56zPveMXRtx
	 fiLxmvPToAEKsquBasP4RdhR6raTlzdCJAAW5sh6S7UaL+aiu0fugVOxVS3bWqW5ctMKE
	 RizNfTFeILTyyWmatM8QOx1yNAWOceQlsYl/OEqS4lWyIJllgk4y2JMqP+wwMMOfHfLFj
	 1TveJ6epMJoVt/4+rMzflQWZIGCAi8AHct6Af2TzfJATTHz7mop1YcZ4JL2mcik23vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FFB606A695;
	Thu, 31 Dec 2026 23:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8FFB606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 4060120227;
	Thu, 31 Dec 2026 23:53:17 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Arseniy Velikanov <me@adomerle.pw>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-serial@vger.kernel.org
Subject: [PATCH 2/8] dt-bindings: serial: mediatek: Add MT6789 UART
Date: Fri,  1 Jan 2027 01:53:02 +0200
Message-ID: <20261231-mt6789-initial-v1-2-285a59087049@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
References: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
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

Document the MT6789 UART with the MT6577 fallback so the existing 8250
driver can handle its baud rate generator and register layout.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
index 25d093ae8eaa..ee7f0dab4333 100644
--- a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
@@ -32,6 +32,7 @@ properties:
               - mediatek,mt6755-uart
               - mediatek,mt6765-uart
               - mediatek,mt6779-uart
+              - mediatek,mt6789-uart
               - mediatek,mt6795-uart
               - mediatek,mt6797-uart
               - mediatek,mt6833-uart
