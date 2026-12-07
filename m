Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661931;
	b=C9gkIGB4cdiCBEh/mQzuQwcmX8wP1BlwOF/3oCvxQzqcr9caAI1PSElda0UtQlA5eHb+
	 IKZnO1UFypKUc+55i5/vpf0IlWMORfaDgHlkaSz/Wkp9/4cdwsMJdT0CCrSgmt8VxOqcs
	 Stlc8hfrGn8jvTsqjLlfCzfI7jFwN10eZM6M6wBPHMxdcbGwwMNn/e1yhIMsYikNDZpbG
	 aGfbUd9EPAej2KB27OqG7xzAOwPJmqwxuEEgoZXVT/F18YiMP8OcHHgsbHeMcbA25gSay
	 oB8O7I+7K332wWJysLUW3Ly7u5qB15fOefiTc5D7prS9VnQ5dvotFnoOkrPdVzUfECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661931;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=BWt1yRziK9GaekvdUTQd5bwQeP4zhwmJYJIUUHMbmBQ=;
	b=TgpMaHpr3yELOYlOC38GpMUeJ+nzd7/SHnOFs2Gb28Jhmyc8FAeVPLh9Yq71Rm8c6A3q
	 3x0ckz2Cl4FAMGVYINl9uoAU+8PT4qZqwUrO54Xj1uVX7OyxUiwjjxgKe/OZFHBkvemBU
	 9zu7q8fSAnQYp7m5jjVeM4OQ7g9A/mQycz+yjT8fm+93p5b5FEKNTkabHJjhqIEefA9Go
	 kWpw40NrYDc7J1K28yGH+2O13fYfcNl6/+PgXds/xZrnyEkdrxOhsIe4Pe3d+VrMkE1+o
	 lpVF0yD4CVMK3tXbjFdezDudNuRNDrYiyO7aCMCVz9N5zb+ZrZnL+A2vMLS8eyEPOhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KbfENHFP;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360F0606A321;
	Mon,  7 Dec 2026 16:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 360F0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KbfENHFP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796661930; x=1828197930;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BWt1yRziK9GaekvdUTQd5bwQeP4zhwmJYJIUUHMbmBQ=;
  b=KbfENHFP0NF5NCNJDNmziZGHLMM+sVc16VnZrtYmFQIiM+jFIXGjFtHd
   t51JfGU34CkvOtoudFQkEwsRlZiKqFYsMsAsx4hHNFqUlHDJsxIkXqpmb
   1zZnacW+JbxDxmQpVy/WH1ImvHXeOKlz19sn35I9+czHNlt9xbt2NsJng
   4BTMnGhXdXFNma0r04xwpRdEPxEiRu/p5/OGXIfXqlj8AZaATldtY7g0P
   m7kurjRVa9ehz6oIeXR6imEtImR5Bm0b01KWlGAX967P/h2JWeUul5RI2
   lpm6uGs//IkhkpZm/m+vz5yC45mWodBN0A7VOsfrO/C4c67e3OnEbrr+z
   Q==;
X-CSE-ConnectionGUID: /L4ueliKSCqueRIL6VZgjQ==
X-CSE-MsgGUID: OgNPCyxXQCy68bLH3Pg1Aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5584791"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5584791"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:45:29 -0800
X-CSE-ConnectionGUID: WNV9H8u4Rg+rb8hSKTkhow==
X-CSE-MsgGUID: COaQxgLRTKyt8BXP+p3jjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15022769"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:45:25 -0800
Date: Mon, 7 Dec 2026 18:45:22 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v2 0/5] x86: Initial support for MaxLinear Lightning
 Mountain
Message-ID: <axbiosoWSsBQtE_Y@ashevche-desk.local>
References: <cover.1796654085.git.daniel@makrotopia.org>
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
In-Reply-To: <cover.1796654085.git.daniel@makrotopia.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 02:49:47PM +0000, Daniel Golle wrote:
> The MaxLinear (formerly Intel) Lightning Mountain SoCs, such as the
> URX641, are network processors built around Atom Airmont cores. They
> have no ACPI and no BIOS or UEFI: a U-Boot based boot loader passes a
> device tree to the kernel. Drivers for several of their peripherals
> have been in the tree for years (clk-lgm, reset-intel-gw, the Lantiq
> ASC UART, pinctrl-equilibrium, ...), while the tree has no device tree
> for any board using them.
> 
> This series adds what is needed to boot the MxL25641-HDK-6 reference
> board (URX641, two cores) into a shell on the serial console:
> 
>  - the "intel,lgm-asc" compatible, matched by the ASC driver, is
>    documented
>  - the HPET binding is converted to DT schema, so that the new device
>    tree passes dtbs_check without warnings
>  - root node compatibles, a platform Kconfig option and the device
>    trees themselves, in arch/x86/boot/dts
> 
> The clock controller only probes with a node which follows its binding
> once "clk: mxl: Look up the CGU regmap by device node" is applied. That
> fix was patch 1 of v1 and is now sent to the clk maintainers on its
> own [1]; the series builds and passes all checks without it.
> 
> The x86 device tree code already sets up the local APIC, the I/O APIC,
> the HPET and the secondary CPU from this device tree, no change is
> needed there.
> 
> As Krzysztof suggested, I would like the series to be merged through
> the SoC tree, as Documentation/process/maintainer-soc.rst describes
> for a new platform, and it is based on soc/for-next. Dave, Thomas,
> Ingo, Borislav: an Acked-by for the Kconfig patch would allow that.
> 
> The device trees are in arch/x86/boot/dts, where the dtbs, dtbs_check
> and dtbs_install targets find them, which Krzysztof named as the
> preferred place. arch/x86/platform/ce4100/falconfalls.dts stays where
> it is: nothing builds it today, most of its bindings are still in text
> form, so moving it would only add dtbs_check warnings for a board I
> cannot test, and Arnd has raised whether the CE4100 platform should
> stay at all.

And I said that it perhaps good to stay for a while, removal is easy.
The only problem for maintenance we have is related to serial 8250
driver as this platform uses a very specific callback quirk. Perhaps
we can get rid of it without messing up with other code.

> Sebastian, the converted HPET schema names you as its maintainer, as
> you added the device tree support of x86 and the CE4100 device tree,
> and I have no CE4100 hardware. Please say if you would rather not be
> listed there.
> 
> Booting: the vendor U-Boot (2022.01-MXL) starts a bzImage with the
> standard boot protocol and passes the device tree as SETUP_DTB:
> 
>   tftpboot 0x8000000 mxl25641-hdk-6.dtb
>   tftpboot 0x8200000 bzImage
>   setenv fdtaddr 0x8000000
>   setenv bootargs mem=4G
>   zboot 0x8200000
> 
> mem=4G is required with this boot loader, its e820 map reports RAM
> from 4 GiB to 17 GiB which the board does not have. The console is
> taken from stdout-path.
> 
> Tested on a MxL25641-HDK-6 with v1 on top of next-20261127: boots
> into a busybox shell from an initramfs with both CPUs online, serial
> console input and output work, reboot resets the board through the
> RCU restart handler. v2 changes only the order of properties in one
> node and drops the clk fix from the series.
> 
> Checks run on v2: dt_binding_check and dtbs_check with W=12 and
> DT_CHECKER_FLAGS=-m, dt-check-style --mode=stricter, yamllint -s with
> the bindings' .yamllint, dtc with all checks as errors, and
> checkpatch.pl --strict --codespell, all without findings.
> 
> Known limitations, to be addressed separately:
>  - a panic or emergency restart hangs, as
>    native_machine_emergency_restart() never reaches the restart
>    handler of the reset controller
>  - the kernel probes for a CMOS RTC which the SoC does not have, which
>    costs about a second during boot; Andy pointed out that Intel MID
>    has the same issue, and a common solution for both is the plan

-- 
With Best Regards,
Andy Shevchenko


