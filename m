Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668326;
	b=4ofUBzNyw37Hxx2ReoPE/Dnbaq7vdVdgyKWDtMnR9XQhWbWKFkrloz/8tzKROELqUC4T
	 KfRGDmu3noRkCBsY1qaf6OidSnnFlOGBGJefmfa/SpjRu6/TxGpR3fokGBQwUj8vpBfUM
	 S15yIMHNqlnOOtcXWRTHqjsBlP1nhxlX9ixYe3P5IRIqX3sbmndYRgxA4nvj9y8dr9+mm
	 RX1JaV6F3s2372AOPfb7Xn+cpt8dvO0OONhe2zIFvv+REPS6xL+TTMd/cB3RgDcYvK3/0
	 xQ5QzwsOKB20i9N91G4sNdy8R3hWondrXI3FjDj0e7poioEJNr8s9OJML2OPr+B+7Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qohmmYIG0OKnbI5Qpt8HaMPoJ1aAsDZv1I5AHvI6Whw=;
	b=rJBT4ig6JmxIgpD5KvJPzOKnxjI3hQq+Mh1cZc8fewW0zOaX4BJHEs/tMfVf49HiSq4W
	 12mTYTAB8iRXbt9KVSsxEy01c/t8l3pDFwhKgggMZP8gduUq08HDiUTIGIA4QemIMGQ0+
	 F0gSm78LP/GvvWoHTf29IQuQXuE4Cyu9hIHWO3H7OMmIR5tQ2n0PHX8/n4WmUeFXlm/l/
	 Yj8QC+m+IFYSf1gm9aSzWxiTt4yMioDly2QRLvlG6vNwXQ7b+em9l4bEe41TXpKFkOfBw
	 L28QOTPJfAdnXeuR6MHKYAcYsSMGvpzc+uL/RutlCHiN/T558Km3H6ThlipLzZud8SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMrjZEyT;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A4960A2625
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 18:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A4960A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMrjZEyT
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49412eb1474so2054937f8f.3
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 10:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668324; x=1797273124; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qohmmYIG0OKnbI5Qpt8HaMPoJ1aAsDZv1I5AHvI6Whw=;
        b=dMrjZEyTXcpgecf2Wti2+WaVqNlFHREQFzefRVMztmxW5aJ08n3+PsljVw7/fvvWzV
         NApNaMxp+FrEUk/SLvUYBSVyRJc5R/e5a6XMV1Vf6TY7Rf4XcwLR4XKoSlHC2AOSGjG9
         WSEAkndH6/Jj7c4fm6VutRW1BXMPwpghztILYoER+0CThz2NPKfm7jOjP4ny3aUORS5d
         eM2oqC8BQBwcjX8N/wreTJp5bexXNWmik4Bme9bnnw2whKExiKyG1LvLlK80DkWUdTlb
         icrDrGlwWr8XIby+zta6ciEh3vYgzxLOYwGgC5+CWtw2qEsIM0JhqsUsFfxGo3GsW7/l
         LyRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668324; x=1797273124;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qohmmYIG0OKnbI5Qpt8HaMPoJ1aAsDZv1I5AHvI6Whw=;
        b=NOhisHIsptHnpGIhlE5gHCLjjNmuwTGM7dRB7pV+zwI8JJ+nqfpV53l5pQkKMnx+P4
         MB27Fr9H6yTp4dmgUwRHmiTxOOVk3sgRYgp1Q/jyN7BqnXL97VdGKt8DwURc125mfroh
         9AS0OB8RuwPkuoPb7vVGeg+P93bGNRdBPRmwbEwtaHZvEP1jINBtD8beiONMzUGOs+UF
         c9xPZii2H5dN3B7wFdgVvXmQruzeoefUplsFjhlCgOHL24xB7ZfUFaGNA4NOqz6FCTGr
         hKeSwqTQ4+r53kfPsXkghjUATLLo+xKWoNioADat3+lyWcdqHAVGMLdMioWvyY/xtI8V
         heuA==
X-Forwarded-Encrypted: i=1; AL+hErFsCbLvYNtAiQTfKqDtj5/ITDsXcQ9JEBkqgrfH+qzotkeoCQWvaB0H/LDu/YzWbyVeZ1bqFbKZpfkje3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1avH3voFS0bh22f861RXBqfVmrZogPfJb5YSRa8nuSzz+F3Wi
	faq9+EIjfqTvmbCsVMnmbYWwdDgU6q1WqFv2FbQGSLhyJtyaD5TEkZY8
X-Gm-Gg: AZFdTZd/FHYS/2eLzjgy2yqJ4J9wovVf8alSwqcJkzyBoWWwU4lWRXY9P4uNvAqTnZh
	Wv70I9D3Z3Z6RZeYBUMrxcmZEvl/AQbAvzO216hK1VILFOGA77d/6iAel6dKAIClmxFDfy9nNbD
	PQ3w0TZvGDxMMeRrmrHFrQOtkOn07y7a1bcuCQtOeTtdaDsl780WEYWEoxIQ/E3YlhazVXWXmKk
	EbjLM7wvuPc6ZDwscraPRpv6s3mJwO4HfsH8lQPl6xOPmTpEHjJ5s/k4UzY5fmE0IL5n7kgAfOt
	ZNVXer1PHHFlhGQx8YE2MjfWeAPIHdzBrpUBVrFlPz2eM7xkEGBfIMgRQnGeMFhsdereRKyAUTn
	jzzUkg9TrWWtyWqpKCEckkldtB3W+jYuwWrmTKIU3Lx5HYbyF8O0S7YJD7SGk//hmHvBw45LbkI
	7AMFlVnIpeBhrqct9lJ6pqJGjWSjDdYEgyw1PSA5l/HrzlafItD7vUPQP4QoVybk77KooT0hT3O
	qwRgkF1cu3z9S4bCCS4h4QbA/QxLhCAbvpbU0m6T/SwymbZ9YAMCgyGFKtCy1fOOYPvcEa1gumB
	7Nxs9n+4DG4O4y9fCOS86R6cSjohbxnezohnvVDv9qTN6BL7rCr3JjEWkOh5x12P
X-Received: by 2002:a05:6000:98c:b0:498:7be6:8d69 with SMTP id ffacd0b85a97d-4d1e291e274mr22490590f8f.6.1796668323770;
        Mon, 07 Dec 2026 10:32:03 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:32:03 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:32:01 +0000
Subject: [PATCH 6/8] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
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
Message-Id: <20261207-t2n_bringup-v1-6-16d01baa330a@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=11786;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=4h793vfve4j6l4EmcK3X9CjRT0OQtIG7+zV8+cJfaVE=;
 b=cr2px7tgH8KugwN7iPhUmX06XZ8ESZfFa8I95s/p0waatNLfiu4vIZK3NMm0mA6UPoWWdvVTi
 D65HKS+K9L3CBbZCYU3KqR00BHHd5rNTT0HeeO32KBeHr4FgWA6DvaQ
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add clock and reset support for the Renesas RZ/T2N (R9A07G076) SoC,
which uses the RZ/T2H-style block with its own register map.

Add the r9a07g076-cgc-clma driver, with PLL0/1/3/4 and LOCO sources,
PLL select muxes, the CA55 core dividers, the PCLK fixed-factor
clocks and the SCI1 asynchronous clock mux. SCIEXTCLK is optional. If
the board doesn't provide it, a 0 Hz fixed clock is registered so the
mux still has all its parents.

Only the SCI1 module clock is described for now. More can be added
as the corresponding drivers are enabled.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/clk/renesas/Kconfig              |   6 ++
 drivers/clk/renesas/Makefile             |   1 +
 drivers/clk/renesas/r9a07g076-cgc-clma.c | 151 +++++++++++++++++++++++++++++++
 drivers/clk/renesas/renesas-cpg-mssr.c   |  36 +++++++-
 drivers/clk/renesas/renesas-cpg-mssr.h   |   2 +
 5 files changed, 192 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/renesas/Kconfig b/drivers/clk/renesas/Kconfig
index 5004bfb07e6c..b89515eba652 100644
--- a/drivers/clk/renesas/Kconfig
+++ b/drivers/clk/renesas/Kconfig
@@ -40,6 +40,7 @@ config CLK_RENESAS
 	select CLK_R9A07G043 if ARCH_R9A07G043
 	select CLK_R9A07G044 if ARCH_R9A07G044
 	select CLK_R9A07G054 if ARCH_R9A07G054
+	select CLK_R9A07G076 if ARCH_R9A07G076
 	select CLK_R9A08G045 if ARCH_R9A08G045
 	select CLK_R9A08G046 if ARCH_R9A08G046
 	select CLK_R9A09G011 if ARCH_R9A09G011
@@ -200,6 +201,11 @@ config CLK_R9A07G054
 	bool "RZ/V2L clock support" if COMPILE_TEST
 	select CLK_RZG2L
 
+config CLK_R9A07G076
+	bool "RZ/T2N clock support" if COMPILE_TEST
+	select CLK_RENESAS_CPG_MSSR
+	select CLK_RZT2H
+
 config CLK_R9A08G045
 	bool "RZ/G3S clock support" if COMPILE_TEST
 	select CLK_RZG2L
diff --git a/drivers/clk/renesas/Makefile b/drivers/clk/renesas/Makefile
index f76ae538d712..177ab509a6d2 100644
--- a/drivers/clk/renesas/Makefile
+++ b/drivers/clk/renesas/Makefile
@@ -37,6 +37,7 @@ obj-$(CONFIG_CLK_R9A06G032)		+= r9a06g032-clocks.o
 obj-$(CONFIG_CLK_R9A07G043)		+= r9a07g043-cpg.o
 obj-$(CONFIG_CLK_R9A07G044)		+= r9a07g044-cpg.o
 obj-$(CONFIG_CLK_R9A07G054)		+= r9a07g044-cpg.o
+obj-$(CONFIG_CLK_R9A07G076)		+= r9a07g076-cgc-clma.o
 obj-$(CONFIG_CLK_R9A08G045)		+= r9a08g045-cpg.o
 obj-$(CONFIG_CLK_R9A08G046)		+= r9a08g046-cpg.o
 obj-$(CONFIG_CLK_R9A09G011)		+= r9a09g011-cpg.o
diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/renesas/r9a07g076-cgc-clma.c
new file mode 100644
index 000000000000..5ca732b19903
--- /dev/null
+++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
@@ -0,0 +1,151 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * r9a07g076 Clock Generation Circuit / Monitor Circuit
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ *
+ */
+
+#include <linux/array_size.h>
+#include <linux/clk-provider.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/types.h>
+
+#include <dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h>
+#include "renesas-cpg-mssr.h"
+#include "rzt2h-cgc-clma.h"
+
+#define SEL_PLL		CONF_PACK(SCKCR, 22, 1)
+
+#define DIVCA55C0	CONF_PACK(SCKCR2, 8, 1)
+#define DIVCA55C1	CONF_PACK(SCKCR2, 9, 1)
+#define DIVCA55S	CONF_PACK(SCKCR2, 12, 1)
+
+#define SELSCI1ASYNC	CONF_PACK(SCKCR3, 8, 2)
+
+enum clk_ids {
+	/* Core Clock Outputs exported to DT */
+	LAST_DT_CORE_CLK = R9A07G076_CLK_PCLKM,
+
+	/* External Input Clocks */
+	CLK_EXTAL,
+	CLK_SCIEXTCLK,
+
+	/* Internal Core Clocks */
+	CLK_LOCO,
+	CLK_PLL0,
+	CLK_PLL1,
+	CLK_PLL1D20,
+	CLK_PLL3,
+	CLK_PLL4,
+	CLK_SEL_CLK_PLL0,
+	CLK_SEL_CLK_PLL1,
+	CLK_SEL_CLK_PLL3,
+	CLK_SEL_CLK_PLL4,
+	CLK_PLL4D32,
+	CLK_PLL4D25,
+	CLK_SCI1ASYNC,
+
+	/* Module Clocks */
+	MOD_CLK_BASE,
+};
+
+static const struct clk_div_table dtable_1_2[] = {
+	{0, 2},
+	{1, 1},
+	{0, 0},
+};
+
+/* Mux clock tables */
+static const char * const sel_clk_pll0[] = { ".loco", ".pll0" };
+static const char * const sel_clk_pll1[] = { ".loco", ".pll1" };
+static const char * const sel_clk_pll3[] = { ".loco", ".pll3" };
+static const char * const sel_clk_pll4[] = { ".loco", ".pll4" };
+/* 75 MHz, 80 MHz, 96 MHz or the external SCIEXTCLK (up to 20 MHz) */
+static const char * const sel_sciasync[] = {
+	".pll4d32", ".pll1d20", ".pll4d25", "sciextclk"
+};
+
+static const struct cpg_core_clk r9a07g076_core_clks[] __initconst = {
+	/* External Clock Inputs */
+	DEF_INPUT("extal", CLK_EXTAL),
+	DEF_INPUT("sciextclk", CLK_SCIEXTCLK),
+
+	/* Internal Core Clocks */
+	DEF_RATE(".loco", CLK_LOCO, 240 * 1000),
+	DEF_FIXED(".pll0", CLK_PLL0, CLK_EXTAL, 1, 48),
+	DEF_FIXED(".pll1", CLK_PLL1, CLK_EXTAL, 1, 64),
+	DEF_FIXED(".pll3", CLK_PLL3, CLK_EXTAL, 1, 40),
+	DEF_FIXED(".pll4", CLK_PLL4, CLK_EXTAL, 1, 96),
+
+	DEF_MUX(".sel_clk_pll0", CLK_SEL_CLK_PLL0, SEL_PLL,
+		sel_clk_pll0, ARRAY_SIZE(sel_clk_pll0), CLK_MUX_READ_ONLY),
+	DEF_MUX(".sel_clk_pll1", CLK_SEL_CLK_PLL1, SEL_PLL,
+		sel_clk_pll1, ARRAY_SIZE(sel_clk_pll1), CLK_MUX_READ_ONLY),
+	DEF_MUX(".sel_clk_pll3", CLK_SEL_CLK_PLL3, SEL_PLL,
+		sel_clk_pll3, ARRAY_SIZE(sel_clk_pll3), CLK_MUX_READ_ONLY),
+	DEF_MUX(".sel_clk_pll4", CLK_SEL_CLK_PLL4, SEL_PLL,
+		sel_clk_pll4, ARRAY_SIZE(sel_clk_pll4), CLK_MUX_READ_ONLY),
+
+	DEF_FIXED(".pll4d32", CLK_PLL4D32, CLK_SEL_CLK_PLL4, 32, 1),
+	DEF_FIXED(".pll1d20", CLK_PLL1D20, CLK_SEL_CLK_PLL1, 20, 1),
+	DEF_FIXED(".pll4d25", CLK_PLL4D25, CLK_SEL_CLK_PLL4, 25, 1),
+
+	DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
+		sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
+
+	/* Core output clk */
+	DEF_DIV("CA55C0", R9A07G076_CLK_CA55C0, CLK_SEL_CLK_PLL0, DIVCA55C0,
+		dtable_1_2),
+	DEF_DIV("CA55C1", R9A07G076_CLK_CA55C1, CLK_SEL_CLK_PLL0, DIVCA55C1,
+		dtable_1_2),
+	DEF_DIV("CA55S", R9A07G076_CLK_CA55S, CLK_SEL_CLK_PLL3, DIVCA55S,
+		dtable_1_2),
+	DEF_FIXED("PCLKAH", R9A07G076_CLK_PCLKAH, CLK_SEL_CLK_PLL1, 4, 1),
+	DEF_FIXED("PCLKAM", R9A07G076_CLK_PCLKAM, CLK_SEL_CLK_PLL1, 8, 1),
+	DEF_FIXED("PCLKAL", R9A07G076_CLK_PCLKAL, CLK_SEL_CLK_PLL1, 16, 1),
+	DEF_FIXED("PCLKH", R9A07G076_CLK_PCLKH, CLK_SEL_CLK_PLL1, 8, 1),
+	DEF_FIXED("PCLKM", R9A07G076_CLK_PCLKM, CLK_SEL_CLK_PLL1, 16, 1),
+};
+
+static const struct mssr_mod_clk r9a07g076_mod_clks[] __initconst = {
+	DEF_MOD("sci1fck", 9, CLK_SCI1ASYNC),
+};
+
+static struct clk * __init
+r9a07g076_cpg_clk_register(struct device *dev, const struct cpg_core_clk *core,
+			   const struct cpg_mssr_info *info,
+			   struct cpg_mssr_pub *pub)
+{
+	u32 offset = GET_REG_OFFSET(core->conf);
+	void __iomem *base = RZT2H_REG_BLOCK(offset) ? pub->base1 : pub->base0;
+	void __iomem *addr = base + RZT2H_REG_OFFSET(offset);
+
+	switch (core->type) {
+	case CLK_TYPE_RZT2H_DIV:
+		return rzt2h_div_clk_register(dev, core, addr, pub);
+	case CLK_TYPE_RZT2H_MUX:
+		return rzt2h_mux_clk_register(dev, core, addr, pub);
+	default:
+		return ERR_PTR(-EINVAL);
+	}
+}
+
+const struct cpg_mssr_info r9a07g076_cpg_mssr_info = {
+	/* Core Clocks */
+	.core_clks = r9a07g076_core_clks,
+	.num_core_clks = ARRAY_SIZE(r9a07g076_core_clks),
+	.last_dt_core_clk = LAST_DT_CORE_CLK,
+	.num_total_core_clks = MOD_CLK_BASE,
+
+	/* Module Clocks */
+	.mod_clks = r9a07g076_mod_clks,
+	.num_mod_clks = ARRAY_SIZE(r9a07g076_mod_clks),
+	.num_hw_mod_clks = 16 * 32,
+
+	.reg_layout = CLK_REG_LAYOUT_RZ_T2N,
+	.cpg_clk_register = r9a07g076_cpg_clk_register,
+};
diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index e8b6da7f35b8..788502da57c9 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.c
+++ b/drivers/clk/renesas/renesas-cpg-mssr.c
@@ -112,6 +112,25 @@ static const u16 mstpcr_for_rzt2h[] = {
 	RZT2H_MSTPCR(1, 0x334), /* MSTPCRN */
 };
 
+static const u16 mstpcr_for_rzt2n[] = {
+	RZT2H_MSTPCR(0, 0x300), /* MSTPCRA */
+	RZT2H_MSTPCR(0, 0x304), /* MSTPCRB */
+	RZT2H_MSTPCR(0, 0x308), /* MSTPCRC */
+	RZT2H_MSTPCR(0, 0x30c), /* MSTPCRD */
+	RZT2H_MSTPCR(0, 0x310), /* MSTPCRE */
+	0,
+	RZT2H_MSTPCR(1, 0x318), /* MSTPCRG */
+	RZT2H_MSTPCR(0, 0x31c), /* MSTPCRH */
+	RZT2H_MSTPCR(1, 0x320), /* MSTPCRI */
+	RZT2H_MSTPCR(0, 0x324), /* MSTPCRJ */
+	0,
+	RZT2H_MSTPCR(0, 0x32c), /* MSTPCRL */
+	RZT2H_MSTPCR(0, 0x330), /* MSTPCRM */
+	RZT2H_MSTPCR(1, 0x334), /* MSTPCRN */
+	RZT2H_MSTPCR(0, 0x338), /* MSTPCRO */
+	RZT2H_MSTPCR(1, 0x33c), /* MSTPCRP */
+};
+
 /*
  * Standby Control Register offsets (RZ/A)
  * Base address is FRQCR register
@@ -146,7 +165,7 @@ static const u16 mrcr_for_rzt2h[] = {
 	0x250,	/* MRCTLE */
 	0x254,	/* Reserved */
 	0x258,	/* Reserved */
-	0x25C,	/* Reserved */
+	0x25C,	/* MRCTLH: RZ/T2N only */
 	0x260,	/* MRCTLI */
 	0x264,	/* Reserved */
 	0x268,	/* Reserved */
@@ -270,7 +289,7 @@ static void cpg_rzt2h_mstp_delay(u32 idx, bool bit_valid)
 
 static inline bool cpg_is_rzt_layout(enum clk_reg_layout layout)
 {
-	return layout == CLK_REG_LAYOUT_RZ_T2H;
+	return layout == CLK_REG_LAYOUT_RZ_T2H || layout == CLK_REG_LAYOUT_RZ_T2N;
 }
 
 static int cpg_mstp_clock_endisable(struct clk_hw *hw, bool enable)
@@ -885,7 +904,7 @@ static int cpg_mssr_reset_controller_register(struct cpg_mssr_priv *priv)
 	 * which allows control resets of certain modules.
 	 * The number of resets is not equal to the number of module clocks.
 	 */
-	if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
+	if (cpg_is_rzt_layout(priv->reg_layout)) {
 		priv->rcdev.ops = &cpg_mrcr_reset_ops;
 		priv->rcdev.nr_resets = ARRAY_SIZE(mrcr_for_rzt2h) * 32;
 	} else {
@@ -1074,6 +1093,12 @@ static const struct of_device_id cpg_mssr_match[] = {
 		.data = &r8a779h0_cpg_mssr_info,
 	},
 #endif
+#ifdef CONFIG_CLK_R9A07G076
+	{
+		.compatible = "renesas,r9a07g076-cpg-mssr",
+		.data = &r9a07g076_cpg_mssr_info,
+	},
+#endif
 #ifdef CONFIG_CLK_R9A09G077
 	{
 		.compatible = "renesas,r9a09g077-cpg-mssr",
@@ -1113,7 +1138,7 @@ static int cpg_mssr_suspend_noirq(struct device *dev)
 
 		if (priv->reg_layout == CLK_REG_LAYOUT_RZ_A)
 			val = readb(priv->pub.base0 + priv->control_regs[reg]);
-		else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H)
+		else if (cpg_is_rzt_layout(priv->reg_layout))
 			val = cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
 		else
 			val = readl(priv->pub.base0 + priv->control_regs[reg]);
@@ -1324,6 +1349,9 @@ static int __init cpg_mssr_common_init(struct device *dev,
 	} else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
 		priv->control_regs = mstpcr_for_rzt2h;
 		priv->reset_regs = mrcr_for_rzt2h;
+	} else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2N) {
+		priv->control_regs = mstpcr_for_rzt2n;
+		priv->reset_regs = mrcr_for_rzt2h;
 	} else if (priv->reg_layout == CLK_REG_LAYOUT_RCAR_GEN4) {
 		priv->status_regs = mstpsr_for_gen4;
 		priv->control_regs = mstpcr_for_gen4;
diff --git a/drivers/clk/renesas/renesas-cpg-mssr.h b/drivers/clk/renesas/renesas-cpg-mssr.h
index dc3015b3032d..2737b92ef25c 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.h
+++ b/drivers/clk/renesas/renesas-cpg-mssr.h
@@ -117,6 +117,7 @@ enum clk_reg_layout {
 	CLK_REG_LAYOUT_RZ_A,
 	CLK_REG_LAYOUT_RCAR_GEN4,
 	CLK_REG_LAYOUT_RZ_T2H,
+	CLK_REG_LAYOUT_RZ_T2N,
 };
 
     /**
@@ -210,6 +211,7 @@ extern const struct cpg_mssr_info r8a779a0_cpg_mssr_info;
 extern const struct cpg_mssr_info r8a779f0_cpg_mssr_info;
 extern const struct cpg_mssr_info r8a779g0_cpg_mssr_info;
 extern const struct cpg_mssr_info r8a779h0_cpg_mssr_info;
+extern const struct cpg_mssr_info r9a07g076_cpg_mssr_info;
 extern const struct cpg_mssr_info r9a09g077_cpg_mssr_info;
 
 void __init cpg_mssr_early_init(struct device_node *np,

-- 
2.43.0

