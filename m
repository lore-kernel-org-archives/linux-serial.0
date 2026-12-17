Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471967;
	b=EDaJibsNaQ1Ivv3Oy/BA38hNS6rrRByApYMRcgqH+uO6B3dLe/+NOHMB3OjltwKGAOpW
	 bNYYYaT9DEpPEyhZ6cf2yv0NgYnjCz4DQhYO0W3pmidgdPohJkUpVkho9yxg/5Kh05NiK
	 O93EwT8cdk6dwmyMImEZoZ07UGNkYlsuPUJS3OcOhOsN/kIyts88fiGduV43tQJ9jHvDJ
	 jVZXpPwHQ6sJrjcl+n4X55cIIAPWn2TJ43J08MIiOHghtfvsc+Mg8Qz1HIY2gMRP3benm
	 QDEuUpom5XYsPLBEpW7GT2sXmr5/LwgHxiUemhAY3bVFcOtCuBSBC9yxb5gejTveQvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471967;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=sCVpIaRdii2vFXrv4Kvdetv0iSnCJZ2lIYUirJ0AI+s=;
	b=3FzbOnwtYRxuWUugqt64dc/yJQFJMkqWUXWlqOqpEdVTnsO9YeLKhWKbVTr84t8VQIVq
	 2+eCPo1QBtjrnhi01QqSt9KSb+7mUABJGPrxkVMNoaBBuIwZ21oYVoWByRtC56dhn/mZJ
	 dgQdVNmb0Q22mWfqZzCYZ1YAWw6byYe7a/rEsRIRb0xzk4DLBJ71wfHhG6zA0LFPnPj5y
	 W6jhm14AAz8aMxjb45DTcWs7eBc3MO+lORTK/z2D7uMFmqyrg4gg116MUV5li42auO4EZ
	 rUUBi7FDZNTpK0/I3/mBfpyoJgvuiCuN9eV+3ZX8fHVJazovkFAkRGkxz07qJI289SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88A2606A320;
	Thu, 17 Dec 2026 01:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E88A2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xdyy6-000000008PB-0gWw;
	Thu, 17 Dec 2026 01:45:50 +0000
Date: Thu, 17 Dec 2026 01:45:43 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Rahul Tanwar <rtanwar@maxlinear.com>,
	John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>, Krzysztof Kozlowski <krzk@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v3 0/7] x86: Initial support for MaxLinear Lightning Mountain
Message-ID: <cover.1797469863.git.daniel@makrotopia.org>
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
 - SoC-specific compatibles for the HPET, the I/O APIC and the local
   APIC, with the CE4100 ones as fallback
 - root node compatibles, a platform Kconfig option and the device
   trees themselves, in arch/x86/boot/dts

The clock controller only probes with a node which follows its binding
once "clk: mxl: Look up the CGU regmap by device node" [1] is applied,
which is in clk-next and in linux-next since next-20261208. The series
builds and passes all checks without it.

The x86 device tree code already sets up the local APIC, the I/O APIC,
the HPET and the secondary CPU from this device tree, and it finds them
by their CE4100 fallback compatibles, so no change is needed there.

As Krzysztof suggested, I would like the series to be merged through
the SoC tree, as Documentation/process/maintainer-soc.rst describes
for a new platform, and it is based on soc/for-next. Dave, Thomas,
Ingo, Borislav: an Acked-by for the Kconfig patch would allow that.

The device trees are in arch/x86/boot/dts, where the dtbs, dtbs_check
and dtbs_install targets find them, which Krzysztof named as the
preferred place. arch/x86/platform/ce4100/falconfalls.dts stays where
it is: nothing builds it today, most of its bindings are still in text
form, so moving it would only add dtbs_check warnings for a board I
cannot test. Arnd has raised whether the CE4100 platform should stay
at all; Andy would keep it for a while, as removing it later is easy,
and its only maintenance cost is a quirk callback in the 8250 driver.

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

Tested on a MxL25641-HDK-6 with v3 on top of soc/for-next plus "clk:
mxl: Look up the CGU regmap by device node" from clk-next: boots with
the procedure above into a busybox shell from an initramfs with both
CPUs online, serial console input and output work, reboot resets the
board through the RCU restart handler. The local APIC, the I/O APIC and
the HPET are set up from their nodes, with the local APIC deadline
timer as clockevent device. With TSC and with HPET as clocksource, the
board's CLOCK_MONOTONIC stayed within 1 ppm of an NTP disciplined host
over 15 minutes each, measured over the serial console, and a sleep of
60 s lasted 60 s. The CGU reports its 40 MHz reference and the 2496 MHz
PLL that matches the TSC frequency.

Checks run on v3: dt_binding_check and dtbs_check with W=12 and
DT_CHECKER_FLAGS=-m, dt-check-style --mode=stricter, yamllint -s with
the bindings' .yamllint, dtc with all checks as errors, and
checkpatch.pl --strict --codespell, without findings in what the series
adds. dt-check-style reports unused labels in the examples the two APIC
schemas already have, which v3 leaves as they are.

Dave, Andy: the Kconfig help now names the SoCs, the devices and
distributions they are used in, and says that no other x86 machine
needs the option. It dates their commercial introduction to 2022, when
MaxLinear announced the URX850, URX851 and URX641 (MxL25641) as
available [2]. The design is older: Intel posted the first drivers for
it in 2019, before MaxLinear took over Intel's Home Gateway Platform
Division in 2020 [3].

Conor: the HPET, I/O APIC and local APIC nodes now carry
intel,lgm-hpet, intel,lgm-ioapic and intel,lgm-lapic, documented by two
new patches, with the CE4100 compatibles as fallback.

Known limitations, to be addressed separately:
 - a panic or emergency restart hangs, as
   native_machine_emergency_restart() never reaches the restart
   handler of the reset controller
 - the kernel probes for a CMOS RTC which the SoC does not have, which
   costs about a second during boot; Andy pointed out that Intel MID
   has the same issue, and a common solution for both is the plan

Tool use: An LLM coding assistant (Claude Code) was used to find out
which of our downstream changes mainline still needs for a console boot,
by booting unmodified linux-next on the board and analysing the
failures, and it drafted the patches and changelogs of this series.
I personally review every line of code before submission, and test
manually on the hardware, then add my SoB. LLM is producing drafts
queued for human review and submission.

Changes since v2:
 - Acked-by from Conor on the ASC binding, the HPET conversion and the
   root node binding
 - new patches with SoC-specific compatibles for the HPET and for the
   I/O APIC and local APIC, falling back to the CE4100 ones, used by
   the device tree (Conor Dooley)
 - Kconfig help: the SoC product names, their year of introduction, the
   devices and distributions using them, and that no other x86 machine
   needs the option (Dave Hansen)
 - rebased onto current soc/for-next

Changes since v1:
 - patch 1 (clk: mxl: Look up the CGU regmap by device node) sent
   separately to the clk maintainers [1]
 - clocks and clock-names before interrupts in the ASC binding example
   and in the ASC node, following dts-coding-style.rst (found by
   Sashiko AI review)
 - HPET schema: Sebastian Andrzej Siewior as maintainer, and the schema
   listed in the HPET: x86 entry of MAINTAINERS
 - rebased onto soc/for-next

v2: https://lore.kernel.org/all/cover.1796654085.git.daniel@makrotopia.org/
v1: https://lore.kernel.org/all/cover.1796234065.git.daniel@makrotopia.org/
[1] https://lore.kernel.org/all/5f5e0a86b98ba0100f44e61fc9c950e1578ff6f8.1796650756.git.daniel@makrotopia.org/
[2] https://www.cnx-software.com/2022/09/09/maxlinear-anywan-urx850-urx851-mxl25641-intel-atom-socs-target-broadband-routers-and-gateways/
[3] https://www.phoronix.com/news/Lightning-Mountain-Code-2021

Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Daniel Golle (7):
  dt-bindings: serial: lantiq,asc: Add Lightning Mountain
  dt-bindings: timer: Convert intel,ce4100-hpet to DT schema
  dt-bindings: timer: intel,ce4100-hpet: Add LGM compatible
  dt-bindings: interrupt-controller: Add LGM APIC compatibles
  dt-bindings: x86: Document MaxLinear Lightning Mountain
  x86/platform: Add MaxLinear Lightning Mountain SoC option
  x86/dts: Add MaxLinear MxL25641-HDK-6 board

 .../intel,ce4100-ioapic.yaml                  |  6 +-
 .../intel,ce4100-lapic.yaml                   |  6 +-
 .../bindings/serial/lantiq,asc.yaml           | 46 ++++++++--
 .../bindings/timer/intel,ce4100-hpet.yaml     | 41 +++++++++
 .../devicetree/bindings/x86/maxlinear.yaml    | 29 +++++++
 .../devicetree/bindings/x86/timer.txt         |  6 --
 MAINTAINERS                                   |  7 ++
 arch/x86/Kconfig                              | 22 +++++
 arch/x86/boot/dts/Makefile                    |  2 +
 arch/x86/boot/dts/maxlinear/Makefile          |  2 +
 .../dts/maxlinear/lightning-mountain.dtsi     | 87 +++++++++++++++++++
 .../x86/boot/dts/maxlinear/mxl25641-hdk-6.dts | 26 ++++++
 arch/x86/boot/dts/maxlinear/urx641.dtsi       | 13 +++
 13 files changed, 277 insertions(+), 16 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml
 create mode 100644 Documentation/devicetree/bindings/x86/maxlinear.yaml
 delete mode 100644 Documentation/devicetree/bindings/x86/timer.txt
 create mode 100644 arch/x86/boot/dts/Makefile
 create mode 100644 arch/x86/boot/dts/maxlinear/Makefile
 create mode 100644 arch/x86/boot/dts/maxlinear/lightning-mountain.dtsi
 create mode 100644 arch/x86/boot/dts/maxlinear/mxl25641-hdk-6.dts
 create mode 100644 arch/x86/boot/dts/maxlinear/urx641.dtsi


base-commit: 626ed05adee16f2fe21787e602add4e2ba0c07d1
-- 
2.56.1
