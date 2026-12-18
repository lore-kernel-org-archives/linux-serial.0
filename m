Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624496;
	b=Lj11F3ZXx2uP9sxqZVYZUklWUCgX49Ys517V+TWXxkWwCA/eyq2JJ1Dx0FSk4ekyqmCv
	 1I6P5Q2ZS8bAvspXhwNbK1o2rn8IN01oCggp6ErVL7qxvLvaglrdOtIhvJ7hrLRrAzWQ8
	 Xaubix1fkV7gmtYQXRIHsr4cVrtQV2ZUPnMSHC1wxvA4F8bWf/Exb6JVsInPnmbq9F7O/
	 5YY2mED/x/ze8yPOn2/tYhaC8zQWyBrKjjWUxT4wu6OGpl53q2fGkKUhiy+r6L5hNjBQR
	 AlTfkjptw3gkckFXXOkp6lVudVaiQwj0aN1znkKNxRH5FYab5RYRJg068q8ShZ2jT3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+Zgy+ENyNK/Zm4zZw7luEQXQtdgT5zUH1CxGHc36F6o=;
	b=4sf7Ia/yoxhlzinfNNBBWntqW/R0Iby60cN3xqdlpS6b/uvaErxFZYuJ+/Gv3TkB/B0u
	 x0Vsg8+3k8LczyWmCIBC08QuXiaIBMAvSJ2hnYwSZtw1h7XCuQAaXLIhSwHAuIg00PuBe
	 JcLu9eR0MJW++2Rctu7ZYnHfdmklaSq8y0T+Bl/IsYwFwrjFMGOHOsgfZa9ylzzNSvJWI
	 7qVRXrXj0ymsEI7tURBU8hSKNLA1U/H4zuuDGSPVyGtjwVuqWJPVKJjuwwTpxVx8gAaqz
	 xxHHMsxx84e2qE3QG6QYlpfGHgGzAXjlwpKBEtlFFTR6npVds9PFHwDsBJ2Zk637TRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cQJ74K2/";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCD0606A33D
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCD0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQJ74K2/
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso969157f8f.2
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 12:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624494; x=1798229294; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Zgy+ENyNK/Zm4zZw7luEQXQtdgT5zUH1CxGHc36F6o=;
        b=cQJ74K2/JV42VGdmMDxpYnSlBEUktn3VzZpIk4UId43ey5Jh/O4OgD2SDxkfjRxmk5
         L3lAtSlz2xIkE/JEOYBldUozglDW00KGnhQXq8oz+kNT6uhyzh2IQzflZ+F+smOOrQR4
         1TuvH1pEqn+cxR9qiQJQc294Y5zhDbHVXeiNGAPFEek0XtFnMSEhtymVlm+pTk+WaBpa
         Q0yaODVpakb5W/FFl04aLMJS2bFRMtJuz5SKZunLkPGFOOIMFZDYgfjpIsX6D/dEMYGF
         XZMeGVPsyo+Tvg1kaLVK83I+rGCnBSMDLjswCM/e8ZcfHOLibL1KbbmrM5b1L382YTvc
         9VwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624494; x=1798229294;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Zgy+ENyNK/Zm4zZw7luEQXQtdgT5zUH1CxGHc36F6o=;
        b=VYysmvmSgR7I9iuXdk1IuPn25VHGhUd8AH43+WLAGDgvzMUh00ehE3HJ5rkoSmpmOV
         CCpUaeNwD0HXcTx1U1m0S9NF5swHaPeOR69LaDqF9hKcSHy/INI4YDhRFjfxrdbM5eOL
         UulJGpK/1sPp5Ds7y1+0D3K4I3QiGSuDxeC94oy1Y/7gCpSPPcUDc+ZPfg91blKHIKTW
         rVtIAJiC6gapzmo1O2dcboHr05w6pzTVtUgEIg7CBQQxNhqvRxmU/zTCgxmQvY92L9oQ
         mW+zcoNNOoM/KXSfhYjIzW/bHOVgdkPo7NrQGFU7Blk+ZbDxhN6/Kcj0K9mnUQED5cY0
         WzwQ==
X-Forwarded-Encrypted: i=1; AL+hErGF1Ji97GQwjiYuMUE+dpFDrBC0MkeOOQ213Gea3gVzhkelqjhx4P3y9TDt6cDcg/g1RI+3kmWJsx1hseM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy8o+Elmmv/H9lXbRxxjF13pbcrym8XlJ6ek9LQxUrZhN8IQI8
	jOWt1/YMlnTiBqFRb796SQAtJMe9MRbDwzuC3UmEWyN7pm0zy3zz6NR7
X-Gm-Gg: AZFdTZcfMR4TeK+/CCACKjjQgOxHuTvHkbkIHnzFVAmsoHOnBdlBwaUEF0ovcMMqqZx
	J1erJIM9qsIr2s6a2Jl4YFCXH8hu79p4i8C2He10iLjgez3H9RYm6x6yQOHi6yUUGzgPiAkncln
	Z0xanTBbIXVudhLJiwx93AGxR9yx2eQ6JzSfrE3rA1aO6KKxmnwMHi7orN3AmA13k6Ewc9gYF83
	retCcOpqcNZxsFwBSaqZyH5Sf/GOkuDrpPWVj+um7+Z5kAmIgzwzkjIrrpZfB3OBlQYJSL4Cxq1
	xm4iTvoruxAovPcJft4pBLScFTTy3q2a+gK3ml1SWsmWfSLOfM1Hx3+dgp/wEUL0p5aG1WkMpku
	iDjxu5DU9L+VGqniIOX7mWZYqjsandL5WvXkRNrlijDrZw91vF5BLJXIvisrO8dO0+pGnHNf3eh
	aEeO5vJqFtuXxkFIhEsxByJogw741gHGMhV1FGHFMLHTaHDAeSERTOYx3tKyVfNkPKUeLGPqnrx
	DXjJlXzpIldJwYk8z56NmV9mQq5bQZYAQi1OvmMKWb/c+qxBF9Mk+0OtoNHIwFQjn5aopyNERUK
	pdWFViVw+xd9zR9IZoPa+WK4Tqtq9LChRQaLSLwN/u3iQ8OhquygOG44gfTltajNw4ZzCnsSeN8
	GOK5HqFLKOqA=
X-Received: by 2002:a05:6000:258a:b0:4e8:55be:5131 with SMTP id ffacd0b85a97d-4ec209bbc95mr11872387f8f.55.1797624493728;
        Fri, 18 Dec 2026 12:08:13 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:13 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:10 +0000
Subject: [PATCH v2 1/9] soc: renesas: Introduce ARCH_RZV2H helper config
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
Message-Id: <20261218-t2n_bringup-v2-1-ffed55f99d27@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=2080;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=wv44yux2zS0vcI5yHli44/YMKHUh5BzmaIEwuqDmqhk=;
 b=9l8GSe7YpOZbtg7szzCRhqmTWDAwaSyLu2Re8VfF8U86ZlS/SOB+xPsznkKt3c1J6mxUIIeUc
 mCoyhq79ljzDpXPFhULAGBSd2GCuWwC/BzMkoYWSwNnKgvQ0ddOWOyS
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
v2
- New patch
---
 drivers/soc/renesas/Kconfig | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 89cd60da03fd..0a0aae447005 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -64,6 +64,12 @@ config ARCH_RZN1
 	select ARM_AMBA
 	select RZN1_IRQMUX if GPIO_DWAPB
 
+config ARCH_RZV2H
+	bool
+	select PM
+	select PM_GENERIC_DOMAINS
+	select RENESAS_RZV2H_ICU
+
 if ARM && ARCH_RENESAS
 
 #comment "Renesas ARM SoCs System Type"
@@ -418,7 +424,7 @@ config ARCH_R9A09G011
 config ARCH_R9A09G047
 	bool "ARM64 Platform support for R9A09G047 (RZ/G3E)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G047
 	help
 	  This enables support for the Renesas RZ/G3E SoC variants.
@@ -426,7 +432,7 @@ config ARCH_R9A09G047
 config ARCH_R9A09G056
 	bool "ARM64 Platform support for R9A09G056 (RZ/V2N)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G056
 	help
 	  This enables support for the Renesas RZ/V2N SoC variants.
@@ -434,7 +440,7 @@ config ARCH_R9A09G056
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

