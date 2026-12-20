Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790005;
	b=4E0VcWUnFYDOy3YcpNQtsU0e86crzZ59i4kIDF8nl8HNPLvLL+RlvK6PG1GISq6MVku1
	 VYNmkEiKyCvx4+dv5cqmZmneCAN4e/D6WYPH4K3oHSPSkIGXmwpEopoANFdMPL2txdDYl
	 AihpI9PniYAYVa2R9MdIvaNJFQaCz2bLR1xeiF0Xds5bnwgnmlt8B/XzdNDbLujaIASjd
	 CaLpMU43T9/OqzVJY1l78N3jfvh71a5ENysisbj00k0yKFdTKQdX4xnXAmbxONcF95UcY
	 vMm88HoQzNPfPBsgQPifRA7muAIKHCny83LVBmU4q3lE0CmtcQyZN+T0h6yd6IVR2ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
	b=XuNR1O6bDUXVerRHbgKOmwwlHJr9LexQb4MesyBArztLabE+SuvpLU4cWG87lHh2pvjv
	 yHr0821cC1loxCVxezbod8orgu/1TYzFzz29NpK5b123fuqTW+3iF23tfp+fjyXAmsDgK
	 FBIhoP8c1CofD83ZT3qj2JGxP/ciOMeygPTN2e/6bk6JKBm1YaYLva7k6DmXsM3yfI4Q1
	 1YW9Oc0WYwi8Nt+byKv3Eaoc6ufyXxHWJF4TItJr6Tj65a9k2DulsRbXo7dhebKLD/PEl
	 7dvXNUnVjpO4JUqZaE3t6KO1+MA1IDckDnkuLVwdphLLXNfK+45Q7JRRjogyMACxLFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0Qateq0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D3B606A689
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D3B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0Qateq0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso6592005e9.0
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 10:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790003; x=1798394803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
        b=P0Qateq0aRb4S2enVNYOeuKsLuYROYy6ZHybdjwubDijeHS5Sims8GMNbItMrTfvu7
         cfKoNVwS5OWcRXN1wgBd1B2Win0ZSXkCQZK8o4nOwh0o9UvVk/bbWTGZn6IAFJta0iXM
         lvz5G8ukH45jXiS/5tIlZqDf86Xx4WhXpVhDb6kcFJq8wg/fcHVKtyJs5JOeBUYDBDtQ
         Vl3Dv4QyE4ltAVHRjFvjwhTdAsC+FwaJ8oUIUjOdEAqKLGoSnt00Dv+wGhNqi0AfnSvI
         LWnhWUPWNiOIUJYSSSlNGntFDX5CaOtK8f7Q/HEp4tBuXz40jxXQMK5TENy0dI47ZrBg
         zNLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790003; x=1798394803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
        b=QP0S6BUU3A6VmyJSmcGi4zvwPB3ov56cVpvDaZormgsdxtg93nkEamtwm0G0Y+4f1L
         0F/i5cDzYa7U4FhuTglKnxXUEuoSWQI9GPz1+ESrEC602umURG6gWAadInbKxxzYKaQz
         Li3bcDJG6tCFeOWKN6sQtR/in11YVkK+VW+qrUGD4dfM0yo6rGjDehBHFgVXUGg0nV5y
         FRChyBzRsmhpu3FHSp1dNy692zAbz5jOxuILuS8PbIquOKyq5VgckJpLnrIYinhJ8zkU
         o5iVAkxJ16EKgR3nO2B9Wq0dyNrkwtyg6ZV8uq6Nr0zd/QLjYdtPFqrZ5zmluiGDPcZr
         O8pg==
X-Forwarded-Encrypted: i=1; AL+hErGaWGeq+pkkIZHtgtLkblRxQH9/IxRFW0SNQ6xm7NUGJqkKUoJ1P3q1FvuiKTy/kU4O9KqkNoaEGOMW09k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaQL/iH1Ln0ylW3iqURPzFOF9z8Cc8toOYVbJWnI05yL0oCAlz
	zV6AZVoViMwAJkLp2d8v2fvmkZLv4437B3cPtg9dhnUGziwikt1m1opJ
X-Gm-Gg: AZFdTZfgeYG2lSmj/7XVNM27x62td3P2DU1DnnTuBdXNhjfHrHzaUBPNfwJ0ujf6ECy
	O1wvZzfUli2v7BDZkh55wfo4ofz+KQqQ7Rn+/FbswMHHyseiPL41noIAzzDJo0r2EEsNVoLhM9u
	IDDTAwtPsA1ocH8dwMVaigNvWKqzNjOG4OTeVLLxKEoshIVK8a5mSt08K8KhNkJWA9LcDiyU/Lh
	UrxxNkeh0qpzeVtqP1Li1umKVE3BZe3aG98pxhp4QO2JHP6oZBLCgiBq9B5jXaU7P/dceP7odU2
	a03thWztW7fagz0VFP6w0N9P2JrHtHmXFi3xb+WCjWdOHk/IK2LYse5r8hrwpKd/KZFgA/RUUwy
	uFV7kBKqyr4lCKzcDa3oj1KLBstzZQ3tykBGiKVy/0tfKB9VG+J2TS6dC4LPh9XSRNys5aEpzjl
	nv5OCgDQuN3yJu/BDjQLWeMjuNxM3H3+fJgaFsNbBAG/IkSpCl6tCNxT1TzQbiB8laO8aAe29eY
	oTcjUq5SeLJqIlnCWEFA93dRao9JMe01vYtCK1MA7K6jjq/wuyWYPmJnZe2v5emRun4EmivpSae
	DDmZH9SOZTI2aaq5Wlzw9IXWr4NzCjRANn0rBa+6DoePFy441k1XxWV5hWKwfJwKcBfhQWjI68A
	u8Z3chZwYU8Lf
X-Received: by 2002:a05:600c:6291:b0:4bd:9cbc:bd0 with SMTP id 5b1f17b1804b1-4bdb28a73a8mr83177565e9.19.1797790003033;
        Sun, 20 Dec 2026 10:06:43 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:42 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:37 +0000
Subject: [PATCH v3 3/9] soc: renesas: Add RZ/T2N (R9A07G076) config option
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
Message-Id: <20261220-t2n_bringup-v3-3-0c49efc7d5f2@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=1187;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=x1qdRDWdz6lmMTNbh8Uyod6SX6tjKd92YUAtUA4Ib0A=;
 b=JMmokaNN3y3pPhgiJeRAOL8V0ErGg4S8ADcKuujGx92GYIVYxk8ngYE/iRMr4HxjeWXdvRewz
 8Kp63ijW42AC9dog/dtGKXwCM+1Pbv080Weg2zBgsOy6icBTsPcSV+W
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
support for the Renesas RZ/T2N SoC.

The RZ/T2N shares its interrupt controller and power domain
infrastructure with the RZ/T2H and RZ/N2H SoCs, so select the
ARCH_RZT2H helper symbol to pull in PM, PM_GENERIC_DOMAINS and
RENESAS_RZT2H_ICU.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- No change
v2
- Updated commit description
- config ARCH_R9A07G076 now selects ARCH_RZT2H
---
 drivers/soc/renesas/Kconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 0853fe4919aa..d740bc0af717 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -402,6 +402,13 @@ config ARCH_R9A07G054
 	help
 	  This enables support for the Renesas RZ/V2L SoC variants.
 
+config ARCH_R9A07G076
+	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
+	default y if ARCH_RENESAS
+	select ARCH_RZT2H
+	help
+	  This enables support for the Renesas RZ/T2N SoC variants.
+
 config ARCH_R9A08G045
 	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
 	default y if ARCH_RENESAS

-- 
2.43.0

