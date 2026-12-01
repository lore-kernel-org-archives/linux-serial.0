Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155818;
	b=iZycrt/kB3MDUyyWb6yJ5aJSdIOApo+e5Op8EhkMq178weBbD9VzFaqUuD9MsaTrPqB4
	 Pqbe4YXRl60Ok1QjK9FBMgTuUm4KvbcvgDKRMWCCdq3FqPLB8r84ORZiE+chQZIcPC3Z0
	 LR0aeKOocXT3FUxlLyRLGIWnrabUwLfhbBhwMUWlowCDlLRdjflO2s3wYrmNs4iVgOqCN
	 ktFz4mzNdalXxCAp+Owo2dJ3oEDYLRd6fdvS8pVgyNP/Ogpp+3OkTh5IVkAaWsImdyl5+
	 zL3Rd0rqo3CiZlGwTkDSU26awIhL8/PX+DXwScvuG6wY/1YHpWHAUdMyOotCrPMWrEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=E8rQ+f8C/ltv8IzA3mljUPZmgP+jOXNolU/e5zsyuz8=;
	b=G7UCq7nY+ov1A9Ct9+OUh7p98bRXlnAf3KA0q2TC2bRwpNECIAWif5yXViEoX+emVxcP
	 yyVCkOlJ4hXDif/G9a551oE0F++Wz+YrFXzwAQjQDFV9jcUEFNwMTZCm8VDsIAv7Oer6j
	 lzVDlp61mYKsW0n5YaY+PB0zLXYf+fKTUNB8ZB/FmIvAXhoWYnQMcaxWZpqQXSBX4azhH
	 J0lRRvoIv+JIJskl+cphSFmtCqxypxp55bfyuiDdLn3FaSrE4OtIXx6uUniLb+DkmqNQ8
	 rMcrQRpVjFNKXlow1akf7P3D7s9pF0g+7K9TnuqZC47y1zlBlBB20naxuFJgLxtyzsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aWprzGWB;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97B2606A322
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 20:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D97B2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aWprzGWB
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5188e17487so1005087366b.2
        for <linux-serial@vger.kernel.org>; Tue, 01 Dec 2026 12:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155816; x=1796760616; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E8rQ+f8C/ltv8IzA3mljUPZmgP+jOXNolU/e5zsyuz8=;
        b=aWprzGWB61dc7QBhcOa/GrjPifgEpGHEaeKOrNPfiIzDNWDU9yK21CLsWxToZJ8MpA
         u7qnB2DrX8P+gH547PBwLnaPuDIm0o/5tHOC4/Cgn7H1+psnoLnv7ip8dMBjv+SWvJDx
         o/20Ees2bGdoDXMrPaCoR2120wpEcDvdCrnUdOK2zAp0GHtXvALkDSllch3jHhTRveAn
         yCAt5JACkO65VtJkc3Z3ZTu+ruN92ggXag8/XxLY71RbGQM0Ilx4/R4F3DGHCK/jkVed
         G8HkPqCpCyMQ2dY/zurjmPPuhDgVA2wzNkzXZ5EZf4Hb/I5a0sqASpzKGlYWSBwjE4lK
         PS2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155816; x=1796760616;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E8rQ+f8C/ltv8IzA3mljUPZmgP+jOXNolU/e5zsyuz8=;
        b=uk1LZSaH7vB9d5ykuMhd90NmqdTWsHE/UVcHrS65C/jkw6NqMT8Safy/hoE4+E1E0t
         en+Hk8501rUysRgWdH6ro0eYcEYYPQoyjxLbP5uJ5YTAYceFr/QH+souU7eH9gNzoBux
         W0wAeroaXe4Yu5qRUT3n8BNnepKUgAbrQBJ0zN/mPVhebAh9yAm7zkdc5ZcUYlfOyeZT
         iPNzaM+k3k3oZX63q5rj52ZWHgmGZ85YIrZxEcV+Fz9XzjRNwE4/JMVCN9SLAJ72SXUM
         h7qUTzA7UV1MvT+FsxcfVHW1I3sM+gI4N8Gk8YkJkDb9xEU1knb0Zuv2DePQjRKMriBH
         iFqQ==
X-Forwarded-Encrypted: i=1; AL+hErGIHrsQi+sN/Gh+ZB8nmmzPAzOFiWdsW+G1s3TH26ei1WHznkRALDteVsly2ezCRnyP5V4I933HVJjf+PY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+i7kuxqPgVLPNigSW8+Y+f1oQmXtlWAmUnFV9SPrmIQf0HYzxy
	nQDkyow2sSw2s7pJWjRJbWp4zKnMRr5qCwfsiLAocYyIVwKCggejg7C3
X-Gm-Gg: AZFdTZfsDGgzGpCJZRMq5Q9rxea2DRvpRqNwYxG1kP7Zrp4kv4Bd20lgbYsL9kjssyv
	pIwoFmRUt2E+Kq6yT6SJzPCleG3CghU5o3/hFa91hP0dqf4BO9XSHiR9ehFg+KeTOJn/neq6Vs3
	rklHr61gLgc07eCgnZ2k8AEc7aIxtta5VFcw7r7zigBUiOTWStTHuM1vS8WoPoGKZufWhPFAD/2
	jTPLDo/nFRCAOfjuJ0+mTHmhLIJZhYzXSp3ksJBk8kWrGI63RA82B50xO0frFWwPnOPyvXq+Ect
	m763heMJz5sbi7C/IChxX7RHu2i2m2Fv+nqqgWqV6luWzoCwCsVCLpLk694qW4RAn6Mfbv8pqI4
	eWSR789dcSARhg/pF1ukc6vvA/rmqooTxVI+95dnhRV4kydCMj7soarSPhsykI3YRbuTy8qvvWt
	6oOvvjIdGZZBSim2lHUf3bhvw+4/nTKfc9rfFZGjP1jKsD9+iWg/61y9ucb07JtzM/cx0I+MZwf
	Cbtj9brJsZ3VXxf1iZhpVREe7FY35uxQY4+hpjQdgXRy2tmP1/UiZSRBsgKqQH0dnm5DDQLV4Pg
	LdJBvTTk8tGiVL7Fzfvoq31T/iUoHd1FXoMLRXTqOq67DdX0/K3WrDIL88vHeDmg
X-Received: by 2002:a17:906:c1d3:b0:c2a:34fe:ea4d with SMTP id a640c23a62f3a-c513aafb433mr2300225866b.25.1796155815971;
        Tue, 01 Dec 2026 12:10:15 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:14 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Subject: [PATCH v4 0/6] arm64: mediatek: Add initial MT6895 and Xiaomi Poco
 X4 GT support
Date: Tue, 01 Dec 2026 23:10:03 +0300
Message-Id: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WQSW7DMAxFr2JoXRkSNdjKqvcouqBlKlHhobUUo
 0WQu1eOuzCa5Qf5HocbS7RESuxU3dhCa0xxnkrQLxXzF5zOxGNfMgMBVkopeJxijjjwMdvWGS4
 tBdlJpGAMK9DnQiF+P4Rv73tO1+6DfN4sW8clpjwvP4+Jq9z6/uTCgBQWoDagGt1wyTHh0FM9k
 Hw9jxiH2s8j26wrHDip/i+1AhdcYycQXUDlnnB1wOEZVwV3xmtrXENW9Uf8vh+10Ne1PCvvl7I
 OE/FSH2M+Vb1UrXGWXGgBhFLaiQ7INA15ILQ6ACJo64vs/gtTZ323gQEAAA==
X-Change-ID: 20261110-initial-mt6895-16ef1b1aef55
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2

This series adds initial support for the MediaTek MT6895 (Dimensity
8000/8100) SoC and the Xiaomi xaga board, sold as Xiaomi Poco X4 GT, Redmi
Note 11T Pro/Pro+ and Redmi K50i. It is enough to boot to an initramfs
with a serial console, CPU idle, the CPU and DSU PMUs and the volume down
key.

Bootloader dependency
---------------------
This was tested with a modified LK bootloader that is not public.
The stock LK cannot boot this DT, as its Android fixups expect nodes
that are not present here.

The DT relies on the bootloader to:

 - update the /memory node
 - add all firmware carveouts to /reserved-memory
 - pass the command line from the boot image

The carveout addresses are therefore not listed in the DT, as the
bootloader allocates some of them dynamically. I can describe the
fixed ones in the DT if that is preferred.

Firmware behaviour
------------------
Two things in the stock TF-A affect what the DT describes, but not the
DT itself:

 - TF-A rejects CPU_SUSPEND for about the first 40 seconds after boot.
   The vendor kernel lifts this earlier with a SiP call, so with this
   series the idle states only start to be used after that time.
 - The DSU PMU registers are lost when the cluster powers down. TF-A
   can preserve them (PRESERVE_DSU_PMU_REGS), but the MediaTek firmware
   does not, so DSU PMU counts are only reliable while the cluster stays
   powered up.

Testing
-------
Tested on a Poco X4 GT with 8 GiB of RAM, using a minimal config and a
script in the initramfs. The results were:

 - All 8 CPUs come up and match the DT (A55 on 0-3, A78 on 4-7), and
   CPUs 1-7 can be taken offline and brought back through PSCI.
 - The cache sizes and geometry in sysfs match the CCSIDR registers on
   every CPU.
 - The redistributor is found for each CPU, and timer interrupts reach
   every CPU.
 - Once TF-A accepts CPU_SUSPEND, every CPU enters the CPU and cluster
   power down states, and the system timer wakes them up as the
   broadcast timer.
 - Each core PMU counts only on its own CPUs, and its overflow interrupt
   arrives on the right CPU through its PPI partition.
 - The DSU PMU counts, and its overflow interrupt arrives on SPI 18.
 - The pin configuration of the UART0 and keypad pins matches the DT.
 - The volume down key reports presses and releases, with no bounce
   through the 32 ms debounce.
 - UART0 output works at 921600 baud, and its TX interrupt fires on the
   expected line.
 - About 7 GiB of RAM was written and verified with no errors, with the
   carveouts added by the bootloader.
 - The watchdog resets the board once it is no longer pinged, and the
   ramoops console log survives that reset.

UART1 is disabled and was not tested. Only a minimal config was tested
on the device, not defconfig.

Tool use
--------
The commit messages, this cover letter and the test script were
drafted with Claude Code (Claude Opus 5.5). I reviewed them
and tested the result on the device.

Based on next-20261201.

---
Changes in v4:
- SoC DT: add the EL2 virtual timer interrupt (PPI 12) to the
  architected timer.
- SoC DT: wrap lines longer than 80 columns.
- Board DT: move the keypad pinctrl properties before the
  vendor-specific ones, as required by the DTS coding style.
- Drop the keypad binding patch, it was applied to the input tree and
  is in linux-next.
- Drop the dependency on the MT6895 pinctrl series, as it is now in
  linux-next.
- Rebase onto next-20261201.
- Link to v3: https://patch.msgid.link/20261123-initial-mt6895-v3-0-95c46597e63d@gmail.com

Changes in v3:
- Drop the watchdog binding and driver patches, they are now in
  linux-next (next-20261119).
- Board DT: use a zero-size placeholder for the memory node,
  instead of hardcoding the size.
- Board DT: order properties alphabetically.
- Board DT: drop Angelo's Reviewed-by, as the memory node was changed
  beyond the requested property reordering.
- Rebase onto next-20261120.
- Link to v2: https://patch.msgid.link/20261113-initial-mt6895-v2-0-4ab0aa9fa391@gmail.com

Changes in v2:
- Describe MT6895 as Dimensity 8000/8100 in the commit messages.
- watchdog binding: drop the mediatek,mt6589-wdt fallback, as the
  MT6895 reset layout is not known, and drop Conor's Acked-by.
- New patch: add the MT6895 compatible to the mtk_wdt driver.
- New patches: system timer and keypad bindings, pinmux header.
- SoC DT: add the cache nodes, CPU capacities and idle states, the CPU
  PMUs with PPI partitions, the DSU PMU, the system timer with a 13 MHz
  clock, the pin controller and the keypad.
- SoC DT: use IRQ_TYPE_LEVEL_HIGH for the architected timer PPIs.
- SoC DT: order the nodes as required by dt-check-style.
- Board DT: add the UART0 pins and the volume down key.
- The series now depends on the MT6895 pinctrl series.
- Link to v1: https://patch.msgid.link/20261105210622.523747-1-asalde.le1@gmail.com

---
Alexander Letuchiy (6):
      dt-bindings: arm: mediatek: Add MT6895 and Xiaomi Poco X4 GT
      dt-bindings: serial: mediatek,uart: Add compatible for MT6895
      dt-bindings: timer: mediatek,timer: Add compatible for MT6895
      arm64: dts: mediatek: Add MT6895 pinmux macro header file
      arm64: dts: mediatek: Add MT6895 SoC
      arm64: dts: mediatek: Add Xiaomi Poco X4 GT

 .../devicetree/bindings/arm/mediatek.yaml          |    4 +
 .../devicetree/bindings/serial/mediatek,uart.yaml  |    1 +
 .../devicetree/bindings/timer/mediatek,timer.yaml  |    1 +
 arch/arm64/boot/dts/mediatek/Makefile              |    1 +
 arch/arm64/boot/dts/mediatek/mt6895-pinfunc.h      | 1524 ++++++++++++++++++++
 .../arm64/boot/dts/mediatek/mt6895-xiaomi-xaga.dts |   87 ++
 arch/arm64/boot/dts/mediatek/mt6895.dtsi           |  465 ++++++
 7 files changed, 2083 insertions(+)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261110-initial-mt6895-16ef1b1aef55

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>

