Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501700;
	b=EsscAb+oBPt9iNP8JRsgT+YHaqjTDSuNPXsLkKBIzxEQ0Am99Slesj43/pcspjH61Z3I
	 TvBvkT/696+yTgT9k99OxmCTbNDo930ntlqta/Y/I7usTnxTvDHjX58R6GHZYP3H+HNYR
	 C5unJdDmraHyIn3A4TWVMWCsMguMwpRTjDTJ3QisYavLUDr/jCeC3jAR5Y7012+F+JYis
	 oRDGY0aaAfwUrSW4Xc0dx9BOWSnHlCzibYE5Y4kcrlUcOKKXPfFlSrnizAbdxa0qSfCFq
	 vilst8V1kL4feGQgpvc8ow3oYFeVV6nNJKCfLe3EPXTBnlFBaBqsxhglnf1LpE0l8aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
	b=XrAHtgXZ4GilFflWRZbIYTBiaodAsdEaDs4nyz51zOMQbjoatqw5pjT7B0gsveweocLa
	 HB0yoEW81ZeM9HC8oRqvMIPovP2JPVvFwJ4IFYVD+fuws48ycIW30jfbfAJZgtCHE9X9M
	 4ZjQYHuExqdOP8O609HMCDIuZOjP7uB+u3AsARkg2OgqSN15LNNZifmM4nxbBe8c/Jeyi
	 grvTGwuCswZIhu3lXVJ9Ee5NJq0EEFvgFf7RAOERwwRAMuYk97yOcKvOjM3p7qxa0221v
	 J2inRoEilRux52VZzZbEUOPjqTA7EAEbhoNnkhA8/H7dF5EvWsyMz4/DIVf/gsHeLSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nOVN/FcW";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5555A606A697
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5555A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOVN/FcW
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd84544573so4258355e9.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 02:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501698; x=1798106498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
        b=nOVN/FcWsp+A10cLnc5/uRdHAsyxyG9Uj3rm6wwOP5QOip/xKVztfJ7AKNesy/2hPF
         IXxwgbQKV/gqSI2uRL2thuaNC05u7k94UPAuv5rwDXws4bW8NV3YLYukH/jhp/rdnYnt
         kOc41qM9R/EhzC/o6SnkzgGOQCkBMEHEtQPL/jt3KlBGQ3mM78e5/jNQqrnM4JnqIXYA
         uUgg2t3Q3ZmjedcO3FF0UAo06kTaX30EjSA7lVElqCSHRiVEdG3rRSwiKjSOGi1BUUeF
         J9oQ/RrmgN60/LhKKWdptvuEFJvro9YfmRDayudQg2j3Z10S3XjiR0K/zp5gGGaoVzcd
         12VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501698; x=1798106498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
        b=ZDNJMunrddsHBTMSW2VC51TZd5sjcdwVEC12zmGLu+5Y9/Hz4k+CcWpVilrNbBrHMx
         f7v3tDszJmUDpTHvavFc7/v9VVEdLZbemugIC9n7TKTiAoZRiFmYp9uD3c3qGE6bvTS7
         k9iJvJ1BYrYF8hDUYn8os2fIlcv76+laS1Axa4OUmMmfCdT1aDCBaCA2N82DOzJ7LRmO
         nH04+gfA28x+h0rYn4zmLM+fqesoq2AsuYzoIXd8lfXLwVi2Fjd7G6SaqUYuIuJBvvk6
         zU5rDvb2MgLR6JDva5OLl0wgCsP+QHP3L/HKcJEMSPH2zGyHIqf8j+byW53hEQQCwsY1
         BBJA==
X-Forwarded-Encrypted: i=1; AL+hErHPLB/ZfBoHUN8fPR2Hx5bDLL2i4GmPW3AfGEX8lVLir3oUoVmmgeRDkGaZV4Q5jfT+8wD+mHUeINx+tew=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuUwr+6EqPFc1lh0I6LXs4KevJtLCmKcQzSX7EuPuX4y8Wvegp
	RngXG5OqLIclUVn7WmDK6iOw+n7dCw+WeLvuxpOFBtLzBgvlmtyucLM6R96ik59a
X-Gm-Gg: AZFdTZcOGArV9QdrWkpfhDgkWcmymdJMrPpG0woGHIGKemBuEufwKjHVOVBQnQPOUUv
	ed0hNzlIKR8yMIvgUCQB7dJNifVOdRTag6+RCAofDBGw90NQ8e6hzgysmV/3MaBHRhJem7EdgCE
	6ujYVmpAz6vAvROX44NWJDT49aG+a2VmQaInpjr3phWkukBSIdXGX5G6OsiF8SAyGeXcduuaCRt
	7UZTEbtJ8NqY92XCBqMhSDqgAZdgUWTmWA8M/wC9ytqcqoU3nTKAYGDTizfS6ygSz6VwUJ2QKSw
	CyAr6C5nqO1wWQRTRSNMOjrT5xriMZT3qWF6L8LlJUXbIPretShd/nQ7tqSZGPi8z9I4upPirh4
	33RgqIFZ68TqDYthgT5Ts/mMa1i9wCrmOuGywh1JxTH/FqREsuwLttUKfZP5Hyxgh4qZQHi61Lz
	b0us4nn+Xh8/DqidP1x0pXngq3aDAbuv4k6iaL7xOHfVsGJrXs/d55G+Ump88fLtjM4yXWl6nhY
	g2RUDTzIkqIbpVVqAhTPN8kWDo1qPxNGigrha1ETPqNM+/wXhZORZmJTapAVsCxVa1iytRjw7IT
	vWBZ0ciEwLINzxDxRGm82BwQhgzKMGEzbxWTfG36X9y+KYNrp8al7yKWKqenQiFSwlgMxek5
X-Received: by 2002:a05:600c:4e13:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bda1a5d669mr6088465e9.21.1797501697625;
        Thu, 17 Dec 2026 02:01:37 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:37 -0800 (PST)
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
Subject: [PATCH v2 2/3] serial: 8250_dw: add the Allwinner D1 UART
Date: Thu, 17 Dec 2026 11:01:29 +0100
Message-ID: <20261217100130.2445917-3-angelo.compagnucci@gmail.com>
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

The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
CPR register: it reads 0. The port type is then not fixed, so
autoconfig() runs and detects a 16550A with a 16 byte FIFO.

Like on the A523, each UART reports its FIFO depth in bits 31:8 of the
FIFO Clock Control register at 0xf0. On a T113-S3 it reads 64 on UART0
and 256 on UART1 to UART5. This matches the T113-S3 manual, and the
TX FIFO level reached when filling the FIFO in loopback mode.

Use the A523 setup for the D1 compatible. The ports get their real
FIFO depth and the RX trigger thresholds that go with it. Like on the
H616 and A523, they stay in PIO: v1 turned on DMA, which hits open
issues in the sun6i DMA driver.

Tested on a T113-S3 board only.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 1c953b7520aa0..61661dc3f4e86 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -1102,6 +1102,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_a523_data },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
-- 
2.53.0

