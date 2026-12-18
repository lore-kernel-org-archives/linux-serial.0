Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624496;
	b=mvpXK4+J4U9YTP6sIhqb9GiQ5xsYQHdb0kw3DQZFg+/gUXnMq/JD38dEe/F7gLBTJFWy
	 vvaZHVCBxhl7honfXb1Njo7dYmSQZlZT8NRZF0hZJk3QWB3xZgh4ds+z/zOglt5UNHR0C
	 DsiEhV759aoKwJRNcOYVgobHrcKkucp+3eTZ+sNCJ/YMSiMhLm8+fkuNYagoI0j4/MMPP
	 Hkr/A9aEo2A4nbugIR+8kbParmeBq+Lgea0VgSnVV4Lrd0KGP4DqAbExmCLdro3tsPn1u
	 Eeqfm5du85mP8zlQ9iCZ9ZChy4kCLIYrJbszVsi/Uu2Bio7Y3b7VzqHNQRvqVt5hEyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CY/MbVWpr67Kl1nQoNeucTLI5hjm/jhswe2P9zRe7nI=;
	b=KTzNl0ceuJ5HEA17fAyb08dyufMMMyCl9uTPqTtRI+zGjXIExscBfZhPY1yWdFaoIgAv
	 cBBLzUuG3AcFsaavVZpDQObs4f/WFbuY7N16O7v5FyHnsE1U3cjHVDuc9GmpLPaCFhzz5
	 hmYRxJCSZLjqihjzQPlci9ujWeJUD2a1vwjBTUaXFhl+aTKsf40XzJhk47kZTYe8YOcxt
	 qkacqtK99oqEWM4kSzVjMKvBEBW7bafUcW952FPh6heYuvkKRPBYtJY9iUeS092eVSe4L
	 OMWWtwqjtrVE+8WeV3eUMhp7yKHvW8XmEtrJ8wbFc9ueKWF+O9BLfJYKB9W7Y+hnryQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xoVKPUoU;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB0A606A336
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB0A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xoVKPUoU
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1276379f8f.0
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 12:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624495; x=1798229295; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CY/MbVWpr67Kl1nQoNeucTLI5hjm/jhswe2P9zRe7nI=;
        b=xoVKPUoU0HvQs253TjOfheNWtCuW/113uqmt1AMfxKlPf86pKYk4oMcmJKr91QtVjv
         HRklstx4HLv7frlV8ETRbR0vp1z2yH9D6xrqN/evBk2akzyRXpBRCBNQ++9gDJUUCO56
         0wMjvvkd/YBSEbS843Mk7iRrTEbQoNPsHo2YJ0SW1lWl0kly3l4/eYJNmItvCIQOqzVM
         Dsc0Q+ujP1NdEE5haCoQgACccwKNZeSGN9nogXR9ZLtccFmnx/TYQs3dzwLq9ZG4Okbz
         Ku05JO1HgQsnjNUjQnNLGsigBs5SkBom9KbOKTa6ezMGrUqgLtdoAomCbR6vqj7yhJj/
         h+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624495; x=1798229295;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CY/MbVWpr67Kl1nQoNeucTLI5hjm/jhswe2P9zRe7nI=;
        b=xqvDioLpyeJpYM9WAb8HvdnljX66UcXhsl17rFb3wPzymrRU78sA630NFG9PoA/dB8
         YZiezldsx0DdOApPcH4LpLkFxoz8EquQCOkuBMULmIGPmOgd+mGPt7CBFWWqE7S6MxOq
         wVjxZuwXenBbrgJZR+nEpaUkHrbB7VUNFp9kJwisOMRYV/e8Rj42k5ptJNXwEEihag4Q
         1akqdWc2XqskbfGABnzTXCjXFh5uHraHaAECcACgOHGIkXqnhBJuChLjX9QXhBznKpPa
         6wdFseAszQWDCSgNGpAh7sFBeBWXntDKYnoWppqMQ2KIid3v1nlUvCEQ9KBofMLTl7Kb
         a+5g==
X-Forwarded-Encrypted: i=1; AL+hErGkbexBHAgHh0BKnl4XKcYFnIS3ImWhfxoD76Qk8T/cVqddDXazhlFTNzVlJkRPxB2UZSgCacIJymeEDtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxybFbvzH4FHQbzHDUKZrD2on6du7BRka+w1HFTduby/KsHrls
	iMch18A64DE6ejS2RveJ6LiRL/FyG/nkYFaaO+k1KVYcZAhQN9oj3FJ9
X-Gm-Gg: AZFdTZdVI6wUX00zBrc8dN3cebS6DiQD3zKC3iL4gCqwOhkGuIKmNcYbptLfjne01Rb
	VWIMGm4rEflq2wd2FM8l+xj7duQPJ9NwKNLmwfvg5hjcGn5mi/mw0QYzVLAeMniJVTw8zk0xY+C
	TpMDHZXX87hcxa7rtOR4IriHp7LNok2TuH1oRIb4qvuBRJQHROR6QMWpw2jxBSOVLJ+hkkPBa/4
	GM7r68Wg1JNpgI676NGjea7fEgLXlZiSfyYij052ZlqpLvOd4/e92ZEmcnN103WsHAKeuI0uX+V
	wMTAx0qoWpYlbuMN58aADsFFEknn8ZUAoBd1cYglV0rnQjYljPFAoyLJ/fTcsZjCCkktTM8MR7I
	zin1VUcmVJ1t3EvfLSL2LUI6oh7e8l88DioqQZnHdji1oi4p6wT57g0f/M8IREyzXKprOWf38xQ
	cO3uYklHFVHTEfb7PYaNHVkWkwkHAUnGtJjjX3ydqrxaUuxN4GE48EFvTYdZcEe29QSTz1hLGOI
	zYi6drn3Uf/2nNuvzf56FFXWRsUS708TVnLqnUSGELRLfHRow66uT5dU4h05DnHe6N8TTH/2sAI
	1vh7JDi7JSXWGRNnEoTg1YdoyTFDi9KUahoGVqvYHigSZ/I05EqNzmdo3MmyzqWEdg0tKttZKwL
	HVE7S9NL2Uhs=
X-Received: by 2002:a05:6000:230c:b0:4ec:fa6:295b with SMTP id ffacd0b85a97d-4ec1f76f589mr11332255f8f.52.1797624494660;
        Fri, 18 Dec 2026 12:08:14 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:14 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:11 +0000
Subject: [PATCH v2 2/9] soc: renesas: Introduce ARCH_RZT2H helper config
 symbol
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
Message-Id: <20261218-t2n_bringup-v2-2-ffed55f99d27@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=1679;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=FNkrd+/wH+j+/nBJuShfO3KRzdgIaTjU+7GTMFuOax4=;
 b=1ZLNjdX8SKmDu86SHha8xqgj5x8pE4gW3rAz5NDOCa3W+rHgIkG0+RN1Z15K/EMU5xI9y8KYX
 u9VAOP+6evLA7nQstlJ6YYsvoBI0cytRmeCoZLFxSZhqGTpTtSs0RJy
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/T2H and RZ/N2H SoCs share a common set of Kconfig dependencies,
but each SoC entry currently selects only RENESAS_RZT2H_ICU. PM and
PM_GENERIC_DOMAINS, which these SoCs also need, were missed and are not
selected.

Introduce a hidden ARCH_RZT2H symbol that collects the options common
to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZT2H_ICU), and
select it from the SoC entries. This fixes the missing PM selects and
avoids repeating the same list for each SoC, so that other SoCs sharing
this IP (such as RZ/T2N) can reuse it.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- New patch
---
 drivers/soc/renesas/Kconfig | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 0a0aae447005..0853fe4919aa 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -64,6 +64,12 @@ config ARCH_RZN1
 	select ARM_AMBA
 	select RZN1_IRQMUX if GPIO_DWAPB
 
+config ARCH_RZT2H
+	bool
+	select PM
+	select PM_GENERIC_DOMAINS
+	select RENESAS_RZT2H_ICU
+
 config ARCH_RZV2H
 	bool
 	select PM
@@ -448,14 +454,14 @@ config ARCH_R9A09G057
 config ARCH_R9A09G077
 	bool "ARM64 Platform support for R9A09G077 (RZ/T2H)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZT2H_ICU
+	select ARCH_RZT2H
 	help
 	  This enables support for the Renesas RZ/T2H SoC variants.
 
 config ARCH_R9A09G087
 	bool "ARM64 Platform support for R9A09G087 (RZ/N2H)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZT2H_ICU
+	select ARCH_RZT2H
 	help
 	  This enables support for the Renesas RZ/N2H SoC variants.
 

-- 
2.43.0

