Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624494;
	b=YChIet1/NxOy/Y7pE4n7rem4lqfffMTEG8YfvSF2eXC9i1+bqgHuGqUHkCt8Hn1qRWzQ
	 epw/LdlUOFVVjkWnrJgjLHQb9OBDQBSoQBryYb6rASc2dnLyWms4Il8+7UHqU7YMKQWC6
	 2oEur8l+4jlsupNja39RO0MoMK5F8YTiNWoItX1t9b1JCEOfM5/56mwTAw6jo5HR6DDe+
	 BIxOmqWhskSanqE9W8xBIrVIaRUIgu99nTtjlCRE6OoFJ75V9wzlcxR05z5/wffOjKBKj
	 LNpfSaoUL4FPooFS+2KhHvmlFrzOY3kNq9j/Vmc8fgQ5iNCCjYVIJSQ0Cno2/b1Yobg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
	b=TYhiUJVKETlgy3I7l0BWxh4CPRjGxSUctAIVoPOrRjKtsKpgSfmoEU/nC2vWlqUuh5P8
	 FTUnjrT1K6WLSb8MOvH7Ypa1X0l7SGvY4ld2ciUOTtjMOaJKYR4MhFeFs1BrP0caX5Urj
	 1HDHkqDei9CrDQ3qbFwz9cPNCVhM4/EFG48yS2N8PWhOEL2bYM6S97OWGpZZ/NwPsyGac
	 zay/+saZNkoAfAhb94s29sc9gXZBHAGdPrscGiGFzDgJTAWXw9K6dP6PgyAPNtYqw3AzM
	 AWHA2KcLpyVM3FpFg6gnPBsCVs4RYyAKjfe7gZHTNmBsHR3d6dW26UE5Drquq0RQOeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKVobB8v;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC434606A32E
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC434606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKVobB8v
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ee4098b973so290549f8f.2
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 12:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624492; x=1798229292; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
        b=IKVobB8v0wxPb9fLknktdZ4/C8DQxztPdBQVYPGiHh2rHEG/kgFxRgYzGuRbySZlFF
         m9Fsj4Ircx4pjet8UogI5g4tENbAu32L7dNx+DqQFxNWI6fwR4421ppFyV4lbrGnXyKH
         PC96XzHKJw6TXLhTH4NgrA7N+V/xyT7mYsCHaIGDYjv/Trgb2boT4A7TsEdw62aScBjY
         Hh15X1+Ml+Zr/DBCSq1Nh1uJE6H9m1v8TJ2K8VSH/YCLgcCk/WEHsekoO/Et54zD7xOa
         bF2f5smWjVG+x8brILmUd39zMxdQTOy4mhSSWfLOyz4+2vmbGd+whybkam2A5Wm5EKVM
         BKtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624492; x=1798229292;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
        b=ySGEfXJhhDW1CsP2ZN+PLhrog96NbUy2lGPXIJju8KswC1h361GTVRY5iawZn+U620
         rZIfhdJZsYobznqUWEdpSr5VK0PWIPSBEgyDMNniMhY3eoVNocM7wmS++raiOdeZ+yvS
         qg8GFDYQETcExNimkGI9NC5YBTJPoZKoUANd3r1+EdtDU/nbQWeZspB5v/zVZSx8p3er
         qPeo4YzvSavMqiUlOw6sxmBQbtOA4t3nWZEp9dEhcSW9kdqDipayZ08p1/Jw7bX+XtPO
         Xroo4Uw9wKAsHTowk7N15Lsng8fvG4uXDmBfosbwsrzL7ht96Vh9YcBdaBmA+vWkvCc4
         +8hg==
X-Forwarded-Encrypted: i=1; AL+hErHFbXCq6CCLJEZEDaqbMzGRubAxpwXx68eofu7PXqAqsZLZ/fLom70JwEtSyXotmAVe7HWd3e1iP0yiYbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvmiCILSitauDd9kTd9Zx2YKPlVl82qRfLZKv+oShh454p6yDI
	Pi2VkxuYscT9xc3n58PMXWMuh0PDTf3j0Am3LYzvDpwbxlqrOs1cFOSm
X-Gm-Gg: AZFdTZdOaLocHDTJ1rQyQk61Po81Jp8Rj7m/mV2M9aSjTTqHe8DNZEKT/oXJh18lMRl
	DdNIanfqJdUeVBui8+KfvGZz3SQ5TBHVDCZCyJBrfeOpHzrpzu9b/chpuZNU6wT7/VlbDSafKWb
	2HeZA4HgQxm3GHGpoaG55NzAKdoZ/72cN8tTQhaFmh496ehXcU/QrPtrqcrAGP/miG7+SlACksP
	Fq7IKmjI9FAhNvCVSkga5cIzwjCk9ty6Jw51xqkBbrtCRdhXgqD8/+kPt0mob6UgK6B/OZTsDCW
	CkS0drYTdfkTz9n0haxeTJ9T6uqK14l7wnufgdNU8siQgvZs8Fp1tZjXthxHkUnA0s7KRHfvN39
	euZZ4wS6p9tZpH4qfvhyTB+8m8Vxf5n2E6FBuH1wAzIgz38t9gqAZflmqxFrA9pfXaAizCRFhi3
	DKKXLOY8LZJK2SiG628jcM/Nqkgy6dB4EH3LS3aSU5cOSI0JejgoyCjGYO7YufDZxlbyMSayekp
	f95dUUxTNTHoDv9LebZLalXtoxbvaqjqU4hg5lP6+cpiz4ECLtwlpyM31M/MlhiNzKR6zGXB10v
	wRcn+tjdCtl99GuJ7kCXDgYSdvbTaTs2bwRbTkSdGmMgqjQqOxZE30wJZzsxmhHLKKW1R/aGCxf
	jtERg/bborQg=
X-Received: by 2002:a05:6000:290c:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4ec1a883bb9mr11848571f8f.3.1797624492097;
        Fri, 18 Dec 2026 12:08:12 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:11 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v2 0/9] Add RZ/T2N minimal boot support
Date: Fri, 18 Dec 2026 20:08:09 +0000
Message-Id: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAKmSJWsC/1XMQQ6CMBCF4auQWVvSThGCK+5hiGlhhFlYmhaJh
 vTuVhIXLv+XvG+HSIEpwqXYIdDGkReXA08FDLNxEwkecwNKrBVKLVZ0NxvYTU8v2jO21NRDVUk
 N+eED3fl1aNc+98xxXcL7wDf1XX9O8+dsSkih6lEqa4zW0nTWl4EcRRPLYXlAn1L6AOl+V1OrA
 AAA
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
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=3169;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=XKqQAWxyhdDzUK0ltBAA83zqKSXLzUeAEW0wzos22Tk=;
 b=4wlD1zduDeTBXESBLBymleGHuIxokzxBO0jVkQD5PS0iBEtoZT6tISfbWpizA6tfxipEVHtW3
 Ye3k1WlGF2wBQ91LfICkfj1qQmfc9OqEjTn8R5Y60Fo4HpGmiLmXd5o
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

This series adds minimal boot support for the Renesas RZ/T2N
(R9A07G076) SoC and its EVK, enough to boot to a console shell
on both CA55 cores using the RSCI serial port (SCI1).

The RZ/T2N uses the same CGC/CLMA clock scheme and MSTPCR access
method as RZ/T2H, but with its own register map. So the series first
refactors the RZ/T2H code and then adds the RZ/T2N clock driver.

Dependencies:
(dt-bindings: serial: renesas,rsci and sh-sci) was posted separately[1]

[1] https://lore.kernel.org/all/20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com/

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Changes in v2:
- Dropped SoC binding patch as it is accepted
- Added ARCH_RZV2H and ARCH_RZT2H helper config symbols
  ARCH_R9A07G076 now selects ARCH_RZT2H
- Added patch to handle RZ/T2H reset registers in the second bank
- Dropped the CLK_REG_LAYOUT_RZ_T2N layout and mstpcr_for_rzt2n[]; reuse
  the RZ/T2H layout and mstpcr_for_rzt2h[]
- Added the tck clock to the clock-ID header, CPG driver and DTSI
- Renamed CR52 clock macros to R9A07G076_CLK_CR52C{0,1}
- Added *_clk suffix for external clock labels in the DTSI and DTS
- Serial node now uses the fallback compatible
- Updated commit descriptions and collected tags
- Link to v1: https://lore.kernel.org/r/20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com

---
Biju Das (9):
      soc: renesas: Introduce ARCH_RZV2H helper config symbol
      soc: renesas: Introduce ARCH_RZT2H helper config symbol
      soc: renesas: Add RZ/T2N (R9A07G076) config option
      dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
      clk: renesas: cpg-mssr: Handle RZ/T2H reset registers in second bank
      clk: renesas: rzt2h: Move common CGC/CLMA code to a shared file
      clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
      arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
      arm64: dts: renesas: Add initial support for the Renesas RZ/T2N eval board

 .../bindings/clock/renesas,cpg-mssr.yaml           |  36 ++++-
 arch/arm64/boot/dts/renesas/Makefile               |   2 +
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi         | 124 +++++++++++++++++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    |  42 ++++++
 drivers/clk/renesas/Kconfig                        |  11 ++
 drivers/clk/renesas/Makefile                       |   2 +
 drivers/clk/renesas/r9a07g076-cgc-clma.c           | 153 +++++++++++++++++++++
 drivers/clk/renesas/r9a09g077-cpg.c                | 105 +-------------
 drivers/clk/renesas/renesas-cpg-mssr.c             |  65 ++++++---
 drivers/clk/renesas/renesas-cpg-mssr.h             |   1 +
 drivers/clk/renesas/rzt2h-cgc-clma.c               |  78 +++++++++++
 drivers/clk/renesas/rzt2h-cgc-clma.h               |  69 ++++++++++
 drivers/soc/renesas/Kconfig                        |  29 +++-
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h |  24 ++++
 14 files changed, 609 insertions(+), 132 deletions(-)
---
base-commit: 4c91ce6673f337919bd8270f69a806216b4b46b4
change-id: 20261203-t2n_bringup-9529e76c4403

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

