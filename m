Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668320;
	b=4Xchs/QURAfx9iBi/1SeUEwJe9uQJLh+s8oQIhJrY/aSZy0e/iUZundsmT7bVc9ph8T7
	 Kbz4buMt6/iF9tLYuDooMAKzRqIVQxz050YvtoGEC2H4EmiyXsMN6AHAh3zbYmA5s+Esl
	 oKuvX6HrkcoWoNnxNLLOMnYQYUD6X7xBCuwIhjC5kXIHQ5X/Qv5v+XXKKNhYBmufpjWDE
	 bXNWxUj90lVCoxJFvXcHbFEMoykGBnd9AlG6XSOKwKNM/3DPkBpu4AF460wv5JuWS7lcV
	 xBDiBJ/ok6JdnqHDL0csHeINcqeWWWOv+O4eyWk7p2u8ELH+NMyREdrkSU1LgNCr2gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fgJrhL6nR6tcZxhITGFbmyD9XFibAL8KFFQnHy8MhuY=;
	b=ui6NlnkaAMnDUWwHGwGQlEj1j+h0dN1qyrhCqN2trkMpALWnu+7VbomZfnPC/TdrFc65
	 KZMiixm6EQ963WDta0IA0Iq3f8sI335ITnMW27Q7RMG28SH5oHYT4mvz6DNJf1pdlBb1t
	 M6wQDSz3fJIGzqm2ikrLhHAE3aH2s9Cl5wUSrHDkOm8pjTLR4NAvXjE++ztfxPsscaBBL
	 IrnQVflvrZBDmYXqvEJp5WcqBmgYqTvFGsmWtqI4GRbaDx10f5G+bmk/MohsVpXn9XR8o
	 K67KydycpAQRh/rcxDT97fbf+E//eGEKdUPY9bllt5Md/JTwrBGlE0qL2B7GXoFLrJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1waXZCB;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71663606A32D
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 18:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71663606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1waXZCB
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo97583f8f.0
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 10:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668318; x=1797273118; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fgJrhL6nR6tcZxhITGFbmyD9XFibAL8KFFQnHy8MhuY=;
        b=j1waXZCBFhIhKa/S3a21jYi4SpHLoUBvsc4ISfdENwP7QwFN7jm6s/H8M9FhDySV17
         2eQXNlHCjUTlIOnZhLPJPeSW+zob1ZkmrMvfxjhiaLxrdmv2NWvMAjtKe3ZHkK5D+7WL
         62qCq7AqNwOt0W5z+yxXRIHlOXurGxnQNEWJicVOH21ih4pV9livNXH+g8YuqahYcvx7
         uZT8ZmooMAdqgKNjUqUIVMgggc0AouusxZuIJKV9q432Hsc3kz7SRRohxqgNIRqjNWRc
         m+BCNbC+PQqbk91KiUwLPX0VwQ8uLywFdGWViicRmKYaQrTH6ZmJL8hFPqwR8UuGnuON
         9WKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668318; x=1797273118;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fgJrhL6nR6tcZxhITGFbmyD9XFibAL8KFFQnHy8MhuY=;
        b=uSBBROeSqy5HcTsDyPZqdlbxz5jGccfa91cX2+pUjWfA28KFmFAWzbsxbl9jRoRfG6
         tmrMFuVkYqZTxtdXO40L4gntXdOjaG3RTAtTaVLFRKocBybY+OeGZseo8F342iGRKDVk
         nBRd8RxgNfe2WgAqNADyQJmOCiio53MKWxwcp9bo8pm6raCXji8Rw2iwVZPcZULKXAoM
         NHpwwzJ/O01zjGFpXvIMhVUGK4Y3QYQOTfhtGAVYrzVIxg8NYrXGmBw+juJTUqtpkDLa
         x7EKHGsQSXQKp31RE3bHTeXnYanaFEDrWVzwCXGBcR5drvvoU/9L//DNj0Rlq4RoQVR6
         Rp+w==
X-Forwarded-Encrypted: i=1; AL+hErETAwi5Y5Z0Gn/waO59iVChyJvYuaiTAINQQHCW2CHTMP3Hbq1Mu7vW5PYnAearN+oDkjHMsJv9yHFQ9Qo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiKM6fdK2P7FQ9RCLUfHObVoHtCwjkAqATw3+n3vwl6nRFqj/u
	yMzdrkbIVXRkyNHH8xWOKb9imLE+uy/iB3HhvBZ4B0+zBOF9xVo+NMNz4I+6Dg==
X-Gm-Gg: AZFdTZfHtbantNaIG9xQG3yjyvV7w0dPJXkKabiWdovSLyVpL+S4o5GvRsf9oNY8wdq
	UyLkN+/MjMze93XxBjxkiawdxG7XpDKGQWT5lRmCG9LgpCSWGpCD5CkbiPglmhvEFBCccExfUEB
	pJmqUrtuBKVg3HiWpZPz4EC8j5CN1hjyywOO0lk7fpQG8II9QoownHH8oJmiQioSVNV+cTkTo3a
	fQd+jY3etkteVsRNFLaP8Iud1jKwDD5mjuelBP2fISCkJwy/lltHOE3chmgSQM4QU8eaKrYPbFz
	vx1PUtSavY0we9sYrVpxgAFND3KIqL2OFBGNlolgY5ocNQCOGlfubGbcomldEdgZWBtV8kvzmqq
	MAQOMFWndQuuu7uIl0ZPJhoLp2ZtSRnC7m69rnneZR5tLNGlmaJPWUpXl9UuLelovIZBl5ut3mr
	Th+7L4tx37oknIumqSFT+hgL1FoM2gL1gxrtizuG7pnGANiMPQXSnMhpLloGT8d9X1oiRFNiEC5
	94a/Bana45DKbvAOun4EBBn3pkloP3wbw95lcaTan4MsfMaXIkAePb+03cFub2/cT+bDCQ2B3Vx
	P7JmK85+27mZxhdDielYBq3667eXHFcxQP7SjtAm3mGU7T6jW4nEHXXXAgoFNLtz
X-Received: by 2002:a05:6000:4b16:b0:48e:60a7:e0bd with SMTP id ffacd0b85a97d-4dd7c107e67mr850603f8f.17.1796668317838;
        Mon, 07 Dec 2026 10:31:57 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:31:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH 0/8] Add RZ/T2N minimal boot support
Date: Mon, 07 Dec 2026 18:31:55 +0000
Message-Id: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAJv7FmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNj3RKjvPikosy89NICXUtTI8tUc7NkExMDYyWgjoKi1LTMCrBp0bG
 1tQCqR2XqXQAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=3056;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=t0v/Z0SAAmLHtY5FfuddVo767xV6xM91ftNnLpz+dsw=;
 b=2v2CARIelEkXhiXARB9muKUlMZrDMfTVXhHzA/5I9IJCZ+jp32CxmoXbJ/+qhFkKNBlgsfjc2
 IwmZFXhrgKXBAnNl7JxpmMLZR8/RGR0UwUhkumrc9e5IF0AMOqD97Gd
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

This series adds minimal boot support for the Renesas RZ/T2N
(R9A07G076) SoC and its EVK, enough to boot to a console shell
on both CA55 cores using the RSCI serial port (SCI1).

The RZ/T2N uses the same CGC/CLMA clock scheme and MSTPCR access
method as RZ/T2H, but with its own register map. So the series first
refactors the RZ/T2H code and then adds the RZ/T2N clock driver.

Patches:
 1-2: DT binding for the SoC/EVK and the ARCH_R9A07G076 Kconfig option
 3:   cpg-mssr binding and clock-ID header for RZ/T2N
 4-5: Preparatory, no functional change. Add cpg_is_rzt_layout(), and
      move the common CGC/CLMA code from r9a09g077-cpg.c to a shared
      rzt2h-cgc-clma.{c,h}
 6:   RZ/T2N CGC/CLMA clock driver (PLL0/1/3/4, LOCO, CA55 dividers,
      PCLK factors, SCI1 module clock and async mux)
 7-8: Initial SoC DTSI (EXTAL/SCIEXT clocks, 2x CA55, RSCI, CPG, GIC,
      arch timer) and the RZ/T2N EVK DTS

Dependencies: the serial series adding RZ/T2N RSCI support
(dt-bindings: serial: renesas,rsci and sh-sci) was posted separately[1]
and is needed for the console to work.

[1] https://lore.kernel.org/all/20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com/

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Biju Das (8):
      dt-bindings: soc: renesas: Document RZ/T2N (R9A07G076) SoC
      soc: renesas: Add RZ/T2N (R9A07G076) config option
      dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
      clk: renesas: rzt2h: Add helper to check for RZ/T-family MSTP layout
      clk: renesas: rzt2h: Move common CGC/CLMA code to a shared file
      clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
      arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
      arm64: dts: renesas: Add initial support for the Renesas RZ/T2N eval board

 .../bindings/clock/renesas,cpg-mssr.yaml           |  30 +++-
 .../devicetree/bindings/soc/renesas/renesas.yaml   |  14 ++
 arch/arm64/boot/dts/renesas/Makefile               |   2 +
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi         | 117 ++++++++++++++++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    |  42 ++++++
 drivers/clk/renesas/Kconfig                        |  11 ++
 drivers/clk/renesas/Makefile                       |   2 +
 drivers/clk/renesas/r9a07g076-cgc-clma.c           | 151 +++++++++++++++++++++
 drivers/clk/renesas/r9a09g077-cpg.c                | 105 +-------------
 drivers/clk/renesas/renesas-cpg-mssr.c             |  51 +++++--
 drivers/clk/renesas/renesas-cpg-mssr.h             |   2 +
 drivers/clk/renesas/rzt2h-cgc-clma.c               |  78 +++++++++++
 drivers/clk/renesas/rzt2h-cgc-clma.h               |  69 ++++++++++
 drivers/soc/renesas/Kconfig                        |   6 +
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h |  24 ++++
 15 files changed, 592 insertions(+), 112 deletions(-)
---
base-commit: 792f9781b4715dfea58b4b9ce453690ba59ec10d
change-id: 20261203-t2n_bringup-9529e76c4403

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

