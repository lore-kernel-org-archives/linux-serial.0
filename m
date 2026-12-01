Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114476;
	b=R0DQhd2gthFLtoK3iBfxzBhe7Kc6ZYiH+42XZ9FtDuzGobGb406bnT9cMgLIPFcr1rrL
	 bSDl4S4g0ssl6sYJNC6NO+SOOpo77svPO9yLvDpXxFRFaqVQK/whUI+O8Eo+iy9xYyA6X
	 ySx9P0G22tStLsz0N34JD2vhqZ2yAz0NLT7m7rV9Y2E3nLaliP56lCsDvhGuHqom7Uy/i
	 n4GZQFziWSnX413Ka329HxahLM9Q+FJHqvzefy7/eLDiI/tGK8ppVYuGRMXQL/YixeXUJ
	 +xAJWDiBU5Ua2a8jjp5geCfl6nvVCNvJA0Dvq90hdRlraHAj/V2ZGZYhJi9DFmIEXPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114476;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=O0RyeAPBCnfGCjX7P4oDTOFU9Hw2TIATDi3hXHp7ZAA=;
	b=TiW1MOzc2HeGa0D3QJbVGkucMlpl2/mVa4R21IQC/VHPwayCbf2O2xHXNcKLj9DFHm9+
	 /NYBjeryq3BaPY8Z9V7IkTVNVpFHL291ipje1A/OP/i9wC6JKD0DTqDGpTPrfaddftb3C
	 RVXxeyAPWsGPJSOZJ2A2775c42b4Xhhr0svxWK+MrvanCRvXSis4fbbd7bcG6J7lxIxN/
	 gYL5Vb6zYxrgFrZlVeJ/sDvpKe0PuAH2Z1oBOHPOjbXUClIlP8hz9pqur+/EnvceVRcXL
	 BYcfhagkImkW03jNK+/l0u4jDjvAUHVtKEJ8et0j63A8iRkRjcI/LkvYlWdG9DFVxsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="gumyhL/Q";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A193606A32C;
	Tue,  1 Dec 2026 08:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A193606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gumyhL/Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796114473;
	bh=CYA+25um0biha6Domj8xCOHux+xYgTDqZU9kyKgKgJI=;
	h=From:Date:Subject:To:Cc:From;
	b=gumyhL/Qqicl/3vOOkVmQu1HoesYrgx6bXpc8aIpukx2YR9aYznwFEwPT7rBmWKB1
	 zj3Bu22GEwXYHalBVMuVkkauKmntIvKdyLlyZG92fTzBJDOZuatZDQSznWBOGLsWxP
	 Ut6evvKl+T4O+hmss7jPrubOpg2uCxIc8i4bnCF+zyg0vJVTDcvgTht7wA/LFVwAzs
	 dRfJKB08VWhZ9lb6I0gBcu0bY+DZHuNa8zbXtIweTIOv2RLqE3FXCWAj8iqePc42Ug
	 K6uzwYf9rir0IiQpyRqpb0nMexAgUM7xX8WT41WNGHGunbH2U3QVIO5zj8IK1Mvvbn
	 0ehOUY1GvnuFQ==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B25C817E0657;
	Tue, 01 Dec 2026 09:41:12 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Tue, 01 Dec 2026 09:39:49 +0100
Subject: [PATCH] dt-bindings: serial: mediatek,uart: Add compatible for
 MT8189 SoC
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-mt8189-dt-bindings-uart-v1-1-fc430da08e05@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNQQ6CMBBFr0Jm7SRtQa1cxbAo7YizaNF2MCSEu
 9vA8v3kv7dBocxUoG82yPTjwnOqoC8N+LdLEyGHymCUuWmjNEax2j4wCI6cAqep4OKyYNe1dPf
 a2asLUN+fTC9eD/NzODnTd6kBOUcYXSH0c4wsfZNoFTwiulUw7PsfXTifvJoAAAA=
X-Change-ID: 20261201-mt8189-dt-bindings-uart-443e7c1a85ad
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: kernel@collabora.com, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796114472; l=1546;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=CYA+25um0biha6Domj8xCOHux+xYgTDqZU9kyKgKgJI=;
 b=qjfRSUUwXijB+r5+FzSg2QPiv22uQlqeAr9LDyCnZuAbBbEdaNSRHVsPv5Nan/hFZZDpZH1Bs
 DwqaWsN8OSyBJ1RyBcVHFm0I3s27fE/IdryNwm6pXgHCzQkOICZcE0M
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=

Add a compatible string for the MT8189 SoC.
The UART IPs in this chip are fully compatible with the one found in
MT6577 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
It was originally sent in series [1] (from v1 to v3) and has been
split from it without change. The received trailers from series review 
were also kept.

[1]: https://lore.kernel.org/all/20260924-add-mediatek-genio-520-720-evk-v3-0-2ec5c80677d4@collabora.com/
---
 Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
index 5bd8a8853ae0..3f0f4aea0a4c 100644
--- a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
@@ -47,6 +47,7 @@ properties:
               - mediatek,mt8183-uart
               - mediatek,mt8186-uart
               - mediatek,mt8188-uart
+              - mediatek,mt8189-uart
               - mediatek,mt8192-uart
               - mediatek,mt8195-uart
               - mediatek,mt8365-uart

---
base-commit: c38c0dcbcf0d701aa9775b6cdfeb219050efde8c
change-id: 20261201-mt8189-dt-bindings-uart-443e7c1a85ad

Best regards,
-- 
Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

