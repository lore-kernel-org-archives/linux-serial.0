Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501697;
	b=iFqO+IxOR8f/MBzUQnaivGQzaq7V/s4kASk9cz6gVqaKAII6RcmDYOatikIZf2dY/T+w
	 yuxkkgiyJNaiGsjcQpWR4T4V+xKOWFIutV8Sq3+R4jIfVU2l5x2/WFYp9hWG4y7hmK+mJ
	 Hl+BlKo6RFZF63r3LbK5/MtKfLgDWdK1oHyNX9XIhVsyp4p736t95H2a/Gx1653+MAv6+
	 2JA1Ju8c9kv0d6msgyaGaBr2naws0Mh1kq8G/yiwGS4WV28LKyJG2a2ElspT0WtVUHrKY
	 gOwrplOHrOhdpKYkESdBc4qWNQ9AKpdLdeR9dI11Y9eG9PnyjS+18D0DLebps2mi0ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
	b=YThjAVRUJst8JoKMZiiI981uYnepXGn4YbUuoY+W639i+8yEkBRxTTIIlpEgqk8jFyDG
	 je1JZ+/pUllb4o95WNwqF2Tw8r9WNxevNOAydy3wtzuv/PXpeWgefclnv4DPZYiaxlkcv
	 nqgQuxhXsYE7Pmyk16/Qr6UqZQzaQ6cqaywdK+3bQkxkioDz/4aEXLkPkbVj65ir+Hsks
	 GQL3oVHPYio3NNvrD6j/das5s2zsZTo/ikgDF3LrZpcchKs8fa3wpbRLkmpf+jvQFiiA2
	 P4XGbmAzJ442dXuD0zg07lGEjQiHb49dqr6hBW4BeuAGgXr+zf6zjH2LIQlhDGZX74w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IHH+K/bl";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655AC606A336
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 655AC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IHH+K/bl
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so5654565e9.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 02:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501696; x=1798106496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
        b=IHH+K/bllqX+1ClSSCe846gEHApbKtXKNQ/7vGJifqwPmJIkXzKhfvNPsB+cwDhzL8
         usBWuCnuFbkLB1FOt7nMsExg2BdXWndtvOJOivzKbQE6ppXYy4w5/9AzOOD0ryA28VAs
         ppdOxcmqnhBVw1hf0Shu2o/xdx2tf12oSHgwCoOZuKQ4eWieaacBEs82xXlXFFK0XHbi
         ftWxkul8gwhix1c1FIUUGrEXZIFcLqKznxnEZcKStGQVX01ITaLR26pTvUVZwukofwkM
         eHnjgpXz3aqNgxE2sJbSNHRDUa2ts6UwERFBS5GlhmshEAHL3OfPPDLQ41988FfV54V+
         2wSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501696; x=1798106496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
        b=qeqFFU3VmTxLUfZLE6UpOm6mQR4Uub3HOBIcovfC6h0yo683Nq5cgn7ikWzhrbFIR2
         aT3Zsg05USEnhr4NJO7MyBOWYeLvoo1GrXLTf8rSFUmksNOiAa/NCjWs02y73/jfwPYS
         vXC/pQOhu5NoNDm05H24SkRMvfCBh2Rsaeos4RvVb+9AeFyr4WSyw9QHBd/SSwJVAbZY
         KdKc0YV9gI282izr6ceSkxOq2wcaXW1nodKSWEYaQKXcOlZApgwNiRrGFWFeRIp2ZUdA
         NxdWFTRaS5QDjDQ2O9D0IFrSkr16MADU9SiJZsY/TOtJyNcy/MeHn2NNuRp4OLgn6q71
         qJhA==
X-Forwarded-Encrypted: i=1; AL+hErGOB3schXCnfGNQ033w0i7sVSYgVhICnhy+wsD2y3ijSieU6cBw15Lb9Mz7YUYwA0D4ZyYYAP22U2keXLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpN7A8h5b8FeDrx6Tvleg7fwEwQ/NHPyCShe/gZ84FCYNZoofV
	Q51dDZ7GS1eSgpFDf8dYOoQOMTI0ZkA7M7YuFyvntPoSb3PW/nNqHP+7
X-Gm-Gg: AZFdTZcxql50b5i1WZVPhEU4gYPk++mbAb2IrfzBtj7WOpYqck1ZoMYed4sTJj8K9c+
	ZZGVqGw28Oq3GcljR49DiFtW4mDliJaI10zcna9e9tAgQm1gG8RPMvc+iGHQky1jwSgldpDP+m2
	bXuMvQ56ZeIYHRH8mG/JRJ2T8WBXtoQRDltUwUJW4juzhWfXyj6UtdJcJ6wMNMoUKMqH7iTOteh
	uE/P4nTCFMbJWYYlAwtLwMC98hfikHJupj9pB0oXyQDiRHuiM+kgUvxgF5pCGbnN42xzovGWWxy
	EftsZljrgcblPjIyrWY3k5Wq6CnJq8q5NxU7w7fd+91tuBggbohTJd4wmqzC1y9vaar+mAqDnEO
	1Ql8IzmemNTzuPPykgqqd+Embiliysh54fllm/m6VygbRwN0bECx2bEUjQ1nchwaaJ3CanLEovP
	b7BmMxgDip2mkJeywC92Qz+37G1jX+uDXvqDDjQpvL0eo2NDFLebAmZffnYIg/4SRhcQAMGzmix
	yKEo4oD+EWkuyCvSAKrQbEItyPzrHu5kRmjVMkX0EcEEA1+gmnvF0zgtgpThUecVScULVaptW2G
	yWZLSas47kmiOhEbq40sfINPsjEt/BurfyHpl/RL4yGuZdTkLj6bGTSvCODB/AyGodwbCiYIYg=
	=
X-Received: by 2002:a05:600c:3515:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd9e0bb2f6mr24164195e9.18.1797501695627;
        Thu, 17 Dec 2026 02:01:35 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:35 -0800 (PST)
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
Subject: [PATCH v2 1/3] dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
Date: Thu, 17 Dec 2026 11:01:28 +0100
Message-ID: <20261217100130.2445917-2-angelo.compagnucci@gmail.com>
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

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register. Their FIFO depth differs
between controllers: 64 bytes on UART0, 256 bytes on the others. Each
controller reports its depth in the FIFO Clock Control register, like
on the A523.

Add a compatible for them, with snps,dw-apb-uart as the fallback.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 7ba89b02fcf51..1e41fb8d359ef 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - allwinner,sun50i-h616-uart
               - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart
-- 
2.53.0

