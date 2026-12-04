Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380161;
	b=h+Oc9Q30a0HtaNE6yIt7migs/zUaMvPT1bhuU+r6ieE7it5I1Ghh6ILbqIy4SLlhB2nB
	 xnEeOS1Y24EaXZx/+khMnJFDiBFK+bMuIh4hdd2vdcqN7OEvOYu5Q5Upvt+lu7uc87SRd
	 0iJy1vCQZvH9okoWJpBsvnTgAExxnSthVOCIHWKRGAaoCn6z4qqKfK1i8sGLLOMg0jvzP
	 QsmnBkK+y6ubbq76pJUFprN/kxSewqHGpXIrk0fKdOYpqtsziWd8FLJNk+fGgGAVf2jjo
	 Yi8Ga193u5jZ73BfE8SkSfB9g6/M9xB33ITF1avlhd5GV+EkRNGrVJXCpFZT0H5R3GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
	b=4UGXS9uR3ks9pFaHPxS/CR/r2OlNC9bXZrY1xXp2kqJWDuFsvSA3i60v3qBydivKoXf3
	 uG7RqMahtQ6ujqz/6EmwvGCdd0ytmpnbJdkfjX5zmWFyuBbO1L5fhzm28TUVBhXqXHLqG
	 FejNYs7LlbN40G2Mmuaui3U1ft6BYNH9PQv+7eEZKvMg6WBXkr2LG4Gad2JL68l+9fFZk
	 9Fuea5fBjjx2Ft852ExK/VRczscH5aL1GtWmb7rb8v4PHjt2eKdAmCxMXIGWj/EHLahOc
	 F59ffGAFof0bFBGv4+4cCHDTzT9lwDdsFuJtFazQtIIw2DB/g/0lMJgoRCNATt9HQHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5INXJk7;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DFB60A2627
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09DFB60A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5INXJk7
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-843b6f8e2c7so1159702a34.1
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380160; x=1796984960; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
        b=V5INXJk7kD7+byQ2KsFi+OA9eFS0EUNdw6+JsIs5pFXxSvgl2jZ6DmySluXi7ko6Lx
         i87ji4xuYKSMt9fPlKrWbE7wlMicQMHzga9XQLuTVMHTy3RCAZ30+jQXPWSLNqIMH8Bz
         eDTjmT4AesLkQkVhEI/OOcjrqR3RmLQr9JtfndxPOz+FDbvJ7Q4WXYc9h4F8bHLYlcDI
         tiwpqU57RayQHbv7u8TzT0Pg1t3Ug4qsw9qTHfdNZvx+L5aaQYk+hfGIph+F/HEOrZxL
         m1IN8cnP51+aWBvav4PhqZ+AQaIupSM3/Fx/PcdDLkhVfdC7DYyLF31sgC4DxH9IlpGi
         zc+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380160; x=1796984960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
        b=KdAa5u6iEkKyJJLJRNZD0E0vpIcnmw4AVIhdmHTKL3NV13LWUkfcIpz+Uyz53LmfKt
         nlDinMn7PriJx+WTuvF45w/3iEw1T3h4TVUzCbIMBYukzFEFLD5igQO/fQn0YSCr7+b0
         mbQzwxJfienU1ygbCrIfahrbbOCKrca2gmROUOvpKiakWH0MUUg6iKHwEstjgfjYWorn
         bHh4DihklmED2lpzYczw6HxaV0VGR1ziUVtqvnfdvzSo5xpCXDExmwrDYeuf4CSa2FeS
         hWbf2/qAzvwdoZOhHqPKfne7e//FsGHZUVAG27VFxhv8tvCFhKx3W0013GTgaaeMYSc3
         KXmA==
X-Forwarded-Encrypted: i=1; AL+hErFsQENhCTV5gLQ3cMoap+hFJ2I1N5V4Z833j+q6vX/sQugzvojCtOOQ6KSmXrVN5sbJ1RL5OgSQknhRJhs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CJkay5Apsd2K+H6UgxT0P94Fopm0UE4+OH8pH/Rx7FEd4+vkO
	ZpQh3oNUk7fjA1HSbWV2VEYR/hzxMfLQzhQoeBzSFy5FguH+EmjDFTJO
X-Gm-Gg: AZFdTZf5nhQ3wzPZgWrXGdUP3Hss2O8l6RUMMHju5b3RFlWIqR/m/yrRUZV21MR/it4
	NcJ2mRLDPRTacjeA6Nn/CZ9TTJQrLkYdkJ2qQJ/W1jUaMyk/hGrRc/2IrRTKH5wBNNuZXd4Tyze
	nrmMgQxVaIg0EfkucyW0f63esy8ZGKqw7GRogCG9QGJPIZxwow71llBEUYmVMmkWf5JnKz1iAii
	Mutj3lyt36RjkDN185EW/i0OsQCKc8SVQxpOcID/LvArtO7T5Pi0OIzmSs9jMGFyaARfCiMZUet
	MfmpL/MrT4ep1w/vofpjxfx9tWFDNjDQDMnjzR+Kk0ay8jfrEPGcr3/q1CxeT22eA36W9tQW9um
	s3KGluUXqOMPEzyhvKGbxWDit1VRAD//k7FXDHVMPKWypSbiLtK15e6ArbB046rhG7HRndzS/Vp
	QOol/O4osZuBHyRyhN6jrtErrggqL/fRcINSbmgBfKhmJPSO6uR6KceswQKsDta+E1OlpZhQclr
	LaArb29XtYiKMT6tWg90XviKEbjEYWSx+qpVv+Qe7Bl6HsBjmEptPpFKk6mmqOsX/rAJF+NPqP8
	bZosJXLSVQGZ276k/Of06Nh6WPL7CEqVHe+N5TzYcVO8rt/y2O9nW/CbQxV3RnShA3UmvKA3sOZ
	MeVDGmiJSHiz+LvN6/daofEk7orE+dGU95bxF2WJQk3Ah3dC+QTbDWlPX2kVJ/pajOAGiFwpDOx
	OiASTO5aNg/IAZPTRQY+3WT640EaIm07tyBh5erzE+8Pf5/7lOX+XXXw==
X-Received: by 2002:a05:6830:91d:b0:862:9ff6:53b6 with SMTP id 46e09a7af769-863f89c973dmr1740624a34.23.1796380160087;
        Fri, 04 Dec 2026 02:29:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:55 -0700
Subject: [PATCH v10 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-10-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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
index 7695755666bc..466fafa0bddb 100644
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
 
@@ -913,6 +926,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -965,6 +984,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

