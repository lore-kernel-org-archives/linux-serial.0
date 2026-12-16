Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388010;
	b=jIx8XHJZZEZRuIbaq3bs5EItitCUrZ4HCtTDCeHRXVOrDD6tc5niOdw21VGbFkUOWXdJ
	 3k0DayYjuWy3rzdq/s7RDcJ381GIYh+FITxpC+kY3c42D4KgDLKsMvYDfZr4N6JFeD1Bv
	 F0Al3UumUvmYtVoowZsKsE/YsBUoN/pEL37tXRqUbltQo9ooqujK02C9/aS4K3NmIQZTg
	 4E/D3BisoXb6UbSo4P3x1U/YgDumBq/gGvA7mZWzfkESKd3vs6krSVPUmAlGDEgzYyjtg
	 dn2OQtzMD37gqS0VZv18UwsI8160zpsNNVKxr4bE/9bH0z4R41K4p/ggmk8HYu8UvXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=DJrm1nvlBMXdmVNKxZhcLq1xi/lP8OH12zNmoWGI0os=;
	b=HxdiqBt6ZhUjPgxJAYiAGcstle5rrBOzIY/53m54yup7LHwqCA8/l2ZXRn45v4a8ChKc
	 2p4CzLFsTxi9mgkUcxxLRYyQvo3OBQszGsYEpWapo8oZiJ0x5eXRlA2CWG1BXXrRmYmZB
	 9Seb7qNuTgRPYoPYaYHgmZl4x8pFhuZVEAYDPl5WfcEqwXOSMTyO6FUmNRRZrhTAY7kmY
	 JFt5WO08pCKuIJRs3aJbHD54SFEm846u0dMPs3B2C17Gd7ocqdTkanp4OvMm7VcD9czYq
	 rVq0+GEudeabHBU5gEFFHa67bl0r3BYAqBjF7bu2n79CExy8Sdc/W9Rj5PErZGJtYsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMdSSN64;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D3A606A31F
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMdSSN64
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-864b9111becso830301a34.3
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388008; x=1797992808; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DJrm1nvlBMXdmVNKxZhcLq1xi/lP8OH12zNmoWGI0os=;
        b=iMdSSN643WLGa1w32leX5fInH2hYrlWiKcx9gZqoRp3NRLDWZsyk3ZPvvH3gIsBhJk
         Ad4yHUZfV8gCV4WDhxgAvHtPJuZvBr4j7Dx+c4QiBOg8+6Z5eG713IJHgWjpHDYUDAWV
         HB0KpsXIOsxpP4Pg046c+H0oh5gyQkiojnsMWbO+pQnhb87L91AuN6NKa6ShFKXwDzVb
         EfDqYoy1Jeb4mPS5Yee0hNoKhqEWGWYYdQbUKRzzHVMrjBt4OR5rdC8GtBXSOA4yeH36
         yMLrB3quDcefa7scVrzS0Bx4pnPppcSfFAGPtWt/ITbNor/x/kuhrjhu9JvemD48cZGR
         QWew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388008; x=1797992808;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DJrm1nvlBMXdmVNKxZhcLq1xi/lP8OH12zNmoWGI0os=;
        b=KJyxX1fxvqqRlZbar1SGpmDF0sljqHaoX7Xkd4YxgDLE5U073wl3WdFh1BPpur4P1J
         hmFsFQnDwTua+YlmKIhNel9AMV7QHBEHRypN0l2azGo2yMfXHsQnoAy3lNsW8/V5eygt
         czlKWWylL3XuVS3WuO18klYLs5givVBGw4IpUO+77wnNOkmKF0/HAtOcje9zQBn2VNtL
         VC19Z3BAFtp0QxUmz45PF61d/v2b9RYoKJQrtB1sdApgOrTHPyzMF20L9SBiEY748gPt
         5kpPzmKE2LjmmM+PGbp90unKpnz4/mJilqHQzGlFsmowlQlA53Qz+D7ZtRpX4a3fgbhb
         pJ6w==
X-Gm-Message-State: AB4q+uEImgT/AO3XWv+Asq29l6vIFSmjhWDblifhvAbxxDZD5VUZA0CO
	xYEZPxTnTL/proTgoU6kHtmc15D8rWQgIWQq7YOpwJzN4dXtSIWeKr8U
X-Gm-Gg: AZFdTZfo15iVuNwI5tsE6Lt5HZdAoKrLCs9id7aRJAhA9KT2L8YkJR73+xXtTkahLca
	0CjlSfF1MDMqli772+l8GYBHG18lDZoDal545oVVm8/HogBs8KXHKIXEc3bVuNLLT7GixOxXx+R
	w7dy9a/W7WeN7qJSTJBMnUsj8vXvlBbdDgRZ5xmor9cQ1W/LGbK58+plmmd1iRySj9PZUoZKqKe
	1kIH13qUHVEdFJ4HbWYPyTH763wADLYSS0mGHk0jSfLYBlzP0h8wjSuD3OSuf+1v8IuESjUQkwm
	o7rJtlkxFEElep3DcCxs5nm9DLTq4oHkFEvHw1oTaJWEx3xjt4f/CMDfw8wfJEDPsQtVB4Q6Ccq
	r6VvnR8NZ1ytm761k2nRMCy3ZgVsu0GvhWgzj+FG2fgz7PGhZU2OR+z+L4DlYb42D//uS33MnIG
	SnUpM9FvSa4TIdh6qREwgV3i1BmXm12PSf6sBJgHoo89pxXnOK7FMN6h6Qdz08s2jucUo41zqKC
	RZSK/1MW2Arw69u37w69tkqndebCJUUbsfBLJ2EzTNHalZbyJ99uf32QY3VXmU3i/DgkYijKsZJ
	kOv4XQyPKiKPBIZMsr2vOT/jj/j8J93MQpronK4v2vuZxcUuclrIkU5cCCmlGX3+JxU6WIAm9ed
	oWVm5AEcRstJmR2b0xt/4/4I3oo9S9pOdPCRGmyE+1+CL3joPkBsjeN0YO2bqdcFbRT8/0oV77T
	eso/9UMpMsa/yKmt04azY32/xJmm+EBFiZpiMrOPWg06VDYvjS+bIEO7EMoBJ4s1s87uR0xP7gz
	KsgJca3atTJs/39GV1Z2ofYiQ==
X-Received: by 2002:a05:6830:a216:10b0:866:1c15:a467 with SMTP id 46e09a7af769-8661c15a63cmr581915a34.16.1797388008408;
        Tue, 15 Dec 2026 18:26:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA
 handling
Date: Tue, 15 Dec 2026 19:26:37 -0700
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/31Py26DMBD8FeRzjbETksKp/1HlYMxitgFD7AURR
 fx7DORcaaXVaF6aFwvgEQIrkxfzMGPAwUWgvhJmWu0scKwjZipTF6nkmYep6pH4ZtMd/1Z5xht
 cIPBZ8uKir+Z0rZqiARYTRg87FwN+bweO9j8wtEV+FB4eU6ylQ8YqHYCTByiTlmgMpRAWKb2Dd
 9Clg7dinCoRTC86dNMiDmLTCOvB3ltB9EwjTOLnDhZiW3WLgQb/3HfOcm/6TMr/nRQv46eqNoW
 uG5Vr+WN7jV1qhp7d1nV9A3ZoMl9BAQAA
X-Change-ID: 20261214-submit-serial-8250-fixes-v1-96a7c37bf9fe
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jisheng Zhang <jszhang@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, stable@vger.kernel.org, 
 Leo Yu-Chi Liang <leo.liang@sifive.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ferry Toth <ftoth@exalondelft.nl>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 John Keeping <jkeeping@inmusicbrands.com>
X-Mailer: b4 0.17-dev

This series combines eight previously posted 8250 submissions and
applies directly to tty-next.

Patches 1-5 prevent a reused port from calling the previous driver's
divisor or RX trigger handlers and fix baud rate changes on busy
DesignWare UARTs.

Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
account for dropped input and fall back to PIO if DMA setup fails.

Patches 9-10 program the Renesas RZ/N1 UART with the length of the
current DMA block, including when the transmit buffer wraps.

Patch 11 accounts for completed transfers and stops DMA callbacks
from restarting a closing port. Patch 12 lets serial core shut down
OMAP ports on removal so shutdown cannot race the first open.

Patches 13-15 keep software RS-485 direction changes in sync with
the transmitter across timer expiry, DMA flushes and live changes
to the port configuration.

Patch 16 blocks late TX starts during shutdown, honors the RS-485
post-send delay and releases the transmit runtime PM reference.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Keep DesignWare UARTs in loopback through divisor programming and
  LCR restore. Pause DMA across the bank switch and avoid clearing
  the FIFOs when the UART is idle.
- Use the TXEN workaround for the final TX interrupt after DMA
  completion, cancellation or a delayed start.
- Check both THRE and TEMT before live RS-485 changes. Update GPIOs
  under the port lock when possible and reject changes that would
  need sleeping GPIO writes on a console.
- Cap the shutdown drain at one second and avoid repeating the
  serial core drain on suspend. Preserve the post-send delay.
- Link to v1: https://patch.msgid.link/20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com

Changes since the separate submissions:
- Clear stale divisor callbacks on removal and direct replacement.
- Pick up Leo's Tested-by for the DesignWare divisor fix. Try DLAB
  first on fractional ports, retry the full update on BUSY and
  preserve the console's interrupt mask.
- Split RX trigger cleanup on removal from replacement on registration.
- Keep a full aligned RZ/N1 buffer in one DMA block and synchronize
  the buffer and arm the UART before submitting the descriptor.
- Account for completed TX DMA blocks during shutdown on both generic
  8250 and OMAP so resume does not retransmit them. Preserve RX data
  from completed transfers and paused timeout flushes, and serialize
  the final OMAP RX flush with its callback. Let an in-flight MediaTek
  RX callback finish copying data without submitting another transfer.
- Separate OMAP removal, RS-485 timer expiry, DMA flushes and live
  configuration changes from the TX runtime PM fix.
- Mask THRI and clear pending DMA retries when blocking TX at shutdown.
  Honor the RS-485 post-send delay even when shutdown precedes the
  final TX interrupt. Keep the original deadline if already armed.
- Consume the RS-485 start timer before synchronous TX and ignore
  stale callbacks when either timer has been rearmed.

Previous submissions and their revision histories:

1. DesignWare fractional divisor (v5)
https://lore.kernel.org/r/20261204-submit-serial-8250-dw-divisor-v1-v5-1-722389dea6aa@gmail.com/

Changes in v5:
- Rebase on current tty-next for resubmission.
- Add Andy's Reviewed-by.
- Link to v4: https://patch.msgid.link/20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com

Changes in v4:
- Leave fractional-divisor calculator selection in dwlib, removing the
  platform driver's DLF capability check and getter assignment.
- Preserve dwlib's existing getter callback through a static wrapper
  around the shared calculator, as requested by Andy.
- Link to v3: https://patch.msgid.link/20261026-submit-serial-8250-dw-divisor-v1-v3-1-7dbd194e1f38@gmail.com

Changes in v3:
- Move the fractional-divisor support check into the shared DLF setter,
  allowing the BUSY-safe platform setter to call it directly, as requested
  by Ilpo.
- Rebase onto current tty-next.
- Link to v2: https://lore.kernel.org/r/20261024-submit-serial-8250-dw-divisor-v1-v2-1-032ca5338359@gmail.com

Changes in v2:
- Share the fractional-divisor calculation and DLF write through exported
  dwlib helpers, and use them in the platform driver as requested by Andy.
- Select the fractional calculator only when DLF is implemented, preserving
  the existing core calculation for integer-only ports.
- Link to v1: https://lore.kernel.org/r/20261023-submit-serial-8250-dw-divisor-v1-v1-1-f452d4bb1b1f@gmail.com

Previously included in the DMA cancellation series v4:
https://lore.kernel.org/r/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com

Changes in DMA cancellation v4:
- Keep DesignWare's BUSY-safe divisor setter after fractional-divisor
  discovery, writing DLF and DLL/DLH only after confirming DLAB.
- Link to v3: https://patch.msgid.link/20261023-submit-serial-8250-dma-cancel-v1-v3-0-d78f9e4c4932@gmail.com

2-3. RX trigger callbacks (v3)
https://lore.kernel.org/r/20261210-submit-serial-8250-rxtrig-lifetime-v1-v3-1-967a51d48f23@gmail.com/

Changes in v3:
- Rebase on tty-next after c7f84eab214a, keeping its GPIO cleanup
  before clearing the RX trigger callbacks.
- Link to v2: https://patch.msgid.link/20261204-submit-serial-8250-rxtrig-lifetime-v1-v2-1-86264f63cefa@gmail.com

Changes in v2:
- Rebase on current tty-next for resubmission.
- Explain why access through sysfs does not require an open port.
- Link to v1: https://patch.msgid.link/20261024-submit-serial-8250-rxtrig-lifetime-v1-v1-1-731b78d5003d@gmail.com

4. Intel MID receive timeout (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-mid-rx-lock-v1-v2-1-7c773895f58d@gmail.com/

Previously included in the DMA cancellation series v4:
https://lore.kernel.org/r/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261024-submit-serial-8250-mid-rx-lock-v1-v1-1-2b9afdf869d7@gmail.com

5. RX DMA accounting (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-dma-rx-accounting-v1-v2-1-f84eb4abbb2d@gmail.com/

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-rx-accounting-v1-v1-1-c11795914ab4@gmail.com

6. DMA channel configuration (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-dma-config-errors-v1-v2-1-fbfbd59a41bc@gmail.com/

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-config-errors-v1-v1-1-c067587d1ef2@gmail.com

7-8. TX DMA length and flow control (v5)
https://lore.kernel.org/r/20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com/

Changes in v5:
- Point patch 2’s Fixes tag at the change that first submitted both FIFO
  segments in one TX DMA descriptor.
- Link to v4: https://patch.msgid.link/20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com

Changes in v4:
- Keep the reviewed length-ordering fix as patch 1.
- Limit peripheral-controlled TX to one contiguous block per handshake.
- Link to v3: https://patch.msgid.link/20261204-submit-serial-8250-dma-tx-length-v1-v3-1-7a6250992bd6@gmail.com

Changes in v3:
- Rebase on current tty-next for resubmission.
- Add Miquel's Reviewed-by.
- Link to v2: https://patch.msgid.link/20261023-submit-serial-8250-dma-tx-length-v1-v2-1-c3106ef4d2df@gmail.com

Changes in v2:
- Correct the Fixes tag to the kfifo conversion, as pointed out by
  Miquel Raynal.
- Add Cc: stable@vger.kernel.org.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-dma-tx-length-v1-v1-1-18cecc89a099@gmail.com

9. DMA shutdown (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-dma-shutdown-v1-v2-1-ebc7ee4852f1@gmail.com/

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-shutdown-v1-v1-1-3d3ce383c614@gmail.com

10. TX runtime PM (v4)
https://lore.kernel.org/r/20261213-submit-serial-8250-tx-pm-shutdown-v1-v4-1-5047034d69be@gmail.com/

Changes in v4:
- Restore the RS-485 idle direction after masking IRQs and releasing DMA,
  before the final FIFO reset.
- Stop late TX interrupts and DMA callbacks from refilling the transmitter.
- Link to v3: https://patch.msgid.link/20261210-submit-serial-8250-tx-pm-shutdown-v1-v3-1-4b7771301ee2@gmail.com

Changes in v3:
- Drain software RS-485 timers before generic or OMAP shutdown.
- Serialize the final TX PM put with CTS changes and allow TX on reopen.
- Link to v2: https://patch.msgid.link/20261204-submit-serial-8250-tx-pm-shutdown-v1-v2-1-f32936284ef7@gmail.com

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-tx-pm-shutdown-v1-v1-1-0e894afa3bb8@gmail.com

---
James Hilliard (16):
      serial: 8250: clear divisor callbacks when removing a port
      serial: 8250: replace both divisor callbacks on registration
      serial: 8250_dw: preserve BUSY-safe fractional divisor programming
      serial: 8250: clear RX trigger callbacks when removing a port
      serial: 8250: replace both RX trigger callbacks on registration
      serial: 8250_mid: lock RX DMA timeout flushing
      serial: 8250: account for partial receive DMA delivery to TTY
      serial: 8250: check DMA channel configuration errors
      serial: 8250: calculate TX length before preparing DMA flow control
      serial: 8250: limit peripheral-controlled TX DMA to one block
      serial: 8250: prevent DMA callbacks from restarting a closing port
      serial: 8250_omap: let serial core shut down the port on removal
      serial: 8250: ignore stale RS-485 timer expiries
      serial: 8250: keep RS-485 direction through TX DMA completion and flush
      serial: 8250: serialize live RS-485 changes with transmission
      serial: 8250: release the transmit PM reference on shutdown

 drivers/tty/serial/8250/8250.h       |  89 +++++++++---
 drivers/tty/serial/8250/8250_core.c  |  26 ++--
 drivers/tty/serial/8250/8250_dma.c   | 117 +++++++++++----
 drivers/tty/serial/8250/8250_dw.c    | 137 +++++++++++-------
 drivers/tty/serial/8250/8250_dwlib.c |  13 +-
 drivers/tty/serial/8250/8250_dwlib.h |   1 +
 drivers/tty/serial/8250/8250_mid.c   |   6 +-
 drivers/tty/serial/8250/8250_mtk.c   |   3 +-
 drivers/tty/serial/8250/8250_omap.c  | 112 +++++++++------
 drivers/tty/serial/8250/8250_port.c  | 268 +++++++++++++++++++++++++++--------
 drivers/tty/serial/serial_core.c     |  84 ++++++++---
 include/linux/serial_8250.h          |   1 +
 include/linux/serial_core.h          |   4 +
 13 files changed, 635 insertions(+), 226 deletions(-)
---
base-commit: 64a2533d276e3799993c5591b1e657fb6b48c1f2
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261214-submit-serial-8250-fixes-v1-96a7c37bf9fe

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

