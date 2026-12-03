Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796275345;
	b=iO75e+EP+ydKvqribHKsmP5pfXnSuQ3t7MpDoU0PJq+Tka73KKaId+FAxxYXLuOITvK0
	 8Es/Xj6XruLT7uENDTQLu34to3UOuYGp7Bak7xg7ziT878J+O4w4Tc6LGEZcg4hlIVElV
	 Ggdp+gfr2Q0Mk6tGT+fRRjlbflWYtyP1/3N3SwLkg967slrxVtlX0NsztxDAmoLP5GtK8
	 tltcBOMehC375Lc4rjahWXkecohuB41bLZHKQacnYOVQUwyDFxITm0TLdiuauuKpcGJlo
	 37Tvq7nAwr4nTbDMb6IWGfSSS49JcZxRu0/vsnHD4aHmfYFGoSFFiNtUgmhesMD4u4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275345;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ARbip1GXTnYVUiHjq3vBN8lpc+484EYIsnKFNawjW0M=;
	b=mlYGrP+FhIgkYpUySSyfltQKRtTq9M8lv9dieo4y9QXBm/sMRKmVeTgszM6mD2DvhOQU
	 R2QQjtsCZdytWkPqS9s0wBEKeTRunEmRTzvcVxjlEbB0v13OOmkscxjqcbbdxKmd/xcSR
	 TLKUpfAa1nN+h3w3bwCvayyE9MfF/OvzvVGaUfN18x2GQpZqss3OU/1J9GhgOWOs2JInJ
	 R4tGWoR8G5w6nfMJCwsrEvU3q1WjC0kNJVnv7cFxOX0BLbI4I7+pyZX0p7UzTWVoRGtFW
	 IWgyPKlV0dzcGv1nqvq5KYAAMgzr74ovBc1iOEotzpY0bDzjhRkvlZU2L5u5y1y1O2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gf1sWc50;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5882606A322;
	Thu,  3 Dec 2026 05:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gf1sWc50
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796275345;
	b=J4HrahTlC7bcveQ3N4nzurVWifxbFFOkwd/z79+7xCDb+W3JllBDlXDjvOSqTPW3UQBM
	 51CaYZpP2bXBUfb0FD2j67zsuQO1wVd0l2HUNpVJC5VLrWrVD6bz4GYjhQFRZrpEHpFpf
	 y5Cm2kihLyQJEEDGapUoXuSQP+aOQc8iSvvsrogBVFdcWvyvDE5S4PShqs9kFkdExCrMl
	 T68IQZndZJ5zw7lX7r84w8gAHqEwtGzpcdMDBIINepY8dgUbdwskNe12ROBklZn3HmEJw
	 lAEDjY1DQoSF/C+JAvex+uc3DzlA1ZRAwGk5ZQh9SK1HhYvqpxH2hLrnadcrLVuC5rQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796275345;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ARbip1GXTnYVUiHjq3vBN8lpc+484EYIsnKFNawjW0M=;
	b=L3fZAhMD9kwUoSUi6+TAkpeif0LAa6grbcHnrXI6Q9IkHY7/MMYtLqT+O077wqPi9Agb
	 +aaNqlkhNE+6z5uEYYZ1M0UHEsxHuFDphLkcDOOmisipGNlMPXpst2cGg2lD+hn9dXY+0
	 eWHILKuC5f1oz4lzUozkjHyTDUyPftimabiZ6D5Qtq96xsuz9ZDF38au5nW1Iav1cKSSl
	 Ke3LHPvKnAmhmuwo7sGO0gFoM1uvl0pakzsqSPe065NrRbNR4q5hMUkx35Ccbu951ihDt
	 3hRkkM1oJpWBKLp4MzzETdlKXDDhy3bwxyrKU/VoqiWCxEBOifJCAmYaUGEZ7Xpe0Yg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B88B91F00896;
	Thu,  3 Dec 2026 05:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796275345;
	bh=ARbip1GXTnYVUiHjq3vBN8lpc+484EYIsnKFNawjW0M=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Gf1sWc50fQCa7kwyxMXu9/jnLUkYK5V9fBuntNaUx0U9dEf3EDN5GchYAmQVklSF7
	 NVJmv08mI5MOAYCJsRjb6gwSGhx4XjzwGnSrdy88IgXB1AGd0YwZKLjMTOgyL9nIb8
	 QuB5/HXLm/221dan2K//q173uZXP4qD4pktaRfCYDzCILNRnd2tIkfD/KoauhpGP3N
	 0pk1uzLJYFsO6kzSEuXPcptXfBbXaXI3khY5dLtKSt8j04YgFcfB1lbl6UxZp95fiF
	 3PArAyzFcbOfarvsBw6NUh+mdyeiH8ZziX5zgBIrBBeP4Y6tBX16XLfP4yz6/c6ap9
	 NyrMl7koDaHnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1474F4F7EA;
	Thu,  3 Dec 2026 05:22:24 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Thu, 03 Dec 2026 13:20:42 +0800
Subject: [PATCH v2] dt-bindings: serial: snps-dw-apb-uart: Add RK3572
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
Message-Id: <20261203-add-board-ok3572-c-serial-v2-1-4e5205e92e43@qq.com>
X-B4-Tracking: v=1; b=H4sIACn8EGsC/22Nyw6CMBBFf8V07ZiZNiBx5X8YFn0MUh9UWiQaw
 r9LYevyJPeeM4nE0XMSp90kIo8++dAtIPc7YVvdXRm8W1hIlCVJVKCdAxN0dBDuqjhKsJAV+gG
 VUdSgIyZViuX/itz4z+q+1Bunt7mxHbIwL1qfhhC/a3ykvNs6KOW/zkiAgAYbVxVaEfO57w82P
 EU9z/MP6l9w48oAAAA=
X-Change-ID: 20261203-add-board-ok3572-c-serial-8b31f0d1e136
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796275341; l=1440;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=qAARlx264eMG+GLqpq+OxuW42qg7i8K1mcTKXIAKYY0=;
 b=Z1uSgmSAjeq6eMg0OuA747mpZekf/rSY+ARHSUUTaxNVLzgF6gg0n4l6WOdZXes3codTmPNBV
 hw+LlL7w6nPB6fzJqMUaO+ne2KMvYl7jkyv6LflFKjPYdWd4QpB9wy4
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

Add the RK3572 UART compatible using the Synopsys fallback.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
This is one of the subsystem submissions for RK3572 support.

This patch documents the RK3572 UART compatible. The controller uses
the existing snps,dw-apb-uart fallback in Devicetree.
---
Changes in v2:
- Split the original RK3572 support series by subsystem.
- Link to v1:
  https://patch.msgid.link/20261022-add-board-ok3572-c-v1-0-0b0fd85a31ee@qq.com
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..777abf72bcd0 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -79,6 +79,7 @@ properties:
               - rockchip,rk3528-uart
               - rockchip,rk3562-uart
               - rockchip,rk3568-uart
+              - rockchip,rk3572-uart
               - rockchip,rk3576-uart
               - rockchip,rk3588-uart
               - rockchip,rv1103b-uart

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-add-board-ok3572-c-serial-8b31f0d1e136

Best regards,
--  
Cunhao Lu <1579567540@qq.com>


