Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624497;
	b=PTsby849tUAUlgGR4fpP3wuI+9GiwMER+1bFATZM080MWjoHwohcOg9kjQyO3Jv+c6jL
	 8PamsU7nZBw8y/HRmcCul9yaNhoe6/DbcJI5coWSGoUHVrALX97UHENXXho5JaoF55cu6
	 KoaAP3Pk04uAkV0g6PtBESkWInHcpJ3woCsrL4qrwzQxuMVo/UcbjNAS4lgcdz0g+PbcN
	 t1Djshm7qUfs0FdVEeth6br3MDqynUZPjxT6qWifn3IhWOx/ob0wNkX8BpkYa4SPNWGNr
	 69rVn1RP9xyRAkBmBEAUu+IqinpVoOoQdCIrstOuSYeENOmVqXNX0hIjKyGTYJLww1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
	b=pYEhUAIlIfMe06finqZWNlf1fecDHoT4zgOLEP3Nqra1fDqJ8PbYogjcuj/Jy8xbBE5V
	 0qJEQtbGqpGWOL025q9SYV+HBvltL5vgxZPt6bT6J7DHjtJm9khAoLJDfGX2UXiZivhoS
	 eYIYhkUJfkR+H1tj1oatDrLY6Y2xAAVi7RE88LPerFpBeHZeYoUmtqLH8feBBN7r9hJ0b
	 b5f5/incUH0hS8anPv9Ae1j7+aD0l/RwyuofEDdv84y9Z9hfVDfvQrNjuDy2aAR9hHvm4
	 TRIzvUPIiov8FVct7Co+0er+Sx7vEH172y62Hb4T7w//YC3xlIj0vIGHsWOVScSlDYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wb/xkYrW";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68477606A697
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68477606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wb/xkYrW
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1659631f8f.0
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 12:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624496; x=1798229296; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
        b=Wb/xkYrWqFvzPXkcZuemGUTil7fgChdfK17DEKMNwFlskhhB+w0NXyHrSMGEcxPssj
         DOZJNCcx26nK7YTzTo608VNJEhfcjSjJE5YqmkrR+aZeXTx1tuawOKiwCXTVaIqG9anG
         A4c4tqIbuz+sjJO7zNXDDPlfv2fgy08p1FdYfujTceN5gJlFkxYUf35Sdr48vkQRA3YM
         NUQTvtfvLpBggG1v/i1MSfw+dNwQVXvSRZO1LbRmy9nBdIx9M4TeDQiCIyXXkJGifUDu
         sdN6F9Tm3PD+6vE0Tn90OcyWPLL+djhT/ZuGESZjmWTyixhJRZMQ0TBuIuToDxlkaKnk
         ymrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624496; x=1798229296;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
        b=xtGAxKLQYVVuHZZUQTOc1sCbsyN4IH/8NHwb/FXeDuV0/4j2ZGFZGk8uXZG5d1mqMI
         Tm8jnBWafnCQ9uMn8PVck0jkLdb/u2WuKOYvOPw6+Wkp8bsQ+WZDVGyuOcpdytYZiVYH
         JKklT3LqwKXtQD48fpLXE0o2NoPHbY6osEy/h0t35pgcAwVbrbf2KLdi08iJ5zpFrzJq
         wLkGguWKr3yWIPGPyAd665oHfO/HmhNU5QsWooQzo7zxoMLjMeQkjcBgAHvC6pX2GCbh
         h4l94UoyO1ZbjmS9Gz6w1f6nQt4ZqOlUdHKcV9ajkVQwTF1+W6UzSmiCrLn2xLitEsZQ
         Dcpg==
X-Forwarded-Encrypted: i=1; AL+hErGo6ntroTfU4dYu41uQuuGzHwNjj0IA7PCF8f1xKxabNcYuao+79EEjoUGpCLmVL9m6pFMjddlF8c9mdVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXEgBn/4emsGYWL3nGkL8e2uUgCf6UR/lDKbU/sSI9AfRTxeE3
	yG1dFkCVaofCTFPCZt7lHD978oHjfKifZHduJ+XeCJHeD8tSl8eQjj2H
X-Gm-Gg: AZFdTZcrZj0lc4g1t4TMMqS7LG5tHvQT40Puc80RdwuBE5G7ayWcY3XWESIpRfJXUwl
	R2cZbzSacUMIOgtdK3+QqDc12GK+OJncKVSDTwEI4VN1obe1Y75ZGRsaAjLpqNeuK860leBhOMa
	35mEl/IzYbTv4NoU5w/YquUYMNSNaLLBSmE33sAedsmWwS3caa//wtK9Xg1aH2lkQHC4r/aLQiv
	0Wmd5CrIDiLbpo5xwXKNMgCssP+9BluEMPzbYVzjKZuTv8tEliyjq4XjcrkKaYTZf330sHdMTyS
	5mVwAy16bcn8dOJ2H5gHWyVhVfyl3v5Dj4mDLnIds3irIc2rvr9wzBrCa4R5Lo9BYEUuM71uPXi
	CHuXBHkBuPsfNPmTTz8OBspRI/HGfzIYRzEQ0uZyA8iZcFXpm9lpraXlH771oYrEyOW/wEfJ36E
	onAyhjbtfZOe0kRw1zhvAJVjB6aBJe2BbDXoqATMqOsvgAJ9A2lvhZXD/giMmk7YD6WSLH27xYM
	CLjQiPUbI9y/e7R/Hvk/dOab4ZSuX2hkcfmJcMZC/QDwxA16QKNbbltujkDrLvd7IBU8HjhB4e4
	aWVjEnQ3+vUt5J1f7AlZJl3KWsJzS68YCUn9fT9ce6g0eB0dpC7pFfqN98jspY5lA3sYi+1eQhB
	jdyf9A524qubjHEAO1bgdWh6am6Uv2tK3xA==
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr10087272f8f.23.1797624495809;
        Fri, 18 Dec 2026 12:08:15 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:15 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:12 +0000
Subject: [PATCH v2 3/9] soc: renesas: Add RZ/T2N (R9A07G076) config option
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
Message-Id: <20261218-t2n_bringup-v2-3-ffed55f99d27@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=1170;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=1vbOyH66u8I4BCw6AIyL1wLvrLldJAIeVo4IvZgGCkY=;
 b=1o6vRXuJTZG0UbyPuexDLJVKG19/+RjODeyG2lChISIs8346jXKKCE+h/3X53bIgZqxvvsGJs
 183OSvvapOqBXVjs0biVX2gW2Q7p4V9dRjJYYzN+z1C5idTNImdJTQi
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

