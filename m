Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797224763;
	b=J9hFsVXtrzWitP01BuZmmbSSJQPUSm8P9bPHPx0lu7QKrMsXMQpG6HpaJMR5hsLtSr+C
	 p+Xg2M6VNzxoEg/msjYd1QLXsUtdiP2ycfN4xtGNH/YvNdi3T/fwTaZPacc+viunDnolU
	 ee2Jf3yKGxk2eQgkMDqvI5Tr0bnyvDKEI7tDTV8EdpKrJjYrnbohO5wmslQWZbyQaU9PC
	 nEF9oF5UKxbz8b70d4wZnGOeri9YsvIUaLCmSO110crVCInZR1NKFcEBOK4hXvBkedXtd
	 EAEepacrDsiHLX7mXUDyhSwz4v66KSFxR7Bn9VTPUbGJVdsIYKeHoDQtT2Rtg9E166g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224763;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=J/3VnNWKwLw0yw/HBn5yiArWqDuqAG3/un5aTw9kiPc=;
	b=OjJnr89rCa+66xkZ9HCjNkctQQzLCCOzsJey+odhSUP8Od+JS/HuIT9fCjeBVt2J7KdD
	 WlwLCQFdi2INqs0FfOB9Mj+ax7bCDPPrqKewHSzt71NZV8y+iX1DQ+Y7NhGlRwKa0mO3/
	 eO2S3HmD5xE+e54/fTDquV72kYQw22UYr7cqeATWkw+NZJq9YSdqS4rkXTuK1eDlUcDFx
	 JfOZOwaAWrThFuVC5/e6E2RqHZJtCL8DQzxgYLv/R84oWGmuDl75uGjpnRbg9DotY5KxU
	 DBY+NeJZE4YVyT6U8eTgLec4zf4K8zO9fVo83G3ZT00s9wP4IAAfoUE0E9hrIkjN5BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzwVM12x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FDE606A698;
	Mon, 14 Dec 2026 05:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzwVM12x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224762;
	b=B6sTHs2EO+mu5RGTz3o88soEJr/a4LsWdK3xnmYTYO5GHAF58tjWrsaEhyV6JJmR0tBs
	 ThsUwwnqpmzA9aRtBHdiIJQlJoUeyMAHhv0vUCKozkDH9nmJTkeNbjNlSnuukVRPSz2x8
	 bXZ0uUz50FGE8zS7axn6e+UI269waa/wOqsyO0jovbfrzDnU/f+kuWKvYZmIIKh0HBpHa
	 0w49hv44bTNo6UCPJz646nrzY32hDMynvTY+gXUTF1affyCGHAYcMu49f3O/pU8+RvtW4
	 qi5waCYu91h5VIH1ERts/26IIH1fTEdFfNCqoBG6AyEzWhZs1FK+EBhgChkWH2bOoKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224762;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=J/3VnNWKwLw0yw/HBn5yiArWqDuqAG3/un5aTw9kiPc=;
	b=tSFmUbId6ZJI7+AuMnjiKrofaxzzj0hPmKhoe2LYbEMmQyCHsLiuFKcNDhBdoB/lxmwJ
	 88fjSJZLtJlPDSgiAm4blJugj5/RNuhYe/1Q8vObrDWUsywrHeN/cGJpkUb5ljnhH5imd
	 I72LWt8M5XdTG6iHX5wCj/apqBU1W23wdiGYLAFABcBvvoihkjasSKl2psuXqeoL1AS/O
	 a51PZR3bfd+uzzpgjbSCp7AE/ohrU4Y10bLXkIaO8b//XEqzkN9P+wfCGbSu2BbkQ1shF
	 O6uetHS7KdumdEiCD4bfzbsrRFhZrfZ7MwUEq3jwIRuIfRHnGf8XZ+/WDidJ13HvcFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4EB2B1F01563;
	Mon, 14 Dec 2026 05:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224762;
	bh=J/3VnNWKwLw0yw/HBn5yiArWqDuqAG3/un5aTw9kiPc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gzwVM12x6qFYXlHlMz60JWG9VisiTccTjaexZa9sDYr8+e7oKtw4iVDv6FVCzVMKL
	 ES4bepMz/Up4RLckIlp51ca8ztsNKV96ZyB4mejzy98TN8IbXrWwJzRum/fmWdD2tt
	 Mpy+3SZeyLCFF0fdX8nF3eDPghC7ACBXk9cm31+Ya4HgGid3BRRyOqMlluRXZ+qcRy
	 upjhzIyp2aIEe5iRM5/aBO7iMiCLhdEIe07Fi+dXytVl/TIAWT3D2mCQxbcB5fpPbf
	 dXb5dLVXGxbQjjxvgLJqOoWpmNDXDG2GbB2A9PT7nQcdgTfe/BEXOnk92jA5ZPNSnq
	 OR9YoKEIwIxQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5FC715395C;
	Mon, 14 Dec 2026 05:05:59 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:06:01 +0300
Subject: [PATCH v11 06/10] dt-bindings: serial: Add Cortina Systems CS7542
 UART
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
Message-Id: <20261214-b4-cs75xx-v11-6-982af5114756@gmail.com>
References: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
In-Reply-To: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Drew Fustini <fustini@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Jason Li <jason.li@cortina-access.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 soc@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224756; l=2013;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=QT7C8yZZHgHfjJzcMxZhYQLvt3T4RVW2FXqNtFsurUA=;
 b=MM9lkAKfdlONSiOmxJRMZUnebTdAJ8JpW0jvfDt66dBRxn2zJ50G0q3s7zbgWE9HPdax51Jv7
 olVe4F6eFa4Aqfu/VT6z1EFlaA7c+hMkp//c83EuPkfakYLTvxgQYq4
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Add the binding for the UART found in the Cortina Systems CS75xx
(Goldengate G2) SoCs such as the CS7542.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/serial/cortina,cs7542-uart.yaml       | 52 ++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml b/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
new file mode 100644
index 000000000000..62f80d7220b1
--- /dev/null
+++ b/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/serial/cortina,cs7542-uart.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina UART
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The UART found in the Cortina Systems CS7542 (Goldengate G2) SoC. It has
+  transmit and receive FIFOs and a 24-bit baud rate divider running from the
+  peripheral (APB) clock. Other SoCs with the same block, the rest of the
+  CS75xx family and the Cortina Access parts, are to be added with their own
+  compatible string and "cortina,cs7542-uart" as the fallback.
+
+allOf:
+  - $ref: serial.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-uart
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    serial@f0070110 {
+        compatible = "cortina,cs7542-uart";
+        reg = <0xf0070110 0x30>;
+        clocks = <&apb_clk>;
+        interrupts = <GIC_SPI 6 IRQ_TYPE_LEVEL_HIGH>;
+    };

-- 
2.53.0


