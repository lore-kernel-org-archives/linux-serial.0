Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237745;
	b=q1uMJJtSBjNBXzEe/wE1JQOKxcqysdimdxAv1pwqHTOMFmfU/UrpBuhYgpQgJKr4U/wJ
	 bh4oRXV8y67c2qvW20x31vn30+fwHzaGfphE+JMeAikjuoFFki5SAaC4pLzRImE+aSNgE
	 Ukm2+5YORVp2bYr1gy5JL8w9c4GYinvCAncoqFZcaJebWVCZlE+VQzIBIYwmr2ZH9QRWB
	 3UswP0R9mCzeGyzKRduELfTHjtBJi28rqGSSyl+IbaYNk+JfUGrpOK2z/ahOFNTfUqg2c
	 WCTuHmu3S5Q6M4Ax9LNO0LcDNY+rngfFLm6tny+LAl2rp7Ittwp9cayqrNHRYLwa4Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=qJHsnQLFqLsMoxV11MoRUUxswOiVDOAep/8x4bcQO7w=;
	b=2H+E+m+vxPmNYULz5xqU03KAmTdbPuKdwfmVVQPbjJvRSynXDundnHz73xFre47OgTNb
	 5eybGOaHIYZPJreA/fKwunOIuUF+jQfyQD2ke1anr4K5foeii1yo67pF1QXxW4MPwMbU3
	 ageGrxXYJkqk/eHylJRNAKeBlImguWAJY/zQK9ckRe6nkjtxBQK1Okj8v/2b+XT/hiFzV
	 iYWxSmI8ZXVSEcfUPa+GTFe99/66xpEpseiz+pcRcoudFp20hHopN5hYNhOXS3c0B/khw
	 U7YdqgW3SVfW3DsdmOO19jX5os43PJBI4az5KLHOFgkACPz2UDYKFYtoIuZrIDV17bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wf9v6Dj3;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB78606A32C
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 08:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB78606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wf9v6Dj3
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71c60b5443fso794947eaf.3
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237744; x=1797842544; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qJHsnQLFqLsMoxV11MoRUUxswOiVDOAep/8x4bcQO7w=;
        b=Wf9v6Dj3lsxzM8A+Pu4b1Yqp3SKdhDAb8tZGUlTeisJr8Yfvh0x/uL3Oxr2rxB3DrU
         KPVB2nCRd09smQxwobLXi7XQX+MBDzjBks9DaQ9QYqxSJn4Dz7vgqQo2YRYF2j877o50
         TKvPZalcUxoUA1EDij3Pi7TNb37lQ5tB239vJwbLRu3lAkmpFN5VKXdz6nnkUW1akiNc
         ttQZj7L6cnc4VRfnwnXxlD4i/BgJoiNEdFyjfIgrUSM57zWmni3HPRbqxU1GuwjgbM/U
         y3M5LEuKm0asKCuXm7rJPfjr1xBZT0XVfptO1IxbCmlxJckJoK8uJ5yvEKlD0I5C/Wq5
         8c4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237744; x=1797842544;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qJHsnQLFqLsMoxV11MoRUUxswOiVDOAep/8x4bcQO7w=;
        b=JyEsAtieQSN/JEJ4z2TyqjsYYzF1fg2Pn4obYfeqnlqrVljzKyJIX7gS802ir+ewed
         Tpmp3r6yzcZ75zvvGsB6ioby7wMX8oWZKeRRIu4l2nmai90Hq+tblaRBMxAYCPOi6R+p
         we722JhNw4/4kityuPWT9vgfnODf+QGy9E5nJGBvpYWGMnTRO416Vui4bCUQvf0lnJHW
         68JTftVqVaFNIDVVHP9Fph3La8DF21vLeJ1IeGh9JN1a8Rhexg4KrsNUoYsifsyENB2C
         oTrrksSrqVxLB5vhTUfSKZKc9SL5+6nYP8QCK1DPiOiFALSOUr66j9z1NXmtEroAckSn
         PkMQ==
X-Forwarded-Encrypted: i=1; AL+hErHKnIVxqd++lSRdmZibf2NnkIIsYnQZns/e/7cHAYqn9Q2ni6INtdaTpafg7hhRt5UaSN17p8mLGy9ZRqQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oDOXJcynK2jdW8vGg+6PTATE/GdWbvkAUSfP+uCh6zIVkrBiv
	UDAPkmaugaYQJo/aPk8iQJFSZP5uBea1rgOAZd5vdLLuUOLLSHbx9grO
X-Gm-Gg: AZFdTZcCQ+HVdV3KidUyG+G7vTuqlBCl47eLfDza4AeyEo2Bux3S1cIwYDV4/PhYiKZ
	DDxI8fgIzmZh+0g0ygjbDjZZg+lRDn8uG5sSPYhA/dyaeAwSLDCZem87UDYC7OiaIS/0pGwtBNC
	RQct2q9Vdo6JrYJWYAXigwajANYxwjqb2+LbUoxcRWEJbsDpwzpAko9qYXeAEeXWQ5Bn/au6Xte
	zzeUgOtJnLIRORg+0qRhwn6DUkgltZA8UUNc14XnsVe0Vtg+T9Lbx6qKW/eeLd9c0YiQPxiUThV
	URKEWQoOyLv7JnkBPsmf2MGQU6V38V57aayz2LLzVe9+LfVS1K/LFIHKqThiBCp3V2lhVA24D2p
	p5n2hoF5De40S8mNVbCOHEfUBSzgmn1W1vi+poPigNbP35SoR/M2aJq1X5IgQdYFdUH77yvQQKd
	7pukCrovTZNZ6xdw1UQcYsfYyZiSvzQ8xm+d64sNEjoIgcbpK4w4GTeJ07eK+N2B+m8ug8bQ4j+
	CoXk6tZG0KEQr9L8lGeSsuceGQb8ZoriFA7iQA3nFhGrIGUV3xSFnibm/kOSOfdWfGut2KyNFvj
	D7RggLs8meQ30vB4ettNguvpX9AJMYwlGVe4tq7zz0cYwWeH5VN06X6YQbEtaCpJbRxPmeqQzSi
	fmOVsVO+P2rppru+b/usNz7NrSjYwT9Bu1fvi1VyWmBOH+IcS8BY1wu9uX2HF+dTuAIPDPFIatp
	8uuMXbhEL6IjxH/4CMMSm/0UQaxKGpniToOplxMX74xZ7oFSEenLQdwsyGXwnitQEEX/MHTcZzq
	aZH
X-Received: by 2002:a05:6820:151a:b0:71c:4c8c:eef8 with SMTP id 006d021491bc7-71c621f5f50mr6146840eaf.5.1797237744160;
        Mon, 14 Dec 2026 00:42:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v13 00/12] serial: 8250_dw: share RX trigger setup and
 describe Allwinner UARTs
Date: Mon, 14 Dec 2026 01:42:15 -0700
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43U227jIBAA0F+J/LzE3I39tP+x6gOXwWGbWzHJp
 qr67zs0qmo5XWslSxYxHMIwM2/NBDnB1AybtybDNU3pdMQBEz82jd/Z4wgkBfyh4ZRrRjkn08U
 dUiE7zTS52FxITPFErox4ZaMPEZR3tMHl5wwx3T7sX0/3Ma79Db5Ur87Ypamc8uvH5ldW531uI
 /69DT6UgLTCWeDgrPk5Hmzab/3p0NRtrvx/IY6QjVT1QlGphVpCYg7JFUggxI2OnjnjhWdLSM6
 hbgWSCAXRAWUmBmr1ElJzqF+BFEJKOCmEBefiQ4z0F4TSCqTr0erFOiG1o34JdXNoLdgdQr4HL
 k3QRj3GyMwhtQIZhJjECwncMSPdEurn0FqMeoREpKLXLFgwdgkx+iVxunb/jNb/ZPvoZOz6bzK
 JzZKb4+wVqmZ3BBG8cEJ1jwFnfE6xNarmt7NRBau8oDTOqfd7QWZ4uWDNl3uVNs5OQPA7isMGs
 zna0GlnhA9aR2WMNiYKB4F30su+c6HXXVcr+WNhyQDDZlfKeRradkxl+wz5CPvtKY/t+eLayR/
 afTpebu39Q53TjhnG511byusWhxt8kyPcSjNvQMNmWc61bdk9MVxhxfwhIWHrOuV6bhWZNj0Eq
 qwZsGK+deR3Tr6VnEayTxFKOkDFZLQ95hrtLKgBG8LT51ldtke/q43sHsX24QJE8/7+F7488mB
 fBQAA
X-Change-ID: 20261022-submit-h616-uart-fifo-v1-c5afcdfe5cb0
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

DesignWare UART receive thresholds are one byte, one quarter full, one
half full and two bytes below full. Describe this mapping in dwlib so
CPR-described DW and LPSS ports use their actual FIFO depth when reporting
or setting rx_trig_bytes. Widen the 8250 threshold tables, setter byte
counts and sysfs parser to 16 bits to support larger DW FIFOs, including
the 2 KiB configuration.

Enable the same interface for Octeon, defaulting to its 64-byte FIFO
when firmware omits the depth. If the supplied depth cannot be used
for the trigger table, register the UART without the optional controls.
Expose rx_trig_bytes for ports supplying both trigger callbacks, including
port types without a static trigger table. Retain Octeon's special register
accessors, optional-register probe bypass and existing DMA selection.

Reuse the same trigger setup for the Allwinner integrations. H616 has
fixed 256-byte FIFOs without a readable FIFO-depth register. A523, A527
and T527 have different depths across their UARTs and report each port's
depth in the FIFO Clock Control register. Select the fixed platform-data
depth when provided, otherwise read FCC, and validate the depth before
building the threshold table.

Dedicated compatibles select the Allwinner configuration without probing
overlapping optional DesignWare registers. Keep PORT_16550A, configure
automatic flow control, preserve BUSY-safe integer divisor programming
and keep the UART clock gate enabled during termios changes. The sunxi
setup uses PIO. Where the driver has to drain TX with interrupts
disabled to clear BUSY, retain the 16-byte transmit batch while using
the full FIFO depth for receive triggers.

The first patch fixes RX trigger selection for the two-entry Airoha
HSUART table before the series widens the sysfs input range. The rest
of the series prepares setup error propagation and platform callbacks,
shares the 8250 trigger conversion, enables callback-based sysfs controls
and adds common DW setup and Allwinner bindings and driver support. The
SoC DTS changes are deferred for a separate submission through the
platform tree.

This series applies to tty-next at c1bfad76b83c with the DesignWare
BUSY-safe divisor fix v5 [2] and the RX trigger callback-lifetime fix
v3 [3].

[2] https://lore.kernel.org/r/20261204-submit-serial-8250-dw-divisor-v1-v5-1-722389dea6aa@gmail.com/
[3] https://lore.kernel.org/r/20261210-submit-serial-8250-rxtrig-lifetime-v1-v3-1-967a51d48f23@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v13:
- Stop at the first unused RX trigger entry so requests for 4 bytes
  or more on Airoha HSUART select the 4-byte trigger.
- Serialize DW RX trigger reads with port reconfiguration. Reject reads
  and writes if the port type is unknown or the FIFO is unavailable.
- Keep the 16550A transmit batch and drain budget on Allwinner UARTs
  that require the BUSY workaround.
- Keep registering Octeon ports if the firmware FIFO size cannot be
  represented in the RX trigger table.
- Rebase on tty-next at c1bfad76b83c.
- Link to v12: https://patch.msgid.link/20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com

Changes in v12:
- Reject DW RX trigger writes after the serial core has released the port,
  before taking a runtime PM reference or touching the FIFO control register.
- Link to v11: https://patch.msgid.link/20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com

Changes in v11:
- Rebase on tty-next with v3 of the RX trigger callback-lifetime fix.
- Bound Moxa RX trigger writes by the physical 128-byte FIFO as well as
  the configured FIFO size.
- Enable runtime PM before publishing the DW port and hold it active
  through registration so the first sysfs write can program the trigger.
- Explain why the Allwinner UART setup keeps using PIO.
- Link to v10: https://patch.msgid.link/20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com

Changes in v10:
- Rebase on current tty-next and the rebased BUSY-safe divisor fix.
- Kryštof Černý tested the CPR-derived thresholds on RK3328 with v8 [0].
  Arun Iyengar tested v6 patches 1–7 on H616 [1].
- Link to v9: https://patch.msgid.link/20261109-submit-h616-uart-fifo-v1-v9-0-3f03961dae8a@gmail.com

[0] https://lore.kernel.org/r/873c22a2-fd3f-4927-a06f-16a73c30de86@gmail.com/
[1] https://lore.kernel.org/r/179534023971.231108.3039673113639895699@gmail.com/

Changes in v9:
- Keep the conditional setup call and place its error check outside the
  conditional in the preparatory patch, following Andy's review.
- Use FIELD_MODIFY() to update the RX trigger field, converting the FCR
  encoding back to its field value first.
- Collect Andy's Reviewed-by for setup error propagation.
- Link to v8: https://patch.msgid.link/20261105-submit-h616-uart-fifo-v1-v8-0-14024d2b184b@gmail.com

Changes in v8:
- Defer the H616 and A523 DTS changes for separate submission through the
  platform tree, following Krzysztof's review.
- Separate the dw8250_setup_port() return-type conversion and caller error
  handling into a preparatory patch before the platform setup refactor,
  following Andy's review.
- Place the RX trigger table first in the hardware-configuration members
  of dw8250_port_data, following Andy's review.
- Group and comment the fixed-depth/FCC selection, and use the conditional
  operator for Octeon's default FIFO depth, following Andy's review.
- Carry Andy's Reviewed-by for the H616 driver configuration.
- Link to v7: https://patch.msgid.link/20261103-submit-h616-uart-fifo-v1-v7-0-c9e248d685c1@gmail.com

Changes in v7:
- Rebase onto tty-next at 6628e7d4c6b2 (7.4-rc1), keeping the latest
  posted DW divisor v4 and RX trigger lifetime prerequisites.
- Keep the shared conversion internal to 8250_base now that both callers
  are linked there.
- Move callback-based sysfs exposure ahead of the common DW trigger setup.
- Expose rx_trig_bytes when a port supplies both trigger callbacks, even
  when its port type has no static threshold table.
- Initialize Octeon's FIFO-relative thresholds from its fixed depth while
  preserving register access and DMA selection.
- Widen the 8250 RX trigger tables, setter callback and sysfs parser to
  16-bit byte counts for the larger FIFO depths supported by DesignWare.
- Move FIFO-relative threshold construction and the trigger callbacks
  into dwlib, and use them for CPR-described DW and LPSS ports as well
  as the Allwinner integrations, following Andy's review.
- Share FIFO-depth validation and propagate setup failures through the
  DW and LPSS probe paths before registering a port.
- Keep the existing integer loop in the extracted conversion helper,
  following Andy's review.
- Use explicit fixed-depth and FCC-discovery branches in sunxi setup,
  following Andy's review.
- Clarify that FIFO-relative RX triggers are shared DesignWare behavior;
  describe Allwinner FIFO discovery and register-layout details separately.
- Link to v6: https://patch.msgid.link/20261102-submit-h616-uart-fifo-v1-v6-0-25afcb346b0c@gmail.com

Changes in v6:
- Export the shared RX trigger conversion in the SERIAL_8250 namespace
  and explain how driver callbacks avoid new legacy port types.
- Lead the H616 trigger description with the FIFO-relative mapping
  and include array_size.h explicitly.
- Name the trigger divisors and full-FIFO margin, reusing them for
  FCC depth validation. Explain that the upper bound follows the
  current byte-sized 8250 interface and can be widened with it.
- Describe the fixed-depth platform-data field independently of sunxi.
- Carry Ilpo's setup/helper review tags and Krzysztof's A523 binding ack.
- Link to v5: https://patch.msgid.link/20261029-submit-h616-uart-fifo-v1-v5-0-53b433aebbf8@gmail.com

Changes in v5:
- Reject FIFO depths that cannot produce positive, byte-sized RX trigger
  thresholds, report the invalid size and propagate setup errors to probe.
- Add the A523 UART compatible and use it for the shared CPUX UART nodes,
  including those inherited by the A527 and T527 boards.
- Read the FIFO depth from FCC when sunxi platform data has no fixed
  depth, preserving the fixed H616 configuration and FCC clock controls.
- Explain why the per-port trigger table is derived from the FIFO depth;
  use the same sunxi helper for the FCC-discovered A523-family ports.
- Move the shared RX trigger conversion helper into 8250_port.c and
  export it, following Ilpo's review; retain Andy's review tags.
- Use FIELD_PREP() and an intermediate trigger value when building the
  sunxi table, following Ilpo's review.
- Select the DMA setup helper directly for the 64-bit-only Octeon
  platform and match the single-line comment style, following Andy's review.
- Carry Krzysztof's Acked-by for the unchanged H616 binding addition.
- Link to v4: https://patch.msgid.link/20261027-submit-h616-uart-fifo-v1-v4-0-d37e018fd0a6@gmail.com

Changes in v4:
- Introduce common Allwinner setup helpers with the fixed FIFO depth
  supplied by compatible-specific platform data.
- Rebase onto tty-next at 6b4b543fa187 and the posted DW divisor v4 fix,
  installing the BUSY-safe setter after platform setup.
- Use an early return for FIFO-less DMA setup, following Andy's review.
- Default to generic setup when platform data has no setup callback.
- Select Octeon's optional-register discovery with IS_ENABLED() in its
  setup helper, preserving the existing 32-bit and 64-bit behavior.
- Extract the shared 8250 bytes-to-FCR conversion, including the
  unsupported-table check, into a preparatory patch and use it for
  H616, following Andy's review.
- Set the fixed 256-byte FIFO depth in H616 platform data and omit
  fifo-size from its binding and DTS, following Krzysztof's review.
- Precompute the Allwinner RX thresholds during setup and retain the
  sunxi FIFO-depth helper for filling the table. Use named FCR encodings
  in the helper, following Jiri's review.
- Share threshold-table initialization and callback assignment through
  a sunxi RX trigger setup helper.
- Group and comment the H616 trigger and RS485 setup.
- Link to v3: https://patch.msgid.link/20261024-submit-h616-uart-fifo-v1-v3-0-286fc1b8c3c1@gmail.com

Changes in v3:
- Introduce a platform-data setup callback in a preparatory patch,
  replacing skip_autocfg and preserving the existing Octeon setup.
- Describe each H616 UART's FIFO capacity with the standard fifo-size DT
  property and use the value already read by uart_read_port_properties().
- Derive the Allwinner RX trigger thresholds from the FIFO depth.
- Use an unsigned trigger index and conditional runtime PM guard,
  preserving error propagation when the device cannot resume.
- Rebase onto tty-next, replacing the earlier DMA prerequisites with the
  posted RX trigger callback-lifetime fix.
- Separate DMA enablement into follow-up work, retaining PIO operation
  for the H616 FIFO configuration.
- Link to v2: https://lore.kernel.org/r/20261023-submit-h616-uart-fifo-v1-v2-0-af0593504635@gmail.com

Changes in v2:
- Keep PORT_16550A and set the FIFO size, transmit load and capabilities
  during setup, following Andy's review.
- Select H616 setup through the matched platform-data pointer and remove
  the type and DMA burst-size platform-data members.
- Use get_rxtrig/set_rxtrig for the 1/64/128/254-byte receive thresholds,
  with port locking and runtime PM around register updates. Keep the
  standard half-full FCR default, selecting 128 bytes on H616.
- Advertise UART_CAP_AFE so CRTSCTS enables hardware automatic flow control.
- Rebase onto next-20261023 and declare the posted sun6i pause/lifetime
  fixes and their prerequisites for DMA enablement.
- Link to v1: https://lore.kernel.org/r/20261023-submit-h616-uart-fifo-v1-v1-0-e4a3bae2eba8@gmail.com

To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-serial@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
James Hilliard (12):
      serial: 8250: stop at the first unused RX trigger entry
      serial: 8250_dw: allow port setup to report errors
      serial: 8250_dw: select port setup through platform data
      serial: 8250: widen RX trigger byte counts to 16 bits
      serial: 8250: share the RX trigger conversion helper
      serial: 8250: expose RX trigger controls for custom callbacks
      serial: 8250_dw: derive RX trigger thresholds from the FIFO depth
      dt-bindings: serial: snps-dw-apb-uart: add Allwinner H616
      serial: 8250_dw: configure the Allwinner H616 UART
      dt-bindings: serial: snps-dw-apb-uart: add Allwinner A523
      serial: 8250_dw: discover Allwinner A523 FIFO depths through FCC
      serial: 8250_dw: configure RX trigger thresholds for Octeon

 .../bindings/serial/snps-dw-apb-uart.yaml          |   2 +
 drivers/tty/serial/8250/8250.h                     |   4 +-
 drivers/tty/serial/8250/8250_dw.c                  | 149 ++++++++++++++++++---
 drivers/tty/serial/8250/8250_dwlib.c               | 115 +++++++++++++++-
 drivers/tty/serial/8250/8250_dwlib.h               |   4 +-
 drivers/tty/serial/8250/8250_lpss.c                |   4 +-
 drivers/tty/serial/8250/8250_mxpcie.c              |   5 +-
 drivers/tty/serial/8250/8250_port.c                |  27 ++--
 include/linux/serial_core.h                        |   2 +-
 9 files changed, 277 insertions(+), 35 deletions(-)
---
base-commit: c1bfad76b83cd66f588688f3bed274c497bd9677
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-h616-uart-fifo-v1-c5afcdfe5cb0
prerequisite-change-id: 20261023-submit-serial-8250-dw-divisor-v1-5f1689ed05a8:v5
prerequisite-patch-id: 17e55383e9d50a46fc5f93a8df2be4a8c7d0d067
prerequisite-change-id: 20261024-submit-serial-8250-rxtrig-lifetime-v1-4fa940207ae5:v3
prerequisite-patch-id: 11d3ff7d8296c899d88f7a9d810399040a2c9374

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

