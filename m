Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533934;
	b=c3I6U3NfIC/yV+vLUlOj6qZOjwkDcqCTX8/buAD4CaHrkuo0eoXz9IVEYfduOMn+cDI1
	 /Y1wglIzmU/TR1McPBUUfURJe696Rz+cIk68IUjK648byxjRt+QB1qj13TgQWioSG/Q5j
	 QJ7CP0B6J1NfV1wl1U1sFnL0zXcFoBXvsUFZOddRZZIACAltcvhDXrwn6UDtVTsFhoO0x
	 +ynXM9rLgje8DFhMcC7UhfkzgRpAQa2elxdTf0wSFl9XKI6IYpLVGd5PaHNra0okc9c/+
	 w+qzBDsSbhFi5ABB+VwI+8wUDPz5Tkn0qtgyk2EMJXSIwwcJdCftd4EbFptLAtbVBiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
	b=h5nFrbvjFiCnlinjpMoKoDBHGhNn0pJSK24L0QvR1riMdoA1ZUaGaMjJl+JiZ7WmNRpB
	 uF80ceXvlmWgsfNpAV+Dxbfa534ZmUZd1LhsxG5IKEhpqNCEoyNB6GfXnMRW0S+rT3ml/
	 Iv6JSjbpY7t4llzNQRhXONDhYt+gvIGOe9z57aVMbmNH9Yhgb9l9bBlBG90nx0yrMFmid
	 PLtpVsqLvTs9SWhGTRNVhEL+H7uBNGeHm68J/EK4DXK053z4N0lp/4HlzCZfjWVxwf4+J
	 AA6+3bed+sJ3MyFSVfYwMFiJTIT4RKxfPyWTaEq4iWqU3zsaETpLE+ZMBK+g5XUo4iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZJrPh/nu";
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FF860A3820
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98FF860A3820
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJrPh/nu
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71dff013abaso446024eaf.1
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533932; x=1798138732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
        b=ZJrPh/nuM1XTVIuBSqNhiQo43LDoDGXXOG+4wXE0uBwHDggkkNluObdcRE+zs6FMjP
         x2N+HxlZ0Qdpz1d9aYsRaAbuUh894FapHwMVlPlAjxCZaZZzAHAT71s7FIfpmVUAeuCs
         AlGTwW8gz4w2iuXpgHMUK1Sfoevcj0SWHKZ/+tZTzlX3G44mjfgFhSfa1E5hGd88up09
         ocqm1tmm+GE2ZWEg4qYIBvABxOaWk2whAHabddcdLOM5PxZ7EhpYVe/hnik0QHhNnv6V
         6VofM2m4jR6D2Liw7o98dhd7ha5AL5/e6HUwKBvtQ2lOZgKc/VhOL4lqpdmRWM4xIzCu
         6zFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533932; x=1798138732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
        b=JNrhifnCptbbnLY2RBBbkwzns9ALuDDPXKbG2PnV7E2/Sh/4moBtZFNvSOlJZPMzr+
         yU3phcqxsCe9PjAhbft9IGx1BKS0NYNCEeSKbFevYZqFran7tFeEx2/5CUel6GsXFEXB
         8MvJa2mgI4aGLJ7bIh2D9tRqzt/vGe57Tx+n6E7iX6+DzVi4PIfSTx0/bX5jPtvlFVhm
         X3KlK07y34uVou3hQsJpppJ7sMYMFlcKoqUgizU35SWa34t8wEQyTKUN0WWXNVkAkQpH
         twy0f2kcKisGnmVQC1Fas/SsvA8jjWOyp0DjBumPDukdCR8JQRGSqFuLhp6aG+nHkFVA
         ieGg==
X-Forwarded-Encrypted: i=1; AL+hErGSPJNDuR1vcPZ1qroEfO0qQHQUNYdJw01X7WTtJmKlisiR1m5YXQ8JCkGBDuUKDwRjl6kxut2IU9AIJtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBLCjzBRhfS5Lj2MwIFTb3AmJrIDd+NF+YRVlDWrJ5cjBTiuMF
	trFyyE84FkPbF/nZD0//1dMV3HnJkkR4Qij48B3cnMq/rdBitizop1SX
X-Gm-Gg: AZFdTZdq++wL3zf3hfInfyRQ4fWGXkDeZdsWsf2GdXWEwkG9TkWdKKV/q1opvR0ZzKL
	pTYkOdIBctu4lLfMWxnv9ywSx3+PLBZgOIr8KADmEd6EtmeAyzgRY09D5AO4+9xM8dhaYSZLfqy
	kV0yJv0EEOJOG8fCOuJ7ATB1VMJflrBlNJ1jB/eBuaTrRYeqmidhGR94wkKwGe6grgtW+54c1/p
	Fz4mpS4Ro4hey+JQAtVcDud4GZytvzeTI1eBq7k5mjCFynqIyEOVOOBH/FmkiUGmP4JMWMp9Qv+
	7fuLxMZbRQURSVTuIKhIAsGXm+FeznM7DIKrSMEwbn2wSjYmQu9ZY8CxKE+shUPzOWeHKQTbY2F
	yTe2Ita5/OHW2kLJ1rir1NDorC7QFNPMkT8Z6yuPdh10gd+18l+n7yR8FqnJvvtcarVdeXUTClw
	OT2iiBDtNR36E7ZPWFO5aZd5P5ErVmQM1xYAyYoFKM2H0q0PofrTlstLAL9kuWr99FixyJ+kUO7
	2dsc9TEY9WOrVfy26ofk3uww2dOdB2PZ0Iv2cKYNDbRBanHSW9Rj2rOIVmc6nz3krXW2A6sEdTS
	//BCbQRGMslEUglnIdgT4zMUsUIKTVb3jfJnl/SD6NKXutsaX8vFd2yK0ORhlS7K4CZu1oyPvi+
	3UtyjaiGV8tGeiPvLiIJNwcRRDF+iaOrbjHZqqMERtjn/wGDFAX18fVLXRql6xmadXID/Y3cQuA
	wvXy810WHpw+N2EC7mWr3WXr2B8mjAdfLJLxWUlcTqT2Z69+9FqC9AdL0bTiDXhYfAL1+PyT3M1
	dM=
X-Received: by 2002:a05:6820:604:b0:71b:845a:3383 with SMTP id 006d021491bc7-725da69cf2amr2013220eaf.52.1797533932199;
        Thu, 17 Dec 2026 10:58:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:42 -0700
Subject: [PATCH v15 11/12] serial: 8250_dw: configure the Allwinner D1
 UARTs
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-11-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The DesignWare component parameter register does not report the FIFO
depth on D1. Generic 16550A probing leaves all six ports configured
for 16-byte FIFOs.

Use the same sunxi match data as A523 to read the depth from the
FIFO Clock Control register of each UART. Angelo Compagnucci confirmed
on T113-S3 that UART0 reports 64 bytes and UART1 through UART5 report
256 bytes. The corresponding receive thresholds are 1, 16, 32 and 62
bytes on UART0 and 1, 64, 128 and 254 bytes on the other ports.

The generic DesignWare RS485 probe writes to offset 0xb4, which is
the debug divisor latch high register on D1. Use the sunxi PIO setup
with BUSY-safe integer divisor programming and software RS485 handling.

Keep the UART clock gate enabled during termios changes with SKIP_SET_RATE.
The per-port gates share the APB1 source, so baud changes use the UART
divisor.

Suggested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index b29a78fe7cc3..ac93e47f152c 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -1044,6 +1044,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },

-- 
2.53.0

