Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531714;
	b=kO/GW7fhzt8jGwzu6TF7SiqD6V+rNzV3Y5vgf18WZEITyF1AyOtlc/qpUlkhx3E7l+I/
	 pkWX/pMeUgBPrMqUEPPLA6y8NN4TT4cdpRfUBAbQK+cu7Y6DfOs3wsFX4AP/TxBZkMBv6
	 mFLo5QJVg/Wj44s/wz7ZVuOPuijbuB26ZH41hPnXlzABS0cZRWlI/XkvckYCxDdzhzFtK
	 OSVOvfJeu8p7irxcWjcpj75e/JTf/AcOvLZMW2SJnL2GDkfV8zPoCmYCDOLQGz6CKgVQH
	 L5OcynEPXWAtsimW4+7HmNpcM0q3cnb45O1IgrfprY/T0t5na4qFXPdXQ7zp5TIc42w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=4pTDWh3E1Smi3xj6o0cJU3Y0CF++nW/jcV+acF8Dv6Q=;
	b=2WnTagM0K9hS8BMUaUq+9/oYBsnpjDyJrFkvQ80ISU8uJrwN0FTahHLv3SuMzFEOiZUV
	 DetCDwlp2OKnC1ujf7b+JfkdfTnopgWKU6/PO2tOubnhgk/WMrhAESpFVZx9I4OPUcNe+
	 l17XhO4uPyPlbMCsLD8MEBsX4/iNcj5O52D4DJfaGaPJLurKS82VAOVX18NSvGbL+CO+i
	 Qsgbx8zxixY1OAAmCCKpPWpRETS799TH/hggRVNXrXDzJw4s9AvcxCm6eEaZR2JK9Kme1
	 lN7nrGz5wr3y5gfGzO60oPqYF8psqdXbkYwBlI5YDeMgv6l7Kjz2cqQdAW1RGWe/KOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEkrxu9p;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECCC606A323
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECCC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEkrxu9p
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4d113bb814eso826742fac.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531712; x=1798136512; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4pTDWh3E1Smi3xj6o0cJU3Y0CF++nW/jcV+acF8Dv6Q=;
        b=nEkrxu9pMYtHKbjhQPKHtHzzRQW4ee6BOYYUqVgt96wANvz0npcWv5aoX8+QlL+00f
         i2eEyUigLTvCIrY9IxDbCVcrf1dSWvA57asoQaZOl02ur+XW93UptY5foj3Hkf8D6AVh
         2Xx6ac2snp/C8DM1l5EH79mgmOV6g6vdDZqkkQLRjrR/eNets1XQaE0yFjkmNck0JIhy
         hbTZWjXp6J8ALgcB5NYfptJFzpKV85qJzLj2NDBxMFwbqFscb6YMizVgbly16+qqazon
         3mf3FFrYzmgODmZwBjeGDw+pUzUaV5RJDFgFXXRYSbwlDrmSJ/NA6NuZZxsMkWn45ZOR
         N+Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531712; x=1798136512;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4pTDWh3E1Smi3xj6o0cJU3Y0CF++nW/jcV+acF8Dv6Q=;
        b=2MP+mdXB5HMedEKCkxUa7R+WseQQvWhMV08PoEtElPH5W8seh7JiEs36AALX8/LTWA
         sMmdb1I9oAUlf6qsEZ1Q5mEzAQ4kg6xxT9IBBdnAu9NpOJ/FC4m7J4rUOpF7k/w0LjFP
         bLbOfTLdJ6c15O3szgYhr2Ha2jOre9frAoEu7hCB1p7R5zYlEPMcnqTyTRN+BzjxxcQ4
         Y+w3loQOJUJXeJhOLP6MQIzQVYgrZMKxXQHLU3Hq+DQ0j2mdk5EOliwC/vnseczjlbcF
         1UYi0Hj82VKrIv7HqGV2L9uynKtK3MqFrXBNRY8Z+/1glEtbWgtPOhW4e3puCxbVS7tv
         fbmA==
X-Gm-Message-State: AB4q+uFVPRlA5MtK3NfApJhaYTX/pnsnCHVZ96z2bTO1kjJq3qUsGhsU
	D60GR8agvGi/oL5o52Y07ifj395LochlRd7AM4RvD08G5kcwLP8WNKyO
X-Gm-Gg: AZFdTZd7SHdmSzzhF6QTHf0ghl5YKJMvYqFjSn2us14LsOP7T7Tz3b/LUMR/Hr6pDQ6
	3U6BQxYATiqXaN4gjWorm3/RuKxjVz1+n8il7Og5umbdEoAekKQ10XVQPgNidpY38MRU7+NIZuQ
	26EXxitAXI2H1jnv7CdusZmm6xvIWqPiIL52FZKRzqRKYwJqyqteJR/BGUznKwjQQga3c9X1+iD
	wgA/yGZfGFWGVWmjtTezrNDjIL4iYZJdtT7io+vD9ug7qvTbTQAuoEYBkBlr5Jv/3nRPpdvjzjf
	R/ZF/CjcDWwk2nk+j3ToPvniG97QIN3i0OvO5USW0qmiJV6dFKluw0B2OkJHLxzI1UNWrhGmgZz
	uZTdDH+VKm/cV9ar4ZVhZzkkiwJp8k+4xeIYAAYzW4PnzruoLZzflkpO2JP+FkJkfncSxgXH+JT
	PqUOrd1mRk7HvTNKlXjldvLxN35WMbAuKtEOlmu8XsAYI4WjaCac3DesoEe8bHIjjuxVC/rmoC7
	U1EJkgdrr2Ou5tMgzXg4Ok/u+khcA2ipjoc7NAkLGAm/CpszSsunuI+qJXam1y6oa/bEyQ+BVsp
	lraB+56JTVCfWEzelVbvYuDRGpLgrp5gmw2OjTzdU23YSlYZxB6CCEZkf1p2LWebhodPP9vQGZ3
	5LNCkIIkpJ7/pKkMRynB98TfKMj/cU4o8DjQSkf9Ys1mxbgHalrF5PgFP/Z1iLl/0Tql+0US58c
	O4FJ5P2rg85f4aWkXmmWmHlRBTuAzHarMVjZdNVydMf3J4WuLCncXIebwy3wJLIeiKIyXWptnFZ
	GHa
X-Received: by 2002:a05:6871:70c:b0:4b6:e043:589a with SMTP id 586e51a60fabf-50b4c829ff1mr2604725fac.1.1797531712385;
        Thu, 17 Dec 2026 10:21:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b00782f0sm8250627fac.0.2026.12.17.10.21.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:21:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v3 0/4] serial: 8250: finish DMA and RS-485 shutdown fixes
Date: Thu, 17 Dec 2026 11:21:40 -0700
Message-Id: <20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WPS26EMBBEr4K8jjE2YQisco8oC3/apjP8Yhs0o
 xF3j4FZZBUpUkutUle/Uj1IAI8QSJs9iIcVA05jEuVLRnQnRwcUTdJEFOLCBX+lYVEDRrq/yZ6
 +iaqgFm8Q6Mppc5G1LmtlGwskEWYPxy0BPj5Pnd6/QMcd+XR4+F5SbDxtRMkANHqANutinEPLm
 MOYX8GP0OeTd2xeFAt6YD2Oy42dh93DnAd37ViM9zzJLG2aqBFHR/b0DkOc/P2ouvIj7Nmq+rN
 VmoKWyuhGGisqyd/dILHP9TQc3FX8gyUSy6iS18pYI2zzm7Vt2w+cNPWskAEAAA==
X-Change-ID: 20261214-submit-serial-8250-fixes-v1-96a7c37bf9fe
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Tony Lindgren <tony@atomide.com>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Raul E Rangel <rrangel@chromium.org>
X-Mailer: b4 0.17-dev

The remaining patches address shutdown races in 8250 DMA and software
RS-485. A DMA completion must not restart a closing port or deliver
data from a terminated receive buffer. RS-485 must retain transmit
direction until DMA and the UART have stopped, reject unsafe live mode
changes, and release the transmit runtime-PM reference on close.
A termios change must also wait for an unpaused DMA cancellation before
programming the DesignWare divisor.

Eleven patches from v2 are now in tty-testing. This revision groups
the four remaining DMA and RS-485 shutdown fixes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Rebase onto tty-testing and resend only the four outstanding DMA
  and RS-485 patches.
- Flush receive DMA before releasing it on shutdown and clear the
  running flag before a late callback can consume terminated data.
- Wait for an unpaused TX DMA cancellation before applying termios
  changes so a DesignWare divisor update is not silently skipped.
- Keep the existing console GPIO behavior where sleeping writes
  cannot be fenced against atomic console output.
- Link to v2: https://patch.msgid.link/20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com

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

DMA shutdown (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-dma-shutdown-v1-v2-1-ebc7ee4852f1@gmail.com/

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-shutdown-v1-v1-1-3d3ce383c614@gmail.com

TX runtime PM (v4)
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
James Hilliard (4):
      serial: 8250: prevent DMA callbacks from restarting a closing port
      serial: 8250: keep RS-485 direction through TX DMA completion and flush
      serial: 8250: serialize live RS-485 changes with transmission
      serial: 8250: release the transmit PM reference on shutdown

 drivers/tty/serial/8250/8250.h      |  85 +++++++++++-
 drivers/tty/serial/8250/8250_core.c |   9 +-
 drivers/tty/serial/8250/8250_dma.c  |  88 +++++++++---
 drivers/tty/serial/8250/8250_dw.c   |   5 +
 drivers/tty/serial/8250/8250_mtk.c  |   3 +-
 drivers/tty/serial/8250/8250_omap.c | 107 +++++++++------
 drivers/tty/serial/8250/8250_port.c | 257 ++++++++++++++++++++++++++++++------
 drivers/tty/serial/serial_core.c    |  90 ++++++++++---
 include/linux/serial_8250.h         |   1 +
 include/linux/serial_core.h         |   4 +
 10 files changed, 523 insertions(+), 126 deletions(-)
---
base-commit: f10f7fa12987c3a386076e23c3b85a1ded49de40
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
change-id: 20261214-submit-serial-8250-fixes-v1-96a7c37bf9fe

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

