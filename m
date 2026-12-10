Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894631;
	b=yZaOwyXFCvg72rU8tJeX/g9eVXaSxg5vJNH4X9G4Z+jYm9WxPr7qYMGZAGG9dOLTBjmo
	 Nu2doNae54PinoM0pjskwAHDaRb6iHBFEFzO8oFCQW+Fw9lj7PgUQsvoUOtqyBCJxxr50
	 W+QMPzLmi+9BphfrAFk9sNUfQWpv0g4j0d/MprW+YgskdlWNqRdBPzIefJm3D+YL79UUc
	 DuPGOi4jq8guJTiyjkOS+ONxceApfk5I0BCp/NkYLYInH5TtLlXloMHxFYh0Cv3cGEQu7
	 DGJBZOLVNbZObUDqQWMfHanLuoLD+1sdVkaeXztPzya0KA6isJu5NT0x8VSpcDy57eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=yX+PEmpeW8Z7FggFBLg2hACW+4B/CgFfQsWmC+nKo40=;
	b=Pz3IDuN29T1C0xGOODfyHSiwfneNL+T/WtHk0F1lpEbHNjgaRCI1/Z7r1nCTHa//4v+s
	 o3ZprGy5F7v4+XFfoHvGMddc/xQbqpNzcBOIn5kk0ulwOM6N1FVgaBV3hFRGEFO+sLHyY
	 sprs4QpsmHaJ2H+0CYF7I6YPauVuXyNm4O1Ttagz65OJxmBZsXccDBzwpBwDTZ6U+jDvP
	 3bR372PqVhp5Xr7MYydo6oHK1qKmTOGtRrnGkBLzVERAJhOCxVgKfuXStRpdQ/s/LMVlL
	 lwz1GPa5itw92WeWrmZXi/iq728z59ebbgUkbHqTVAHvprmPBI9aabM5E6dGxTeOCbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp8XN7KP;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB29606A325
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 09:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB29606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp8XN7KP
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6df5e315bd1so1747129eaf.2
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 01:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894629; x=1797499429; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yX+PEmpeW8Z7FggFBLg2hACW+4B/CgFfQsWmC+nKo40=;
        b=Wp8XN7KPAy7hJcrQlwbIEKG8A9H+SCqDYvd2QR9PIRsrbv3eSiYUntxtAbAzAdaDfm
         9u2n1YcyB2iUocXEqYbnZaSWYZCuaMUYPsSohFoubKg/2ywOVJxKcBbUNKX5+m0xRL/1
         IrzCkwbfuHyWZXOhHT/Zha83R1CKOz8cOXDFzE4sOksMO6kBXpwB1jFS7jw55JDWMAjb
         t2dcVzv7scTw1WEjQH/j8fFUCBumKQl/1InqiYPcg0hCDbB3lWrvZd/u06Ui0TJUNKGh
         3VDUeCbFDbUbwfLqRLGTDA3ZmaUP/RgdRZafOuRxIMSPJd1iES0laEBOy0JqoJ5Oawh6
         +zgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894629; x=1797499429;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yX+PEmpeW8Z7FggFBLg2hACW+4B/CgFfQsWmC+nKo40=;
        b=kdWALChc6joE6IxB4PqvXp0/+xmOSimQ3/PRPQk12c5l2kO/vKX2AXKAZ/sBqh1thN
         RcienGlb2mZQ6V6nXDbULtpxjlgUb6xuLiNDg7rVcq4pHMCX9+bnG21FJv8nAIKMUadp
         u/Dr//5s89Dii6ZL5BNZw40y64EcpNB6m2U/uP43gqJ9Fi2Ab7XuKEOpRkKjKLRiSDeU
         y/08ri6aEBo/KztoL3J/RRUx/ETRnSqj4elKRxhRtxmGM1voYEJ4CxVI3Tkni4TvEEC/
         6XCM6LmLqZuOdz/w2DIDOeVrvVuPvE/3re5KNG4cyfgP5jcxYIQOAct7NxPv4h42i/BT
         losA==
X-Forwarded-Encrypted: i=1; AL+hErEcxvQfQ6LUW9EkYlDI4mcBdR2hhBSLgHgF9aaRnjxQYFrPgF6MqL0qrgtl0ZI7aUreMs0d/5CTbPsLLDI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8w6u84HF0FZh/LAiLnCWLtdbvgGQN8oZztJ+hq/qUjPYpGeA8f
	NkwclyiT6c7FEsTyijrw2w7jteSmH/jQFrvPDq4LEOOmfBliDzaFjmLH
X-Gm-Gg: AZFdTZd3+a3xHKAcO+0nXegHxgd+hj21omE0FFSZnIt1GKgplHXoeD60cAW4LvakpjG
	ymZ1J3zCd3Jdx+uMgIPi257/M4WM702fyK4ENKiqrkPxZ/dkQdwjtXzAL8r31Xp2IzePuDOzUDT
	hAs/sGDF3aeS17lcuF3Ac7kNLOtu+BmykhQamnowLi0QH/hsVqYQEbC6wGkiDUh01dwd6kz6XTw
	KN8jnkI0ZXWPOY0qKR/4zx6z4kDhmES83pR1rU+My/c6NcIdKKGdAUKiepJdqSYLGnhrrfvPzh5
	zPC3NlFb/aQ4cHg3KI4JpLOkGgCkC29wSbHAWdL6JI93Jf7Mty4HsYxwyhKEgxGsBqU4SUJ7GCf
	usukjqreFSfqiu4b9tQPRqMXLuXPh/0HSLIqh//CBZuKk8mUwvz2sZvwC6pPgQEmvNRl6qNzv8Q
	u7+d9j7xEbO0tdMZQg6foDhaF2xFCSw9SWWMcjA3Ehe+dRZbNZOyWuxf0Fht3ZEYSYLzo7UwERu
	E5PtDMDPLGgiPV0WgjLNUE98toaagDtTuKDjxpBOD4FM4wyJUgr8Gi9Z7ILdnQElS15pL9wCzZz
	zfw4qXVjvY+EWTVCxz59YWNmGi9LDkE9cjyCelEEVBwal7G1VQMLnTE+2/MZ5ZxQ6rOkMGqoAcR
	nnaNbLncUsvTHvY1lLfKmlGJvrwX9rniKTPH7WUk0e3HoqateLUby7KELR6E2yCPcnPyBOokm5p
	Lcw4qnsoXsdLBKi5pj+XksE8Lorx0N6SRKqgAPs7lcJltQoLFlJdwC19IY0HrlEy5WbrIY4XTj+
	cPlSj6x5mJOU6ybTVFNO0wZ
X-Received: by 2002:a05:6820:f012:b0:717:da:ba26 with SMTP id 006d021491bc7-71c29b926a5mr4753837eaf.71.1796894629411;
        Thu, 10 Dec 2026 01:23:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v11 00/11] serial: 8250_dw: share RX trigger setup and
 describe Allwinner UARTs
Date: Thu, 10 Dec 2026 02:22:59 -0700
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43UzY7bIBAA4FeJfC4x/waf+h7VHgAPDt3EyWKSZ
 rXKu3ecaLWWs7UqWbIw8GFmGD6qEXKCsWo3H1WGSxrTccAGYz82Vdi5oQeSOvxQcco1o5yT8ew
 PqZCdZpqcXS4kpngkF0aCcjF0EVTwtMLppwwxXe/2r5dHG+f+hlAmbxqxS2M55vf74hc2jftcR
 vx7GXwoAemEd8DBO/OzP7i034bjoZqWufD/hThCLlJlhaJSC7WExBySK5BAiBsdA/MmiMCWkJx
 DzQokEepEA5SZ2FGnl5CaQ3YFUggp4aUQDryPTzHSXxBKK5CetjYl1gupPQ1LqJlDa8FuEAoWu
 DSdNuo5RmYOqRXIIMQkJqTjnhnpl5CdQ2sxsgiJSIXVrHNg3BJi9EvidC3/jE7/5Gz0MjZ2cZJ
 uj6Of4e2M1VUe9VB5NwLBfhTbDY2Bi850tvMGBOPSNkq5xiqppG4o5pBzb5p7Vd0nlgzQbnaln
 Ma2rvtUtq+QB9hvj7mvT2dfj+FQ79NwvtaPjmlM3WfoX3d1Ke9bbG7wTQa4lmpe6u1mWTjTBeH
 2xHCFZ/MP6RJeEsc87VtFpo2FjipnWjyb3zryOydfS0492acIJR1gwmR0FrNKGweqxdJ7+dyrz
 24Iu+nKeESxfkoAq263v0j1MI7JBAAA
X-Change-ID: 20261022-submit-h616-uart-fifo-v1-c5afcdfe5cb0
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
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

Enable the same interface for Octeon using its fixed 64-byte FIFO depth.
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
setup uses PIO.

The series first prepares setup error propagation and platform callbacks,
then widens and shares the 8250 trigger conversion, enables callback-based
sysfs controls, and adds common DW setup and Allwinner bindings and driver
support. The SoC DTS changes are deferred for a separate submission through
the platform tree.

This series applies to tty-next at 0fc23d8d9db8 with the DesignWare
BUSY-safe divisor fix v5 [2] and the RX trigger callback-lifetime fix
v3 [3].

[2] https://lore.kernel.org/r/20261204-submit-serial-8250-dw-divisor-v1-v5-1-722389dea6aa@gmail.com/
[3] https://lore.kernel.org/r/20261210-submit-serial-8250-rxtrig-lifetime-v1-v3-1-967a51d48f23@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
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
James Hilliard (11):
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
 drivers/tty/serial/8250/8250_dw.c                  | 128 ++++++++++++++++++---
 drivers/tty/serial/8250/8250_dwlib.c               |  93 ++++++++++++++-
 drivers/tty/serial/8250/8250_dwlib.h               |   4 +-
 drivers/tty/serial/8250/8250_lpss.c                |   4 +-
 drivers/tty/serial/8250/8250_mxpcie.c              |   5 +-
 drivers/tty/serial/8250/8250_port.c                |  27 +++--
 include/linux/serial_core.h                        |   2 +-
 9 files changed, 235 insertions(+), 34 deletions(-)
---
base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-h616-uart-fifo-v1-c5afcdfe5cb0
prerequisite-change-id: 20261023-submit-serial-8250-dw-divisor-v1-5f1689ed05a8:v5
prerequisite-patch-id: 17e55383e9d50a46fc5f93a8df2be4a8c7d0d067
prerequisite-change-id: 20261024-submit-serial-8250-rxtrig-lifetime-v1-4fa940207ae5:v3
prerequisite-patch-id: 11d3ff7d8296c899d88f7a9d810399040a2c9374

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

