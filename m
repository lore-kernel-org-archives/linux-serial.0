Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496834;
	b=l634a6PuJtQwct6eOFU2n3y5FO91b9lWxC9g8nZosp3VRulxA+HgJ2/7Hm2r5NiC/VDM
	 wcNsyd6osQfg2fbg94HtvL0H/JYQeWxwf+xq2jF77YTck0KTmqdIMDnJRK++t/INdRp5w
	 Ejxt52OPgO7XPOHofxeyODkyaVD474rUiM0DuGk39sIpIs5Z+tK/AkShNGZ3LuYTteu6q
	 FELo50yHA6YpT4evm99vliJShumPLPzUHamvLVSnjnT5craqjeZOJZgQBMy0UvjBLIbeA
	 Bsui0j3m1x+wpH3WeqK4xu9VxBtqAD7lzb+We3n67elaU32YuOO9d1wlVEg+nSQYJgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
	b=Ucfhs/9S0TZaUf0XTZ9OJiOmvIPptag89391UtAU2u3i0Vm+syOSP5frmjMY47LkZBkL
	 SA4iXzAnT/BfVVVcl8tiQK3J3B9bX7V+MNBUWtg2wObYhPzn39cZEfJX8dUmYIw3aInM/
	 8XMGlipmalit2yeChvb3nRtJ2f5BGWKQ/8mmPM5XBQ+P8zj7AR/9t0v+PYS7uL5zcAUzu
	 Ir6UcFWUSn9yc8xrgQ8cJ8/Ra1fXXgGrLTt/oOtQVi3UuZagYMc1p9QE6YdOcrTKZ3EYF
	 tk5mQYZNEbXluCmH7qVL+bQinJ9x/FWQqEX4+pMT3969+00gk4hQqWdPEoPOIkvLkCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4F786FE;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CF8606A6AB
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 08:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2CF8606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4F786FE
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc36889656so3114655e9.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 00:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496826; x=1798101626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
        b=r4F786FExPDY58kyo/DHDKkFuzgXaxXyZ7EGUipLUPPIbKD6/acNu4wkHdTLC0eeP/
         +hwn4IlumQZz6oxnVOkW+VOsJxgeueyN213f5bCZx47SApnOJAg/kmCrHu/XPdYAVKHR
         Q2JABFOWQD7pVCpz2l32txZbPbD6C8WB8vIljVZMkhzDk8h/t3/3CnTgyooHOzptZVAL
         RcLPhUDMmDQzgSGOFY0QK5gkfNRWxY13eMvvgXWX0i94ZarC7Cp1osZXJKoGqPfK8jua
         iSbTyIuIOof0SA3d7qGL12Erqq5vkl9ndk6AoClwU00ILKvMksTi82h900zQxZru61RP
         n/BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496826; x=1798101626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
        b=Q4fqhd/HQSCU+jPiNOhLssxcUC/lCf+H1tLKxWIDVFYEgQgZrv/H/S7rG/+t+26rdF
         gmD2IWBy225vbCTVfMAaWFKRXWUE1VtEEP4qu/l0gGKyH4graF5n6w5QP75sMSzPFZiU
         V1siCekUGqnL0C5rJGnhzr18tppPGFkJoQtLI+W4SCqzewad1of2FYIgE9r3kzXz+W29
         lp4B2gme3JrX3YXz5IrFvVYwH+xKO71dvFCy5yipHneZyULK9pEYmxUv2HZIqXFLdarS
         t/cUpKg5V1hVbSB8rFYSpQfgO8RY38lNE0fQc/ncoGXfxDiDLggALC2RO81Qm/kNcQyX
         nCtQ==
X-Forwarded-Encrypted: i=1; AL+hErHyXVlOZ204LbT8GAvTUu7Ft3FZAZKkgpXfMZ+nHbUqJpLJUCfjC5ZywneGL9ccIpDJWy9FsTItro1Tt38=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9o9FrqhuWeXHYfZ6ymf+7763RvxWB2jg9t8gnrY1Tpkbm1CwQ
	zRSeAEovjGf5qb84eBGsce8h5VkyV2nB8N4eSmFZ6p0TXspNHSrjmTzI
X-Gm-Gg: AZFdTZccJcvNUDIFSHcaW83PLD4saG9Z5YI5WkEq/2Wfy1KufyuHfei9kRKpMmcDma5
	tXUZtU2kn2Vkm4tcITK9caclah/Z27+yGtRYQbFU+1qYFBP21pe+9DztSOsPNTN1Z8fSCDMEj+5
	XrndOOiN4Ch5QDtl+3+zqHszY2RMTE2Q8NUCK80OVeyf3XLkHVgaHqodbu63R2Gb4krzC+1HAY9
	qTX/1jE9Pdh9t4jPhtzXVwy3yWxoa8/w61B6HXInCtnpKmNn4VjEwfKmFq4AUI61Zoz5qU8QrTb
	460k7qltaEPQ9r6ux7VA30yvlGeArzfLXJ9WURMW2Y5na039I1/3jX8HYSrwwNdG29y1R+orxil
	ObehjR//fbvaLFfWeJU8k+P0pGpwfHkl/4VcPK9uGXWra4jNWxjA1dEKBviF8P4UKz2zudxmxDw
	lVHDyeBtP7qGPHOHenKNShIBDPDg6CtXXw6me3FkP0A9hsj7xEk+U0toq+F6DI3C8r3NNdM9whM
	JvyHuE1iHujGCmWBnS/IeeX91kgAbAZBigmbdLQ3wGAwj4XpL96omIK7+IUkMYdbm3pW0M/S59j
	Dg0X0NzjC6MezGhLiUJH1SURk5e/lOLkdkaCbfOaTNPxEi1WKqGQg1TvRW5HQf2AR11Dwsfp
X-Received: by 2002:a05:600c:3f16:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bd9e0b4054mr17848495e9.7.1797496826057;
        Thu, 17 Dec 2026 00:40:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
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
Subject: [PATCH 0/3] serial: 8250_dw: add the Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 09:40:20 +0100
Message-ID: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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
UARTs that do not implement the CPR register. 8250_dw then can't fix
the port type, so autoconfig() runs and finds a 16550A with a 16 byte
FIFO.

This series adds a compatible for these UARTs and a fixed CPR value in
8250_dw. On the T113-S3, UART0 has a 64 byte FIFO and UART1 to UART5
have 256 bytes: the manual says so, and TFL agrees. The value uses 64,
which fits all of them.

With a fixed type, autoconfig() no longer runs at boot, so these ports
also keep UART_CAP_NOTEMT. This fixes RS485 with a GPIO DE line on
these SoCs. The generic fix is in:
https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com

With the FIFO size known at probe, 8250_dw also sets up DMA for these
UARTs, as their nodes have the dmas property.

Measured and tested on a T113-S3 board only.

Patches 1 and 2 are for the tty tree, patch 3 for the sunxi tree.
Patch 3 needs the binding of patch 1, or dtbs_check warns.

Angelo Compagnucci (3):
  dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
  serial: 8250_dw: add Allwinner D1 CPR value
  riscv: dts: allwinner: d1s-t113: Add UART compatible

 .../bindings/serial/snps-dw-apb-uart.yaml       |  1 +
 .../boot/dts/allwinner/sunxi-d1s-t113.dtsi      | 12 ++++++------
 drivers/tty/serial/8250/8250_dw.c               | 17 +++++++++++++++++
 3 files changed, 24 insertions(+), 6 deletions(-)


base-commit: c9d71c8cb21b7b227b736b28cb318867e0474f79
-- 
2.53.0

