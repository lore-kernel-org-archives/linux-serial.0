Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248603;
	b=0UC3sNbKozhRJ5r9to8J5pFzfwWhk4ooG4leKcYlyohQ4CZT2Hakg/0SkW+UMyq3v+L8
	 AUcN6Q3XtmGrnU6ANK0cr49BCqu/9JCCYbfiIsFmcSXClHiRwjr/CTkiKQZP9c7BDa2kz
	 jQRQS/dKh1u3+AcdVZ7a0QBAkF4ypeZEqOnPfOXGyyI5TIe8sSpR7obvitCk33oSIM20a
	 b8JhZ9iwWD9j9ZeSkftxiYPh5Jps87INRzDyw3uFKUVOR4kbPiK2fgzvgBperqVPEIlW6
	 2qx8KwBPGkcBazDNYqQsfcbaOMRZ/kRuw3OxQ0CQ05+5AOLQ3i2eBYEFbv/H7kCGgSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248603;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=O3an+/q3JaFkFvnjOlTdpdXG9frcgBLFrKEyJdxf5OE=;
	b=XKzD3WRKkvnhcNXLTgpWPiubzDhmlO20wHqDnO4E1sv0IjePuU7SZBj4B1cRtDj9kyfw
	 1si04m6M9Y1VNsVA0l+23oN6CgOUPRZ/+f3QVP2FwmUbpElcaQqvJqqUnKzhqRvpbbBdh
	 KG6Do3rO4HIz9SptqoB5Ad7R0JO5CB0pLgdBxD9iOtgPezncLNGpXbkGYvhoRcVleY6fN
	 NPOA91sPgz9oNZr2Sue9dQzSjwrxCbbjfccgIOiEA/yvdPkY3JjjraxNeaGzwqMMORYk3
	 ++Tchb1rWXjGmjfpo8A/urM4s2LfXUyIX3fytk1zFJGU4WWejKCdF8U6n2ap9gUjwRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3mGziPX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B6E606A338;
	Mon, 14 Dec 2026 11:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3mGziPX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248603;
	b=jYMLFjmlPEGavMcbaqViqzjON6XfmkWXwqctaNdjzdkGDy6D3eLCyKQ8RZ5UlEpWXVEE
	 IyARpFgabW1Xy6PwDYKPBX11RH6os86n+k4GHW5kgdiZ7UDOJ44n0wOPzxuFGPm8p3gFc
	 nCPlgbz9ZpiJUSsFMZ7+A/De5O8fyhCYEe8e9fT5xx8TCFOHUTNFWlfEEdUFJx76JrCFO
	 1eNTWTO6tdFfOdxAMU+wbf9HB3TeJ/xkGwZfGoOHf8UjB/h5hR1B7hh5BqhU+uU+jwTJQ
	 oadzhuPlqLtCjdlIzfsRB3sqtOy12zZpneUbOmfVwCiCpEPlM23VZI2+gQR4uZKhA+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248603;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=O3an+/q3JaFkFvnjOlTdpdXG9frcgBLFrKEyJdxf5OE=;
	b=QfhGW19R4CCoyIFmT1AdxzlVTEDQrfZ+9T6ADR/eAinWIG55WBxEuR10qbEg3KfROoiX
	 cfr5AEe/VcicQrzy7N4MjHdRATpzZramxP+Fa7kkOPWGT5b2yyEzYUQXojv7BVXpgxdNo
	 cRwx2xHKg3Fdw19qEiG244fK3Xqfdbd0lgVO4bCw9sJM8dXCWZomP3xKkFnMjMI1G2DnD
	 0mPWbOs8tyySjvkFZvat9d6MVw/pkxwMZph3KOEYlcs+YR7hhknQsgG/KK/Yy4SuOLAS3
	 ohMRwohAYHBp63s/7U1JQvqEVUG163NFcm0x40IqEGN+p5VXkWeXqJQFoGJCVceNzaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 586061F01567;
	Mon, 14 Dec 2026 11:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248603;
	bh=O3an+/q3JaFkFvnjOlTdpdXG9frcgBLFrKEyJdxf5OE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X3mGziPXScT1JWe4MnKcDm/MBkDeCpey+bXb16rjRZYbmvvvh4PAOJQPYs9UmxVUs
	 q30Z5DKAS5ekRM16/+FrjOsZNGEsmwQZGZcHT1qsMTwkVqZ/fKzx6rriOu+pE4g9kx
	 EF3Mnc4aFkE0jgWawSnPWkGHA9CRMEqRLl1PGiLyoHzdjOXL4SD8b1BCtrnb/un69I
	 0kE2Achf9KFMITVMN9+1CFThUPtLuTbTYdwOnEe5vN1pYdQqM5rIO09Ws+5uZukNQJ
	 Bqvrqqxize7kQ2bH50k/B/nPN5rcmggtp4RRciJJydXSLrMe9FtQjQPgdoWCPTvLWo
	 wQQ/BPTk8hO+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D895453B4C;
	Mon, 14 Dec 2026 11:43:21 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 19:43:12 +0800
Subject: [PATCH v5 04/12] dt-bindings: riscv: add Melon Pi V1 and V2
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
Message-Id: <20261214-a210-scmi-v5-4-11697f355c38@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248598; l=1374;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=on0k3/ROjA851j7Dksi+n9Xdm06/pOAfayb1Q0RsTuY=;
 b=sdZcqUrG40RennNe5mI5HZuhjwqKNeyk5nfi7QXspX84eokdxAmv17W8iYmGtNgbjfrTbc8FT
 fu5NzVTB12vDwXXTE6aT3rSWk1QyVliloe3yykYOgIK/5XEtBlRTJ2j
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn

From: Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>

Add bindings for Melon Pi V1 and V2 with the A210 module. V3 uses the
same board compatible as V2.

Signed-off-by: Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Co-developed-by: Han Gao <gaohan@iscas.ac.cn>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/riscv/zhihe.yaml | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/Documentation/devicetree/bindings/riscv/zhihe.yaml b/Documentation/devicetree/bindings/riscv/zhihe.yaml
new file mode 100644
index 000000000000..aa778275ab5d
--- /dev/null
+++ b/Documentation/devicetree/bindings/riscv/zhihe.yaml
@@ -0,0 +1,27 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/riscv/zhihe.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Zhihe SoC-based boards
+
+maintainers:
+  - Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>
+
+properties:
+  $nodename:
+    const: '/'
+  compatible:
+    oneOf:
+      - description: Melon Pi V1 and V2 with the A210 SODIMM module
+        items:
+          - enum:
+              - zhihe,a210-melonpi-v1
+              - zhihe,a210-melonpi-v2
+          - const: zhihe,a210-som
+          - const: zhihe,a210
+
+additionalProperties: true
+
+...

-- 
2.55.0


