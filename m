Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894644;
	b=LkRhSW0P5C8TUNQsuFtXY7eDS2T9ZuS/RdUS28oZtvBfOczkQhXWdcHbITsgGpB4a0FV
	 gisxPC2P7CX3P5ks+tWa4C88KwWWqM8i0FrvFSFkHeZQ+Sylj0/Pnj9ETe9kxib95ASZS
	 OA5FqvVdS3ALQhi4JRi7tbaFdGPl8hx/F+r2ax632wFuIQuaCPFluwXGBvj6Eo3s8w/yA
	 Ht2qW2ycjq7tnKV1sfuzEei/bAn73m6CCRS7QnZs1SXuru/kDR/Xz/IrUCeJ7aHiAocYZ
	 fUHnVogOButiPBIQK+sRZB6OWBbb0UnLIk9FeaX4AJn+6vsEzApYwgOqLgOJ8V1jm/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
	b=UPgylnaAVGjhG+RQLP4xIfgoJlODvWCimtPxPyREY5Vx6/H7em9uu3U9NVl1Su9qWuBs
	 Lj8OfuzaMabbdaBD2htfm+vwWtjm9bi6GzMc4uCSXrNcC/ZzjsvDZjrgpDdX3iVuq7iMk
	 TzRzvc66VLvhmWMx1j0lt3TP1C8cjGrylv2TxTmu/ju3yvXx0RyprnD6ulpGVxFjkSJ69
	 Z7ZpFG1gu8pCXwaxNMZgRU09eOPQmTy7KWxnvRWfuYTuR4LvKvXE9kHper6uqFyT5MFHp
	 tHJiDjhr9lRhXPcBydj1FltR/K5rXoITCRCEjUgH8PXHGOpxXt+0oZDasxRdjhf7LDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfsUOeUX;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F7A60A261E
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 09:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F7A60A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfsUOeUX
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86103aaac12so458430a34.0
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 01:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894643; x=1797499443; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=DfsUOeUXpuGQ07BSTexQ1QNXQZkSfAHL4CuUwktTw5il3528F/HZFvXt22LFpKoEGm
         JG2yrJ4k5QspDZ2mUl5tXnMt6GTCvRAFfXcb/o+inqTLR8q+6Jz2d7luuNneXV8EJBFN
         0dIGqJ/aPmkMyJUqPKJP45+ZgCZ9+iuHRN8uHPNphMm7td3kbY3pYlxxTTXx3himlCN9
         eP3TlwOuUD3WvYK5f3IGmgUXMDYbLUyggGU6or1KqOooSW/eANL4H0RfQ/m7MtHy0Ak7
         45R6BHt/rf2EhS2v5E82YNlUA1zHas9O46iPHZI+k1I0gsTYJokIDA7rivJR7MBGw4jp
         wZ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894643; x=1797499443;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=onOeTHekLaQO0F31u4Nf/YlcOJ3tqlRK8lkqDuDwyO8blW9eqF9i5Uod/xqxri6ZTG
         LQiXCI9sr1zbwCYuWqELC8p3vu6OMgtYz0CCg2vcKgob7LuRUtXMVhVu1akUD6Ybbz0J
         XGA1oPVrtYvKUcpGOFQh8RVsKnEp7lMrSbAym45fjIsayDxMvXaeRuX7qCFkU5EkOlwN
         qRgAqHrtBgIBHY+IwT0AnYW4XFJSfGeANxr7v/tWcNDi7bByE2y8/EENy932dPp2muoi
         WOqM2u+An6EMXHJJSe4MV7ynStondjwO1fJhIMqU9ENNJ+barOJEWjZ0v3ahQi3Myc0N
         uxDA==
X-Forwarded-Encrypted: i=1; AL+hErFTzO5A7tI2ASruXZcV3HPems+Vwy4Am6jlfhssyjvde49H8WotISuT/H1Mr+hCm+6ydmOCV7vHzpqlHvw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8koJeO3W6HXGCAmSdoHUcmgqOYB5y8LI2asEF677BZPoecRI3l
	FEt/f3S/ZLSNmgtrrB+ZQCHp4W2JWdxAZow1+MvzfZr5tiirALmGRtHC
X-Gm-Gg: AZFdTZd4WUt8+XclsJVaOa/w6gFmghSqo8B2MzePu4rhbytVacWanQy5PeQDbT7Qg5T
	nkG9cVCuJTCr2yFFKTsKueGuemSfarHgCaRFiuARLH0RgiGyBetzUDzQag3rx6z2F4MgRIxcbOr
	oFbNH0XgjEGamy6r74CktghD8aKGILXDm7Sxa34BbQfv3RcwXIwzxzM3Z4OsDT4DRpG3VS2Hm02
	YpwxjjPRsirMLY/jF/2Ur2FmQ5iNop0gPiI3gPh5TDRYGT9jCRPf9mXQun2dtTfZnbe2mOATHEk
	En96XapFrxuRz1AVj246SsXcA6WIPNWjkRFfvZUpB7+8wadDOqhOILU9bmi+x1OepuOi1UWl3+m
	Ohg2DwU7Cm3yDBlDRMfWDzpoja9S9VGvErsoKEmSdvd3m8qYq1hmPhH0KZh7ZzuDfjmL+mwtanA
	TjDTJHnb4blrBbKw6utrHJe7xCfXmV+HFrGn8O+cnhWjyvAiLU1bSBSdSjxlLsN8J58p/MvDHcb
	ojQeCqSho78u/CWq0GFIx2QF0CFgGVYtddBU/sNP5fJeuE7keiqxQFmNJddzzXPFj9kB2HvUQVo
	4BfMgA9Im4twixeM9gdO//u9lk1dwefEg+jcrv+eqgjNBezEZcqyNW889iLmwiai8PAkspYJJNk
	20y7yD7p3Dtb1fih2Inbx+XPMjmbTvdgOj7kAh5E23iWUowA1Ud74o6YyEJCnI0iPUSzYSEKF2f
	cgxmF3Rx1dGuaxcUhE7945VxUb1WYG5HrunTepbWUNgrLWYZNfrHP3aN/dcBxpNomXeWRpSnKMj
	FQ=
X-Received: by 2002:a05:6830:6410:b0:864:4fd3:9cc4 with SMTP id 46e09a7af769-8644fd39f75mr880729a34.24.1796894642882;
        Thu, 10 Dec 2026 01:24:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:09 -0700
Subject: [PATCH v11 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
 depths through FCC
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-10-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The A523 UART integration, also used by A527 and T527, has 64-byte FIFOs
on UART0 and 128-byte FIFOs on UART1 through UART7. Each controller reports
its TX/RX FIFO depth in bits 31:8 of the FIFO Clock Control register at
offset 0xf0. The field holds a byte count, not a logarithmic encoding.

Read this field in the sunxi setup callback when platform data does not
provide a fixed FIFO size. A fixed size takes precedence, so H616 retains
its 256-byte configuration without accessing FCC. The probe has already
enabled the clocks and deasserted reset before invoking the callback.
Leave the FIFO clock-control bits untouched.

Use the shared DesignWare trigger setup to validate the depth and build
the FIFO-relative threshold table. Invalid depths fail probe before
registration instead of producing zero or truncated thresholds. The 8250
core derives the transmit load from the discovered depth.

Select this setup for the A523 compatible. Like H616, this integration
has Allwinner-specific debug-divisor and RS485 registers overlapping the
generic DesignWare feature probes. Use the common sunxi PIO setup,
BUSY-safe integer divisor programming and software RS485 handling. Keep
the APB clock gate enabled during termios updates with SKIP_SET_RATE.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 48f783651581..cbaf712afab8 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -44,6 +44,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Quirks */
 #define DW_UART_QUIRK_OCTEON		BIT(0)
 #define DW_UART_QUIRK_ARMADA_38X	BIT(1)
@@ -63,6 +67,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -666,7 +671,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
 	p->type = PORT_16550A;
 	p->flags |= UPF_FIXED_TYPE;
-	p->fifosize = data->pdata->fifo_size;
+
+	/* Apply given FIFO size or try to autodetect it */
+	if (data->pdata->fifo_size) {
+		p->fifosize = data->pdata->fifo_size;
+	} else {
+		u32 fcc = dw8250_readl_ext(p, SUNXI_UART_FCC);
+
+		p->fifosize = FIELD_GET(SUNXI_UART_FCC_FIFO_DEPTH, fcc);
+	}
 
 	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
 
@@ -915,6 +928,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
 	.setup = dw8250_sunxi_setup,
 };
 
+static const struct dw8250_platform_data dw8250_a523_data = {
+	.usr_reg = DW_UART_USR,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -967,6 +986,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

