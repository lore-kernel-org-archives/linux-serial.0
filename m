Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668321;
	b=vgQOTpL9Z2MRhrFvrU0GX3IGmmJXQ3kyHY/kBFWYFKZb4eCE9LA/etZyBpALh/1zSC0C
	 Zx44d6uCyWP1+VoNePl2N2/DsKgWbBsbOsrPNmqqbDLeUvQ+K8WV1v5g5KVCRJCrU1jC3
	 fbKvw4DCGQMriNLOa4wotC+gn7NOVgiIqMdVa2g2ps6WLimwb95cOC3yWmlTUIdpdrhiw
	 m/AHIahHuY0Ic2noS4tvtPclZaSYo8eyzmYgZHZ9hWGxJlJQVc5o+BCVtxEuC4LC0sirL
	 ORQbHIYE93MHTpQ7yDgl0E2ZoBvuk6MWSHtL/+EH3BCogC3V4Sm7pzhXJcL/7/YM9EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
	b=mQFabGzueKoD0KQlry0RaBPMprc8PclN1gwsuswuCXo3MYFLmaL1SnxkOJ//vTMdG2vZ
	 /hyLIgLGvSHn8or46h1Q6eRp1O/G4mxgh0AeBy8LJ0O9ceu1FYdAvk6wkRj2zOrlKzObA
	 F3ELnsG+6t1wkDNYZbF/cXJ7AvEy70u5lz09u+JM8jdmyKFuBC5+0iQZtaBPZBfhkOUvb
	 XC2ebAofR0VliSxzsrDTxuMHJVcbxr99vf1Q3erEcyr0USOqurepc5nzR5tz3URYX4PMP
	 K1KkXub5uqSgE4jzCL3RfS5+PJnBwJ8NaVHRq4xFL1D8+Id+a8eiXcp/8GQdETaTnEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUsBvVIl;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45723606A686
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 18:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45723606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUsBvVIl
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2769834f8f.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 10:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668320; x=1797273120; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
        b=bUsBvVIlnNhwCvARFwGiaGiItSyoNf2kh5UZ/DV0S5hcXjoFx9lgZXPhlzc9+1Dwne
         ID19Hi70VViupj44NLA70C4uiDlUxDP/332SlLnkWZHGThl/2tO/BTEE4uVKbGXSXy9X
         8IcYnp6nUReWK7Ty9rj9djce5BNSgKxb463nX8xghlOJlTbCFxmYQumM2VqEet30ZE+0
         RrXTdFboavNL5p9R2BSdCq/9m1W353PQRsbAXpmxB1MQ0eafSxBiQwVEPs2GtD31epve
         2p50qurfxcIrqew7TGQfhJZ/lBX3AS6s2jgAR04nwgJC6Yk0GT9UtfJf01qY9J5NNMDd
         qI4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668320; x=1797273120;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
        b=yO68Zevy3B/eONdwDwKlb95agOdZLWW1s+kZKRI9P5EOeiV/76pQmJ+qGaCm5SMn0S
         kzQKDtaJkcxBSNYGBv+8kBh1WURHYRtRDbKO6QLmnXPh2XgEzmbl+nSqXV5ERUu4Qc4r
         x4iGsokUdCQMtFL9IgWLCMABYVoYgeyn5K2LFRREMvgeG34m8gIxzlwr9+jY90u8fhqo
         /thrrahh/2FA4XIvJF8+671HITu3dYOpJpOkBI77s/2/8tppK8nX69E3RuoU0ei2N3z7
         IzWzH0G+pC2gPm0C/JtophSgBDy9vkbJsGWOj4GIDKH3pgLIEoP4p0h7H3LddOVHhwbA
         TV5Q==
X-Forwarded-Encrypted: i=1; AL+hErEd4vMM0SqH5eld3GL9T45v5B5jXJUruZqD3NLqGFe7qvrrcHFstQqYxKaRaN3p2fb7AsaMm4cOqrRi5R8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN7oa3gvXjUWFGv7jAHHAsGnNrYcZARHpNKr8GEgu5S9Cu9gLi
	uEDNeqpJCTkSMIPJyWI2TOzhSOS0M1Rrn4Eq7u2kqTp0UFKwl0HWlFB1
X-Gm-Gg: AZFdTZdRLk/mXFc+L/RMEHHEAWpv7eXJ+ENgZlp5kRtopzC1bYbQmG8LCqhkYbKR0c7
	WFpSTBphtU1LSvP+9qipInwBXLaneORy1Z1lAOVxKsW4d/axF1Tq66UTUHpp8sFLsAfN8FNdnht
	dEIjNqBkoYAo2udxtpk3MN1JKWdrWdAUnM3MsASjCm6Y7nlJgq2w0+INCwEL0qULStoEFlQG5VK
	q5nXzWg7PY3Iak2pSYaBN68Hm3J5d/TcBLHuUOfhYUlbCkbH6nIRMhdcJDYM1bXE75gBY3qeAax
	rBeW7w0QzXgNrMpZvIOmzko75JqPsmHeYW+kUfDbHWxmiiBtZYxA4S82x2Cyxlmt3Pv/BhBU24e
	4P3sgLqKIPrEVcAEHS7zlWxsNjPCgCjtm+qV5yLA++bxM/iwyWZ7dkeYhUYeLPGIZCJsbt9uT13
	g4TEG3VMMHHBHft3BTuCW97T3XAjiKUAGIUQ77qyMeOQwqsU0ozYJ71e/qVCNBWGEMl/drKSQCO
	S+bGmxDbrfqRmhMc9HOpv0o/am+/f8mLtMKwAxzJ4dgMdITAb5UAYAi+0rxo/txL40Da6zTpPlU
	azH/tT5LnfthXfJL+p2M3yk/t7kAqXuSCR3PRU3BHcN6nxv7vphsrp1IXB4lIo7Y
X-Received: by 2002:a5d:5f04:0:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4d1ebd95e7amr20635674f8f.42.1796668319683;
        Mon, 07 Dec 2026 10:31:59 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:31:59 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:57 +0000
Subject: [PATCH 2/8] soc: renesas: Add RZ/T2N (R9A07G076) config option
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
Message-Id: <20261207-t2n_bringup-v1-2-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=851;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=T5hhoUONAhw8DX307eNEIUu18t1Bg2aRuq8uCPSlwhc=;
 b=GjlSqR6SyuYy0jd8s0S39O5XOhFmZqu2uxGBgBX4UHBF3xB6oMGL0zDwbHkg7ckIB2gf6sx3B
 3Ph2oTENS72A5yrSuow5yanvDneiBBmu+L9994x2NPUbqLPfAASbgWv
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
support for the Renesas RZ/T2N SoC.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/soc/renesas/Kconfig | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 89cd60da03fd..d6b8bfcc1d9b 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -390,6 +390,12 @@ config ARCH_R9A07G054
 	help
 	  This enables support for the Renesas RZ/V2L SoC variants.
 
+config ARCH_R9A07G076
+	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
+	default y if ARCH_RENESAS
+	help
+	  This enables support for the Renesas RZ/T2N SoC variants.
+
 config ARCH_R9A08G045
 	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
 	default y if ARCH_RENESAS

-- 
2.43.0

