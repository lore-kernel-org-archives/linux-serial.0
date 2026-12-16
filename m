Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383546;
	b=iUI/wkGfEkALFSTT42lb6g9GMDc3rsJj2Wz82nQKrm53gVAcnQpgahbjhJTSZ1fwOc2f
	 ZczWTBtP6JJkAxeETHm0k4caAXIZn6eWRb5N3B4ny9owqufQldgg5vR+YhqhUBg2wby8F
	 RZaKNGKioDXHFZZoMfyeW0/wPzoU2jg6xADsj5ScYXkEP/u67pSqT1DVuvqaQPs+3IU2Y
	 rkCdtr5816MRLw+B2GoVNEn8aBftTUL2mF2FFf2JZavnJKzMkIiZOgcHgMCSlkxPW3K4x
	 rvzpdnXl3prcpgUb8LjEvxGHp4UuOv4a0Y6K0aPkJNtJ9zVxmxIVv7OTGdUJqy779PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=vfEw06Ta5d7aAPDu3wfR2oH7I0rBt1TK+LGJnnFn0ew=;
	b=JGy4vVu3QC0cUfqWNWA2Kv8G4Yi62iHtClwG4/Mc0ZmOlUqFakBK4T7+A+Q/3fkGvwB3
	 5SRDTsCEUQM9VX/PC/MnmcjeKBNU5j5jPueIERgo4tJduM7t4hwqLedgPISn3xeHTEv61
	 JmQsONVlufwaJ1a3jgQzeJRZNANJ3/JIc7iMY7T5MN2aktPywfRvuq7sUZ0919b444djP
	 y0puIYVDH3eu6UWyoP9xAFve6q4COBmTvUhkJ6psAtZQg/Q0R4X91TE+TnNM+xSj8SMGP
	 LEHWMrJjLW+6sMp/lUd3rV4xXtDowrRrFSm8K43ULFbgG9h+IK5aJwH+uKuxBstdk3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KF2QlS1T;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A74E606A31F
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 01:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A74E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KF2QlS1T
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4a76f63b243so1696549fac.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 17:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383545; x=1797988345; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vfEw06Ta5d7aAPDu3wfR2oH7I0rBt1TK+LGJnnFn0ew=;
        b=KF2QlS1Tk5IVLQmsRmRbvlgJXx0qUqilpVU/hU6wyfE22YuQYGJW/ukywS5/tO6LGF
         Jd+56+pthYC5yBgiIbrjjDLK8+WStV8HIWKFRQKJdxXu8sTn7A+4CyJ9ckw6UWAYxwgy
         rCWlXX0To75StOXDnN0uMFQt3v4Vs8egrPAgrMh3MPsWAm7vcXcGpWShDnudNW76BLhX
         BTVJCl9MMDw5U2P7EJMB0SmSwnqBLUIO7XOhQl0hweAp6UnNhjjCT9xNgODR1xPCdlHQ
         LTYCoTPLXqIrsAiMldg35++91Q3NXhE4THeWUZ44dKHl9/BByVfbnVpK+91rydGED/di
         +N9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383545; x=1797988345;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vfEw06Ta5d7aAPDu3wfR2oH7I0rBt1TK+LGJnnFn0ew=;
        b=01lWDsbLF8O20ISTn/ErTb0k7qOnkUTuUdty8x/zS3zb6id2y0JdHHmoxXeD6LSeWc
         wQxkCQlndvcU91jRYey2tfQTng4pDkbLKwEhHLDoyR2yjM979u/EvP+rswiG2kv5u7Od
         OZSjEulNMmp11LRVesV8pKauMz/DpeYT+aVN/Z6yhMlonohBuF6ItbTtPcZul30BMGLN
         kbbx99lYXJ913l4dPvMwjMDGGfH8rTMx/H61MzPpv9tbifaxnKgGNg8U4ndacY0R+38f
         0YspD3mTV7RhiJEmtjd5aCv6P4EbkRZMIlJ4XGR2PCOp4cX6DuIVN+pPecom3M/UFtEv
         RyWw==
X-Forwarded-Encrypted: i=1; AL+hErETV1OYRybh9ZKXjQKQbJuCfzkNQB06FvgmN6YKMr3WPpD8rzUOppcmIxx/U5R2eHeaSN/6cW1/JTMEEe4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+0GdX84zZ+GRExfHZ/Ub/m/DUzIc8mEncjmNjZeV2RulPDZ+v
	o30JPzd1DCpE+rU2jzbFZpnk8I96TF79XKan44a35LUkSZ424VyfyCRN
X-Gm-Gg: AZFdTZdU5h1jtQQ3Llwx9bsHblcem/RGEEukXlFGBBmrJU6u2/lh3HDJAeAKhsJE9CT
	dkzqBceWqK226FO7xolK8WiXzRJMZERbsLcXWaUorNzb1T3ThVNduyzdgKGIXKktlJ3dD+043Pr
	rW8j0GY/KL6ktUy1xesfikSE62BTdJKgZg75n30HGbka2QYb1W+jWOzN8sp1MqRIcKcQ/Mo3V0Q
	XUZpEtdwC6u/uQMVYThMk4Pyrtgaew3qMMc1eMzsgrnLr9Y8mKlaUsDcOf3gsBlpO8RarQtC2iX
	n5SzeoZHMz5rURb+hfTPt2pZUaPabeKOR5GQ4tHmx9hMzHiTnD9wVhBbdgSgzy0r+4vvQYSD/y/
	oHYlelsvPS3El77HpHVQSTqrtqFxkalLIpGJnxki8cUj3pdkst2iWqaOkp53tUyLQlb/4MDnS4e
	ihMlCd8/DEEn9ZEMBM18tl5xQ5PXVivBC0uiPQmkFEQzvPr8UDSMy9obeZ5CyxjFYVZS5M4Wwwy
	XFI0dPlDgQlouWxbU4v/s7AdmBWKNbrDmexiR1vKYKa1ODLylaFaceU60cF+w6d1NLGvBH6DlFx
	ZxrkD+8jMrr7zHsrhYUThtaADKVGBTHM5fWufNTj9gYY7JuQLYmRs+WBT9MpLAcGxLMsVDZlW0y
	+2pk9TEPKaXwuaRLNalEyyRYNbuHEis3bD0CSNcqfcd/sZZ4H0CaDiaSiNUdxwZqa7sYU0S9V8G
	oQ+VLx1CciQpHOPSDi9OfcaDrlFGDlQVUbZI8dBqm7m4VPtJBOVuOREZpCbiTBytOaGE8DEi/ls
	y0=
X-Received: by 2002:a05:6820:812:b0:71d:a6cf:9dc9 with SMTP id 006d021491bc7-71fe3d5015emr444671eaf.4.1797383544950;
        Tue, 15 Dec 2026 17:12:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 00/20] clk: send abort notifications when a parent
 change is vetoed
Date: Tue, 15 Dec 2026 18:12:11 -0700
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwW7DIAwG4FepOM8dNllGdtp7TDsAcRq2hlTAo
 k5V3r3QHlrtUE3i8mP7038SiaPnJN42JxF58cnPoYTmaSPcaMKOwfclC5LUoiSE9GMnn8Htv+F
 gIocMxs4xw4JgO1JknFZ9j6IAh8iDP17wj89rLtdf7HIV64Y1icFGE9xYvwr6XOHAx1zHo095j
 r+XcgtW5l89ykOgTrWoURMN7n03Gb/funkStcdCN4pQPqQIJLwMxFq22HQN/qXUPaUeUqpQrnT
 XHb4aJ/t7al3XM2Ymz2OLAQAA
X-Change-ID: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Andrea Merello <andrea.merello@gmail.com>, 
 linux-arm-kernel@lists.infradead.org, Michal Simek <michal.simek@amd.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, linux-mediatek@lists.infradead.org, 
 Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-i2c@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
 Doug Anderson <dianders@chromium.org>, Max Schwarz <max.schwarz@online.de>, 
 linux-rockchip@lists.infradead.org, Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Arnd Bergmann <arnd@arndb.de>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

When a driver vetoes clk_set_parent(), the mux keeps its old parent,
but drivers that prepared for the switch never get an abort. A timer
can keep a divider chosen for a rate increase that did not happen.
On a veto, clk_set_parent() now notifies those drivers and returns
-EBUSY without asking the provider to switch parents.

The clock core still stops PRE at the first veto. It sends ABORT only
to the clocks PRE reached, using the same old and proposed rates. On
the vetoing clock, ABORT restarts at the head of the notifier chain,
so a callback can receive ABORT without having received PRE. Only
PRE can be vetoed. A new SRCU helper lets POST and ABORT reach the
rest of the chain even if one callback returns an error.

A notifier can also trigger a nested change with the same rates. A new
helper lets drivers match a completion to the PRE that changed their
hardware. Cadence and Rockchip I2C can then avoid rewriting registers
if they never changed the dividers. OMAP SSI resumes only the ports it
quiesced and keeps the TX divisors for the unchanged rate. Tegra20
EMC restores timings only if it programmed its shadow registers.
Ingenic DRM unlocks its pixel clock mutex only for the change that
acquired it.

The same bookkeeping lets clk_set_rate() unwind preparations when a
clock keeps its old rate or runtime resume skips part of the tree.
Keep notifier chains on each clock so that dispatch visits only the
handles monitoring that clock.

Given the dependencies on the new clock notifier helpers, I suggest
taking the series through the clk tree with acks from the respective
subsystem maintainers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v4:
- Serialize Cadence I2C divider updates with clock gating and resume.
  Reject nested changes while a prepared increase is outstanding, even
  if the controller has suspended. Use the resulting rate on POST.
- Pair the Ingenic DRM pixel clock mutex with the change that took it.
- Allocate the first change record alongside the notifier chain under
  the prepare lock.
- Rebase on clk-next.
- Link to v3: https://patch.msgid.link/20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com

Changes in v3:
- Keep clk_set_parent()'s existing stop at the first veto. Record the
  clocks reached by PRE and replay their saved rate pairs on ABORT,
  including across nested parent changes.
- Match driver cleanup to the change that prepared the hardware. Let
  peer callbacks unwind if a Tegra power-domain update fails.
- Keep the Tegra30 EMC usable when either timing check rejects a rate.
  Restore Cadence and Rockchip I2C dividers only after a prepared
  clock increase.
- Pair Tegra20 EMC timing updates with successful preparations.
- Let POST and ABORT reach all subscribers despite callback errors.
- Abort outstanding preparations if clk_set_rate() skips POST. Keep
  notifier chains on the clock they monitor.
- Clarify how a veto affects later notifiers on the same clock and which
  rates are reported on success.
- Use KUnit-managed lifetimes throughout the mux notifier fixture and
  cover child POST suppression, a temporary divider, nested changes,
  multiple handles, completion errors and a retry after an unchanged
  rate.
- Rebase on clk-next.
- Link to v2: https://patch.msgid.link/20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com

Changes in v2:
- Notify the whole subtree with PRE_RATE_CHANGE before checking for a
  veto, then send ABORT_RATE_CHANGE to the same subtree with the same
  rates, as clk_set_rate() does. v1 sent ABORT_RATE_CHANGE through
  __clk_recalc_rates(), which also reached notifiers that never saw
  PRE_RATE_CHANGE, reported the current rate as both the old and new
  rate, and overwrote req_rate (Brian)
- Move the tests to their own patch, use clk_hw_get_clk_kunit() and
  check the rates in the notifications (Brian)
- Add a test for a notifier on a child of the mux
- Drop Konrad's Acked-by since the fix has changed
- Rebase on clk-next
- Link to v1: https://patch.msgid.link/20261021-submit-clk-parent-abort-v1-v1-1-2936181822fc@gmail.com

---
James Hilliard (20):
      clk: tegra: do not stop clock change completion notifications
      memory: tegra: Leave the Tegra30 EMC state unchanged on clock abort
      clk: let notifiers match completion to their preparation
      soc/tegra: pmc: unlock only for a prepared PCLK change
      clocksource/drivers/arm_global_timer: Restore only a prepared prescaler
      clocksource/drivers/cadence-ttc: Pair prescaler writes with their clock change
      serial: xilinx_uartps: Do not reset FIFOs after an unprepared clock change
      clk: tegra: Restore the power domain only after a prepared increase
      HSI: omap-ssi: Resume only ports quiesced for a clock change
      clk: mediatek: Restore the bypassed mux parent only for its clock change
      i2c: cadence: Restore dividers only for a prepared clock increase
      memory: tegra: Restore Tegra20 EMC timings only after preparation
      i2c: rk3x: Restore dividers only for a prepared clock increase
      drm/ingenic: Unlock the pixel clock mutex only after preparation
      notifier: Add an SRCU call for events that cannot be vetoed
      clk: Deliver completion notifications even after a callback error
      clk: send abort notifications when a parent change is vetoed
      clk: Finish pending notifications when a rate change skips POST
      clk: Keep notifier chains on the clock they monitor
      clk: tests: Check notifier rollback on parent and rate changes

 drivers/clk/clk.c                         | 308 ++++++++++++-----
 drivers/clk/clk_test.c                    | 539 ++++++++++++++++++++++++++----
 drivers/clk/mediatek/clk-mux.c            |  23 +-
 drivers/clk/mediatek/clk-mux.h            |   2 +
 drivers/clk/tegra/clk-device.c            |  28 +-
 drivers/clocksource/arm_global_timer.c    |  12 +-
 drivers/clocksource/timer-cadence-ttc.c   |  36 +-
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c |  12 +-
 drivers/hsi/controllers/omap_ssi.h        |   3 +
 drivers/hsi/controllers/omap_ssi_core.c   |  32 +-
 drivers/i2c/busses/i2c-cadence.c          | 101 ++++--
 drivers/i2c/busses/i2c-rk3x.c             |  17 +-
 drivers/memory/tegra/tegra20-emc.c        |  21 +-
 drivers/memory/tegra/tegra30-emc.c        |  20 +-
 drivers/soc/tegra/pmc.c                   |  14 +-
 drivers/tty/serial/xilinx_uartps.c        |  16 +
 include/linux/clk.h                       |  81 ++++-
 include/linux/notifier.h                  |   2 +
 kernel/notifier.c                         |  38 ++-
 19 files changed, 1035 insertions(+), 270 deletions(-)
---
base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

