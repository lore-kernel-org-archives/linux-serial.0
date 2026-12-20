Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790003;
	b=4GBmsOt5F9nqqvGKzVp46BfbYmcaIZRXaGdadN8ZO+u7BoCEWVZ9aa7tXFYVkVQnZ64b
	 AlNuaE+vYoxtyoQyEHPzlWBXwmYimroAS3iQvNPvxpiIn64UrHH3NCmMSvWG1gSeRwzpM
	 Y+DgXovkh9rWIxl+6zkl5eIAR7sm1XozPMSpuBAFLe79x5DJCksxAc5E4ksabdzhGv89e
	 xdXOkjJQ0exet5mD+vMxcy1XuJMt3F0J3rJ/PxAT/a7GBDUOrAGGj86aZMFrpF0UFZ5DF
	 TjwCVD5+b5l6KdF//phehb7GJ1PeWAcXXbpDpO5IioUB1uFgqaW/5zkknudh6909ayQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=v4Ye317rzplx3dI1LwyUWTlhiIogH2pmssVDu62jVJk=;
	b=u2HQyTzq4NI5xsZh+geoGQuM9boqbQwUAG4Q93/VMaKR/9m/7hpXG+zreGZVqdgCBSxU
	 ZEMnWQNkJgadHrb+cadaFGJNPZvNixHv6KxvzCFjLnfPRYznVqVQ/g0wwjq+K6zG01s0a
	 Qhm2y15wvUuKGmOr8mGlquuAj11evcKMsvY4bx/2v0mQK+7NiW2IUPqPcrpLO7conHLAI
	 vqmEJUwPUkxGGFwhKM12xbptBdXH0qTBlGGMP+/Sm6WBX4Z0hVVExdQezqiyg4IA/ck/m
	 T/rufz1CKYXIG2Yviy29xtsNBYN7QWRW9ttUVxKS15ii5pkoihTKy+qrT7Jg1kDA4hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nx6b/64v";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AF2606A685
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93AF2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nx6b/64v
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so21261655e9.1
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 10:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790002; x=1798394802; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v4Ye317rzplx3dI1LwyUWTlhiIogH2pmssVDu62jVJk=;
        b=nx6b/64vWHrCAheJlxCAbid41Ditao49ZL94nNHNWX78RdWEFvCCNMArVQtWXEVrdp
         ++XERG91H+rssVG2xrO5vEJDlFTfWTfUACw0SZ31f/RaWxecPRdnx/BsA1ZUW/VImu5m
         BI0gTolxAcLOVGK3yRBKPchVULkA6VoXwaj25Wqy9bCrpaKt+fQDJlTdoAoM5Jkxk+Gf
         /iLbc9CcvYqiFKnNGWDOzRpoehmtaBAE9/IWYXqoosD7i9jsF3fdYP1toftEsdFcxAEU
         WQqDQQZP18t6lBtJqL8JkCWNMZn0dVSq6ooKtxYJhmsDwn8wZw+Ldq9BknPZ6imAuV/k
         qg3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790002; x=1798394802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4Ye317rzplx3dI1LwyUWTlhiIogH2pmssVDu62jVJk=;
        b=OEkowHO+cMwrEI5ZoMSAkX8eQnGdA96Hezi20cdcaVxcTTl3YX/w3KsbxKg688Dj4z
         msBqGWLltBbYYNiTwpF3TXZY4R7u0qD1gw4ndqNI99IjSuZq4N5xoihROPWAEo+cMSAn
         D4rLK5KJv+GNnjxNzWeIqT9fWMitjA6Fedwgv6szA7V4jsHsJ0QFy7lOYCKoD8H1T9SK
         Kh+Rg9PK6QPkcZb+sRTPt7MIHs9HzaXjzzoNuxeG+wtIpVWiNNKdiQrauKwVIJCDBWyB
         YASjI07pxq3kq+aTdCtHhLyikumGdBEx9f0LkBJrZrbPMGXaYNfF52fNDBaGooyhafRz
         x3Og==
X-Forwarded-Encrypted: i=1; AL+hErGE2/NZIBBUFpB10kVvc7dl/9x3KH0NzIOMj6AOoHf8R2WQRSozXEpiIyHh3DIjQAGEMdiEwutH1bjgk+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDcmTDftFHtqtsn1OTNThX3NnEaRidy5TE/BBOpCIKW4v7JPoM
	S67xrigtICLPH3iZFbgVxqLXO6vfoD6z2W22afifVoS2iwA+hEUiNqxr
X-Gm-Gg: AZFdTZdkgBrISnTZRb1Nsqoo6BVPxPNdEKXsfmgXhAHTgxiKmf4QEIHaJ/2Ceya6Pdv
	Hv8/nNuEt4XhOFAEoIriJg9Vp63Mp2rA7wAkdn0Owpw3dN0GoFD6sLPodjYZjjjjSUYd7D9KI6k
	R5TRPr35A7DTep01mDmBQ+jqYpoM5bf/jIh7HIdbGHIEpEUKf1D+cxMFHFc5+JgOrJkjkPrBcF1
	4g+Kv/tM1aeQWIlPiIaZnC78lFl0XZm50RTdKpQ5VxVZ5hEGZTBfe9pmdsppb+G6ji0CB8bBMtH
	3tjHU8gk6lpsGoUKCbwZfx9joVKTTExkEG0GQJzf7jA1ak2zDm3Do9xx76Kfurs/o5YnTV+4bbV
	Z/8ZvmGVCi8PYynKA4pTr8TWuIRlGO+YkjJTLPqnqUwyWtmeixzmYekIn08YaOJtm4UbcwCegW/
	DSLGlhy30K5vzBW0jm5jS2OR3rONYTZSf6Xi7c4Z0P7sz0Et+FkzjuikOUGYRYEFQjXt/mfcexY
	WtaNd8TgSGDWYzLtdfeftVEYfsrpDbEkVoaLc3vNvUURCm0v/SuOsjHc6cnDsnlo8CcggEffewp
	eTaFM3TX1vcA2weayTkUjpnoRImdSWSYhMxnTZCEcK9DjaSyfaFr97Gzh/v2YlhPCX8Qq+P0CHh
	5H0dF2tKCn7s=
X-Received: by 2002:a05:600c:a09:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdb258ba00mr80255765e9.16.1797790002031;
        Sun, 20 Dec 2026 10:06:42 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:41 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:36 +0000
Subject: [PATCH v3 2/9] soc: renesas: Introduce ARCH_RZV2H helper config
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
Message-Id: <20261220-t2n_bringup-v3-2-0c49efc7d5f2@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=2100;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=86Ub5XGg/522tuDw0g80lK3FPeVF1surZHyl2UUehV8=;
 b=rLyBOIwtRjohQner88XH6ZvYAKJMJotrdAs0qI17mWacRPb9AJcH96oHehYNP0uJmt3+yO27L
 WvWhmFjbieLB5oGIIyo3a91978YtgXt68FmxaI0r2Uxv2xd/iHGrTF7
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/G3E, RZ/V2N and RZ/V2H(P) SoCs share a common set of Kconfig
dependencies, but each SoC entry currently selects only
RENESAS_RZV2H_ICU. PM and PM_GENERIC_DOMAINS, which these SoCs also
need, were missed and are not selected.

Introduce a hidden ARCH_RZV2H symbol that collects the options common
to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZV2H_ICU), and
select it from the SoC entries. This fixes the missing PM selects and
avoids repeating the same list for each SoC, including future members
of the family.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- No change
v2
- New patch
---
 drivers/soc/renesas/Kconfig | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 3afa7e1e075d..0853fe4919aa 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -70,6 +70,12 @@ config ARCH_RZT2H
 	select PM_GENERIC_DOMAINS
 	select RENESAS_RZT2H_ICU
 
+config ARCH_RZV2H
+	bool
+	select PM
+	select PM_GENERIC_DOMAINS
+	select RENESAS_RZV2H_ICU
+
 if ARM && ARCH_RENESAS
 
 #comment "Renesas ARM SoCs System Type"
@@ -424,7 +430,7 @@ config ARCH_R9A09G011
 config ARCH_R9A09G047
 	bool "ARM64 Platform support for R9A09G047 (RZ/G3E)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G047
 	help
 	  This enables support for the Renesas RZ/G3E SoC variants.
@@ -432,7 +438,7 @@ config ARCH_R9A09G047
 config ARCH_R9A09G056
 	bool "ARM64 Platform support for R9A09G056 (RZ/V2N)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G056
 	help
 	  This enables support for the Renesas RZ/V2N SoC variants.
@@ -440,7 +446,7 @@ config ARCH_R9A09G056
 config ARCH_R9A09G057
 	bool "ARM64 Platform support for R9A09G057 (RZ/V2H(P))"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G057
 	help
 	  This enables support for the Renesas RZ/V2H(P) SoC variants.

-- 
2.43.0

