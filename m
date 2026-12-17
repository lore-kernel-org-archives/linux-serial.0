Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501702;
	b=VEf0FI+lRMtVzD14ahoscPmTAr4mWS7IvWqWlne6eX95+QFXV/Rp+F/d7oeaaW44zaXP
	 Z+sU/2fAChLufeD0NsRKJx10HgWi+eLTC27Tu8fOnJguZwjwhYE0XGnAPlM6mfHcN+8G0
	 +MD7C6/MW/NH/3dieigb21mZPt7Ik3x8EQoi8AZFjtfD2FHtLTNQ6RlhC2cmrH55cmShj
	 d+bL5IjWfCT2MV9Sd0NtM8CvYqYl5gOuxCfwJeWglM9kYY9K1p63VQ9TDPyddjINDoFT6
	 JdF2QIdXH/ij98hNt7YvRRtnhzlm9/32zcm3sH+jemD3RwEQXPAC3JpzMZmSmaMy0iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
	b=P8+n2pOKXehTwweztuPJBMVULWqr13m+Bhe5Who2yWvo8x7mhRCDsbFQKRCDoBRix2oK
	 CsuGTnNWYXV2Zd70gAipM9VOA7HJR7VeQuokCWIYbSbsUPpEdNXD2FfjKgwLXvfJ2Jeqa
	 ZM7xkONcHciMJBfDdt/m29HStcCiIUSPeoSStFHNetYpzW4chjEjLIISA7LDCoM0CsqAZ
	 yY+OHTgR+uCRJ+tdezaAb9m5h/PgyQwxNc3dQ8E4ax1X52Xp+aEf4fT8SN+y5UeUustMF
	 eVKuKqJO2af9WIWTnoLuTvnovGIAQ9WUYtWkqUvQIYJozGG5UXj2PKjiJRpDYgRkWVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K677VASo;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F186606A337
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F186606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K677VASo
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5037765e9.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 02:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501700; x=1798106500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
        b=K677VASoKWhscQFKV5P4nXPovnACm6YIwZJblzIceW3XJMggsSIR8F5E6qRSAKuuaK
         OnC35Y+p5k4Rh5r/XHqHWn2GdLemeDkPa64xwDX77wsMspiHyrh58epijQKbXjwK+Ynq
         Rl5NBaLF7T+rzxgsjAt+JhPBtPDNREyXwSZEPmzICq2GyaaCbXa/JF58VS4qRI4g8pjB
         +cQuWMHcJq47e04XKFCabeE2A24nhqA3xOnReIv/zBeYUElUzp35k7jRysEhqCFxep6D
         pte0mzA0i6ZcWCyMTYE+5SmVM3d0zaea7oKXo6nvrwPAT3U6+9YVEcQ7Ds5PWWNgXDhn
         RQjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501700; x=1798106500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
        b=mN+SB7urVcjdxzl9Ou6vFB9z5Ue9Uckm7lY53IOR7wraXsHKEM2VZIIj+Hv6y9UUim
         ca0dwSnxfWlIO8oIH045HdKyP6/W8PjC2n2H0s9Ycgl6S8wRuBlkvQcAg+UZoz7C7ZvL
         ad3kEQ13DUPkpJpVXXw8rOGjdQ93B2f6XJBmhiSHs1NhNc9TE0Xa0/p8vuzAGPQ2LZzP
         4hdeOKzIko5SjbOOwSU4LRtdjTKFvvpduQ8WLBT36runesmeyHZ2MjjrZNRRrpAPuBrh
         a5WSjopGAVrOT3IdUSS8h4w//+LwUN25Tn2N4TIOMxnQXUgTqdDWED1ZY7O89bRc8CBJ
         rgDA==
X-Forwarded-Encrypted: i=1; AL+hErHHgmwETDqc5p+IDsFZHjDhxQakfrE/wVwW/OCJOsakPPAVe2mRqxUy06XwE+wAuy446RkXxtOHe//rTw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLc4RNJYlYyglTBYGCdGXb3Eer+13tApYeIjbrq7ymM7durl1g
	TnFjJHA/sg/IwB723oluEi6J2x4hqxSkrSjz6CR0PCglG6iq1VZaPzdG
X-Gm-Gg: AZFdTZdF/Q57rQGYltmBqQIv3qXXQpk/zBZosHw0MnvXIrYUIYcpxStliv2QF3i+u4N
	OuIcamNNVWbvCjWVoTly8GZTu0mQcSWFSn2GRqOYW03nsG7Vodq7y/gozruusTdPRA1EfqpHd/b
	cVmruZsn1Nyy6W6x9y8MHZ2K7lCDMiYAm98LJE9ZgUlUfgh4TvEkkUoZGB2Lg6lXZ//PI8DNu4X
	+DtgMcyrDWFiGwku4nK6BY71NWx75sUeuD+DmCpQY1uA88QP9qZcq8UqKnhe9wm3uGosIgTv4do
	cbb0KdsRPrD2TVwKjrtZH/VVXJJAn7wEEhJL6A5jbTW/TBWW/BWatvul5GOQQeg/kJqqJDSwi0C
	/HHpFPulZ33PzTcvgnvG6zRpg3B4SoQutnEW77A76A31FTWfa1M9aoezDbM9lmCKUU+++ULxu+P
	743F/5TCs7MxdKGYpGUW7QdBefmcWk4HStaNZ2U+KSOPeUFfaKrNUBvUtx0NDYqCHIynaD7bQAJ
	DJSSbI74OHigKQyVdfy5Y5az7VCHjRiEqERAPZt8LAn/HEnnglsi5YYpGxEsBSz0Twa2Y+gnacZ
	3JlALmOdeRKaQoKFXrtWbFpY8xN9hgGmuJyMU9gZGg3a31zgHM6aKq2mX8WczSZHKV47MvAE
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr23181715e9.6.1797501700418;
        Thu, 17 Dec 2026 02:01:40 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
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
Subject: [PATCH v2 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 11:01:30 +0100
Message-ID: <20261217100130.2445917-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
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

Add the "allwinner,sun20i-d1-uart" compatible to the six UARTs, with
"snps,dw-apb-uart" as the fallback. 8250_dw then reads the FIFO depth
of each UART from its FIFO Clock Control register: 64 bytes on UART0,
256 bytes on the others.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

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

