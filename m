Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654999;
	b=0INS9J6YKr35SKO6vvbeb/78XVHbJPQeRHPlJuvaRL0jzYcIFImYc5Ba0wd/2tPCY5Mj
	 sryfQx4Ed+u1H588UKO59HXlWJcSVYslB4noHwXQxE3hfQpEFQY8IJXqcLlr06efsQ9Zg
	 +SZt05CoNi2psFOrxYTgThNlONdvwMu9xsyy08ceu1MHsnLWuevq/KtNCkS1WmDLEwi+Y
	 tUTUYiQK/8Nuwy5tOFLl1E82r5uZOy4x4sKt2bPLpbVKdbuHA0qC3uBGzBdFqN8lu4dkt
	 zNLsPwCQP7Gq0jB73o4eVwmVCl68hCtX8Q5aX37GDlzW6Xb40MmAH/Kz5g/XL3mn9Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654999;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=cv0PAkYaEW48ea0YwMdtHEFST+813NWqCljfw/vxyT0=;
	b=M1sbHepEEPCBJXysWwYkIRuqmikK+2FW2To5wC9dDaAw0zPDciFB7LR9nKIHaGJY8ZQ2
	 au3WVd24YbYxhIX+Y+IMMbwzOQA4wlIcuRYJaz20sZ0mxtNBqoDI7V2dmgE/4gUhcxQ9F
	 2WyR2ypTnpFySsemlgRF44wJSGvwSqKnSmY0kCpDiy5c8712OB3rLj6TMipxGKfz8lYU3
	 BSX8Rj7P9m7ZMEJniLjwD+uBxO4bsXHUoFii6x/C3Uni0M83N3z+iIIj2HXKHrreGwvwp
	 p2nPPX+qN6shRYgxohNsAc2jp5wigRvw82dU0FgZNMqOexGL4NYPZ+DyHNGYZiDnNHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A0A606A33F;
	Mon,  7 Dec 2026 14:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A0A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xaYRK-000000007vX-2Q5V;
	Mon, 07 Dec 2026 14:49:50 +0000
Date: Mon, 7 Dec 2026 14:49:47 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>, Krzysztof Kozlowski <krzk@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v2 0/5] x86: Initial support for MaxLinear Lightning Mountain
Message-ID: <cover.1796654085.git.daniel@makrotopia.org>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The MaxLinear (formerly Intel) Lightning Mountain SoCs, such as the
URX641, are network processors built around Atom Airmont cores. They
have no ACPI and no BIOS or UEFI: a U-Boot based boot loader passes a
device tree to the kernel. Drivers for several of their peripherals
have been in the tree for years (clk-lgm, reset-intel-gw, the Lantiq
ASC UART, pinctrl-equilibrium, ...), while the tree has no device tree
for any board using them.

This series adds what is needed to boot the MxL25641-HDK-6 reference
board (URX641, two cores) into a shell on the serial console:

 - the "intel,lgm-asc" compatible, matched by the ASC driver, is
   documented
 - the HPET binding is converted to DT schema, so that the new device
   tree passes dtbs_check without warnings
 - root node compatibles, a platform Kconfig option and the device
   trees themselves, in arch/x86/boot/dts

The clock controller only probes with a node which follows its binding
once "clk: mxl: Look up the CGU regmap by device node" is applied. That
fix was patch 1 of v1 and is now sent to the clk maintainers on its
own [1]; the series builds and passes all checks without it.

The x86 device tree code already sets up the local APIC, the I/O APIC,
the HPET and the secondary CPU from this device tree, no change is
needed there.

As Krzysztof suggested, I would like the series to be merged through
the SoC tree, as Documentation/process/maintainer-soc.rst describes
for a new platform, and it is based on soc/for-next. Dave, Thomas,
Ingo, Borislav: an Acked-by for the Kconfig patch would allow that.

The device trees are in arch/x86/boot/dts, where the dtbs, dtbs_check
and dtbs_install targets find them, which Krzysztof named as the
preferred place. arch/x86/platform/ce4100/falconfalls.dts stays where
it is: nothing builds it today, most of its bindings are still in text
form, so moving it would only add dtbs_check warnings for a board I
cannot test, and Arnd has raised whether the CE4100 platform should
stay at all.

Sebastian, the converted HPET schema names you as its maintainer, as
you added the device tree support of x86 and the CE4100 device tree,
and I have no CE4100 hardware. Please say if you would rather not be
listed there.

Booting: the vendor U-Boot (2022.01-MXL) starts a bzImage with the
standard boot protocol and passes the device tree as SETUP_DTB:

  tftpboot 0x8000000 mxl25641-hdk-6.dtb
  tftpboot 0x8200000 bzImage
  setenv fdtaddr 0x8000000
  setenv bootargs mem=4G
  zboot 0x8200000

mem=4G is required with this boot loader, its e820 map reports RAM
from 4 GiB to 17 GiB which the board does not have. The console is
taken from stdout-path.

Tested on a MxL25641-HDK-6 with v1 on top of next-20261127: boots
into a busybox shell from an initramfs with both CPUs online, serial
console input and output work, reboot resets the board through the
RCU restart handler. v2 changes only the order of properties in one
node and drops the clk fix from the series.

Checks run on v2: dt_binding_check and dtbs_check with W=12 and
DT_CHECKER_FLAGS=-m, dt-check-style --mode=stricter, yamllint -s with
the bindings' .yamllint, dtc with all checks as errors, and
checkpatch.pl --strict --codespell, all without findings.

Known limitations, to be addressed separately:
 - a panic or emergency restart hangs, as
   native_machine_emergency_restart() never reaches the restart
   handler of the reset controller
 - the kernel probes for a CMOS RTC which the SoC does not have, which
   costs about a second during boot; Andy pointed out that Intel MID
   has the same issue, and a common solution for both is the plan

Tool use: An LLM coding assistant (Claude Code) was used to find out
which of our downstream changes mainline still needs for a console
boot, by booting unmodified linux-next on the board and analysing the
failures, and it drafted the patches and changelogs of this series.
For v2 it also ran the checks listed above and drafted this cover
letter. I personally review every line of code before submission, and
test manually on the hardware, then add my SoB. LLM is producing
drafts queued for human review and submission.

Changes since v1:
 - patch 1 (clk: mxl: Look up the CGU regmap by device node) sent
   separately to the clk maintainers [1]
 - clocks and clock-names before interrupts in the ASC binding example
   and in the ASC node, following dts-coding-style.rst (found by
   Sashiko AI review)
 - HPET schema: Sebastian Andrzej Siewior as maintainer, and the schema
   listed in the HPET: x86 entry of MAINTAINERS
 - rebased onto soc/for-next

v1: https://lore.kernel.org/all/cover.1796234065.git.daniel@makrotopia.org/
[1] https://lore.kernel.org/all/5f5e0a86b98ba0100f44e61fc9c950e1578ff6f8.1796650756.git.daniel@makrotopia.org/

Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Daniel Golle (5):
  dt-bindings: serial: lantiq,asc: Add Lightning Mountain
  dt-bindings: timer: Convert intel,ce4100-hpet to DT schema
  dt-bindings: x86: Document MaxLinear Lightning Mountain
  x86/platform: Add MaxLinear Lightning Mountain SoC option
  x86/dts: Add MaxLinear MxL25641-HDK-6 board

 .../bindings/serial/lantiq,asc.yaml           | 46 ++++++++--
 .../bindings/timer/intel,ce4100-hpet.yaml     | 37 ++++++++
 .../devicetree/bindings/x86/maxlinear.yaml    | 29 +++++++
 .../devicetree/bindings/x86/timer.txt         |  6 --
 MAINTAINERS                                   |  7 ++
 arch/x86/Kconfig                              | 16 ++++
 arch/x86/boot/dts/Makefile                    |  2 +
 arch/x86/boot/dts/maxlinear/Makefile          |  2 +
 .../dts/maxlinear/lightning-mountain.dtsi     | 87 +++++++++++++++++++
 .../x86/boot/dts/maxlinear/mxl25641-hdk-6.dts | 26 ++++++
 arch/x86/boot/dts/maxlinear/urx641.dtsi       | 13 +++
 11 files changed, 257 insertions(+), 14 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml
 create mode 100644 Documentation/devicetree/bindings/x86/maxlinear.yaml
 delete mode 100644 Documentation/devicetree/bindings/x86/timer.txt
 create mode 100644 arch/x86/boot/dts/Makefile
 create mode 100644 arch/x86/boot/dts/maxlinear/Makefile
 create mode 100644 arch/x86/boot/dts/maxlinear/lightning-mountain.dtsi
 create mode 100644 arch/x86/boot/dts/maxlinear/mxl25641-hdk-6.dts
 create mode 100644 arch/x86/boot/dts/maxlinear/urx641.dtsi


base-commit: 95e3d33c69117b13561e96036d363f214225bce2
-- 
2.56.1
