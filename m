Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790014;
	b=ARrd2jmY+0LTjup9o9UaPeAo6abeJOIESqDr9QNZA0y2RCSvQfhE2SRAJcszLU2xfn1m
	 v5UX0+1sIsx4xaM1PYvM+s5Wqb1s+VDvZeL+bZSuwe5tRd8FJODd0+Nphb8IkK6E78BeQ
	 Ct/1QM9B/Qdml6wwD9W24q//W39WOsz1d0sq+24JNswdT50iw7fRo6TpI8M0OTzm/mgj+
	 5+zx54H5ggOXfoOmuJWu9WSDZ+OfVkLmRpGjreZa/KKqw39rRKDZlrim4zgevYFwmpB3t
	 3GTl+agwm63bRsSBkBWopFqlYARJ/TQ/d9ys9WvQIKjDjpfzN8LdpLrG9cYUyAdynOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ki5+VRUQGTAj+i/gxttK5ICwar314FPl0uC0gFe2PX8=;
	b=TrY4UdpkUFOcA0JCagD1K3821GcoCWylRh9IChuAd1sTgeCN3MQ/ThkhByYLRNCzlBoK
	 62AjQnJ03vbBTGGp5OUMLT9neRCMmMgLI/PiALsr+7hWpIlaCm+pdZbZ2qd797d7izUUi
	 agkv+VwAVbQef5cErp4qP3xQao1y6bGG5s/l9svuvvWFnspFQxUzd8BZrJK2wLte9z96j
	 /SXwSuTZB/caTA/BsUkLJEn+oRvrF5n6tpJwhxMwVR+WOJAkQIzh5VAYZnNB1YtE3jBxU
	 i9an+P9zvev1lifjJu2Q5GuPkyfRKsYu+/QDCpsnLOff/FIM4qcSGFTNQxMJoOJxOBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SynTrEmO;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327F960A2607
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327F960A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SynTrEmO
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so26834155e9.0
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 10:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790013; x=1798394813; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ki5+VRUQGTAj+i/gxttK5ICwar314FPl0uC0gFe2PX8=;
        b=SynTrEmOlX6kVWDIWhEmI4m3ioQm0RsVIcRbHtaMk3KQ7mmxFwXJjMf2ld/X2JCLdp
         b5Ikr1WC0u0GUGV+zA+EMVURdXhQA/ro16i6L4RS6xtUZUgX/KqH8+1gQLj1Z7fZyr6v
         pqgoKES7+hymP0XkDhjhOf1mDZbekMdGIS7l0pHEc0yeHGPz/s5zH0jc4VbIYhIB5Pmk
         ieCRh+5xWM1NGtIqcdMJTfPAs5tlhwBR3/Q73SsVkkjmlnoLVFZ+RNyJRcEpfMKwYGtY
         fMQJRXCdwC9PxbjLj0ZEY06AMjz6tXOV3we6OSXRflEFfEyt9acbzvbh7g8PI1yzsIes
         S6HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790013; x=1798394813;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ki5+VRUQGTAj+i/gxttK5ICwar314FPl0uC0gFe2PX8=;
        b=s/gNoxz8Nsi1ixZCM5ORogNLa3sWUvTEmD/1G48Z6d0XZnTM7rt9GAQVcXp0DwO74m
         dCng+No9GgL6piiI/MTnqS0X9M605o5wknPga3sFkv5KoVUCAElXyn57fCNP2w7FCxJF
         myWXojxayFMxN6vaLt79N6DRZSmSCFJpp9IgW+7sUn0UA9JHaSZGPcUMzvGY7JMrMVhZ
         3Cjb7FzfczMhV+rP4P1BsFEZ0E2MIcdc6qmrU7ggGKa6pgIBLiTOmXv2+d9pDafvKp4M
         9zX7GK0zpKDF4iILIr4zwGmGgj0lgM6Dw7/JOhtYsleIp5zROICeEJAKQdBZB2Y1Wga7
         Jn9w==
X-Forwarded-Encrypted: i=1; AL+hErG7RxlG9t/xYzfM6dq9YzYUF8pagaOoXyuS62/Ztv7m+oFX90YaQwu0YCgxe550orijfOz+qwslBasD+lc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMHN3O+LL22zQ3HijxeylAnI/sWe5/28NBnw7HBzJkz9AYedK+
	X/DOevx6W4rIN+YYaa4fPvq0ah2Rr4z7Qx6MkLA3/A8ZUUJyPpBPU4Sc
X-Gm-Gg: AZFdTZdtnlqc0XEosm4wNI5Sr/It9fGubgw5M2LLnI4h5hT1cBVrRrb6d1KuU9YVtKo
	SFb5C+OjuA7+1WUxNx77egToU7660Q3SDpQ3xQReuK71RuQD1ZW9KTWoVHFGG0pTV+vKVAejCOh
	I01jnFF5Va2b6+i8sZ2zlZUnFv53Waols/Nv7jLtQMyefXA/GzxJbdXra4B1AsLcZpeyK9vAgHb
	E/Q0GcOHvr7Ir12t/7p5dhLPUdbgv3IMKtJUiUCvnZRgRKw0yVDtZUAAEYQqqeLMPxZO389qift
	D+ootRGhbPIkBGAv2g4hF4c1ak5zGnazATrzeTmvz3pn/1vyZPwmpFP0SGzEtuba0s4GRoX89Fl
	rJKRKtcPPOq5olU8+0Kte5N//fXfDhII8k58VCpvITBH9d/z3iaHoqde71dPaMi/QXBdgxpj2oM
	BiWKgFlIgt76X48GqXC09nUgOkbIdSXG+2fFbAM5nLmdhXHkniK4vM+S9lGP5mCRfOPCFgdb+Sh
	eoxNMfB6qyeus5cg+L6TCthfFFDtUpFiEXipPQhJb//8TlcnSbCkDxGzvUUGMCs5y00KVRSgejw
	dY5jccJBfoqOYGEryin4+7F+tp0nIDNGlti439JbbKZ+ipUjm2LnAM4JkdoCP4P1lhIOe7IZMGj
	nCiDuEL2xNthgnd+zGb9tNZtQFlmfehXILw==
X-Received: by 2002:a05:600c:83c8:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bdb28ca36fmr83672085e9.27.1797790012579;
        Sun, 20 Dec 2026 10:06:52 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:52 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:43 +0000
Subject: [PATCH v3 9/9] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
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
Message-Id: <20261220-t2n_bringup-v3-9-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=2340;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=B9V8o8RxmzBjIQ62in+t82CnL6PbsiLyvQxkntzq9ko=;
 b=6gcPW1Qarh1DVS9vkg0yhiY8GVci2Clj8mMIRfKJuC6HM/DN+T9tkKH32SrDOuyDJZbk3VarU
 rNaVbOviVu2BkjUQtJ+z4OPYiIiSvI+MXoe99mJ5kleiGdlhoct9xb/
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the initial device tree for the RZ/T2N evaluation board.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- No change
v2
- Collected tag
- Replaced extal->extal_clk
---
 arch/arm64/boot/dts/renesas/Makefile               |  2 ++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    | 42 ++++++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/Makefile b/arch/arm64/boot/dts/renesas/Makefile
index 12efd427aa96..844ac8e96022 100644
--- a/arch/arm64/boot/dts/renesas/Makefile
+++ b/arch/arm64/boot/dts/renesas/Makefile
@@ -261,6 +261,8 @@ dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc-cru-csi-ov5645.dtbo
 r9a07g054l2-smarc-cru-csi-ov5645-dtbs := r9a07g054l2-smarc.dtb r9a07g054l2-smarc-cru-csi-ov5645.dtbo
 dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc-cru-csi-ov5645.dtb
 
+dtb-$(CONFIG_ARCH_R9A07G076) += r9a07g076m48-rzt2n-evk.dtb
+
 dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc.dtb
 dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc-pmod1-type-3a.dtbo
 r9a08g045s33-smarc-pmod1-type-3a-dtbs := r9a08g045s33-smarc.dtb r9a08g045s33-smarc-pmod1-type-3a.dtbo
diff --git a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
new file mode 100644
index 000000000000..387de5034b4b
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
@@ -0,0 +1,42 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Device Tree Source for the RZ/T2N EVK board
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+/dts-v1/;
+
+#include "r9a07g076.dtsi"
+
+/ {
+	model = "Renesas RZ/T2N EVK Board based on r9a07g076m48";
+	compatible = "renesas,rzt2n-evk", "renesas,r9a07g076m48", "renesas,r9a07g076";
+
+	aliases {
+		serial0 = &sci1;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@c8000000 {
+		device_type = "memory";
+		/* First 128MiB is reserved for secure area. */
+		reg = <0x0 0xc8000000 0x0 0x38000000>;
+	};
+
+	memory@240000000 {
+		device_type = "memory";
+		reg = <0x2 0x40000000 0x0 0x40000000>;
+	};
+};
+
+&extal_clk {
+	clock-frequency = <25000000>;
+};
+
+&sci1 {
+	status = "okay";
+};

-- 
2.43.0

