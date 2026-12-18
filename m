Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624499;
	b=plw4AaF348Nurz+u2/WFrTjTsXJnkkzhwFu9rbWEh8DgsMjKyzJSSPKtQxOTYDivqwuO
	 JlZkdLlCJPtDybJf8K6mIH1laPjwteeiwoLTZ08EFwbYUUiXI1TjKiJi6KSgAjieyZ816
	 8QQgGVnDF1BJ0IOju92Vd5QlsHbKPnjJFaY2M3MtCq0ia0xpEO1wRzxlSEPiXlViyhmgC
	 ivp9ee0sh93UZqL4D6xXnCBEQRH1yhG77lDSKQp7PKGeo1oLomGF//J17DxzWk9fPnhRj
	 2J/DOrJLqgHgoowMMhwP0hrJBruz1Vklb8z0aDpseydRTzMfQQ90IyTOzZbKg0xrRzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qP731NtQYEQ7V76rN8JTp6aNGNz0plUxVY7hvTDYeSI=;
	b=vUQQlrypFUhhBTyQcB1jTUdBO/Xv9vemxevIIxQGjoUTAgmb5Rq369v+oWrRkw48R/W8
	 KuFCcYXuICeof+3GOXw9pw2a6UAOgOloOPKEUh9YfaK3VulYP9+SbrWz/49MpLYwyARme
	 UN2jbGxNrImVWFBVYb4EpMkNdhu6sGGa0PATcbSb+HSnxy/sdHx2I+HcZM1DBRIZya0EY
	 63hscr97Ut3O4IOkaVPsBPbevQBilXjeVAtWNgjNMt2dzgCl61eAvXxjKqLKP8UynV9QC
	 k4l6IJlD+UfchrKaJOMz/2FC8geKKyOOzhLGzA3W0NndgznkCSuEkbSNKezjmUvq9Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFhey635;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA46606A6B6
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA46606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFhey635
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a358881793so1515774f8f.0
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 12:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624498; x=1798229298; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qP731NtQYEQ7V76rN8JTp6aNGNz0plUxVY7hvTDYeSI=;
        b=mFhey635GG8B+NezDjB3Kzp+KvHYwWpxuHg2lqprOOFeqqI5mUuXToswve5RO8/+7w
         oPIPkpMU6203MVDNPhR8wsU7TMr/T4WxaF6q85QWpcxxfhZSvI+IFytzaPQx6JwgR94u
         GH3nO8q/NyUR/ts07NWhzVzuo/VHxd1po00qkCs8UQmQd/fGRaoYDXl74msygJMZ/xv+
         Gb427rOfnMgByOBAF3lxDDVESEnYvVupyNkuKt8BdPisExrXd0j1+4LvbKzZ4z9/A7Td
         AemLQBvHkpjR4+NIvn0FveBVnySOXVD1Pg16RVV1vhweOXUGCNWDEmK5mAdUJuAgqx5n
         3/tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624498; x=1798229298;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qP731NtQYEQ7V76rN8JTp6aNGNz0plUxVY7hvTDYeSI=;
        b=AynofYKju54BvtZ2jKpfI9ztKaSu+afDifeZxZhZDHrdJ93QOJVtJs4USqfyx0mT2c
         6lizzfqvy3ZMZSBKpj+HHMDhyB43Udg3o0Z68Yq5qMh87FH0Nh9cVnbNiUbwPw5ZIXA7
         fgEt5uJ3hXyNtJsmUsW5/y699YmcQ7/iVuF/E2EHnwkcB2sjYlWdnbe2s8zjgSliXPtB
         VeFZdhNzsfrNoDLosHQ5lbIqQHi1S7nC8unNLeBQQBMMh0Tpfs8W7VqC6t+ckUphzsSI
         8X3qRL8qh22l1Eb8K/HT12ftavZx5KxATVvVt1vEBuYZp2pyLIEMH01xTGvkdtuHVtR7
         Nnkw==
X-Forwarded-Encrypted: i=1; AL+hErHzv/1opwnUd3xOPbZ95Jo6ueQ1JYVWKTyr1IOZS1/j4GbMW64wiZStF4/tkh05aJhAOb6TBqKa8eHCQek=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7hDAgvTBvC8pdqqoPLR/1S4rtcNGl8uwhY35Gh4+Fl1OaQbzI
	MD9Yg5izJtbx1i2OKO4GDbPD8RivxH0Tz77p8Q4p6PYuvGqC8JKuzVfB
X-Gm-Gg: AZFdTZdkvvXXq7QyyqT9H9Pcajs8ooSGm9PnIMpI2nZdKv7+Ic2VDLjqY530kS9n2kq
	CMzSHdfMiFjNmhtftV3riOD+8kLNCBXntPze0J/O7gz190DdpPdIi10iEogaL7k7EHTX+peFLIa
	DNIHTIYUQXio37SABctgYVvlEeN6k4GUcApGUcfLiWG+lOPYRwvoFMBvuwzKzxlVvTt8WjiO3s/
	B186YlNGTFnprK6xY12lxKc+wThXN30e1pDx33FTChAajuRFFwxcbMNBiubT3/NDuXBTWH7qg5T
	qSHA9rcZdQ8CN3iGs/fCP7EdSQEkMbJDQ/ag2yKhyksOK0bkWMcM3WpfJBb8kFXkaqDHpA6TXnL
	6GOLIwUs/GP8CdOHYtVeAWVGWCPrvULE3h+JhkiyKP07LAnAjlK3QUCtdsURhvMfcNG4I6WZ61T
	NgK1Y5hdRZOBBw5k0gytlIgYRI+svdjjrV5OL/t72cU9jzkeuiUfcag68LMHTh3ZSiCxl1H9IWh
	kTfr8R7YGQniKZGikMum5UApVqVEVdtigrOtCUPpM4ftUB7PekEFNhIkEQoM/ESIhWm/GRCi8sS
	QYFoJRt8J+vzQrEIAa5zMwoIK0DFpfTCUwqGLgZX5odRUereLEiUetdk9w87P5aGYrV86RWGR/5
	ldNLnlGLIFrA=
X-Received: by 2002:a05:6000:2008:b0:4bf:2f54:8389 with SMTP id ffacd0b85a97d-4ed70addcdbmr6320160f8f.9.1797624497772;
        Fri, 18 Dec 2026 12:08:17 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:17 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:14 +0000
Subject: [PATCH v2 5/9] clk: renesas: cpg-mssr: Handle RZ/T2H reset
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
Message-Id: <20261218-t2n_bringup-v2-5-ffed55f99d27@bp.renesas.com>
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
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=4072;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=wvceC3GIAs3cDbqeyPL/+huRystJ9Vp/4q8WNsbKlGQ=;
 b=5OXxLNxejCG2GnJdTxU7FPrmn865dl1AUU/dzTw1e8227PRPMMR/EUySSTznN/oNzC/FlRTMd
 AhIaw/H64tXAc6zEm3brhv5PcOjPbe1H90t2FQhJQMRgsczlbYybDU9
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
v2
- New patch
---
 drivers/clk/renesas/renesas-cpg-mssr.c | 55 +++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index 847e2b586f57..0946bdac6299 100644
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

-- 
2.43.0

