Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711437;
	b=OseL9EPhBqA6gwYkxeoQsYHACyKxCV1jhLeocvmU8Hf891gHnhnUoUqKtaS+qLAxE2c6
	 TRwKElgw+UjAJFfKG01mwziU1yPBXAamoGTNn5N37kp3ay/VYpVJLPVgtiBfD+eE7jYXD
	 CfF1kG6S+whvP/Ydk4KxUtGtVW6/0Noln0W+rxopKSdhx0coclwAM/kLp3KeGNtPE9Pho
	 47S5uBdQ0THaiQDc6+f7BUYoEzLmJdqQCL8IIGWP89HRbcGq5Bg39nrpldwpXXEYGuPuk
	 wpLy7JS+Um0N4dWLr48oCrHMJNc2agGcgqOJxI9PJfUOcwPX4Ka+8+sdQTSMVVHzqjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711437;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ywmKzSWOwXcstU0anY+boOc8vKXDjwH6DM3LHIFBGuA=;
	b=Gprx5aysbbzXytgxerFHzNhuIhAFauYt6c8CWGurmRKxLYs0dVIg3ogYxorkbcjdyGUp
	 isTVjhKJMiHkZkIz40V+N9iW1tRd8YkbyaW7q2+/fo27CZFzBWUQlHPid5DwF+XARw1CP
	 DbgGXREszRwBEYLgfvoICRdOj7mL7krLzkPrskrzk8eQbsyZv/qGncvXVvAdudBcMvhrI
	 k1dBTU3QdxUkLcncpYmzXGaZi0mRwtR0DlAJg0O72Jxjx3HQPfwjSHuVwRbiugJsiUpUK
	 z1/kZ+BHdSuWegaang175zmFyMYBw2uyKV4nLN+WN+xBkOhMYRhmzGRnP+V+nTMmFAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="lU+Joc/x";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF993606A337
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 20:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF993606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lU+Joc/x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797711436; x=1829247436;
  h=date:from:to:cc:subject:message-id;
  bh=ywmKzSWOwXcstU0anY+boOc8vKXDjwH6DM3LHIFBGuA=;
  b=lU+Joc/xjelkHeUT9QlyeVeDXOsg/w4s3o+9zOusBPyDdiiVCTRzfoYZ
   wOOfAqlIKVMRNy7TtijbaG59GmkwGioHyDNX79ayMmZDRMbRZt6pZGL/8
   WFxiCrzPsS4lcxUeUW9r0Uwy5WTqYY6X1voEDXdVE8Qa/K1u4QPh18Cnk
   CEqiNqaPK1Y7vduiErwcfXfTo5WJEsrRKlX7knfErkW1L5LkRt0vOPoer
   qqAZUILeOBG5dl4pnmS1jg1pupAU8/NCRlVJaeLztKmM2jSC/bPb7pdeH
   AtYknEfVfRABTCmDuOkH64HgP0O9p1V72QbS+MrKPlacSxvitO69s1pQY
   A==;
X-CSE-ConnectionGUID: gfBInER5T/OCl+gGeYdRMA==
X-CSE-MsgGUID: erFKJx6yRumUXK+GHSP4oA==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6852821"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6852821"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 12:17:15 -0800
X-CSE-ConnectionGUID: 7YHfzxamRzadJ0es+fvAfw==
X-CSE-MsgGUID: TgHYqY5fQTSS1h76UeiBKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18617199"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 19 Dec 2026 12:17:14 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf0rf-00000000Tu1-3DLL;
	Sat, 19 Dec 2026 20:17:11 +0000
Date: Sun, 20 Dec 2026 04:16:27 +0800
From: kernel test robot <lkp@intel.com>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: linux-serial@vger.kernel.org
Subject: [tty:tty-testing] BUILD SUCCESS WITH UNVERIFIED WARNING
 c8b3ebc879ac946457c9c316eec02c249f79c07d
Message-ID: <20261220041627.uncOj6KX-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
branch HEAD: c8b3ebc879ac946457c9c316eec02c249f79c07d  serial: 8250_dw: configure RX trigger thresholds for Octeon

Unverified Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261204133546.sGU5VGIL-lkp@intel.com

    drivers/tty/vt/vt.c:2273 csi_RQM() warn: format string contains unusual character '\x1b'

Warning ids grouped by kconfigs:

recent_errors
|-- arc-randconfig-2200-20261218
|   `-- drivers-tty-vt-vt.c-csi_RQM()-warn:format-string-contains-unusual-character-x1b
|-- arm64-randconfig-2200-20261218
|   `-- drivers-tty-vt-vt.c-csi_RQM()-warn:format-string-contains-unusual-character-x1b
|-- microblaze-randconfig-2200-20261219
|   `-- drivers-tty-vt-vt.c-csi_RQM()-warn:format-string-contains-unusual-character-x1b
|-- nios2-randconfig-2200-20261218
|   `-- drivers-tty-vt-vt.c-csi_RQM()-warn:format-string-contains-unusual-character-x1b
|-- openrisc-randconfig-2200-20261218
|   `-- drivers-tty-vt-vt.c-csi_RQM()-warn:format-string-contains-unusual-character-x1b
|-- powerpc64-randconfig-2200-20261218
|   `-- drivers-tty-vt-vt.c-csi_RQM()-warn:format-string-contains-unusual-character-x1b
|-- riscv-randconfig-2200-20261218
|   `-- drivers-tty-vt-vt.c-csi_RQM()-warn:format-string-contains-unusual-character-x1b
`-- x86_64-randconfig-2200-20261219
    `-- drivers-tty-vt-vt.c-csi_RQM()-warn:format-string-contains-unusual-character-x1b

elapsed time: 2926m

configs tested: 324
configs skipped: 2

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261218    gcc-8.5.0
alpha        randconfig-2000-20261219    gcc-15.3.0
alpha        randconfig-2001-20261218    gcc-16.2.0
alpha        randconfig-2001-20261219    gcc-13.5.0
alpha        randconfig-2200-20261219    gcc-13.5.0 smatch
alpha       randconfig-r2103-20261218    gcc-12.5.0 cocci
arc                       allnoconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc         nsimosci_hs_smp_defconfig    gcc-16.2.0
arc          randconfig-2000-20261218    gcc-10.5.0
arc          randconfig-2000-20261219    gcc-11.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2001-20261219    gcc-8.5.0
arc          randconfig-2002-20261218    gcc-10.5.0
arc          randconfig-2002-20261219    gcc-11.5.0
arc          randconfig-2003-20261218    gcc-12.5.0
arc          randconfig-2003-20261219    gcc-9.5.0
arc          randconfig-2004-20261218    gcc-10.5.0
arc          randconfig-2004-20261219    gcc-11.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2005-20261219    gcc-13.5.0
arc          randconfig-2006-20261218    gcc-8.5.0
arc          randconfig-2006-20261219    gcc-11.5.0
arc          randconfig-2007-20261218    gcc-8.5.0
arc          randconfig-2007-20261219    gcc-9.5.0
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc          randconfig-2200-20261219    gcc-13.5.0 smatch
arc         randconfig-r2103-20261219    gcc-16.2.0 cocci
arc         randconfig-r2105-20261219    gcc-10.5.0 cocci
arm                       allnoconfig    gcc-16.2.0
arm             am200epdkit_defconfig    clang-24
arm                 assabet_defconfig    clang-24
arm                 axm55xx_defconfig    clang-21
arm                         defconfig    clang-20
arm              footbridge_defconfig    clang-24
arm                 mv78xx0_defconfig    clang-22
arm          randconfig-2000-20261219    gcc-10.5.0
arm          randconfig-2001-20261219    clang-22
arm          randconfig-2002-20261219    gcc-8.5.0
arm          randconfig-2003-20261218    gcc-14.4.0
arm          randconfig-2003-20261219    gcc-11.5.0
arm          randconfig-2004-20261218    clang-23
arm          randconfig-2004-20261219    gcc-13.5.0
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2005-20261219    clang-24
arm          randconfig-2006-20261218    clang-24
arm          randconfig-2006-20261219    gcc-8.5.0
arm          randconfig-2200-20261219    gcc-15.3.0 smatch
arm         randconfig-r2101-20261218    clang-18   cocci
arm         randconfig-r2102-20261218    clang-24   cocci
arm         randconfig-r2104-20261219    gcc-16.2.0 cocci
arm                 socfpga_defconfig    gcc-16.2.0
arm                  sp7021_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261219    clang-19
arm64        randconfig-2001-20261219    clang-21
arm64        randconfig-2002-20261219    gcc-16.2.0
arm64        randconfig-2003-20261219    gcc-9.5.0
arm64        randconfig-2004-20261219    gcc-9.5.0
arm64        randconfig-2005-20261219    gcc-9.5.0
arm64        randconfig-2006-20261219    gcc-9.5.0
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64        randconfig-2200-20261219    clang-17   smatch
arm64       randconfig-r2100-20261218    clang-17   cocci
arm64       randconfig-r2101-20261219    gcc-16.2.0 cocci
arm64       randconfig-r2300-20261219    gcc-14.4.0 sparse
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2000-20261219    gcc-11.5.0
csky         randconfig-2001-20261218    gcc-12.5.0
csky         randconfig-2001-20261219    gcc-16.2.0
csky         randconfig-2002-20261219    gcc-9.5.0
csky         randconfig-2003-20261219    gcc-9.5.0
csky         randconfig-2200-20261219    gcc-13.5.0 smatch
csky        randconfig-r2100-20261219    gcc-16.2.0 cocci
csky        randconfig-r2102-20261219    gcc-16.2.0 cocci
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261219    clang-24
hexagon      randconfig-2001-20261218    clang-20
hexagon      randconfig-2001-20261219    clang-24
hexagon      randconfig-2002-20261219    clang-24
hexagon      randconfig-2003-20261219    clang-23
hexagon      randconfig-2200-20261218    clang-24   smatch
hexagon      randconfig-2200-20261219    clang-23   smatch
hexagon     randconfig-r2104-20261218    clang-18   cocci
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-23
i386         randconfig-2000-20261219    gcc-14
i386         randconfig-2001-20261219    clang-23
i386         randconfig-2002-20261219    gcc-14
i386         randconfig-2003-20261219    clang-23
i386         randconfig-2004-20261219    clang-23
i386         randconfig-2005-20261219    gcc-14
i386         randconfig-2006-20261219    clang-23
i386         randconfig-2007-20261219    gcc-14
i386         randconfig-2008-20261219    clang-23
i386         randconfig-2009-20261219    clang-23
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2010-20261219    clang-23
i386         randconfig-2011-20261219    gcc-14
i386         randconfig-2012-20261219    clang-23
i386         randconfig-2100-20261219    gcc-14     cocci
i386         randconfig-2101-20261219    gcc-14     cocci
i386         randconfig-2102-20261219    gcc-12     cocci
i386         randconfig-2103-20261219    gcc-14     cocci
i386         randconfig-2104-20261219    clang-23   cocci
i386         randconfig-2105-20261219    gcc-14     cocci
i386         randconfig-2200-20261218    gcc-14     smatch
i386         randconfig-2200-20261219    clang-23   smatch
i386        randconfig-r2106-20261219    clang-23   cocci
i386        randconfig-r2107-20261219    gcc-14     cocci
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261218    gcc-16.2.0
loongarch    randconfig-2000-20261219    gcc-16.2.0
loongarch    randconfig-2001-20261218    gcc-16.2.0
loongarch    randconfig-2001-20261219    clang-24
loongarch    randconfig-2002-20261219    clang-24
loongarch    randconfig-2003-20261219    gcc-16.2.0
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261219    clang-21   smatch
loongarch   randconfig-r2109-20261219    clang-18   cocci
loongarch   randconfig-r2110-20261219    gcc-13.5.0 cocci
loongarch   randconfig-r2304-20261219    gcc-12.5.0 sparse
m68k                      allnoconfig    gcc-16.2.0
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261218    gcc-11.5.0
m68k         randconfig-2000-20261219    gcc-14.4.0
m68k         randconfig-2001-20261218    gcc-9.5.0
m68k         randconfig-2001-20261219    gcc-8.5.0
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k         randconfig-2200-20261219    gcc-16.2.0 smatch
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261218    gcc-8.5.0
microblaze   randconfig-2000-20261219    gcc-11.5.0
microblaze   randconfig-2001-20261218    gcc-16.2.0
microblaze   randconfig-2001-20261219    gcc-13.5.0
microblaze   randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze  randconfig-r2306-20261218    gcc-8.5.0  sparse
microblaze  randconfig-r2308-20261219    gcc-8.5.0  sparse
mips                      allnoconfig    gcc-16.2.0
mips                bcm63xx_defconfig    clang-24
mips         randconfig-2000-20261219    gcc-13.5.0
mips         randconfig-2001-20261219    clang-24
mips         randconfig-2002-20261219    gcc-9.5.0
mips         randconfig-2200-20261219    gcc-8.5.0  smatch
mips        randconfig-r2100-20261219    gcc-16.2.0 cocci
mips        randconfig-r2102-20261219    clang-24   cocci
nios2                    alldefconfig    clang-24
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261218    gcc-10.5.0
nios2        randconfig-2000-20261219    gcc-8.5.0
nios2        randconfig-2001-20261218    gcc-11.5.0
nios2        randconfig-2001-20261219    gcc-8.5.0
nios2        randconfig-2002-20261219    gcc-11.5.0
nios2        randconfig-2003-20261219    gcc-8.5.0
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2        randconfig-2200-20261219    gcc-8.5.0  smatch
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261219    gcc-16.2.0
openrisc     randconfig-2001-20261219    gcc-16.2.0
openrisc     randconfig-2002-20261219    gcc-11.5.0
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc     randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc    randconfig-r2104-20261219    gcc-16.2.0 cocci
openrisc    randconfig-r2108-20261219    gcc-12.5.0 cocci
openrisc    randconfig-r2303-20261219    gcc-12.5.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261219    gcc-9.5.0
parisc       randconfig-2001-20261218    gcc-14.4.0
parisc       randconfig-2001-20261219    gcc-15.3.0
parisc       randconfig-2002-20261219    gcc-9.5.0
parisc       randconfig-2003-20261219    gcc-15.3.0
parisc       randconfig-2200-20261219    gcc-15.3.0 smatch
parisc      randconfig-r2105-20261219    gcc-16.2.0 cocci
parisc      randconfig-r2304-20261219    gcc-12.5.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc             mpc5200_defconfig    clang-24
powerpc         mpc836x_rdk_defconfig    clang-24
powerpc          mpc866_ads_defconfig    clang-24
powerpc      randconfig-2000-20261218    gcc-15.3.0
powerpc      randconfig-2000-20261219    clang-24
powerpc      randconfig-2001-20261218    clang-24
powerpc      randconfig-2001-20261219    clang-24
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2002-20261219    clang-24
powerpc      randconfig-2003-20261219    clang-17
powerpc      randconfig-2004-20261219    gcc-14.4.0
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc      randconfig-2200-20261219    clang-23   smatch
powerpc64    randconfig-2000-20261218    clang-17
powerpc64    randconfig-2000-20261219    clang-24
powerpc64    randconfig-2001-20261218    gcc-15.3.0
powerpc64    randconfig-2001-20261219    clang-24
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2002-20261219    clang-24
powerpc64    randconfig-2003-20261219    gcc-14.4.0
powerpc64    randconfig-2004-20261219    clang-23
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261219    clang-21   smatch
riscv                       defconfig    clang-19
riscv        randconfig-2006-20261219    gcc-16.2.0
riscv        randconfig-2007-20261219    gcc-16.2.0
riscv        randconfig-2200-20261218    clang-17   smatch
riscv        randconfig-2200-20261219    gcc-12.5.0 smatch
s390                        defconfig    clang-23
s390         randconfig-2000-20261218    gcc-11.5.0
s390         randconfig-2000-20261219    gcc-12.5.0
s390         randconfig-2001-20261218    clang-24
s390         randconfig-2001-20261219    gcc-12.5.0
s390         randconfig-2002-20261218    clang-24
s390         randconfig-2002-20261219    gcc-12.5.0
s390         randconfig-2003-20261218    gcc-13.5.0
s390         randconfig-2003-20261219    gcc-12.5.0
s390         randconfig-2004-20261218    gcc-11.5.0
s390         randconfig-2004-20261219    gcc-12.5.0
s390         randconfig-2005-20261218    clang-24
s390         randconfig-2005-20261219    gcc-12.5.0
s390         randconfig-2006-20261219    gcc-16.2.0
s390         randconfig-2007-20261219    gcc-16.2.0
s390         randconfig-2200-20261218    clang-17   smatch
s390         randconfig-2200-20261219    clang-17   smatch
s390        randconfig-r2101-20261219    clang-17   cocci
s390        randconfig-r2305-20261219    clang-21   sparse
s390        randconfig-r2306-20261219    gcc-16.2.0 sparse
sh                          defconfig    gcc-16.2.0
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2000-20261219    gcc-16.2.0
sh           randconfig-2001-20261218    gcc-12.5.0
sh           randconfig-2001-20261219    gcc-16.2.0
sh           randconfig-2002-20261218    gcc-14.4.0
sh           randconfig-2002-20261219    gcc-16.2.0
sh           randconfig-2003-20261218    gcc-12.5.0
sh           randconfig-2003-20261219    gcc-16.2.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2004-20261219    gcc-16.2.0
sh           randconfig-2005-20261218    gcc-16.2.0
sh           randconfig-2005-20261219    gcc-16.2.0
sh           randconfig-2006-20261219    gcc-16.2.0
sh           randconfig-2007-20261219    gcc-16.2.0
sh           randconfig-2200-20261219    gcc-13.5.0 smatch
sh          randconfig-r2105-20261218    gcc-16.2.0 cocci
sh                   se7750_defconfig    clang-24
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261219    gcc-15.3.0
sparc        randconfig-2001-20261219    gcc-8.5.0
sparc        randconfig-2002-20261218    gcc-16.2.0
sparc        randconfig-2002-20261219    gcc-11.5.0
sparc        randconfig-2003-20261218    gcc-8.5.0
sparc        randconfig-2003-20261219    gcc-13.5.0
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc        randconfig-2200-20261219    gcc-16.2.0 smatch
sparc       randconfig-r2111-20261219    gcc-8.5.0  cocci
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261219    clang-24
sparc64      randconfig-2001-20261219    clang-23
sparc64      randconfig-2002-20261218    gcc-15.3.0
sparc64      randconfig-2002-20261219    clang-20
sparc64      randconfig-2003-20261218    clang-24
sparc64      randconfig-2003-20261219    gcc-16.2.0
sparc64      randconfig-2200-20261219    clang-24   smatch
sparc64     randconfig-r2308-20261218    gcc-9.5.0  sparse
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261219    clang-24
um           randconfig-2001-20261218    clang-24
um           randconfig-2001-20261219    gcc-14
um           randconfig-2002-20261218    gcc-13
um           randconfig-2002-20261219    gcc-14
um           randconfig-2003-20261218    clang-17
um           randconfig-2003-20261219    gcc-14
um           randconfig-2200-20261218    clang-17   smatch
um           randconfig-2200-20261219    gcc-14     smatch
um                   x86_64_defconfig    clang-24
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261218    gcc-14
x86_64       randconfig-2000-20261219    gcc-14
x86_64       randconfig-2001-20261218    clang-23
x86_64       randconfig-2001-20261219    gcc-14
x86_64       randconfig-2002-20261218    clang-23
x86_64       randconfig-2002-20261219    gcc-14
x86_64       randconfig-2003-20261218    gcc-14
x86_64       randconfig-2003-20261219    gcc-14
x86_64       randconfig-2004-20261218    clang-23
x86_64       randconfig-2004-20261219    gcc-14
x86_64       randconfig-2005-20261218    gcc-14
x86_64       randconfig-2005-20261219    gcc-14
x86_64       randconfig-2006-20261219    clang-23
x86_64       randconfig-2007-20261219    gcc-14
x86_64       randconfig-2008-20261219    clang-23
x86_64       randconfig-2009-20261219    clang-23
x86_64       randconfig-2010-20261219    gcc-14
x86_64       randconfig-2011-20261219    gcc-14
x86_64       randconfig-2100-20261219    gcc-14     cocci
x86_64       randconfig-2101-20261219    gcc-14     cocci
x86_64       randconfig-2102-20261219    gcc-14     cocci
x86_64       randconfig-2103-20261219    gcc-14     cocci
x86_64       randconfig-2104-20261219    gcc-14     cocci
x86_64       randconfig-2105-20261219    gcc-14     cocci
x86_64       randconfig-2200-20261219    clang-23   smatch
x86_64      randconfig-r2309-20261219    gcc-14     sparse
x86_64      randconfig-r2310-20261219    clang-23   sparse
x86_64                       rhel-9.4    gcc-14
x86_64                  rhel-9.4-func    gcc-14
x86_64            rhel-9.4-kselftests    gcc-14
xtensa       randconfig-2000-20261219    gcc-9.5.0
xtensa       randconfig-2001-20261218    gcc-8.5.0
xtensa       randconfig-2001-20261219    gcc-15.3.0
xtensa       randconfig-2002-20261218    gcc-12.5.0
xtensa       randconfig-2003-20261218    gcc-10.5.0
xtensa       randconfig-2003-20261219    gcc-15.3.0
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa      randconfig-r2103-20261219    gcc-8.5.0  cocci
xtensa      randconfig-r2311-20261219    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
