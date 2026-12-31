Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761359;
	b=Beb1NXrWwdYTGElZVzUh+HBR/N+AHiV/XyJvhkPqt0gZrNCoo8P7ITNPYmHDmD8AT5rw
	 W1LWKB+b3qcj6ruFW4brQLMXjWfqjvCrZdB9GJneOmzE8xqJenfo/ptQkZWutm4bkWPw9
	 n2gGae1iN1fdf5QB5KNbzTnGD+sCHfu5P9qv/KHIi3SusK2WnclQBRalH26vD3QyflXn9
	 +ZuCqBvtyalmA0yaqVVdookgoJZl0NcST38qKvzu+0jYd50luJNyTPaVTNIqJdydfjHFD
	 mE8SZ33F20bh1/c1BAY90Y7q/ZyumCF4ptlFOvi8h/T+egXU/PWWNCfKbj9n6et+q6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761359;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tba4c+oFi1d26vo8OeA9RAcYaIuiDjRGDV+Q1ZXik7g=;
	b=tf4hwRFDMkIHSWG+KvkbQVFyrhfZ4Hj7+EPM17w8tIvVbtHpjrneCUqA1dovF4LMhqzg
	 ftDrYz3bmggNpIiEtmLNobGtI1j8ZKhojS0izUjofj+24h49LbUL8IpMax882r5y3VGsa
	 J3JQCuRTh22PXLUoJlhNFeQ8XZ7O1la0eKCelAEKYg3w25jtWXpIB0qAuLxlANfc3mm3o
	 ySU8aCSbCcaLpHIy/E4qI+Ncc2HRl7mbTf0wXWmMDnq6CRToiWGO0ShmzVFM1+nEq1iOb
	 +GTeGQJqdDuFx/cnLFW6tNfHhSbKCS3UzKVlDb6utXJ/lflzn3AiR/hzM5ox1s/VkEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AD8606A6BF;
	Thu, 31 Dec 2026 23:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73AD8606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 09B2A20231;
	Thu, 31 Dec 2026 23:55:58 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Igor Belwon <igor.belwon@mentallysanemainliners.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-serial@vger.kernel.org
Subject: [PATCH 2/6] dt-bindings: serial: mediatek: Add MT6878 UART
Date: Fri,  1 Jan 2027 01:55:45 +0200
Message-ID: <20261231-mt6878-initial-v1-2-6f23e4566dd1@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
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

Document the MT6878 UART with the MT6577 fallback so the existing 8250
driver can handle its baud rate generator and register layout.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
index 25d093ae8eaa..6d8ca5abc113 100644
--- a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
@@ -35,6 +35,7 @@ properties:
               - mediatek,mt6795-uart
               - mediatek,mt6797-uart
               - mediatek,mt6833-uart
+              - mediatek,mt6878-uart
               - mediatek,mt6893-uart
               - mediatek,mt6895-uart
               - mediatek,mt7622-uart
