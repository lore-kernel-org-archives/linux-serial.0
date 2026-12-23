Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996732;
	b=cukrek0HZz8x1uTl33m8Ay5jBBjS9fYisqt7E885eqX/R4mPSgafCDi1AHGCpUDl2Ver
	 16AM/A3RjYwHhuMcpvTCZ25TrwiADDjtLPnqqILXZsmEtV0LLqemSiy5TkGr/TjiV0frO
	 zASisdYzsyYfEDoi8MtNjvKJ0E95bhjyGGriOMvOVtWIbMGs+mjNKqR9rUybrJpnwvmHw
	 cqWR/5oNXqbOxMm+wKPJaUZo2GWqshN899ald5emImHiTS45Q7khbVMNQvt5Cx4dC8dFd
	 AaDMNqdAmLdEB3G/00E/h/pDvXT/2ii1a72YZeyv8B/O1HCe3wdmI+CTCMN0717o81w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=p2Xs67PJnOKYDmCzXMTZu8uJBhF/sQijvxfk6x+5sss=;
	b=veyhlizFJrZl2slKK6uD2Ck1H4SEXHr6a6zmIYJy1zxgAS7NWlBa6cXiux5/aCBvEnNY
	 EK/WaAZ/pdvn1tpMXUCMEVZPgVA3F/CdSeC86SctWKsVPFvAfYiFIMfRM/wh3uHtg3v53
	 9OHhWVpJljwiF6dZjqpFwHMg978dPO02hj2dz0HIDVSQRcgHLdg+bSzn1iBWBe8hor2cl
	 LLJsgEqXAQ1wqoYoT2Wvf5fmBmkPT4Kp3vfe8f0PxmR1WxrZN7c2Vu64mi4p/dzsjLyZr
	 EeJSJV+jLFoKTVcAhk4zQMJB4ike9YwrH2IotVenSucw06WRIeXSDUkXw7N0bEhvXTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmFfoa+K;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CDB606A681
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81CDB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmFfoa+K
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8665dbe1d36so927062a34.1
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996730; x=1798601530; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p2Xs67PJnOKYDmCzXMTZu8uJBhF/sQijvxfk6x+5sss=;
        b=OmFfoa+Kvz4oc5RSJjNmWUqfd6rpmCJnGWTaFIZGFY5seCZEmCMIam95/z4BZQZ62h
         bYMRyQuIRJ9niOJZQugwUViEn6zJpbdankNwvfoBjJRPQsWa39RjENB4k1OnmupFNIGL
         8Y/kZR4T0DXwHPHVMiwG6kIPTRmDkT7mb8oseMniLpryi6Hh4G2nED49xIb0fBAwsBGR
         S1ECGgMRntTkBzCswyZjaQl3fbhOnzr0xoYmEE7ZnXiZe6rM6UZTQlfbuSkB/MS851cs
         eo1sBMfTkZilGt0zcBExVBBuYzSGgnSW0XaC08ZllRkMe1CKRqNQOtCYPMg9sRJTtZ/P
         noWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996730; x=1798601530;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p2Xs67PJnOKYDmCzXMTZu8uJBhF/sQijvxfk6x+5sss=;
        b=iKIBrYrYYDJ5cDlX2dY3IFwuQ0Rxk1llqpP8LorGvwDElfYTfu5OzWnnNPJDTeOSbW
         BNq5qEaAgz5U76CF4OsdVcVH/KbtWZ8IveZEePb0UnDG7lvGeub/HflQFI0CGD9IKK+u
         e0upgB7cPZFWXDjXuRe0noN+LfjthOjq3yQIcdimENhwRuhIODeuf37eaofGSHAPMeyV
         rHxbeVQBIdwlR7mnA0myucEsm6eLYdve6ZIsiA0TLBV1WWlx+Ic18ACth33RSLztKZ5E
         F8eHYnR2RTXT+I0OFapwLJoERii5dFyyYz/B8YkQ+xkBvc2+bumdkkFCWds6QgO/uEgY
         GTiQ==
X-Gm-Message-State: AB4q+uFXmqQcgxV6+vvLmNtlYZxurBuH4y9EYLbRLBxOWiBDc95BesSl
	fiKPTZ4FC++wLm5HlUlkDct7UBF1lICfoQHIIAxVdXrwBC/+MszWibzX6ak8SKKZK3wjEw==
X-Gm-Gg: AZFdTZf3Q/woLz1ltNMqcijEzJbRly7XBexbxY97MK2oTCqFmLDUPJ+nzUEzUFUZwwJ
	whA/rXaSwS8FTDTj0uZX4ZzM9bPA4iJwGkr1itv1MoJyz33oJ34S57UKCVFng+HaXoC0UVnMYA0
	unMCizRcTlaAyeaxTnrTjMr6HDnThGbznS/M5eXa24TH8SU5kx7hizIsseFXwJbg5nlBwzyTeO+
	WjnXlhqouX5O9eG84mdAn1lfceeaefJg6uXBlG+/SROc9Ngn3k+Aba7AWhcpgkMAiLhMu+aZg26
	Puo0PUyFInU61E/JHg/rx/JstnAsA9qBzonx3kMEKqCtPJ7glDvMLXFRMK/t/8yrQt7p59matRQ
	1lsbChnM48PE8TQpNYBSkXqv9XjTJUnOZsxYW0U7GK3o1quv5sPoLZDj1l7mQuuwLiemRyDhTd7
	9bhZIDLBw5lTMe453tlq+yJ0mMYZvtr7Q3GuoTp2y33ZGmwZRjZM9iNSFXp6xosd0IM5kxxebX8
	j0VlyXJCfft20YFEGdsRZ9dqW2mbdnI8Br1UZDHFx0EVtr6tgsMlmKnvrgdzSJDFD63gmUeic5r
	btu27rLV+k882TgXXZzKqayd8/EBrYHvaJDyG0sPVwewUT9OXFkHMNIpQXBSryofJEyLJWcjc2I
	gOe8fj/Zf8ILTJFIABO7F/UdWNOspTxYFFWVl8AGKt3udqa80t3VOz6tmlX7PnpYp0wCqZh9iKG
	8VMepDYcSD3e6SQlneSIUKoS4yJB1ENANQxm8noiUpfgsQg05UhnxL/ylHZgilGwXm8bGsFSo0E
	s4=
X-Received: by 2002:a05:6830:4390:b0:866:5cc3:3ba3 with SMTP id 46e09a7af769-86683ee3e5cmr3157435a34.1.1797996729954;
        Tue, 22 Dec 2026 19:32:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v19 00/26] serial: 8250: serialize DMA cancellation and
 RS-485 shutdown
Date: Tue, 22 Dec 2026 20:31:42 -0700
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XTzY6bMBAA4FeJOJfg8R92Tn2PqgfbjAndhKRAo
 qxW++4dJ1VrwcUbESQD/jz2zHxUM04DztVh91FNeB/m4TLSAOy3XRWObuyxHjp6UHHGNTAO9Xz
 z52Gp0zx3qg1XrO7Org5uDHiq71B7zkw0Eo0NUBFznTAOj+caP36+xmT8wrAkN33h3Yy1n0g4p
 kfL8t7Qvx7xsfwFJvx9o9iWl/KasEyIh91xWa7zoWn6Ydm/4TTiaX+Z+uZ6880czs1pGG+P5vU
 ifdP0E/Zvx+Tvabj7t06K7DjMy2V6fx7GHZ4rlW+bLlZjRO6NjVww8b0/u+G0D5fzE7/zHOQFI
 CeQGYNOAQpjYQ2KHBQFoCCwa020KIO0gq9B+VVQpi23ynYIRtB9DaoclAWgItCi4lYby023iVB
 /FdQE6ii0Vhai0noNtjnYFoBtitAoRwfknfRyDZoctAWgIVDETmnvhOLYrUH7HySxALQpQlA2O
 Ed5kWYNAstFU1LZLOVZc952nbfKbyoRICdLdg2pW7TQErvgtOg2iYGsXehXQvJn8QhJRxm4Ump
 DipwsqW9IHeONaiNNaTFsChyyluGspCAh9YzXVI0YDLPtJt+gcrKkJCF1jbHO8U4GDTJsyKxtO
 CWzgEx9A8FGH502QW033uakKiFT53DptRbAVDTbjZucLKrL1DuMR82DiFRMMSc/Pz//APbIpN3
 eBgAA
X-Change-ID: 20261021-submit-serial-8250-dma-cancel-v1-b208f84e89c1
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 linux-rpi-kernel@lists.infradead.org, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, linux-samsung-soc@vger.kernel.org, 
 Al Cooper <alcooperx@gmail.com>, Thierry Reding <thierry.reding@gmail.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Kunihiko Hayashi <hayashi.kunihiko@socionext.com>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Kumaravel Thiagarajan <kumaravel.thiagarajan@microchip.com>, 
 linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

A flush can let a writer overwrite data that the UART is still
transmitting by DMA. A late DMA callback can restart a closing port,
and an RS-485 transmitter can release the bus before the last byte
has left the UART.

This revision supersedes v18 and applies directly to tty-next.

Patches 1-6 stop DMA callbacks from restarting a closing port, keep
RS-485 direction until the UART drains, defer 8250_of clock updates,
exclude console setup during port replacement or startup, release
the TX runtime PM reference on close and share TX DMA submission
with OMAP.

Patches 7-14 serialize CTS changes with the port lock across Atmel,
MAX310x, ZS and SB1250, propagate blocking-open carrier errors,
separate explicit 8250 RX stops from temporary masking and fix OMAP
RX DMA handling across runtime suspend and shutdown.

Patches 15-18 restart pending output when the port becomes ready,
bound OMAP automatic CTS transfers by free FIFO space, support
retrying line changes after TX stops and drain canceled TX DMA
before reusing its buffer.

Patches 19-22 retire canceled RX DMA before reusing the receive
buffer across generic 8250, OMAP and DesignWare, and centralize RX
DMA submission and callback entry in 8250_base.

Patches 23-26 compact retained MediaTek TX FIFO bytes on startup,
hand off fixed resource claims and serialize slot ownership,
propagate port suspend errors across bus and platform drivers and
defer DMA cleanup when a channel fails to stop.

DMA providers still need to stop hardware access and drain their
own pending work. The classic DesignWare synchronization series
[0], DW AXI stop and pause series [1], and Tegra pause capability fix [2]
are tracked separately.

As elsewhere in serial core, patches 7-10 and 15 can notify writers
with the port lock held. For I-Force over serport, the input-side
commit 4a3ba07716bd ("Input: serport - defer write wakeups to a worker")
[3] is needed to prevent a synchronous write back into the locked UART.

[0] https://lore.kernel.org/r/20261121-submit-dw-dma-synchronize-v1-v12-0-f51eb635209d@gmail.com/
[1] https://lore.kernel.org/r/20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com/
[2] https://lore.kernel.org/r/20261109-submit-tegra186-dma-pause-caps-v1-v2-1-accf568bf0cc@gmail.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git/commit/?id=4a3ba07716bdedf0c0e1b9058b88d0bfac036637

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v19:
- Split the series into 26 focused patches strictly scoped to the TTY
  subsystem, omitting the MediaTek APDMA provider change, the dependent
  live UART RX ring handoff and live RS-485 GPIO reconfiguration.
- Narrow the unlocked CTS serialization patches (7-10) to verified
  callers (Atmel, MAX310x, DECstation ZS, SB1250), bound Atmel PIO
  work, serialize SB1250 console/line updates without scheduler-locked
  wakeups and drop the modem PM reference before sleeping in TIOCMIWAIT.
- Defer 8250_of clock updates to freezable work and refresh uartclk
  before resume replays the divisor.
- Exclude automatic console setup during slot replacement,
  TIOCSSERIAL/TIOCSERCONFIG reconfiguration, active TTY use, deferred
  DMA cleanup, port suspend (console_suspending) and UART_PM_STATE_OFF.
  Serialize register_console() calls, refuse powering down an active
  console in uart_change_pm() under console_list_lock() without
  inverting console_lock(), reject PORT_UNKNOWN/UPF_DEAD in
  console_store(), uart_retry_console(), uart_line_info() and
  uart_poll_init(), track tty_port.console and PM checks from
  uart_console_registered(), shut down an idle tty safely across sysfs
  detach and close, keep console_tty_busy active across sysfs detach
  while open, unwind failed console setup (including rejected DMA
  termios) and move console_retry onto struct uart_port.
- Separate explicit 8250 RX stops from temporary half-duplex, throttle
  and overrun-backoff masking (including in 8250_bcm2835aux and
  8250_mxpcie), drain overrun backoff on shutdown, hold runtime PM
  across TIOCSRS485 and fence suspended register access (including in
  tx_empty, get_mctrl, break_ctl, rs485_config and overrun backoff
  work) and PREEMPT_RT level IRQs on OMAP with late reset recovery and
  carrier error propagation.
- Share TX DMA submission and completion with OMAP, bound OMAP
  automatic CTS transfers by free FIFO space and keep TX DMA ownership
  under port.lock with spare-FIFO flush handoff, reversible-pause
  checks, THRI masking in __stop_tx(), serial8250_tx_dma_defer() and
  serial8250_tx_dma_restart(), full uart_set_info() rollback on failed
  line changes and DesignWare deferred divisor/LCR/dlab_stuck recovery
  (including PIO/unopened/paused-TX paths, pinned runtime PM and
  disable_delayed_work_sync() before unregister) preserving
  termios_pending across paused divisor replay.
- Retire canceled RX DMA before buffer reuse across generic 8250, OMAP
  (preserving K3 prefixes when idle and guarding custom rx_dma without
  flush_rx_dma) and DesignWare, track inline RX queries per task on
  PREEMPT_RT, centralize RX submission and callbacks in 8250_base,
  sample CREAD at MediaTek submission and compact retained MediaTek TX
  FIFO bytes on startup using public kfifo helpers.
- Reject failed UPF_FIXED_TYPE resource claims before publishing the
  tty, hand off Loongson MMIO claims, serialize slot ownership and
  nr_uarts expansion, scrub all owner-specific slot fields (including
  I/O hooks, MMIO/FIFO geometry, runtime/RX/TX state, flags,
  capabilities and quirks) on failed registration or ISA fallback,
  reject dev == NULL reuse without an ISA fallback device, propagate
  suspend errors with reverse rollback across PCI, Exar, PCI1xxxx, PNP,
  PCMCIA and platform drivers (including 8250_platform) and defer DMA
  cleanup with per-open XArray callback IDs and region reservation when
  a channel fails to stop.
- Link to v18: https://patch.msgid.link/20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com

Changes in v18:
- Fold the four outstanding fixes from 8250 fixes v3 into this series
  and rebase directly onto tty-testing.
- Report the live APDMA receive count and keep the descriptor
  active on an empty interrupt.
- Separate the MediaTek RX ring from generic DMA. Use PIO for input
  modes requiring per-byte status. Mask receive interrupts on a failed
  rearm and retry without blocking TX. Deliver the unread ring bytes
  at the switch to PIO, even before the DMA interrupt, and respect
  an explicit receiver stop.
- Skip GPIO rollback after a rejected RS-485 disable request when no
  GPIO was changed, including when the driver modifies request flags.
- Reference the serport fix in input/next instead of listing the
  posted patch as a prerequisite.
- Handle JSM TX and modem changes under one port lock.
- Preserve the OMAP autosuspend deadline on retry and correct the
  shutdown fix's commit references.
- Restart driver-owned output when CTS rises even if the core FIFO
  is empty. Clear stale flow-control characters on final close.
- Preserve write room across flush by switching to a spare FIFO.
  Return only the submitted TX ranges to CPU ownership. Handle failed
  submissions and retry cancellation without relying on a callback.
- Serialize FIFO resets with RX DMA, stop RZ/N1 DMA requests on flush
  and defer DesignWare register restoration until recovery completes.
- Retry RX recovery from freezable delayed work with bounded backoff.
  Keep half-duplex TX idle during recovery, collect stable RX data on
  suspend and discard it on hangup. Check for stale OMAP completions
  and keep RX masked until failed OMAP flushes retire.
- Guard termios changes before updating the clock or CTS. Retry busy
  DesignWare register restores even if the port stays idle. Preserve
  the previous baud rate for validation when replaying line settings.
- Report RS-485 GPIO errors and retry failed writes. Apply idle RTS
  polarity from the new settings and keep the shifter delay on suspend.
- Drain callbacks on shutdown, keep failed channels powered and block
  reconfiguration and suspend until deferred cleanup completes.
  Track retry deadlines per port and wait for cleanup on removal.
  Refuse replacement while DMA owns the port and hang up an active
  tty if DMA shutdown aborts suspend.
- Replay the latest line settings after unpaused TX DMA retires.
  Track applied RS-485 pin levels across disable and re-enable. Keep
  TX stopped after a GPIO error until both pins have been reconciled.
- Cover the TX restart window before runtime PM publishes active state.
  Clear stale priority characters on failed startup and restore output
  on a successful in-place restart.
- Skip busy UART slots and exclude reconfiguration during replacement.
  Drain IRQ handlers even when shutdown cannot stop DMA.
- Keep temporary RX masking separate from stopping the receiver.
  Restore OMAP receive interrupts after a flush and handle empty
  timeout interrupts when falling back to PIO.
- Link to v17: https://patch.msgid.link/20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com
- Link to 8250 fixes v3: https://patch.msgid.link/20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com

DMA cancellation revision history:

Changes in v17:
- Keep full contiguous Atmel DMA and PDC TX spans on non-coherent
  systems while synchronizing only the bytes to transmit.
- Rebase on tty-next with the combined 8250 fixes v2 and serport v2.
  Share the TX completion callback and extend the existing flush worker
  to reserve FIFO storage on all DMA ports. Synchronize the occupied
  ranges after preparing the descriptor and before submitting it.
- Collect stable RX data under the port lock before shutdown and ignore
  callbacks for terminated transfers. Keep DesignWare divisor changes
  out of RX recovery while the channel still owns the FIFO.
- Queue RX retirement on system_long_wq for sleepable retries.
- Move DMA callback entry into 8250_base. Disconnect callbacks and
  defer cleanup of channels that fail to stop instead of retrying
  under the serial locks.
- Link to v16: https://patch.msgid.link/20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com

Changes in v16:
- Batch Atmel PIO receive and release the port lock for SysRq. Allow two
  TX writes on non-FIFO ports when TXRDY permits; limit DMA and PDC TX
  spans only on mappings that require cache synchronization.
- Retry OMAP runtime suspend after port-lock contention even when the
  autosuspend delay is zero. Drain the retry work before removing the port.
- Restart a queued XON/XOFF at startup or when a CTS stop is lifted,
  even if ordinary output remains software-stopped.
- Document what a permanently stuck DMA channel can block during teardown.
- Rebase on tty-next. Drop the MA35D1 TX locking change: the upstream
  interrupt handler now holds the port lock across transmit_chars().
- Link to v15: https://patch.msgid.link/20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com

Changes in v15:
- Use irq_work for DECstation console TX restarts, let interrupts run
  during the SB1250 drain, and narrow Atmel's IRQ-off sections. Keep
  Atmel PDC RX interrupts masked when half-duplex TX has stopped RX.
- Serialize OMAP RX with the port lock alone. Defer runtime suspend
  before touching the UART if the lock is busy.
- Gate CTS and runtime-PM TX restarts on FIFO ownership and port
  readiness. Report no write room after port detachment.
- Wake writers once per flushed transfer, after restoring OMAP
  registers. Keep the RS485 console path independent of DMA state.
- Link to v14: https://patch.msgid.link/20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com

Changes in v14:
- Rebase the TX reservation checks onto the split runtime-PM start path.
  Keep high-priority flow-control characters on the upstream PM path.
- Drop the independent BUSY-safe divisor fix from the prerequisites.
- Refresh the references to the DesignWare DMA provider series.
- Link to v13: https://patch.msgid.link/20261113-submit-serial-8250-dma-cancel-v1-v13-0-b857f2617ece@gmail.com

Changes in v13:
- Extract the locked RX flush retry step and tie the timeout diagnostic
  directly to the failed attempt, following Andy's review.
- Share the initial and repeated DMA termination calls in a do/while loop,
  retaining each channel's successful retirement and the retry timing.
- Group the serial-core transmit declarations after the write-wakeup helper
  and add the requested spacing before the DZ port-lock guard.
- Reference the posted DW AXI termination and pause fixes v5.
- Link to v12: https://patch.msgid.link/20261111-submit-serial-8250-dma-cancel-v1-v12-0-9e3456bc2555@gmail.com

Changes in v12:
- Move the OMAP EFR2 clear after IRQ draining so DMA handlers and the PIO
  timeout workaround cannot restore timeout behavior during shutdown.
- Collect Raul's Reviewed-by for RX DMA retirement.
- Link to v11: https://patch.msgid.link/20261109-submit-serial-8250-dma-cancel-v1-v11-0-6364edca63d6@gmail.com

Changes in v11:
- Bound ambiguous RX pause retries to one second, then stop and drain the
  old transfer before permitting new RX DMA, following Raul's proposal.
  Report the discarded payload without disabling DMA until reopen.
- Retry failed synchronous RX termination with exponential backoff, keeping
  FIFO and buffer ownership reserved and allowing shutdown to take over.
- Handle explicitly unsupported pause immediately and reference the latest
  posted provider synchronization, stop/pause and capability fixes.
- Keep the SB1250 modem-change condition on one line and use __set_bit()
  for the SCCNXP wakeup bitmap, following Andy's review.
- Collect Raul's Reviewed-by for retaining DMA resources on termination
  failure.
- Link to v10: https://patch.msgid.link/20261108-submit-serial-8250-dma-cancel-v1-v10-0-e6227ddb95b1@gmail.com

Changes in v10:
- Rebase onto tty-next at 6628e7d4c6b2, retaining the latest posted versions
  of the prerequisites.
- Warn once per stalled RX flush without a shared rate limit, so concurrent
  stalls on different ports and later stalls on the same port are reported.
- Remove OMAP shutdown notifications for the unused generic RX pause worker.
- Use consistent TX cancellation predicates and the shared RX-running helper,
  simplify condition formatting, and describe OMAP locking with Context:.
- Spell retry intervals as explicit multiples of the time-unit constants.
- Use the public bitmap header for SCCNXP wakeup iteration and leave the
  unrelated event-handler iterator type unchanged.
- Share and document the low-water write-wakeup check used by serial-core
  readiness and generic 8250/OMAP TX DMA completion.
- Explain why ambiguous pause failures retain the transfer instead of using
  timeout-triggered PIO recovery, distinguishing data preservation from
  termination safety and documenting the possible indefinite RX stall.
- Track final-termination progress reporting separately for each teardown,
  reporting ongoing failures at five-second intervals without a shared
  rate limiter. Keep the initial failure and recovery reports
  unconditional.
- Collect Raul's Reviewed-by tags for the first six patches.
- Link to v9: https://patch.msgid.link/20261102-submit-serial-8250-dma-cancel-v1-v9-0-9159caade148@gmail.com

Changes in v9:
- Back off pending RX pause retries from 1 ms to one second, wake the worker
  on completion and shutdown, and report prolonged stalls once per flush
  through a rate-limited warning. Reset the delay for each new flush.
- Lock ST ASC startup's transmit servicing and RX interrupt enable after
  requesting the IRQ, covering write wakeups from an empty FIFO as well.
- Wake logical-FIFO drain waiters after a flush even while TX storage is
  reserved or the port is not ready, keeping line-discipline write-ready
  callbacks deferred until writes are allowed.
- Use plain port locking where interrupt context or an enclosing IRQ-saving
  lock already supplies the required exclusion, retaining IRQ-saving locks
  in workers, tasklets and mixed-context callers.
- Separate OMAP RX completion/flush locking and shutdown IRQ draining into
  two preparatory fixes, with their own rationale and Fixes tags.
- Place the new delay header before the existing include block.
- Back off failed final DMA termination retries from 1 ms to a one-second
  cap. Report the initial failure, rate-limit ongoing failures with elapsed
  time and current RX/TX errors, and report successful recovery.
- Link to v8: https://patch.msgid.link/20261029-submit-serial-8250-dma-cancel-v1-v8-0-3fd56ba352ed@gmail.com

Changes in v8:
- Retain RX transfers after ambiguous pause failures and retry in the worker
  until pause succeeds or completion is reported, preserving delayed data
  while masking RX interrupts and allowing shutdown to take over.
- Retain both DMA channels and their storage during final shutdown until
  synchronous termination succeeds, retrying failures outside the port lock.
- Update the serport write-wakeup prerequisite to the posted v2.
- Cover DZ transmit servicing, DECstation ZS TX/modem handling and
  JSM Classic modem notifications with the port lock.
- Defer ZS console-triggered TX restart to a worker, preserving the
  port-before-SCC lock order and draining work during teardown.
- Release Lantiq's private hardware lock before write-wakeup callbacks.
- Assert the port-lock contract in uart_write_wakeup().
- Retain the tx_running guard in generic and OMAP TX callbacks.
- Publish OMAP's shutdown gate before the final RX flush, serialize
  RX completion and runtime-suspend flushes with port and RX DMA locks,
  and drain its UART interrupt before releasing DMA state.
- Link to v7: https://patch.msgid.link/20261027-submit-serial-8250-dma-cancel-v1-v7-0-985a023ba4b4@gmail.com

Changes in v7:
- Rebase onto tty-next at 6b4b543fa187.
- Use v4 of the DesignWare BUSY-safe fractional-divisor prerequisite.
- Use an unsigned long bitmap and for_each_set_bit() for SCCNXP
  deferred write wakeups, with unsigned port indices.
- Narrow SB1250 modem-status locking to shared-state updates and
  avoid taking the port lock for RX-only interrupts. Keep TX FIFO
  consumption and interrupt masking serialized with writers.
- Link to v6: https://lore.kernel.org/r/20261024-submit-serial-8250-dma-cancel-v1-v6-0-6f366591f566@gmail.com

Changes in v6:
- Use v2 of the DesignWare BUSY-safe fractional-divisor prerequisite.
- Serialize CLPS711x TX servicing and interrupt-enable state with the
  port lock. Use non-waiting IRQ disable in stop_tx(), skip queued TX
  interrupts after stopping, and drain the handler outside the lock
  during shutdown.
- Make the Atmel RX/TX tasklets and SB1250 termios locking IRQ-safe
  alongside their interrupt-handler locking, preserving the caller's
  interrupt state when releasing the port lock.
- Report RX DMA recovery after releasing the port lock, keeping the
  state changes and interrupt-enable restoration serialized.
- Link to v5: https://patch.msgid.link/20261024-submit-serial-8250-dma-cancel-v1-v5-0-9e52968928d2@gmail.com

Changes in v5:
- Add the posted serport write-wakeup deferral as a prerequisite for the
  caller-locking preparation.
- Add a preparatory patch serializing asynchronous write-wakeup callers
  with the port lock, including indirect CTS and transmit-helper calls.
  Keep sleeping register accesses outside the lock and defer SCCNXP
  notifications until its controller lock is released.
- Use the separately posted DesignWare BUSY-safe fractional-divisor fix
  and Intel MID RX DMA timeout locking fix as prerequisites, leaving five
  patches in this series.
- Separate serial-core write readiness from DMA storage reservations. Record
  retirement during startup and shutdown while keeping writes and wakeups
  gated until the port is ready.
- Wake deferred writers after successful startup or resume, including when
  reopening with a retained FIFO, and restart any retained queued output.
- Keep the write-ready notification pending while retained output is at or
  above the normal wakeup threshold, until TX completion drains it.
- Publish resume readiness under the TX restart lock without releasing a
  reservation that may belong to a newly flushed transfer.
- Release 8250's TX reservation after shutdown has stopped DMA and unmapped
  the source; serial core retains control of write readiness.
- Link to v4: https://patch.msgid.link/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com

Changes in v4:
- Retain flushed TX reservations through shutdown and failed resume. Release
  them after successful resume, or when allocating a new FIFO on reopen,
  so retirement cannot wake writers into a closing port.
- Treat RX flush as complete once the channel is inactive, and clear the
  shutdown guard before startup configures the UART and tests interrupts.
- Check completion after a failed pause so a transfer that finished before
  its callback acquired the port lock is delivered and retired normally.
- Keep DesignWare's BUSY-safe divisor setter after fractional-divisor
  discovery, writing DLF and DLL/DLH only after confirming DLAB.
- Link to v3: https://patch.msgid.link/20261023-submit-serial-8250-dma-cancel-v1-v3-0-d78f9e4c4932@gmail.com

Changes in v3:
- Defer write-ready wakeups while flushed TX storage is reserved, and
  serialize the flush wakeup with the reservation under the port lock.
- Suppress ordinary TX starts during the reservation while preserving
  high-priority flow-control characters, which use separate storage.
- Separate RX FIFO access from callback retirement, allowing PIO and the
  DesignWare empty-FIFO timeout workaround after a successful pause and
  termination while keeping the receive buffer reserved.
- Use the existing IER shadow for requested enables and a shared register
  writer to keep receive interrupts masked throughout DMA error recovery,
  including termios, RS485, modem-status and overrun-backoff updates.
- Preserve the timeout-enable bit across stop_rx(), exclude late shutdown
  interrupts from PIO, and avoid FIFO resets during RX DMA recovery.
- Preserve the completion-path LSR read after stop_rx(), while gating DMA
  resubmission on the receive interrupt enable.
- Pack the cancellation flags after moving all their accesses under the
  port lock, including the recovery worker's snapshot and initialization.
- Apply the early-return, shared-helper and line-wrapping cleanups.
- Link to v2: https://patch.msgid.link/20261022-submit-serial-8250-dma-cancel-v1-v2-0-088ea51e3891@gmail.com

Changes in v2:
- Add serial-core helpers to reserve flushed transmit storage until DMA
  retirement. Apply write backpressure during that interval and keep normal
  TX using the FIFO directly, replacing the private transmit buffer in v1.
- Document the flush callback's reservation, writer backpressure and
  retirement requirements, including release before shutdown returns.
- Split the OMAP completion refactor into a preparatory patch and move
  the RZ/N1 preparation-order and shutdown PM fixes to independent
  submissions, keeping four patches in this series.
- Take runtime PM references around worker UART accesses, and leave normal
  RX retirement to release ownership without reading LSR or restarting DMA.
- Synchronize the queued TX ranges before preparing the descriptor and
  return the mapping to CPU ownership before releasing the reservation.
- Keep the TX transfer length separate from FIFO cancellation, so a failed
  termination can account completion without advancing the reset FIFO.
- Exclude late RX flush work during shutdown, including Intel MID DMA
  timeout interrupts which are independent of UART_IER.
- Accept DMA_IN_PROGRESS after successful pause, and recover from failed
  pause, termination or DMA_ERROR before handing the receiver to PIO.
- Preserve stop_rx() and shutdown across recovery, and retain the
  DesignWare empty-FIFO timeout workaround when receiving through PIO.
- Apply the requested guard spacing and container_of() formatting.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-cancel-v1-v1-0-efe2b89f2303@gmail.com

8250 DMA and RS-485 fixes revision history:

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
James Hilliard (26):
      serial: 8250: prevent DMA callbacks from restarting a closing port
      serial: 8250: keep RS-485 direction through TX DMA completion
      serial: 8250_of: defer clock rate updates and refresh on resume
      serial: 8250: exclude console setup during port replacement and startup
      serial: 8250: release the transmit PM reference on shutdown
      serial: 8250: share TX DMA submission and completion with OMAP
      serial: atmel: serialize modem status and bound interrupt work
      serial: max310x: serialize CTS changes with the port lock
      serial: zs: serialize modem status updates with the port lock
      serial: sb1250-duart: serialize CTS and console line updates
      serial: core: propagate carrier read errors and drop TIOCMIWAIT PM ref
      serial: 8250: separate explicit receiver stops from temporary RX masking
      serial: 8250_omap: serialize RX DMA completion and runtime PM recovery
      serial: 8250_omap: quiesce DMA IRQ handling before shutdown
      serial: core: restart pending output when the port becomes ready
      serial: 8250_omap: bound automatic CTS transfers by free FIFO space
      serial: core: support retrying a line change after TX stops
      serial: 8250: drain canceled TX DMA before reusing its buffer
      serial: 8250: retire canceled RX DMA before reusing the receive buffer
      serial: 8250_omap: retire canceled K3 and SDMA RX transfers
      serial: 8250_dw: defer divisor and LCR writes across DMA recovery
      serial: 8250: centralize RX DMA callback entry in 8250_base
      serial: 8250_mtk: compact retained TX FIFO bytes on startup
      serial: 8250: hand off fixed resource claims and serialize slot ownership
      serial: 8250: propagate suspend errors across bus and platform drivers
      serial: 8250: defer DMA cleanup if a channel fails to stop

 drivers/tty/serial/8250/8250.h            |  371 +++++++-
 drivers/tty/serial/8250/8250_bcm2835aux.c |   13 +-
 drivers/tty/serial/8250/8250_bcm7271.c    |    8 +-
 drivers/tty/serial/8250/8250_core.c       |  581 +++++++++---
 drivers/tty/serial/8250/8250_dma.c        | 1360 ++++++++++++++++++++++++++---
 drivers/tty/serial/8250/8250_dw.c         |  441 ++++++++--
 drivers/tty/serial/8250/8250_dwlib.c      |    2 +
 drivers/tty/serial/8250/8250_dwlib.h      |    1 +
 drivers/tty/serial/8250/8250_exar.c       |   15 +-
 drivers/tty/serial/8250/8250_fsl.c        |    2 +-
 drivers/tty/serial/8250/8250_loongson.c   |   19 +-
 drivers/tty/serial/8250/8250_lpss.c       |   13 +-
 drivers/tty/serial/8250/8250_mtk.c        |  238 ++++-
 drivers/tty/serial/8250/8250_mxpcie.c     |    8 +-
 drivers/tty/serial/8250/8250_of.c         |   27 +-
 drivers/tty/serial/8250/8250_omap.c       | 1227 ++++++++++++++++++--------
 drivers/tty/serial/8250/8250_pci.c        |   30 +-
 drivers/tty/serial/8250/8250_pci1xxxx.c   |   44 +-
 drivers/tty/serial/8250/8250_platform.c   |   38 +-
 drivers/tty/serial/8250/8250_pnp.c        |    7 +-
 drivers/tty/serial/8250/8250_port.c       |  782 ++++++++++++++---
 drivers/tty/serial/8250/8250_pxa.c        |    4 +-
 drivers/tty/serial/8250/8250_tegra.c      |    5 +-
 drivers/tty/serial/8250/8250_uniphier.c   |    5 +-
 drivers/tty/serial/8250/serial_cs.c       |   19 +-
 drivers/tty/serial/amba-pl010.c           |    7 +
 drivers/tty/serial/atmel_serial.c         |   94 +-
 drivers/tty/serial/max310x.c              |    5 +-
 drivers/tty/serial/pxa.c                  |    7 +
 drivers/tty/serial/samsung_tty.c          |    2 +
 drivers/tty/serial/sb1250-duart.c         |  216 +++--
 drivers/tty/serial/serial_base.h          |    7 +
 drivers/tty/serial/serial_core.c          |  791 ++++++++++++++---
 drivers/tty/serial/serial_port.c          |   75 +-
 drivers/tty/serial/zs.c                   |   32 +-
 drivers/tty/tty_port.c                    |   33 +-
 include/linux/8250_pci.h                  |    2 +-
 include/linux/serial_8250.h               |   14 +-
 include/linux/serial_core.h               |   70 +-
 include/linux/tty_port.h                  |    3 +
 40 files changed, 5339 insertions(+), 1279 deletions(-)
---
base-commit: c8b3ebc879ac946457c9c316eec02c249f79c07d
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261021-submit-serial-8250-dma-cancel-v1-b208f84e89c1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

