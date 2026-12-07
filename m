Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668322;
	b=PL5UaTpWUKQwDjs4AMnyWsx6RCEs/A6He3FWM52wt2iC9NE3aIM2TN5XTeGY29FZBl0w
	 +dDnfwfr9ZCEfy8DZLPq6wf9SNuaWU8E+qkyrfnKFrtWhCNH+Yw6aODHFWUhomzkQVx65
	 9Kfm7OQ3RWM2+Q83R6s9j8kxM9eF2iD568hDJQQjaMoZ9ZEaMOuXXXOnvPn0y7HDG2sWA
	 ioAGh7XvfFWMo6uLCAyn6lJxlFLW8B4Ave91wa8BwC+pzr8T8jtMk2tzT/FZ4amLYucNn
	 olKWT8SoG+Jkls22eAR9VeLfxupZeISDC1DKDy+80G3UYrh8omczrqj4vkrgNCMY94Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uhlfBwvc4Egv2BGtn/0jmo5dcQL20Wsbloo17YTw7Kc=;
	b=LG3ZeEdZ/uJFrn7Rqbj763fq0/OjgQ9OEnNhItgX9Co9Rpw2xYZHE71PkI1tGJprELlc
	 zNvgRDUhHpUpVB4xB7ywn2ubl3pUqhAhmuZ9gu3cUsI8cU9e9s/tcMsL7BUt0DsfzGqG2
	 1IiRXcln9hDezx29MjWMwYln49u0hD4tAYpk6mJr3tEwx+R4PlOfrR3xaMTz8fbUFhSc9
	 Obj511agMADPL/Mdny+nN54rNwf7XNCbC0OpJBsSh53Be0vNLeo+yLF7XUONpxu0ja23v
	 IKtv/DEeLHclEY7faAppgn/DLcB6ViWq9N0OZ0cev94mUcfD3lOU381b5mUrjPFr+1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrRr6X0X;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA03606A680
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 18:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA03606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrRr6X0X
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3100345f8f.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 10:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668321; x=1797273121; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhlfBwvc4Egv2BGtn/0jmo5dcQL20Wsbloo17YTw7Kc=;
        b=VrRr6X0X/x7Esi/QRGEoxiBLVIteG7OUhBR9EMosxb0V43BVbLiyvzHeS+hTTjVv3J
         GkggirkLr2Ez2f89n3IuEYUWawClE6ZCrCU7QhK5OKEEB3G4yCtB7zc8zHrdWDvuHyQN
         5XfBR2MbnoqPBIdZK2VrGXNXX05ukl774dL4j28lXl1loL3lbCKMXRnlbR6gLdHHNRFf
         VwTkYOYpuKbdUHS+gGnwS29psb2uIDUIVPh69shUWER6ei7KC6LtQPTc6HJCTZHdNKGU
         SE1wAHmD9jnc/qLpDG8cNg8ZEFW8vaXYm9mOy8HfWEYZrkapydlcMQF4MzcQpfbzjZt3
         T79A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668321; x=1797273121;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uhlfBwvc4Egv2BGtn/0jmo5dcQL20Wsbloo17YTw7Kc=;
        b=H3Vv9YyW66zLRzZMeiP9rHciRETAKDpKFi+Gp+ynJLl2dL9hulgU2oIFCVeNOi/H85
         gLDRFwidWIncXXBCCU+V5LX8ahBhpT95mnkVYfC/Md9lxyHc64pTJ6sieGJd4TGOj9Ue
         gBT/LybM2fXhoEfQO2w8M11bq60yf34V0FOjtF+OBZLPBTJf7HbcElAIZ7on7PoANuLW
         DpIruwNy31r8IsxmgHPp7P/+eEERbsPVXZ3zsY6UVsbirblVA8U20N5EZEYArO0uDe5R
         /IDblmLFYehBHjBjqwYAeDy46eC39t6M59b6nCawoJJc6n6xQ6kBUxW+1pPSxGIDWyDg
         YFww==
X-Forwarded-Encrypted: i=1; AL+hErH9Ppdzx2pQAUa+5UpCWlS8CJH1a7DUz8j9sVUey/2snGtrfHJPLWnn/GilObwPCV9qvAcwl1c978LFLyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKq4EsU2JjrOZDs49hc1PvxtnxNdoEs3eZpY3EytJBbB7WvVyT
	2Ue1lj0UUBMQT52LaAWNrPLiEYQUVb46aK7TMSIMsBDbpP6nscSUbSvs
X-Gm-Gg: AZFdTZcMjI2j/dsq7w8xcIcqzYwa8VDZlvH/uSDtdaq+HSdDRYOOcAndDZRGeTUA1DT
	Pkzr2E/gBfL6X5a98sCoPua5FwCORISgXIa4anomJzkg67RwJ57kCU+C9aTF+Hi5/JCp47/CpWH
	YenGxZRTyK8JatN8Bjh2P7qkNoLZ4ERkJiBtavHQt66JBh84LZ25Mc/7wJeQzrpe4Um2I1FxyA/
	DN1kNz9sKBKfHhs44AKXXgJfxqFq3WTFZNMLUWSXtIf7c9i3PIgrgESmpXtGtDpUSIWA4b4JMCy
	fmaqLEcozDiwqa63UYtZ7YwoGT3Wfu1ZLnM9exlH1AFo1psMm2qtBtRisyGDz3zG0PLq7pmrOJ7
	PTnq0wVTVZCcuN9k0tV+eH9Ka3WpyM3RU8OMZ3vdC1CtdzWFtB2kuS03GLyRa1k0uhSmK7GlFgW
	cwgJmtXLFiAdejYh2D0kbFkDo3DlK/3ONLml2fSPnyP4cZQ2zh6AJNm7fIgcA1neqXyTbcTT7Cl
	jphtMO4bIbZazGewW47hbvHSgUIqx0oR2vK7qi4dGEt9+UdC+ejo+yuO0avn20M+g29H+m5fv8h
	oW0Qr8AH6PRLGEEAwkiE+xvtlFmXP2dE+m/ue6+MS7D7RTXRrMqh7MCH3qPOtrVN
X-Received: by 2002:a05:6000:4208:b0:48d:df08:307c with SMTP id ffacd0b85a97d-4d1eb7d712cmr20412827f8f.44.1796668320599;
        Mon, 07 Dec 2026 10:32:00 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:32:00 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:58 +0000
Subject: [PATCH 3/8] dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N
 support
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
Message-Id: <20261207-t2n_bringup-v1-3-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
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
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=3283;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=Yg9fFwclZyxHo6LDje29mC4I0wH49wwPY9oeyyzu4cU=;
 b=syUPh9QF+xkBMJ2vXulYQ8Dt0cOYKd4rdAj1l5XBBgawoYMhFNMTxYw46b4rVPTdqE9pZS3w7
 Jbe37ncxgVLAYA0yeIB+npfyyaPy+9Se0+7KtqhSqcweFEEsc22XWsJ
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document RZ/T2N (a.k.a. r9a07g076) cpg-mssr (Clock Pulse Generator)
binding.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 .../bindings/clock/renesas,cpg-mssr.yaml           | 30 +++++++++++++++++++++-
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 24 +++++++++++++++++
 2 files changed, 53 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
index 655154534c0f..1db1d1c70229 100644
--- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
+++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
@@ -52,6 +52,7 @@ properties:
       - renesas,r8a779f0-cpg-mssr # R-Car S4-8
       - renesas,r8a779g0-cpg-mssr # R-Car V4H
       - renesas,r8a779h0-cpg-mssr # R-Car V4M
+      - renesas,r9a07g076-cpg-mssr # RZ/T2N
       - renesas,r9a09g077-cpg-mssr # RZ/T2H
       - renesas,r9a09g087-cpg-mssr # RZ/N2H
 
@@ -75,6 +76,7 @@ properties:
         - extal     # All
         - extalr    # Most R-Car Gen3 and RZ/G2
         - usb_extal # Most R-Car Gen2 and RZ/G1
+        - sciextclk # RZ/T2N
 
   '#clock-cells':
     description: |
@@ -108,6 +110,21 @@ required:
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
+          minItems: 2
+        clock-names:
+          items:
+            - const: extal
+            - const: sciextclk
   - if:
       properties:
         compatible:
@@ -119,10 +136,21 @@ allOf:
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
index 000000000000..d554106dec23
--- /dev/null
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#ifndef __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__
+#define __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__
+
+#include <dt-bindings/clock/renesas-cpg-mssr.h>
+
+/* R9A07G076 CPG Core Clocks */
+#define R9A07G076_CLK_CA55C0		0
+#define R9A07G076_CLK_CA55C1		1
+#define R9A07G076_CLK_CA55S		2
+#define R9A07G076_CLK_CR52_CPU0		3
+#define R9A07G076_CLK_CR52_CPU1		4
+#define R9A07G076_CLK_CKIO		5
+#define R9A07G076_CLK_PCLKAH		6
+#define R9A07G076_CLK_PCLKAM		7
+#define R9A07G076_CLK_PCLKAL		8
+#define R9A07G076_CLK_PCLKH		9
+#define R9A07G076_CLK_PCLKM		10
+
+#endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__ */

-- 
2.43.0

