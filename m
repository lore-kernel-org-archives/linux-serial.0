Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413417;
	b=TDX2EoBxQ9AmcRn5LDCh6h4yHcuWb2RIsronoDa8qrXZl2Hmpt5Eggfdoqdt/2TcQgaH
	 02iBk2a/LVyQ0AfERWY7V1+GRAKI11HhSNtS9ddW9KTiwdiTbbJtiXfY7prR0vbTeqHyG
	 qzhkBEyeTwfWHBOqkq5wlYl90eCeaWjFuzbsNPTCfM23rGkNyTy59MauNxdzlneSZrndd
	 oHatrnqSDePd4x0b014Ug1PZDjVM9lJ2Le6Uchm2rv0ZCenp4CP9SfgQwLmOCNPgZWjoz
	 cjGpULR0sT4SCmTGvONfV0/mN8DTLEmKS08s6g6WrHnR4iZJ8XH/95jpdnZcNS97PYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7oACeZL3y/9l5yuE7cC+P+SbFpZlLU7FK43e7L3+0aI=;
	b=jpJZr/FIYCO1g5okHxZpdiUQj/R6d3A7Mwl65B5riGfAF38PyWH82nVEfp6BO1Q/ZNVk
	 5Zpn697MT+D2nrUKp09bg7KSC7/QMOSaTwEvK0zbzLaiCiZFb07SL6CUOzliXplwQ+GjF
	 J+1qx/tnnlrMEFz7ct8utGeQ2FRkDhcCQ0GKZW0RR80ooTj23EFGdO3xmSyWSEebLOII4
	 KNoeOGzkWEnfTUN1Bmn389kVvfQ4MHCEIuEY+/PXFKhfHNwh8RQofnbm9R18oWXE05kvY
	 ItrjL18B6eveS/jo8Q0lSNlInxjaB++xFwizUdZHwlQ3D2eq6FlNIuWazit0/6asbyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrAfhVBp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723AF606A31F
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 09:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrAfhVBp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2CC11F01565;
	Wed, 16 Dec 2026 09:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413417;
	bh=7oACeZL3y/9l5yuE7cC+P+SbFpZlLU7FK43e7L3+0aI=;
	h=From:To:Cc:Subject:Date;
	b=GrAfhVBp0jqkJ24tp6oJ3zLP+P8GTZrNNIdwjSZ+RSO2wphN/SvW/e3aiFBvvqpCI
	 b66Puh1enxMtJHbHbyNbqk6kyfYE/MpZV6IbpUrvdOYpmYh6Vox85WsBPKhMqbZTQD
	 55tfSRLwrhJApEM+MlVVDLsTXdTMO4I1Qj2DoVDcaxJPgn9JOmKz83/APQuP5SurcO
	 j0FkQKzTBhMwAo/mkvQ6E1XGHsCgfgtNyt/bT/mTEpS2Co6YPgt9n6G8EqLgdbffEy
	 0mZ+0lzSnBJXsnJ1rsaBgC57eot4bWizV5hZp1CsBe4Nk4rutL5S0bRO/l4IPBVzjA
	 Ljtkm8tuixUjw==
From: Geert Uytterhoeven <geert@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-serial@vger.kernel.org,
	cocci@inria.fr,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>,
	Julia Lawall <julia.lawall@inria.fr>
Subject: [PATCH v2] coccinelle: of_table: Update Keywords for SPI device ID tables
Date: Wed, 16 Dec 2026 10:30:10 +0100
Message-ID: <45edf46990f2a355148692a08fbb2449bbb30dc6.1797413242.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

When adding support for SPI device ID tables, the keywords in the header
were not updated.

Fixes: 347b564599fb01d8 ("coccinelle: of_table: handle SPI device ID tables")
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Reviewed-by: Julia Lawall <julia.lawall@inria.fr>
---
Against tty-next, as that tree added a new table.

v2:
  - Add Reviewed-by,
  - Rebase on top of commit d3b245616fff48f2 ("serdev: handle devices
    without an ACPI or device tree node") in tty-next.
---
 scripts/coccinelle/misc/of_table.cocci | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/coccinelle/misc/of_table.cocci b/scripts/coccinelle/misc/of_table.cocci
index 63b2d378e7c27aa2..8df7b78aca03b625 100644
--- a/scripts/coccinelle/misc/of_table.cocci
+++ b/scripts/coccinelle/misc/of_table.cocci
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 /// Make sure (of/i2c/platform/serdev/spi)_device_id tables are NULL terminated
 //
-// Keywords: of_table i2c_table platform_table serdev_table
+// Keywords: of_table i2c_table platform_table serdev_table spi_table
 // Confidence: Medium
 // Options: --include-headers
 
-- 
2.43.0

