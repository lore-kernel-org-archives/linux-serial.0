Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668327;
	b=B9PwtC5y83kAPcBDYnfRq3FVqVHvotoJhASokRuU5UOVTgupBX/NraNpAOPQNzFK1gub
	 exi/HJowsKdvJOUxIjdO5In+IKcy/iS08sxE5Zy4IyY6FEfc/0uucD5/w0lH/IN2ZRILs
	 tmcGlDv4dTAtJg4iEnFsv10Hg2PFkaFFkpbYjbBgZ+ycfGLwB3xJCuGDlkVqiMiKwZGsn
	 +nlIC0SqOZXNqkVXi8h7SPCtWIl0dYp6VBpK01oFqzW+08FYcm1/LKkmm3ltWWoZ/iZFG
	 i2ADEmFkVe3Hx8jcHkcc1OAQatVToaQbjJLjzzsKq4t2Quo5EZ6DBIaVyUZIST1igLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CG35Vak6pt9H/C/b/3HaI/NFdBlP18NSGO4x/AdRpNw=;
	b=J1hf41g7E3caaQ7gWj5H+NnElCn6kYwZKJDETRTm/ZmMoOzgygIA0Iv0q+6mCaJt7YPb
	 OICDjrvWI6k+XBpT0066akoJnbWoeqppSUWitGnGpW3nlme49MW4/cKzBWdtEwz0QglMI
	 Wup/mxWgpJl9L7Cc66i7MVe663NZhgZaYmoQVDJTnehsoW3+P3uHmXIGvToOkTdOACY3o
	 PlqysVW/GmFBCgTZLL/JY/P+Xfntg/rNJ0aK2Bi3niJ3zSmL8DDl5LCUTb6LHNKbMGjno
	 Jvz5hL7licZmv5rA1NxYKjVe6yNa14ToicKV9XaR1JtHTaNQSKS6XHOt5Akp0C9rhdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRlFDPDy;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985B060A262E
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 18:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985B060A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRlFDPDy
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a32576da88so2236038f8f.3
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 10:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668326; x=1797273126; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CG35Vak6pt9H/C/b/3HaI/NFdBlP18NSGO4x/AdRpNw=;
        b=dRlFDPDy05BAStXGwfDRVLnZJwkJj+3lIF6tOhf5XGzBddiDJ8j2I2pi42HOlQmk3N
         0/vSEj9/xhtK5/H9cr7zixYSU0FliuDCPWODJAvQhSfk5nHFx5bOpJa6aGqXFBvRKHDz
         DN5oN3vfejbK+8w8dqCzThlMAr8fiSUK9beUVkkIS+/KWlngXfal4euK8wqYtAO7kq8J
         ClnhqL9kdM6NhxfTr8C+t/vbh6PFse5fFgZUD7/1QbMdfo6P4RiteEeAZ17bGGASc/Zo
         IQgP0gAk4LigpENm0aSOaervS3WBIc2Aw32mVkbHV17cOqAIh7rXT+JFkl2J1nTbZJoi
         FElw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668326; x=1797273126;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CG35Vak6pt9H/C/b/3HaI/NFdBlP18NSGO4x/AdRpNw=;
        b=ztycKewQ+oHBxXoGUemP1MOLY5gIpxVeIY3FE7sX2rnI4PA4wQVWx3ZspUaqqLPnEe
         dWF7+vMafjWU4ZymbZG6Sf007zLnrCBAYBn4ouwoRl5uYauI6w6sA1Curu47o54YCoUn
         jFyt4ps2BVxtSjFJvlrB3pgI1ySH8VJWeySi+BZ6QGhL3je95jeLRfg6zHV2bZ3Z/xZ/
         59uR+7LaMmhf68fLjkzNsMcLO+3IqYBsNq8TpyNbggMGtYaB4zNaNZEWkPtSjMpfyb4F
         a04nl4zhZjDTSPlqeMuSH1mpZUCAL4cuCUGhMNQMLT7sDIsfb144jg04mFb5tozLuYgM
         PrKw==
X-Forwarded-Encrypted: i=1; AL+hErEnwvKOO0kYsa1drBzEG4uFYx8q3y5pHJbr7FkB+C852WOzu0dYv5FT6lPNNNHYkVQW0kSPWQ0N81CdiRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnDOekMQJxyHbl6fhTcHgPUejtGzJj1yBuYHeF0C4UpNlI7bh0
	MLhJqpu8bwMAy3/yTK8bhkcfZnpyPUZTyJFD86cZRoPvl0njYA7hMfpp
X-Gm-Gg: AZFdTZewsdYNcmMa+0BcBXvZKke5QeVS2Jol2W/+jakC6iAa28MQou/HmIKMHQeNyt6
	bvQWNPf0h4kvtfMeVOFZKbgIe+Si2/ZibQCFj0NXETxJYC3EYwicPGnuoiD/6AYeL54AFL6fYzo
	ZoWUfOYO0qO9nw+ycEpKK+OkJJ5lL5ARsWGsucxgj84MhkB+XAJYW+cXiPVBG+nnNT8jaYK0i/y
	gecuScKpl5n/8y4Ih4jBMzaKPKT4t5bDXPquDRvSddr2l7k2U8xiXxmhodeykcL/z/2AoyBFLlO
	4ZFvteTZApe6aQB5rlFVN2hxXxA57ZrmoxLgUb1Onf5oDlj0CTsMuTQJmJxM2wWipjDWQ8C+0L7
	G4RzMhTWYmOXR58dMNm8HoRJFmocLdG/Q5b91vYOeBqazXXl1t3ljHcDZlJbm5mBByBjIvZn8n3
	LVRC+KtoSAaGPXCMFiHMB43I+mvZkQdsp23i/0rSxYS3JFiOv+R8oq3D2FBkjQfyTXufI+ln8JK
	QYEc6vWg1CuB7zSLg/wwDOBmcnN0BstcmSqCwJVssIYFBuNb2LE7e2fb/xtpXE7sQRaf3cXcPn8
	hYfl32OQLqoUg0J49UvAEAfhWmfNK5CZXzLp880wQEUhixmYzO5/Kt5m6upCFErJQvLtqBjWD1A
	AjgtOZkSl9A==
X-Received: by 2002:a05:6000:4905:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4d1e909a822mr22945057f8f.34.1796668325889;
        Mon, 07 Dec 2026 10:32:05 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:32:05 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:32:03 +0000
Subject: [PATCH 8/8] arm64: dts: renesas: Add initial support for the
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
Message-Id: <20261207-t2n_bringup-v1-8-16d01baa330a@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=2205;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=TuMJZhEK9hZMc8wNcgGme8ovQE6ZQUJzqNEZqpnYIrs=;
 b=HkpMD6iI9mQAl90xfRu4he868hP/nzH/2ZhvdLPC9hLDjJFi6/tFvqi7ery2w348QpX6C14O6
 8wXNaUVwssxCQn4PKVF9jvW7v/Mrsedm3n7RCiN+uh2TN+XtQoi4Ir9
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the initial device tree for the RZ/T2N evaluation board.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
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
index 000000000000..f786be88926f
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
+&extal {
+	clock-frequency = <25000000>;
+};
+
+&sci1 {
+	status = "okay";
+};

-- 
2.43.0

