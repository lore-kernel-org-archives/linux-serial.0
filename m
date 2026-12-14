Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248604;
	b=HuqbhjcIJEQy1yOPOirNRhx0oCrtCB5p1VBEiDy5hfuAHhwjpbfz3F98rdsM4EfT6kWZ
	 5EWE2qouzUzXIOSsQbi5WPqh6unlet5TVVIGh6CPngjWdQdf0tkTj03BCwS1oKTb50WIq
	 lDzPBgNzBbEX8MoDoAECkCuGLjsuZU7Tu6n0frzqRYDfOFCJoQCp9VRRMJV05v0pwm3io
	 AeAurdPIuWwTNpzvbSPaRXy4qlAbcjgXfttfNOn6asoGaGSff8y6khXeoMXGiTzgb7GkN
	 SIhV3ZYTFSXJHT0nx0G0R63nUF/lyuv7beOxzgUHSEz8rL/X53hGpHNzZr2rONml2yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248604;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rmfx7QYlhFdbxH6abqp7/AYToCj2a0IViMkw7PBXQf8=;
	b=yKcronM40Sza/TaVtlxBiPwonG+Kj3CcAM2kq+MbWJtTzcDpd6+84s6uuxVx1tPp/fjV
	 ScuOvYSGTvH/xn0yc/Ol5bBXyew+OM8zXz9PY36jw+rtsdap95cI6+tpp/BshigEGYchi
	 VsOS8QqfU8/UC/Uq4zqPpygRp/nw/SpwwuhWwSux1kjLI88ty1RhXmER8XiGTTNMZXtf5
	 NXsCpO3t+UoR5Mnr43qK6HejVeNjcQVL3CqBDG/TbmaypPO8YAYFfCZre5jTaz7ZKOgsl
	 UXk1hZ0X7dyLptb4H6FdExTBXDPHY+kyRc9EsesY9RvDP8leDPvdyQq4VbuKWnC5B7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNuk07Ms;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B049606A689;
	Mon, 14 Dec 2026 11:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNuk07Ms
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248604;
	b=t8NvhBx1UTeO40nPfYR871d6Y/ceLqE9RvqXK4JsIMOWf3j1LZWNpAPWGlAp1l7KPPlb
	 I6sLpnE2e6tRqV+xGQLjat4fkEnrPLADH69bGYQiP8pnipR304wfbgjgnOvwpQE/1Qdnn
	 oWPnZCrpwAZ/0m2Niowg4HjU9OiJ4mnBeqrQ+Sa2b9pdFPE6Ds7XQwKuysY7dv0qm6Npp
	 CKdYlyyijW5MF3Pj2m5ZhS4GJb3iWj0qhOx0Ew0M7GLTJQ1DUmaTlfU9V/etxEKRm87vl
	 GIWXxptbGPFfpplLFuJCuGaDbMCSqOokUFM0fUWXi2zICQ55+Dm7Ndbv4UqvwjX8prg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248604;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rmfx7QYlhFdbxH6abqp7/AYToCj2a0IViMkw7PBXQf8=;
	b=LXs355je4vChh7DtLY1vIrwi/KpPh1mm/a74SF+fJ9eXE5Nstl69B7DpvNgZRs1sv41S
	 qIIjhhOORw3HtIyj6j76R0mELL4V/BEf5xOgtYCzcP8jTJjRafhiqJuIXc8VsAN9zA15l
	 pkuoGyvCHhdkOea3pIGnqIqbamw3Fej388+w2dj/bZxkF2N1+g4bN71KfLJNNMmbtp0OM
	 y7ER0Q9U9C2oezyyOvzpPjkAIO34FxAJFkjKzmhZ4XdUHNAcZ4PcvG91HNqBNT7Dem/iB
	 MiODXr18GuQzNokuSWvlojVtjcO/Ts50Ud5GcIWAxLbd+T+ZzPV5INKNKotWFyUuWuQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D5DCB1F0156E;
	Mon, 14 Dec 2026 11:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248604;
	bh=Rmfx7QYlhFdbxH6abqp7/AYToCj2a0IViMkw7PBXQf8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kNuk07MswL6Jj5tC7QIHVNedTbNDk8/apDkAkB4pVj1hGKo45VKpj/ZokTxDnabeo
	 mg7pbIa2P9w0fPdA6V5z4uzGSkB8YRHU/ypiPRpUTZMjUuVWTP/IVvlhejEf5ECoAr
	 dPb8mJ9L3fVWtbJ4k+BsNzHmcRbhC9rXdl1nhehupQWRDNIJA9Wo1fOXjOfoJb9Mds
	 +CM+QEzgyV7G4mhQmW52iI5N7KyD8OhMTtkhhI4Uc0Jwl+Qz4RTMLXaAk5w8hVuxZ1
	 cbFR3LmvBMkoAOtJxYkZrIIhiZRTCXF5j5fgUj5KIpCft9W/GsbQO0x11h6rHuP3kJ
	 Kb2aJEVMA1XqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 513DD53B54;
	Mon, 14 Dec 2026 11:43:22 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 19:43:14 +0800
Subject: [PATCH v5 06/12] dt-bindings: serial: snps-dw-apb-uart: add Zhihe
 A210 UART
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
Message-Id: <20261214-a210-scmi-v5-6-11697f355c38@iscas.ac.cn>
References: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
In-Reply-To: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Samuel Holland <samuel.holland@sifive.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Anup Patel <anup@brainfault.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Michal Simek <michal.simek@amd.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Michal Wilczynski <m.wilczynski@samsung.com>, 
 Icenowy Zheng <uwu@icenowy.me>, Inochi Amaoto <inochiama@gmail.com>, 
 Yao Zi <me@ziyao.cc>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Vivian Wang <dram+linux@dram.page>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Paul Walmsley <paul.walmsley@sifive.com>, 
 linux-serial@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, 
 Han Gao <gaohan@iscas.ac.cn>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248598; l=1465;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=QLjwbL73GqPkQVnItJ73UGwGElc2NGvSKMH+o+6GPQk=;
 b=H6ELeGwkiHJsTsUsgL1tX6lKdkTSdkgkXab/yqEdRvE00wuE4ZcBIU4+vikSZDFEZ13+Y2Uy3
 VuDUQKdAzdQCPFXRE8n/pLY02nM7nNb+PQPXxa2yYB4/iMN+kRGonCm
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The Zhihe A210 UARTs have separate APB and serial clock domain resets.
Add an SoC-specific compatible that, like the StarFive JH7110 one,
allows both resets.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..a46a87e100bf 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -29,7 +29,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: starfive,jh7110-uart
+            enum:
+              - starfive,jh7110-uart
+              - zhihe,a210-uart
     then:
       properties:
         resets:
@@ -43,6 +45,7 @@ allOf:
               enum:
                 - starfive,jh7110-uart
                 - syna,sl2610-uart
+                - zhihe,a210-uart
     then:
       properties:
         resets:
@@ -92,6 +95,7 @@ properties:
               - syna,sl2610-uart
               - ti,tda54-uart
               - ultrarisc,dp1000-uart
+              - zhihe,a210-uart
           - const: snps,dw-apb-uart
       - const: snps,dw-apb-uart
 

-- 
2.55.0


