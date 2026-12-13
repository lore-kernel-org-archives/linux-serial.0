Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150802;
	b=w0+CujO+FNLgTN7QkCxE30osU9LSuaLUUOcDswVl8jgIr84tNN7q0Kf+/tt0Zhez+yty
	 qydaxKvq9XXQ6sx2LFT9IAHhwRv6Gu13KfNu54u7Wd3EuGpoQj9ISxO3jgRxaZQmeQp1o
	 MNKq0G0/IQvR0Cj8aDItYCngQcJyYKmGOYlRWiWRMnvXpH5hXXLVa5cEL28zycohedNnF
	 ETxKj5eUmofuFeGhq8g76esVuUSrI3CqJIZw80JPqPcXteEZSyzttXf/ebauuCoXE0wNV
	 MmVrhB5xaG2jS/tgWaDCOob3M5gocTWgl/yUYI0kF4wgwEFg3Ca+rUK/qbwP1oKFkmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150802;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t/yX8co7D90Z4UJDU/dspjj6O4ec+95b2UyGWb6aAS0=;
	b=OUdtrO63+RZdZ1oiWb2yIVe79cIptdNfT0aI9k4sYOw0gcU6shJ84qBLMV5B8k4IaPIb
	 g7rWFP+R6QLwh8m/zP/nIr/JD8aeh2StE+BkUV3qF4CebfbtDuZuxCnISrVPLm4q8Zkf9
	 CUNST92o47pO581O7LmsifUbaDTmQLH+SGp1mwwHhS5oDG8cx8vwt56mmg4nedSO7Od9N
	 JGDaIOR866O/iy+uMPJ36woIANBv7vgYK3PJVywvZb3GoHDPEo568B6Uwq+fzU3UNGFqY
	 j9btbV8Vx0eSO1zji0eSSxrH7+BxqA4LrrzEF7ADcOrQpWxtcNqH6gL9602Q46KewDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B78LHv/O";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BD260A2619;
	Sun, 13 Dec 2026 08:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B78LHv/O
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150802;
	b=R1DbcQku46iWC50tvZ4Acb/wYXNeGapuEiIuHHzqaAjn9k2GFme2XJfeXccUe620BbSn
	 k8QFRwc+ge4Ejsj3VouCHtbzs8c+m2CExqY+hw91ExmKZj2hm5OISfq6t/NuXNHdIMdn3
	 o6iwpVrDOJ2m7aF3nnGdluVk7/FvmWPX2+MJ26OiNGgp6JgWa8SZN5vl8LkS2/k2LPuQ9
	 ONAdqsZU5Ra7Ph3VxUX2vk52xtp5MJ4Z7rE2vJq11BiUkmW7woreeBnZB10yKdCQYQnPo
	 wtkr1xLKnPc4NlSBYkNkmH2ud/j5540mNnRJ03u+0nxcc4fjt1LrsZnu+6UY7kAsGig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150802;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t/yX8co7D90Z4UJDU/dspjj6O4ec+95b2UyGWb6aAS0=;
	b=mhi0kYh1T1oQtALy2MIM2zDdNZ2OwjzRzhiBlEOUZB2Lzs/oYDVqORvmzwu26zHtWT1N
	 Ix2LGNcxE6GoHGOcKUS5V/28MPK68L01WXq+ecTGO+NYBFR3j5grlRe61Ua+YuhYltV3I
	 j60YPvRxk4LuhAoa+XYfwHPrg1QhjQIJJdvnhi63sVUIJTgtFccpejdwzeEASVbufLdKi
	 d2A+kJyQQnRAU54J3NHlP/txLzFJuP+AHX/i16nbd/A22SOBNVJgeT0h61gdiWvsMM73n
	 rtEyB5IRkClL9KgkFo5Cs4sRU/HsgItGomufbfiNN7Ap80nyP23Fyi0w34Bt9XPkwKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A3B081F01568;
	Sun, 13 Dec 2026 08:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150802;
	bh=t/yX8co7D90Z4UJDU/dspjj6O4ec+95b2UyGWb6aAS0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=B78LHv/ODV8hDOFYXFZJNv9xhaKXaltqgXgcNWP0nQizRFkoeqv6pVLJ61K1EzBIv
	 lhbSR/mByPF3QSjYDWZRfemFl90ugq7Pnrpmvv+83zWZ8ZeQcnGrvSEfVP+ThLEkMI
	 IYdY2I6Z5I/ztGvgydLw/SmjnAHFSZY/Rz6J/G965S6l/DbMI6Yk76lZrpYouvSSB/
	 IdN6j+9T+vXpN6wbdSeZYhDIcd3SRW8U30PlFAIz1UZwXdqp7uma6QJ19XDnwglhu2
	 OFyqwYsohVzhXy8N27hrMbvJr3lcqfmDVVZCnxXEBvgS8zvc4fMWPc2satW5fVgU+Y
	 Wkpg3z2hZmo3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3244253245;
	Sun, 13 Dec 2026 08:33:21 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:21 +0530
Subject: [PATCH] dt-bindings: serial: mediatek,uart: Add MT6983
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
Message-Id: <20261213-aries-uart-v1-1-4e1f24dd7992@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3USQct3SxKISXYPEtJQkIzOLVNNkcyWghoKi1LTMCrBh0bEQfnF
 pUlZqcgnIBKXaWgAn/5YPbgAAAA==
X-Change-ID: 20261213-aries-uart-0afdb268e5c7
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150800; l=1036;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=MOfC8KveaTyv/zR2OwvlI5VcuOYP/uscY5bbrFUEKqA=;
 b=WGlJnlXaCa5icyfB6ZSImJ+3KEnw8vFeZWEigH1FmixHxDY7W1Mi3YdPYafT4FeBenwy/oywt
 KlKUAx8QVjhDE/xNsxjZpvNkI3CoIDVLteNocrZ7VtH7IY1q9mIoftj
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) UARTs are compatible with the MT6577 ones.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
index 5bd8a8853ae0..e3596af697fe 100644
--- a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
@@ -35,6 +35,7 @@ properties:
               - mediatek,mt6795-uart
               - mediatek,mt6797-uart
               - mediatek,mt6893-uart
+              - mediatek,mt6983-uart
               - mediatek,mt7622-uart
               - mediatek,mt7623-uart
               - mediatek,mt7629-uart

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-uart-0afdb268e5c7

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


