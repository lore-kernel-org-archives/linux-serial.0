Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790008;
	b=pKAPnR2xOPnatP4vYDiWPjsYMtLs85lkJ5lUyVsQdMJawCNv8k1P5iRWQCPZlmJZIPaN
	 8INK2LljxCt/XwPnrcNet+gWQuKSEOoP3ENVr3mL4XQPOUAtvJY0bDLZ5OjAhGPMnvqc7
	 HVP97suMMwp472ScH/sH+qnRbp50dm5+DM+LOrKY6OKElq5bob8D+xkp1+0CCKKYff9L+
	 J22PA4KJH9f5NgtxhZVCXRN1LYiMEzTKgONd8gGE67IHaZ2uMmcdRUtxbNW5u0k7ti55K
	 PQ2Ql35ecCApB9jV0F7kCsllQZ3Wbq9P6EMLDBULwK7qqydAT5klUG+i6FeefMF/EhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RoiZbmkNYJpdia1IaHtqjJ+vBgH9JUXf1s4GZtlFK48=;
	b=MjX8lfaYIx7638we4J1f/x8H791VFq/0+lpQHLshXltsHio1jG6huazpkNW4vkVlTBes
	 zu0JbDPO7dc4Um8hFee9n8wzrxbEQOAbjLAECla+kOVlFj1sDAmkW09sxLbBeC44pCXTh
	 AbIs7VKhZLyoZnENRL550kPtfcp1uvBynmGECGmIeMMCp6LMjv38rRBMi4wP/HGzONM+1
	 hMH0l47Lp5zlbfd9rvPWursb8PuqilTlIu2sWMGp/YxyEpdDQoW2iWKUAnPhXxkrRs6k+
	 MlW8oD4P1eCg905u/iCqicWn2AFveC2ZrEN2gr/yCkXJZgk98FcxXJ1YkXN7L5BZT7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CI+oiC3U;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B41606A33C
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B41606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CI+oiC3U
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef23c94113so655619f8f.1
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 10:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790006; x=1798394806; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RoiZbmkNYJpdia1IaHtqjJ+vBgH9JUXf1s4GZtlFK48=;
        b=CI+oiC3UEzB1ZsJ+X+AlyyDPmxUHwTb4+9nqosBnvJOzXUWB1s6Ar5xGPMgR37C7mW
         KrlIX/vEHmGpDyw/wYJXNC2Fz872ibcaAi8SjeWrjGDgBbNyJmQQGzka2V2vLG2ZpElC
         MT+01B3CHTAW3VLUwanRJ9MyzgTkexk3FNAhTmoKMdp9c0xewEZA1lkcDJp6RM8mQ1yD
         KFLGukd9DtmiCFf67j0a/R4qSK+Hw5Bafd4UGGsWK//dKJS1euxtmRbP1YDBbHvYNhcG
         ea1TA9g3oS6dYMpAHWmANPdjCiHHy2KwwNhg/VOvprnBnxFE+iKTU1vQu/G2MqyLNkRO
         lR8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790006; x=1798394806;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RoiZbmkNYJpdia1IaHtqjJ+vBgH9JUXf1s4GZtlFK48=;
        b=fXC/LjWL+74mufyqCyzAVN1yyKylUkJ9kKM9Lx23QMqOP4INtKPcFca5J719l6iNkF
         zMnaztR6LiuIpFOt54kJ1+myUFkCoUiC2C134//ess2oGTOrQ7/zl1I6x35tfuzrbRww
         9jKNzv+MN2Vmn1Q0DyLKnXMSQohDHB6mPYXgXQWKaFNUP5wTjx5Ur2hoN5QDD6CVBNz8
         vv/zxsjlR/mK9IMxDK1PBnvgJ177QsleHDmH1U0c3DRA+X40QgL5vT3LHAnGXA8zTa7M
         eBM/rE3fawqQzopCUpcskxdy/StIPzEDS+iZZl1BYQfrz82bo79xJ2MmtX5lT9uhi6h1
         1VJA==
X-Forwarded-Encrypted: i=1; AL+hErHgQcSodtMo73RqR8Sux9NYE7eXJ7/IWaK24dgy9jiE8tV6BA1UTmx3F6J1jbbfuLVC75nOTC8pScr1sIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlF/X7tZML+xByJ1VkjMIwaavXt1+Ee2dfZWimzVbcJR0oC2BD
	7KiD0Bbs422LMP8HUbq3RWEKqVmAWZBOncqoE2nTkHc72cYp+GtcClol
X-Gm-Gg: AZFdTZffg/1E4aN7PYsnPLHAX4WvRxLK8daSnOsDR8IeryrJ1FfMI0YyMLIhYS8hSuL
	VyZB4XtkXlyXotaB9P6QCAuNUY/RH8OyLfrubIhYV7svwE3JUvBMJzwUfgDRtWSDgg/ZXITGJy2
	oUAaG5NzJA+47EcprvkJPEwR4YO9noR57q3XMSxErOQnFHv9ohzV983T+oJOk48+0jh+8y+V4Wj
	vcXz6/KicJQNbRZovsIaYTKXKSfsw9S9/HVdZV5Wi4W5JTNozmszUNUQYML4IPUGIOql8kQinpv
	LLrjM9mtZVtbXo9Bqrvqt/Q64zHN+cSiQGAol0C/MwtEYCiWseA0v5HkNVTacqGPuewVoleAqSb
	PRAgIpPwWD+aitZFIrkArGsvl39e2PZhu6Olg8d/pbTq6ZbFUJoEyBtjcHVP2tnyZYUbdsRJ2aw
	MUceu61UqAzOkCwrpKqQ29IP5KBh1UtmrfXkgxcxIP9PSg5/14jWGTf/fDHZAX9tl4qtUP5+LoL
	N5JefzULJQcwj7VlgVTxV+C5/66ebfXv8Y8exOIwOOcD63Oi7LZr4wCTrcQwyRJg8mbAIlZk/OS
	97QHrGtw3tBcWniuZUrLdR7sb6CRyLi1c2Ggo0jZVTtSrMY4dbdNc6osiD9xiCbwqxWPymzVMRZ
	jjkoHvDoLCnc=
X-Received: by 2002:a05:600c:a00e:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdb2482340mr85471395e9.0.1797790006259;
        Sun, 20 Dec 2026 10:06:46 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:45 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:39 +0000
Subject: [PATCH v3 5/9] clk: renesas: cpg-mssr: Handle RZ/T2H reset
 registers in second bank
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
Message-Id: <20261220-t2n_bringup-v3-5-0c49efc7d5f2@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=4634;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=zTy8Kak/BBtNAX2wMPoBw4CbjnF4kLhI3oKzd5wz88g=;
 b=D0QZqdKqg9+z0nOtK741JdvhU1xhD0jwyEi8nGNoB0VOOyJ/Fo1GRJVw6OEGVY2u8gG+IWO2J
 jDvdtInumozBdQa4OZPKh2ZCHWF8quw4jMALG3RGqYoWIeqmiMOtL2B
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

On RZ/T2H, MRCTLI is located in the second register bank, like some of
the MSTPCR registers. The reset code always accesses the reset
registers through the first bank, so asserting, deasserting or reading
the status of resets controlled by MRCTLI touches the wrong address.

Add a helper that selects the register bank from the block encoding
used by RZT2H_MSTPCR(), and use it for both the module stop and the
reset registers. Encode the register block in the mrcr_for_rzt2h[]
entries, and add a dedicated status callback for the MRCR reset ops.

Fixes: 3b37979dcbef ("clk: renesas: cpg-mssr: Add module reset support for RZ/T2H")
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- Reject reset indices that map to a zero register offset in
  cpg_mssr_reset_xlate() as the mrcr_for_rzt2h[] array has
  zero entries for reserved reset groups.
v2
- New patch
---
 drivers/clk/renesas/renesas-cpg-mssr.c | 61 ++++++++++++++++++++++------------
 1 file changed, 40 insertions(+), 21 deletions(-)

diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index 847e2b586f57..359d215b3bfd 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.c
+++ b/drivers/clk/renesas/renesas-cpg-mssr.c
@@ -139,19 +139,19 @@ static const u16 srcr_for_gen4[] = {
 };
 
 static const u16 mrcr_for_rzt2h[] = {
-	0x240,	/* MRCTLA */
-	0x244,	/* Reserved */
-	0x248,	/* Reserved */
-	0x24C,	/* Reserved */
-	0x250,	/* MRCTLE */
-	0x254,	/* Reserved */
-	0x258,	/* Reserved */
-	0x25C,	/* Reserved */
-	0x260,	/* MRCTLI */
-	0x264,	/* Reserved */
-	0x268,	/* Reserved */
-	0x26C,	/* Reserved */
-	0x270,	/* MRCTLM */
+	RZT2H_MSTPCR(0, 0x240),	/* MRCTLA */
+	0,
+	0,
+	0,
+	RZT2H_MSTPCR(0, 0x250),	/* MRCTLE */
+	0,
+	0,
+	0,
+	RZT2H_MSTPCR(1, 0x260),	/* MRCTLI */
+	0,
+	0,
+	0,
+	RZT2H_MSTPCR(0, 0x270),	/* MRCTLM */
 };
 
 /*
@@ -236,20 +236,22 @@ struct mstp_clock {
 
 #define to_mstp_clock(_hw) container_of(_hw, struct mstp_clock, hw)
 
-static u32 cpg_rzt2h_mstp_read(struct cpg_mssr_priv *priv, u16 offset)
+static void __iomem *cpg_rzt2h_reg_addr(struct cpg_mssr_priv *priv, u16 offset)
 {
 	void __iomem *base =
 		RZT2H_MSTPCR_BLOCK(offset) ? priv->pub.base1 : priv->pub.base0;
 
-	return readl(base + RZT2H_MSTPCR_OFFSET(offset));
+	return base + RZT2H_MSTPCR_OFFSET(offset);
 }
 
-static void cpg_rzt2h_mstp_write(struct cpg_mssr_priv *priv, u16 offset, u32 value)
+static u32 cpg_rzt2h_mstp_read(struct cpg_mssr_priv *priv, u16 offset)
 {
-	void __iomem *base =
-		RZT2H_MSTPCR_BLOCK(offset) ? priv->pub.base1 : priv->pub.base0;
+	return readl(cpg_rzt2h_reg_addr(priv, offset));
+}
 
-	writel(value, base + RZT2H_MSTPCR_OFFSET(offset));
+static void cpg_rzt2h_mstp_write(struct cpg_mssr_priv *priv, u16 offset, u32 value)
+{
+	writel(value, cpg_rzt2h_reg_addr(priv, offset));
 }
 
 static void cpg_rzt2h_mstp_delay(u32 idx, bool bit_valid)
@@ -779,6 +781,17 @@ static int cpg_mssr_status(struct reset_controller_dev *rcdev,
 	return !!(readl(priv->pub.base0 + priv->reset_regs[reg]) & bitmask);
 }
 
+static int cpg_mrcr_status(struct reset_controller_dev *rcdev,
+			   unsigned long id)
+{
+	struct cpg_mssr_priv *priv = rcdev_to_priv(rcdev);
+	unsigned int reg = id / 32;
+	unsigned int bit = id % 32;
+	u32 bitmask = BIT(bit);
+
+	return !!(readl(cpg_rzt2h_reg_addr(priv, priv->reset_regs[reg])) & bitmask);
+}
+
 static int cpg_mrcr_set_reset_state(struct reset_controller_dev *rcdev,
 				    unsigned long id, bool set)
 {
@@ -795,7 +808,7 @@ static int cpg_mrcr_set_reset_state(struct reset_controller_dev *rcdev,
 
 	spin_lock_irqsave(&priv->pub.rmw_lock, flags);
 
-	reg_addr = priv->pub.base0 + priv->reset_regs[reg];
+	reg_addr = cpg_rzt2h_reg_addr(priv, priv->reset_regs[reg]);
 	/* Read current value and modify */
 	val = readl(reg_addr);
 	if (set)
@@ -856,7 +869,7 @@ static const struct reset_control_ops cpg_mrcr_reset_ops = {
 	.reset = cpg_mrcr_reset,
 	.assert = cpg_mrcr_assert,
 	.deassert = cpg_mrcr_deassert,
-	.status = cpg_mssr_status,
+	.status = cpg_mrcr_status,
 };
 
 static int cpg_mssr_reset_xlate(struct reset_controller_dev *rcdev,
@@ -871,6 +884,12 @@ static int cpg_mssr_reset_xlate(struct reset_controller_dev *rcdev,
 		return -EINVAL;
 	}
 
+	/* Zero entries are reserved groups, which would alias SCKCR at offset 0 */
+	if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H && !priv->reset_regs[idx / 32]) {
+		dev_err(priv->dev, "Reserved reset index %u\n", unpacked);
+		return -EINVAL;
+	}
+
 	return idx;
 }
 

-- 
2.43.0

