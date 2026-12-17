Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496837;
	b=wCkAUMQnMnNo7UA36BGnLoA2Ex5rtOAkqA4cHMHosg1sYsKnY8/SMKsErq3HZH+3mlSb
	 0NBt+07TKI4OFVWlTMJMhW3VG14RZ2Qv9x7MEYvcFVzNuVdsafDTVyc09bd0UWpAxjAOr
	 0vnZ5Sa1h1I3RkvT61lMZVVSOMp/Q4y0D5+uVQjI/KLbeBrviIZJUt5zAuL5F/TyH+epr
	 /SjrOzNZn2YHvZvI5SmqhXDDfl7AxwtDikEGBKxWyMkJpCwFRcGZfuT2HGfhAjBlY+BH3
	 W+X8WD9dln9Y3eZKkAOc3aS7+beLpzPjOJoqmmvFgElGPhekeWQqc+bRwUhyQuDilwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
	b=CkZcIw1hUQZuuxy1A+T/uql3DZh0SSP9DcgQHFPmu30ZowbjzVj3kAR6Ang4ZpZ5jPhe
	 5CUHYzwWkinKE4LSvBdGg4S50eVBeZsGhw+3pAE0DdHJSCST13boy68FcTku6kfLgtt28
	 ZEEq993st/xtNFIFgdNVKOuH5CKwbsINxzDiNAkhHGTo/DsLcGPSb7M59jMwXNgZSAGCH
	 /93LHUD7OMTFFpVD6AcAPmpPfCTU2lc/pVFybAFgFyrBwpxTkpAgx5T7/1j3y9SNTMN69
	 L3qxBr/HXbnwyVlqLPE6FPsThFNvGdgbg9CvqTYnABuyB5shTRaX9K3R9qS9TbFilsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUPTpZib;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10F3606A692
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 08:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E10F3606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUPTpZib
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so3409315e9.3
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 00:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496832; x=1798101632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
        b=oUPTpZibSACWLvRcj3XIdoqe5XYxIm4DrWUM+tfN2VRIpx/KpwAkMGktJaj2bWXtGL
         rCGPdB93KW3YP/fknnxMGg80S31L8PDHx2p/z8AGbIAtFDrMFYen9HFcz+a3wvtKUvFH
         rWpSCH+d36hsZFeYV0aeVeBol1K+UhgTi6CVUNVY25GdRk1NO3p8C6Q5C+xUatJ23NNi
         eJKT7sPsIdcHRMNkY8c3835H63FEleJKAgLeRWSslOU6wIhajlcgbCiCj9pSV4fniNRM
         sZ7pdWR5540JpJUEsTPwdAmuqB9t1FVGTjwuk5fW7Uo1mbnrmpwuSwqNB8jasOvUlWJV
         /7KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496832; x=1798101632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
        b=JwmkH+9Dt/G0Yl6VE/h2vNksWbJApxlIeAuRfrRPEUiNKpELNjV0HBHPk0kMAMsQEf
         crc7kCVU7xeJEH/4TcfDZEEEDN27/yRBnSnpuUpPNejhijzDUHHsq5MBz0+jf0csi983
         /qiSmy1cnvFf4CqIkZAWbK6I/aUVrxENsqTU/9PcV8NOj3sLQVR9+TRayHOsL8gytDLw
         rGTIrfiWtxvDMuGEZ9MTeIZNRbUWg72rINryCTYEgN741CcvwGlLuAtqsssS0/Q7muh0
         /PFtIuYrueXtTyRls+kFWNmAYQmHP4L4Z/MVIXegFVnNIGOYyRqFof0raVPBauUV5+Zk
         vDmw==
X-Forwarded-Encrypted: i=1; AL+hErHPEbLqOmyy9gRWG2FR0yrVizLFVwCg+h78Nch6BOH3LOaDRRpFL8sfUGGhOxG4uEdk1xdPDbm44o1aM4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLOqWZAxsn3V5T8PE1FP5XWGicnZuRi7W+uQsbREVooW/RvYUJ
	cXemt9/KPRmDzYQkQOiSusppbckUCKZPfxBouHnYKbWTzRk6FSLdY81x
X-Gm-Gg: AZFdTZcPHtEiQE2eEhq4fx1xWfNnbtXPbKG0r9cFI2FjVaPRYV0hmyXkEtY1gGPySfe
	9EDQLBf509NGwrS6FcDRg0a+dwb/YRcfSoqDU+1WEjc1KwQYopb+yT/rFQeN5KI01I1C512CBed
	gwPWNAlrwe5pn9krg8krR81q71zzq+EPuZmFcdhC6W2by6rApdNlob6oq9u0yJ0lQNK6LVh0OI8
	FLhQ+azYkI2ei6dI98oFZq4lkpcqg0tPrV5JBCup5fw1ZhzXHZ8as5cvIdVbqoZLEmEdS6iIMXn
	xo0lf07/fYwy3efL9PQOftSVEzMylqQhzTMqNjpOn/cVJEv0rF0Hps2GSfYqJU59oBny+5jUAcY
	15tpMefz2uKVfCk1PCMEsapdS0u38fDaXboCPhqxnnYZCkOMQT/ixTtylx6WZsJa042Qhi/FXhq
	bPhIkm+mORBqleHoeoD495HlEz79NGGMoSKPHNPfTuOx90WR1xHU/394ZpS3JPGI6DRt7iRh+gj
	x3p6VOO9FGlvQeoke1LCTYRFLLLgTMcj2xKOx6PZyibI5i9Dd8JgkeuVwtHZAPmN5mZ7miGtZM1
	VZfEGA650/i/ZJKr/JC9XDMuk6/+K1v0+kPGde6B6OoWEQlj3vbX2YncY0TJqq4tmLCdS7NT
X-Received: by 2002:a05:600d:e:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bd9e0bae79mr16090005e9.16.1797496832213;
        Thu, 17 Dec 2026 00:40:32 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:31 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 09:40:23 +0100
Message-ID: <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The UARTs of the D1, D1s, T113 and R528 do not implement the CPR
register, so the FIFO size and the features can't be read from the
hardware. Add the "allwinner,sun20i-d1-uart" compatible to the six
UARTs, so 8250_dw can use fixed values. Keep "snps,dw-apb-uart" as the
fallback.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

With 8250_dw, these UARTs become 16550A ports with a 64 byte FIFO,
auto flow control and DMA.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
index 13b1e57166040..ab023fd1b26f8 100644
--- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
+++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
@@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
 		};
 
 		uart0: serial@2500000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -334,7 +334,7 @@ uart0: serial@2500000 {
 		};
 
 		uart1: serial@2500400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -347,7 +347,7 @@ uart1: serial@2500400 {
 		};
 
 		uart2: serial@2500800 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500800 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -360,7 +360,7 @@ uart2: serial@2500800 {
 		};
 
 		uart3: serial@2500c00 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500c00 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -373,7 +373,7 @@ uart3: serial@2500c00 {
 		};
 
 		uart4: serial@2501000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -386,7 +386,7 @@ uart4: serial@2501000 {
 		};
 
 		uart5: serial@2501400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
-- 
2.53.0

