Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248602;
	b=jB7EXxECXmnGJbISIqbJvsyjT91gZWAD0Fun5nDO4YjrPzYNFtccA6nreF/knhauTy0A
	 LZvkq9aNGApAPzFN39JyQ5F416wtEw0/57iFuP/FiCCQE0IbvKJXHNt/OcIOr5MEOu42r
	 cM4OZys8Eja32GRqjmUHOx+42lKzW6NUrM22VYYatsOH7EJmZNGIVI6wmuzN1jfNGMNx7
	 vFZhfJTRTKpmcWG+LiXrYEVdQ1oeQq2a3/aswT17H6JsPNo8FEQd0qH3zwexPKBVOyfu6
	 pg5JlWO3fbDUdtk90zr7082XGh9789c8f0hRAwZHrY47s92xACTFbzJCHmvuTTuBo/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248602;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=myov/uDsKQd6oGU39z3TwhDEhw+x7QUBpu1M2EVEczA=;
	b=deBA9CUtXCrrTO2SFxJa/1edXIeR8bes9wV0Wly+NKckpLodpOMPSOJ7A4chg0BbHKDW
	 4EimFrxe9Vn8ZwEwkV3B6IQM508/R6rGvLlPlMfk+sjtUO7MRATuMVbiUJMLGeoxEmo38
	 UcMShb8eGFDMXDINXy3YVnXfuq9li5La8vARABSXeaC8YD+2e5xtzvQnUBL34cacDyeAG
	 iKl5liUlohoE5tCGdJgr2KihGuL+Vz9h3Q1E1PrsFjStVBykRifrb8mCzquuKCG1nB5eo
	 252yzfBUg9HeFAn9ZspcVk7lVXV2zCQfBkoUpY18u4j0MzmNnHqgZEAC6TGl5pwg6/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBodPuKF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B75606A327;
	Mon, 14 Dec 2026 11:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBodPuKF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248602;
	b=x+TdYtOY40F0LHMhKhvPhGutyQFsP1f4e/miLlqHek64hE80MtRCX7XRYsIcnN0CHm9+
	 EEphui3J6W2UX2WdsIrfXuvOl+WFwIK71gn1N1zHhu5zaksUIITj2VH4iN4LElr6zMKd0
	 2tHzuWotQn/d5oMWy/Tn6oacS2gHWDqUjfJkXEyR+EiStjRP91lHExR1wB1CyUdcMDDIq
	 QHgghIN1V5fYG11QPMvkPUXEY5d3d4sDVXV0wmjj75dcsAVEs9Lu7VWqXNH34IGFNSOik
	 HxzC8cx83m2mvCtb4Gn6Ot9zv+BDLhfmZYUQs5XtXG39uu7pcFy7cxaKLNXjo3aqNFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248602;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=myov/uDsKQd6oGU39z3TwhDEhw+x7QUBpu1M2EVEczA=;
	b=iKBrhreLkeXK6oSBYnCtDFBcTl4x6ZwJumE7VFGC3RG0jEGEReLGR+uL/H35OhuWkMFF
	 3qUC/8H6UP5arcehx6zOIRuRlo1HaBvYPGybziaheC35K3U2aRexmw3TG58nS3+UgauUA
	 ElxlewC0DBDTYwFjWI26QM5+b/lTlGuwrRH8cJs4kmfCWYqpYImAdzoRdRxlT6dQgO8YV
	 9j/yt8ldfjhTZMNO2lMA1yu45xCliJMu1YPEXc3uRNriIyvgCJbstXxMP9IYsKAJtAgpg
	 dbnGDz3Z1TUyFql30FsQVMfTqXrU8dgBXj0sLw82/lzTvTsRhyyMq+p2SM8AV+Jexng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1502E1F01565;
	Mon, 14 Dec 2026 11:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248602;
	bh=myov/uDsKQd6oGU39z3TwhDEhw+x7QUBpu1M2EVEczA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZBodPuKFI0VAAElhpefN1j3AKDoZo93Ov2BvRJhv/9QhOmtvu2r0+MI5+L5UJxFmr
	 N0QyBilS2oQlaR90UIMysaTWI9rJdWECdJ/RFWz4No/FyuDfvNh/5BXdgavNgxiSBM
	 7QGK7sWIUqtsWZ9U0KYvA5pVPLdYfyV+nNZB/4X3A5ad+oSop1fWlkdNW1rFohqTHZ
	 qJjEBfrQe9sl7+l3dGb7lO+7gb3UniZxyuG2ib9odLGYrB+AsipOIqOlDsd2N/f5rQ
	 4XB6ufS6JjO9Q5dUfs8IzscYRaPYaNnL4RvKZjYkTyXWtQieBAxQk35YJ98KonRzvp
	 pGO4NNYyX4zJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62FCB53B40;
	Mon, 14 Dec 2026 11:43:20 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Subject: [PATCH v5 00/12] riscv: add initial Zhihe A210 support using SCMI
 clocks and resets
Date: Mon, 14 Dec 2026 19:43:08 +0800
Message-Id: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22QzU7DMBCEXyXKGVf+i+3kxHsgDuv1hhqRpNhpB
 Kr67jhNpQaBfBppvvHOXOpMKVKuu+pSJ1pijtNYRPNU1XiE8Y1YDEXXkksjuLQMpOAs4xAZoZJ
 9QKkNmLr4T4n6+HXLennddD77d8J5DVgdx5jnKX3fPlvE6vsvdxGMM6tD45Bc44N7jhkhHwAPO
 NZr8qIerOBqz6rCEhmvRON4eX9ZvWOl2LO6sBps2wCHtsf2N3vdKiX6PJeV5q3nY6Suup9TqqR
 hS4SERxboxFoDbeuV9IjQleb7dffgesspjjinDyaV41Y41ffG3RkPmRhOwxDnruJY4ixZ2zvQR
 sgmmADKAteuqJ5sCNqT1OXy6w8dr34i5wEAAA==
X-Change-ID: 20261027-a210-scmi-ec32fdc246a6
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Samuel Holland <samuel.holland@sifive.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Anup Patel <anup@brainfault.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Michal Simek <michal.simek@amd.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Michal Wilczynski <m.wilczynski@samsung.com>, 
 Icenowy Zheng <uwu@icenowy.me>, Inochi Amaoto <inochiama@gmail.com>, 
 Yao Zi <me@ziyao.cc>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Vivian Wang <dram+linux@dram.page>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Paul Walmsley <paul.walmsley@sifive.com>, 
 linux-serial@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, 
 Han Gao <gaohan@iscas.ac.cn>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248597; l=7407;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=nRSbwU0JjPezKgKo4+kNrx0IhmeN+xAap+JgAHpDOgY=;
 b=p4oONGo9LT6+TAhvm7VbTZirUxf5/tGy4ZxyxhMW0cO8Yj/9kbICz1h8bwpOk9dpF70LuJjy2
 lb9d2y7ygP0AxyWlrcMr1/JXQHCfrBbS1W8DMhbYN9/2pSfI3CSd4pT
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn

This adds initial support for the Zhihe A210 SoC and the Melon Pi V1
and V2 boards.

The A210 has four C908V and four C920V2 cores, plus an E902 management
core. The E902 firmware handles clocks, resets, power, the PMIC and
CPU DVFS, so Linux uses SCMI for clocks and resets. [1] explains why
I picked SCMI over RPMI.

The A210 mailbox to the E902 is the TH1520 mailbox. Icenowy Zheng's
TH1520 mailbox series [4] adds A210 support to its driver. This series
allows that driver on ARCH_ZHIHE, and adds the UARTs and their bindings
and DTs. It depends on the arm_scmi Kconfig patch [2] and the pin
controller series [3], both in linux-next, and on [4].

On v7.4-rc7 with the riscv defconfig, a Melon Pi V2 boots to a shell on
the serial console with all eight CPUs online.

Conor asked about vendor firmware. Zhihe has agreed to use SCMI.
Optional native clock and reset drivers will be sent separately and
need no change to this series.

The E902 runs a Zephyr based SCMI server [5]. The rest of the boot
chain is coreboot [6], OpenSBI [7] and EDK2 [8][9]. The full Linux tree
with the other peripherals is at [10].

[1] https://lore.kernel.org/r/20261027-a210-scmi-v1-0-74d58ce85bd8@iscas.ac.cn
[2] https://lore.kernel.org/r/20261107-arm-scmi-arch-dep-v1-1-514872e8ede4@iscas.ac.cn
[3] https://lore.kernel.org/r/20261107-a210-pinctrl-v1-0-6ddedfb0b76b@iscas.ac.cn
[4] https://lore.kernel.org/r/20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn
[5] https://github.com/RevySR/zephyr/tree/xuantie/scmi-v5
[6] https://github.com/revyos/coreboot/tree/a210/scmi-v5
[7] https://github.com/revyos/opensbi/tree/a210/scmi-v5
[8] https://github.com/revyos/edk2/tree/a210/scmi-v5
[9] https://github.com/revyos/ruyiedk2/tree/a210/scmi-v5
[10] https://github.com/RevySR/linux/tree/a210/scmi-v5

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
Changes in v5:
- Rebase on v7.4-rc7.
- Drop the A210 mailbox driver and binding. Icenowy Zheng's TH1520
  mailbox series [4] adds A210 support to the TH1520 mailbox driver.
  This series only allows that driver on ARCH_ZHIHE.
- Link to v4: https://patch.msgid.link/20261121-a210-scmi-v4-0-4a795a0a9fc9@iscas.ac.cn

Changes in v4:
- Rebase on v7.4-rc3.
- Drop the RFC prefix: Zhihe has agreed to use SCMI (Conor).
- Split off the arm_scmi patch (Michal) and the vendor prefix and pin
  controller patches (Conor) [2][3]. Both are in linux-next.
- Link to v3: https://patch.msgid.link/20261103-a210-scmi-v3-0-ee6b31580808@iscas.ac.cn

Changes in v3:
- Rebase on v7.4-rc1, and add zhihe,a210-uart to the list of DW APB
  UARTs with two resets.
- arm_scmi: drop the ARM dependency instead of adding RISCV (Michal).
  Build tested on x86_64 without OF, i386, loongarch64, ppc64le and
  riscv64 (Sudeep).
- Move the SCMI clock and reset IDs from dt-bindings to headers next
  to the DTS, as the firmware assigns them (Conor).
- mailbox binding: use fixed "local" and "remote" regions and add blank
  lines between properties (Conor). Drop the clocks, as the firmware
  keeps the mailboxes running, and call it a mailbox, not a doorbell.
- mailbox driver: don't request a shared interrupt.
- pinctrl: rename to pinctrl-zhihe-a210.c and PINCTRL_ZHIHE_A210, drop
  the 64BIT dependency and a forward declaration, comment the register
  layout and the ____ placeholder, and round drive strength up (Linus).
  Don't include mod_devicetable.h (Uwe).
- pinctrl: drop PERI3. It comes back with the SDIO controller, as pins
  and function, with the shared mux handled in the driver (Conor).
- pinctrl: use one function name per kind, like gpio, spi or pwm, and
  number them only where a pad can pick an instance, as for the UARTs
  (Conor).
- pinctrl: use pm_sleep_ptr() instead of #ifdef CONFIG_PM_SLEEP, and
  don't use dev_err_probe() in resume.
- defconfig: drop SRAM, the SCMI mailbox transport and the SCMI reset
  driver. SCMI maps its shared memory itself, and the other two are
  enabled by default with SCMI. Shorten the NR_UARTS explanation.
- dts: use 0x1000 regions for uart0 and uart4, like the other UARTs.
- dts: describe the PLIC M-mode contexts with 11 instead of -1.
- Spell the vendor name Zhihe everywhere.
- Add Conor's acks.
- Link to v2 (sent as RFC): https://patch.msgid.link/20261027-a210-scmi-v1-0-74d58ce85bd8@iscas.ac.cn

Changes in v2 (sent as RFC):
- Replace the native clock and reset drivers with SCMI. Conor pointed
  out that the clock blocks were not modelled right, and the E902
  firmware uses those registers too.
- Add the AP to E902 mailbox driver as the SCMI transport, and allow
  arm_scmi transports on RISC-V.
- Add dt-bindings headers for the SCMI clock and reset IDs.
- Add zhihe,a210-uart with separate APB and serial resets (Philipp).
- pinctrl: take the pad resets from SCMI, explain the SDIO pad names
  and the shared SDIO mux bit, and order pin nodes as pins, function,
  then config (Conor).
- defconfig: explain why SERIAL_8250_NR_UARTS is 10 (Conor).
- Link to v1: https://patch.msgid.link/20261022-a210-init-v1-0-5e438f972d24@iscas.ac.cn

---
Han Gao (7):
      mailbox: th1520: allow building on Zhihe A210
      dt-bindings: timer: add Zhihe A210 CLINT
      dt-bindings: serial: snps-dw-apb-uart: add Zhihe A210 UART
      riscv: dts: zhihe: add A210 module memory
      riscv: dts: zhihe: add Melon Pi V1 and V2
      riscv: defconfig: enable A210 support
      MAINTAINERS: add Zhihe A210

Zhiguo Zhu (5):
      riscv: add Zhihe A210 support
      dt-bindings: interrupt-controller: add Zhihe A210 PLIC
      dt-bindings: riscv: add Melon Pi V1 and V2
      riscv: dts: zhihe: add A210 core support
      riscv: dts: zhihe: add A210 UARTs

 .../interrupt-controller/sifive,plic-1.0.0.yaml    |   1 +
 Documentation/devicetree/bindings/riscv/zhihe.yaml |  27 +
 .../bindings/serial/snps-dw-apb-uart.yaml          |   6 +-
 .../devicetree/bindings/timer/sifive,clint.yaml    |   1 +
 MAINTAINERS                                        |  10 +
 arch/riscv/Kconfig.socs                            |  10 +
 arch/riscv/boot/dts/Makefile                       |   1 +
 arch/riscv/boot/dts/zhihe/Makefile                 |   2 +
 arch/riscv/boot/dts/zhihe/a210-clock.h             |  15 +
 arch/riscv/boot/dts/zhihe/a210-melonpi-common.dtsi |  55 ++
 arch/riscv/boot/dts/zhihe/a210-melonpi-v1.dts      |   9 +
 arch/riscv/boot/dts/zhihe/a210-melonpi-v2.dts      |   9 +
 arch/riscv/boot/dts/zhihe/a210-reset.h             |  13 +
 arch/riscv/boot/dts/zhihe/a210-som.dtsi            |  11 +
 arch/riscv/boot/dts/zhihe/a210.dtsi                | 623 +++++++++++++++++++++
 arch/riscv/configs/defconfig                       |   7 +
 drivers/mailbox/Kconfig                            |  12 +-
 17 files changed, 805 insertions(+), 7 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261027-a210-scmi-ec32fdc246a6
prerequisite-change-id: 20261107-arm-scmi-arch-dep-96a99b32bcca:v1
prerequisite-patch-id: 981f1fd764edde0f9902e6becb276d211172265b
prerequisite-change-id: 20261107-a210-pinctrl-23807183ff68:v1
prerequisite-patch-id: dfda8df6ef73c046f82e5ef8e0c3067d297be8e9
prerequisite-patch-id: ac6f52bb69590d699edb945066f9f8834346ffcd
prerequisite-patch-id: 3dfa6ab6be440f78dceaf873a9e79782872e0265

Best regards,
--  
Han Gao <gaohan@iscas.ac.cn>


