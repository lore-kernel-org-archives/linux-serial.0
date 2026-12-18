Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624498;
	b=ODfZPqvfCGrwrHElE2vynk/kQpWLbmnMOue1PfRqyh4lUZJAfSXTuqohyjozD/rr85JN
	 oo92YbNEDrQJKXNw4m17/kuWVPP3aCU2A6+Uv3sGSq+rgD5Y0s4jm4fs0GwlUkNTJuvG+
	 T4Fe2I73J2TwK03ID/i0/BjG3cOYkKzRS3XF8lmK+fDmYCt4MhBnh5u5eO/lPYalvBuTI
	 1O5h6BmZbuOA/FPugeeM8pSss1MUaIUb3M7rf3GK893RVWGYwwh47ZWP9r0BOrxuZ16eS
	 oNmdmP+/JSKODIj+rwr/Qdrbrl87CEqW+AEkXNaremH8ek2vhE1/d3xedEfTmuEDtQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=K5NfGW9YC4RLywjqR0AdCrjKXIH3l083eMgDRcHXVh8=;
	b=ZDWbLf9E/TlnFrXUn4oZYQ19vGFQtnN+1VtgAHn9KmQUqFDZHJVm4eHCKHR+/64bO0d9
	 7LdW3JJO5Oj3pTSPIEvr/1HEerGQ8v7M7wxYWUhrFxRP0HoqegBAoHUXiWtbZnxrpchCv
	 SmxcCjAMjZLrcjRaAMOfNnoF3mu41p4fwnCpJlc2SW0gC+USLzZlxi9Wnu3a+zipokuHK
	 vyNWg3OhmjLio/FLf9thzT9NtpCo7pQmwouOJd6tas55qTPGz8jhr9xHDtzSc+X2XfblO
	 /3d/dtP1iPO90SajJgGluowfzmttHf0vSAeryI+C1E4hmWFNEJeWTuHbxFLfyHe3trw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2EUcL5V;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A62F606A33D
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A62F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2EUcL5V
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ee6f64b432so105153f8f.3
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 12:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624497; x=1798229297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K5NfGW9YC4RLywjqR0AdCrjKXIH3l083eMgDRcHXVh8=;
        b=B2EUcL5VHcsQ4tWrIMF+0CpO57qFj6coIEgmUAphet2apdWThgKdFN/rNl/bXZ3ti2
         7inCZfxynMZHT45OCiegYvEav8/+jA7m1sUSb/vuYexXQmNzDvkIaOXykcrmZqd1kp8G
         l45HJw1bfIz8NnNed4qBP7sAJMFl6P3YBiXfBSnvkdgPcVwOWr7gdz7lEA3vbUIvJgvi
         WxBdrjwLQvY71Q6s2EAt4gfrU07pMQnLCySLqqb+bP5x5Q6fhbrwK1SLsEhG0RSkqREX
         UE624N+XxWyX+SN7t3OOjFVkYebpZqBbyCgyKpxlnZHRnP3bOftlDZaip70MaGR1j0uh
         BvDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624497; x=1798229297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K5NfGW9YC4RLywjqR0AdCrjKXIH3l083eMgDRcHXVh8=;
        b=bv2dCHOm79h28iQBkJLuCk8RB2AOlyhG0DMxNPI4VtM7PhFJV6GHNFhQVvKfkeGcXj
         KBmBgiImwDYouflqO9C8bC5KisUgWvCWkARzLsF3Ki83XJaqVAz4vroLl5z4ETt7UTEA
         h5Jyn+hDejSUCaUf8rub+1Kf2BS3cnEHl4K37kKIUd28NWfkxSyz/BdFABzmoCbPN0U/
         afvksjiz0R9WCumJF3GiWiv297637t2zVuusYn1zBeDAj7Mw+s91WCWUX7jmgoDAmnDR
         Ws8Wog96AYbPcbOklHfcD5n8A7OOZd5RWAsdT4PU0ipu1a+zvyWfe4O/VR+tScMqbSVN
         6EuA==
X-Forwarded-Encrypted: i=1; AL+hErF2/J/SWpnM29FMS/Lq8r/cpMyQYu+e+TSPWe9DMG7zYT1lS27FTzqR0uO6TZnGG7etz3LYthKksnN3RCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsfvdeX0E4oCKdjrz5ipAuCauAYpf5zjWzpGCBBx0VPuNbnXTF
	KCMHHrz+CzrWHe5MOkA+Rq4mCUcioNH0LKW8QZEvSWT5YBYUoLOYmSBm
X-Gm-Gg: AZFdTZfg8ovtaF+5nJfdMbvYgLUnWjL5tXqdkjUlBI5gsPP3f2a8tYN1EL1X8RIT2+E
	TKzGJAkxCfs0dX47CTYFVyxvxZ5z+k/xsNFdxIdSm+U7nMdRbMmNH0xTOw17+znkRy3ULKAzv7N
	y44PRAhCtd8xVbS4IWU1GjcH3KbHAj/H6b83Fyn6NwiD/GKz1igyLZUjf0wAgXGb/So9EIbIbgb
	+GVaaoZn/3/QFyojkxBjLa0a4dGQwMGbTCx3JuWs5A8/jYjPyOX4z1RNOKbQtp2gxhl4/LrLbz7
	gvEEMVutoJFR+fK+vHhPRaiX3NUgmPC2uZ4esDDHKWthVdkGk/oTvO6O1Q8iDf08/2zUZFDINJB
	VlHb3SAx/4USSHdN/Q0wN6e1e7KfQ4NXoD+SHNpVr/UJPbEuUnJcWAwEgO7h4BPAQIC1y5xzl1a
	rMr/ELB+Kib9Ei/A1oNKHP+tbNToJ9ud8DfTdRWIPcY1mXBiu8baw3SvtDcMm6TMRRhACIMvWOG
	kenPLfPQOU5QpCjra4sIHESqIRqVMamNF3UST4+HsiQsp3PD/eCDwGP55TLnKv5dBM2wm2zEY9f
	JDRWvAw1him3m+r/0NPp4WZQTA2xZ/Z54MC+VoQ5Au9lSre37jsBrle6/Nt/jshZXEQXeE7VEnE
	84l9Ieo9MTNQ=
X-Received: by 2002:a05:600c:5397:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bd9e0bbc6emr111192555e9.18.1797624496779;
        Fri, 18 Dec 2026 12:08:16 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:16 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:13 +0000
Subject: [PATCH v2 4/9] dt-bindings: clock: renesas,cpg-mssr: Document
 RZ/T2N support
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
Message-Id: <20261218-t2n_bringup-v2-4-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=4116;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=50OCmZUST4Fn3SBNVMtTpZ3PitJDOwOAHgdDRNbsLIs=;
 b=18MEEGunp9KJ0UxCyJVv4GYu4apTO5cHU+mcF6Pp4mtCf+qD5svw7b447GrjyEzeXwMHhSHKW
 BEaQ3dfZInUC+jVmgH/hQUI4yme9bh0v2vP7EvYpiIAczd5T67Lil3Q
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document RZ/T2N (a.k.a. r9a07g076) cpg-mssr (Clock Pulse Generator)
binding.

Unlike the RZ/T2H and RZ/N2H, which take a single external clock input
(extal), the RZ/T2N has three clock inputs: extal, sciextclk and tck.
Add a dedicated compatible and constrain clocks/clock-names to these
three inputs for the RZ/T2N, and limit the RZ/T2H and RZ/N2H to a single
clock. The remaining SoCs keep their existing constraints.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- Updated commit description
- Added missing tck
- Fixed the header with *_CPG_MSSR_H__
- Replaced the macro R9A07G076_CLK_CR52_CPU{0,1}->R9A07G076_CLK_CR52C{0,1}
- Collected tag
---
 .../bindings/clock/renesas,cpg-mssr.yaml           | 36 ++++++++++++++++++++--
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 24 +++++++++++++++
 2 files changed, 57 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
index 655154534c0f..7693bceadf3d 100644
--- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
+++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
@@ -52,6 +52,7 @@ properties:
       - renesas,r8a779f0-cpg-mssr # R-Car S4-8
       - renesas,r8a779g0-cpg-mssr # R-Car V4H
       - renesas,r8a779h0-cpg-mssr # R-Car V4M
+      - renesas,r9a07g076-cpg-mssr # RZ/T2N
       - renesas,r9a09g077-cpg-mssr # RZ/T2H
       - renesas,r9a09g087-cpg-mssr # RZ/N2H
 
@@ -65,16 +66,18 @@ properties:
 
   clocks:
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   clock-names:
     minItems: 1
-    maxItems: 2
+    maxItems: 3
     items:
       enum:
         - extal     # All
         - extalr    # Most R-Car Gen3 and RZ/G2
         - usb_extal # Most R-Car Gen2 and RZ/G1
+        - sciextclk # RZ/T2N
+        - tck       # RZ/T2N
 
   '#clock-cells':
     description: |
@@ -108,6 +111,22 @@ required:
   - '#power-domain-cells'
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: renesas,r9a07g076-cpg-mssr
+    then:
+      properties:
+        reg:
+          minItems: 2
+        clocks:
+          minItems: 3
+        clock-names:
+          items:
+            - const: extal
+            - const: sciextclk
+            - const: tck
   - if:
       properties:
         compatible:
@@ -119,10 +138,21 @@ allOf:
       properties:
         reg:
           minItems: 2
+        clocks:
+          maxItems: 1
         clock-names:
           items:
             - const: extal
-    else:
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              enum:
+                - renesas,r9a07g076-cpg-mssr
+                - renesas,r9a09g077-cpg-mssr
+                - renesas,r9a09g087-cpg-mssr
+    then:
       properties:
         reg:
           maxItems: 1
diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
new file mode 100644
index 000000000000..047a40641a76
--- /dev/null
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#ifndef __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__
+#define __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__
+
+#include <dt-bindings/clock/renesas-cpg-mssr.h>
+
+/* R9A07G076 CPG Core Clocks */
+#define R9A07G076_CLK_CA55C0		0
+#define R9A07G076_CLK_CA55C1		1
+#define R9A07G076_CLK_CA55S		2
+#define R9A07G076_CLK_CR52C0		3
+#define R9A07G076_CLK_CR52C1		4
+#define R9A07G076_CLK_CKIO		5
+#define R9A07G076_CLK_PCLKAH		6
+#define R9A07G076_CLK_PCLKAM		7
+#define R9A07G076_CLK_PCLKAL		8
+#define R9A07G076_CLK_PCLKH		9
+#define R9A07G076_CLK_PCLKM		10
+
+#endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__ */

-- 
2.43.0

