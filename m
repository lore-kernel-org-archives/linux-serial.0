Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079505;
	b=pCgyFFwWk7/rVjc5jFvIl0T2nZOWgwQJEKDAKfUt51uLqXeTrRQgxylqgMrwjDim/Eoo
	 9XGQbD0b78LZeAv3v0EChpvzmPIG4AlqlDkA5FwA4KkrF1Aufr7TYF65Kf6BnTizcqjTe
	 f1p3iJT9Is7BNwr5qXmHRB0uxCqgwPUBy79Xg2i8lYy0LUGfHDIE66qUyo1yzFDLQ49/S
	 W7XmIvWq9onulZTUQB69bvTRLk59SrTrYAgH5dWkTl/yDZo5QUxHOxss4d4qk5jnKVg4O
	 Pd420VwL4EokelmqOGBlLmJXjfTX0Joq1jN8+YWrDkp1k/UAV0ps7TWBICS9PgtHwGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079505;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BG207iD6PEFO6H07JOCkUJOO/Qrhq0lDIoP217KB4t8=;
	b=FBJyi4tJBof9eGqJQ7t3CAyY8vUqCnYQqhLMOgzvaeRrENb8rYk1V85O3QFs3gaQF337
	 KcLYabbqMSqLJJglWmCcTSjUcNpatzb4l3aScbV2ihNOBjkBR+YeBfMR4QJRltttBdSw+
	 APGmmtvt4Qm4y4FgjLdxxutsXHFsHLMp4G9OzSzKocByKQwslaGUzgQX3kq+wQLtXMQH9
	 zi8VWZOsqi5uq3f05e36p0laJSWIUmlyFs3tDEoP3gkWG3KSewhl4oEtZ5G2TIBFUvhH0
	 FWA87GYFaVQmGJN4hl+pqeSj/e5/DWEgPDMe1v83dg9aPTqgux0ZRuYZJOFWn99JJFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R8aBSfUV;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E17606A32F
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 12:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E17606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R8aBSfUV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797079506; x=1828615506;
  h=date:from:to:cc:subject:message-id;
  bh=BG207iD6PEFO6H07JOCkUJOO/Qrhq0lDIoP217KB4t8=;
  b=R8aBSfUVCOUDP9TxypmOXk1EteVWcJeO9zSqGqJ4c7OM1XwOwPsW4fvj
   CUk4xgf+b22LkZqgBgc7eX7SO9tlCFA8ICQPhqDMYyY/OZtun3rg4xr8b
   ZHf2wClrB7Fi7HLlwFRMewkQKmMvcs/VOD6QKO0TdQPRjKriA6DRi8FrW
   MYG83hRj5uOwgYOtubxpdPLgjDVMtC8cX7VgmvIFjWk5spRNArU6guWDw
   O4uyMyxloYlaKGjnqszFpHhZ+JXX+mt4dPNHjrM3Nrh0Hnr7rDNsdR6zP
   aZ7cJ9qMNDmi9238Nh586yWMkzs0VhM9E6rdts5LwkYi0ZNcs9+FqxhDP
   g==;
X-CSE-ConnectionGUID: dvg/p/d2RUiJCHNYONz/uw==
X-CSE-MsgGUID: fuW0YsLyRc+OE5EJ6uDxvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5935849"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="5935849"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 04:45:04 -0800
X-CSE-ConnectionGUID: GSq7QhXDS66Vt1YQBUTiaw==
X-CSE-MsgGUID: SmE9rJzkQr6YQOVCkfv/Fg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16683088"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 12 Dec 2026 04:45:02 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcMTD-00000000Ckq-3ZCD;
	Sat, 12 Dec 2026 12:44:59 +0000
Date: Sat, 12 Dec 2026 20:44:48 +0800
From: kernel test robot <lkp@intel.com>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: linux-serial@vger.kernel.org
Subject: [tty:tty-testing] BUILD SUCCESS
 9fad79584d4dfea535eb3c43a83d2ed639a6537f
Message-ID: <20261212204448.2ZBzY5iH-lkp@intel.com>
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
branch HEAD: 9fad79584d4dfea535eb3c43a83d2ed639a6537f  tty: introduce and use tty_close()

elapsed time: 1541m

configs tested: 741
configs skipped: 19

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                        allnoconfig    gcc-16.2.0
alpha                       allyesconfig    gcc-16.2.0
alpha                          defconfig    gcc-16.2.0
alpha           randconfig-2000-20261211    gcc-8.5.0
alpha           randconfig-2000-20261212    gcc-8.5.0
alpha           randconfig-2001-20261211    gcc-8.5.0
alpha           randconfig-2001-20261212    gcc-8.5.0
alpha           randconfig-2200-20261211    gcc-8.5.0  smatch
alpha           randconfig-2200-20261212    gcc-10.5.0 smatch
alpha          randconfig-r2104-20261211    gcc-12.5.0 cocci
alpha          randconfig-r2105-20261211    gcc-14.4.0 cocci
alpha          randconfig-r2301-20261211    clang-17   sparse
alpha          randconfig-r2308-20261211    gcc-9.5.0  sparse
arc                         allmodconfig    clang-24
arc                          allnoconfig    gcc-16.2.0
arc                         allyesconfig    gcc-16.2.0
arc                     axs101_defconfig    gcc-16.2.0
arc                            defconfig    gcc-16.2.0
arc                    haps_hs_defconfig    gcc-16.2.0
arc                   nsim_700_defconfig    clang-17
arc                nsimosci_hs_defconfig    gcc-16.2.0
arc             randconfig-2000-20261211    gcc-8.5.0
arc             randconfig-2000-20261212    gcc-14.4.0
arc             randconfig-2001-20261211    gcc-8.5.0
arc             randconfig-2001-20261212    gcc-14.4.0
arc             randconfig-2002-20261211    gcc-8.5.0
arc             randconfig-2002-20261212    gcc-14.4.0
arc             randconfig-2003-20261211    gcc-8.5.0
arc             randconfig-2003-20261212    gcc-14.4.0
arc             randconfig-2004-20261211    gcc-8.5.0
arc             randconfig-2004-20261212    gcc-14.4.0
arc             randconfig-2005-20261211    gcc-8.5.0
arc             randconfig-2005-20261212    gcc-14.4.0
arc             randconfig-2006-20261211    clang-19
arc             randconfig-2006-20261211    clang-24
arc             randconfig-2006-20261212    gcc-8.5.0
arc             randconfig-2007-20261211    clang-19
arc             randconfig-2007-20261211    clang-24
arc             randconfig-2007-20261212    gcc-8.5.0
arc             randconfig-2200-20261211    gcc-9.5.0  smatch
arc             randconfig-2200-20261212    gcc-8.5.0  smatch
arc            randconfig-r2101-20261211    clang-22   cocci
arc            randconfig-r2102-20261211    gcc-12.5.0 cocci
arc            randconfig-r2103-20261211    gcc-14.4.0 cocci
arc            randconfig-r2104-20261211    gcc-14.4.0 cocci
arc            randconfig-r2302-20261211    gcc-14.4.0 sparse
arc            randconfig-r2307-20261211    gcc-16.2.0 sparse
arc                   vdk_hs38_defconfig    clang-24
arc                   vdk_hs38_defconfig    gcc-16.2.0
arm                          allnoconfig    gcc-16.2.0
arm                         allyesconfig    clang-24
arm                    bcm2835_defconfig    clang-17
arm                davinci_all_defconfig    gcc-16.2.0
arm                            defconfig    gcc-16.2.0
arm                     ep93xx_defconfig    gcc-16.2.0
arm                 footbridge_defconfig    gcc-16.2.0
arm                 jornada720_defconfig    clang-24
arm                   keystone_defconfig    gcc-16.2.0
arm                   multi_v5_defconfig    gcc-16.2.0
arm                      omap1_defconfig    gcc-16.2.0
arm                  omap2plus_defconfig    gcc-16.2.0
arm                    orion5x_defconfig    clang-24
arm                     pxa168_defconfig    gcc-16.2.0
arm                        pxa_defconfig    gcc-16.2.0
arm             randconfig-2000-20261211    clang-21
arm             randconfig-2000-20261211    clang-24
arm             randconfig-2000-20261212    gcc-9.5.0
arm             randconfig-2001-20261211    clang-21
arm             randconfig-2001-20261211    clang-24
arm             randconfig-2001-20261212    gcc-9.5.0
arm             randconfig-2002-20261211    clang-21
arm             randconfig-2002-20261211    clang-24
arm             randconfig-2002-20261212    gcc-9.5.0
arm             randconfig-2003-20261211    clang-19
arm             randconfig-2003-20261211    clang-24
arm             randconfig-2003-20261212    gcc-8.5.0
arm             randconfig-2004-20261211    clang-19
arm             randconfig-2004-20261211    clang-24
arm             randconfig-2004-20261212    gcc-8.5.0
arm             randconfig-2005-20261211    clang-19
arm             randconfig-2005-20261211    clang-24
arm             randconfig-2005-20261212    gcc-8.5.0
arm             randconfig-2006-20261211    clang-19
arm             randconfig-2006-20261211    clang-24
arm             randconfig-2006-20261212    gcc-8.5.0
arm             randconfig-2200-20261211    gcc-8.5.0  smatch
arm             randconfig-2200-20261212    clang-17   smatch
arm            randconfig-r2108-20261211    gcc-8.5.0  cocci
arm            randconfig-r2111-20261211    gcc-11.5.0 cocci
arm            randconfig-r2303-20261211    clang-17   sparse
arm            randconfig-r2311-20261211    gcc-9.5.0  sparse
arm                    socfpga_defconfig    gcc-16.2.0
arm                  spear13xx_defconfig    gcc-16.2.0
arm                      spitz_defconfig    gcc-16.2.0
arm               vt8500_v6_v7_defconfig    clang-24
arm               vt8500_v6_v7_defconfig    gcc-16.2.0
arm64                       alldefconfig    clang-24
arm64                        allnoconfig    gcc-16.2.0
arm64                          defconfig    gcc-16.2.0
arm64           randconfig-2000-20261211    clang-21
arm64           randconfig-2000-20261211    clang-24
arm64           randconfig-2000-20261212    gcc-9.5.0
arm64           randconfig-2001-20261211    clang-21
arm64           randconfig-2001-20261211    clang-24
arm64           randconfig-2001-20261212    gcc-9.5.0
arm64           randconfig-2002-20261211    clang-21
arm64           randconfig-2002-20261211    clang-24
arm64           randconfig-2002-20261212    gcc-9.5.0
arm64           randconfig-2003-20261211    gcc-9.5.0
arm64           randconfig-2003-20261212    gcc-14.4.0
arm64           randconfig-2004-20261211    gcc-9.5.0
arm64           randconfig-2004-20261212    gcc-14.4.0
arm64           randconfig-2005-20261211    gcc-9.5.0
arm64           randconfig-2005-20261212    gcc-14.4.0
arm64           randconfig-2006-20261211    gcc-9.5.0
arm64           randconfig-2006-20261212    gcc-14.4.0
arm64           randconfig-2200-20261212    gcc-8.5.0  smatch
csky                        allmodconfig    gcc-16.2.0
csky                         allnoconfig    gcc-16.2.0
csky                           defconfig    gcc-16.2.0
csky            randconfig-2000-20261211    gcc-11.5.0
csky            randconfig-2001-20261211    gcc-11.5.0
csky            randconfig-2002-20261211    gcc-9.5.0
csky            randconfig-2002-20261212    gcc-14.4.0
csky            randconfig-2003-20261211    gcc-9.5.0
csky            randconfig-2003-20261212    gcc-14.4.0
csky            randconfig-2200-20261211    gcc-9.5.0  smatch
csky            randconfig-2200-20261212    gcc-10.5.0 smatch
csky           randconfig-r2101-20261211    clang-20   cocci
csky           randconfig-r2101-20261211    gcc-12.5.0 cocci
csky           randconfig-r2102-20261211    gcc-14.4.0 cocci
csky           randconfig-r2102-20261211    gcc-8.5.0  cocci
csky           randconfig-r2102-20261212    gcc-10.5.0 cocci
csky           randconfig-r2103-20261211    gcc-12.5.0 cocci
csky           randconfig-r2104-20261211    gcc-14.4.0 cocci
csky           randconfig-r2105-20261211    gcc-12.5.0 cocci
csky           randconfig-r2106-20261211    gcc-12.5.0 cocci
csky           randconfig-r2106-20261211    gcc-8.5.0  cocci
csky           randconfig-r2108-20261212    gcc-11.5.0 cocci
csky           randconfig-r2109-20261212    gcc-15.3.0 cocci
csky           randconfig-r2110-20261211    gcc-8.5.0  cocci
csky           randconfig-r2300-20261211    gcc-16.2.0 sparse
csky           randconfig-r2308-20261212    gcc-16.2.0 sparse
hexagon                     allmodconfig    gcc-16.2.0
hexagon                      allnoconfig    gcc-16.2.0
hexagon                        defconfig    gcc-16.2.0
hexagon         randconfig-2000-20261211    gcc-11.5.0
hexagon         randconfig-2001-20261211    gcc-11.5.0
hexagon         randconfig-2002-20261211    clang-24
hexagon         randconfig-2002-20261212    clang-24
hexagon         randconfig-2003-20261211    clang-24
hexagon         randconfig-2003-20261212    clang-24
hexagon         randconfig-2200-20261211    clang-17   smatch
hexagon         randconfig-2200-20261211    clang-20   smatch
hexagon         randconfig-2200-20261212    clang-17   smatch
hexagon        randconfig-r2101-20261212    clang-24   cocci
hexagon        randconfig-r2106-20261211    clang-17   cocci
hexagon        randconfig-r2106-20261212    gcc-11.5.0 cocci
hexagon        randconfig-r2108-20261211    gcc-16.2.0 cocci
hexagon        randconfig-r2110-20261211    clang-17   cocci
hexagon        randconfig-r2111-20261211    clang-17   cocci
hexagon        randconfig-r2307-20261211    clang-24   sparse
hexagon        randconfig-r2310-20261211    gcc-9.5.0  sparse
hexagon        randconfig-r2311-20261211    clang-24   sparse
i386                         allnoconfig    gcc-16.2.0
i386                           defconfig    gcc-16.2.0
i386            randconfig-2000-20261211    clang-22
i386            randconfig-2000-20261211    clang-23
i386            randconfig-2000-20261212    clang-22
i386            randconfig-2001-20261211    clang-22
i386            randconfig-2001-20261211    clang-23
i386            randconfig-2001-20261212    clang-22
i386            randconfig-2002-20261211    clang-22
i386            randconfig-2002-20261211    clang-23
i386            randconfig-2002-20261212    clang-22
i386            randconfig-2003-20261211    clang-22
i386            randconfig-2003-20261211    clang-23
i386            randconfig-2003-20261212    clang-22
i386            randconfig-2004-20261211    clang-22
i386            randconfig-2004-20261211    clang-23
i386            randconfig-2004-20261212    clang-22
i386            randconfig-2005-20261211    clang-22
i386            randconfig-2005-20261211    clang-23
i386            randconfig-2005-20261212    clang-22
i386            randconfig-2006-20261211    gcc-14
i386            randconfig-2006-20261212    clang-22
i386            randconfig-2006-20261212    clang-23
i386            randconfig-2007-20261211    gcc-14
i386            randconfig-2007-20261212    clang-22
i386            randconfig-2007-20261212    clang-23
i386            randconfig-2008-20261211    gcc-14
i386            randconfig-2008-20261212    clang-22
i386            randconfig-2008-20261212    clang-23
i386            randconfig-2009-20261211    gcc-14
i386            randconfig-2009-20261212    clang-22
i386            randconfig-2009-20261212    clang-23
i386            randconfig-2010-20261211    gcc-14
i386            randconfig-2010-20261212    clang-22
i386            randconfig-2010-20261212    clang-23
i386            randconfig-2011-20261211    gcc-14
i386            randconfig-2011-20261212    clang-22
i386            randconfig-2011-20261212    clang-23
i386            randconfig-2012-20261211    gcc-14
i386            randconfig-2012-20261212    clang-22
i386            randconfig-2012-20261212    clang-23
i386            randconfig-2100-20261211    clang-22   cocci
i386            randconfig-2100-20261212    clang-22   cocci
i386            randconfig-2100-20261212    clang-23   cocci
i386            randconfig-2101-20261211    clang-22   cocci
i386            randconfig-2101-20261212    clang-22   cocci
i386            randconfig-2101-20261212    clang-23   cocci
i386            randconfig-2102-20261211    clang-22   cocci
i386            randconfig-2102-20261212    clang-22   cocci
i386            randconfig-2102-20261212    clang-23   cocci
i386            randconfig-2103-20261211    clang-22   cocci
i386            randconfig-2103-20261212    clang-22   cocci
i386            randconfig-2103-20261212    clang-23   cocci
i386            randconfig-2104-20261211    clang-22   cocci
i386            randconfig-2104-20261212    clang-22   cocci
i386            randconfig-2104-20261212    clang-23   cocci
i386            randconfig-2105-20261211    clang-22   cocci
i386            randconfig-2105-20261212    clang-22   cocci
i386            randconfig-2105-20261212    clang-23   cocci
i386            randconfig-2200-20261211    clang-22   smatch
i386            randconfig-2200-20261211    clang-23   smatch
i386            randconfig-2200-20261212    gcc-14     smatch
i386            randconfig-2300-20261211    gcc-14     sparse
i386            randconfig-2300-20261212    clang-22   sparse
i386            randconfig-2301-20261211    gcc-14     sparse
i386            randconfig-2301-20261212    clang-22   sparse
i386            randconfig-2302-20261211    gcc-14     sparse
i386            randconfig-2302-20261212    clang-22   sparse
i386           randconfig-r2105-20261211    clang-20   cocci
i386           randconfig-r2109-20261211    clang-17   cocci
i386           randconfig-r2110-20261211    gcc-12.5.0 cocci
i386           randconfig-r2303-20261211    gcc-14.4.0 sparse
i386           randconfig-r2304-20261211    gcc-14.4.0 sparse
loongarch                    allnoconfig    gcc-16.2.0
loongarch                      defconfig    clang-22
loongarch                      defconfig    clang-24
loongarch           loongson64_defconfig    gcc-16.2.0
loongarch       randconfig-2000-20261211    gcc-9.5.0
loongarch       randconfig-2000-20261212    gcc-10.5.0
loongarch       randconfig-2001-20261211    gcc-9.5.0
loongarch       randconfig-2001-20261212    gcc-10.5.0
loongarch       randconfig-2002-20261211    clang-24
loongarch       randconfig-2002-20261212    clang-24
loongarch       randconfig-2003-20261211    clang-24
loongarch       randconfig-2003-20261212    clang-24
loongarch       randconfig-2200-20261211    clang-21   smatch
loongarch       randconfig-2200-20261212    clang-24   smatch
loongarch      randconfig-r2100-20261211    gcc-12.5.0 cocci
loongarch      randconfig-r2100-20261211    gcc-8.5.0  cocci
loongarch      randconfig-r2102-20261212    clang-24   cocci
loongarch      randconfig-r2106-20261211    gcc-11.5.0 cocci
loongarch      randconfig-r2106-20261211    gcc-16.2.0 cocci
loongarch      randconfig-r2106-20261212    gcc-15.3.0 cocci
loongarch      randconfig-r2107-20261212    gcc-15.3.0 cocci
loongarch      randconfig-r2108-20261211    gcc-11.5.0 cocci
loongarch      randconfig-r2109-20261211    gcc-16.2.0 cocci
loongarch      randconfig-r2110-20261211    gcc-8.5.0  cocci
loongarch      randconfig-r2302-20261211    clang-17   sparse
loongarch      randconfig-r2302-20261211    gcc-16.2.0 sparse
loongarch      randconfig-r2305-20261211    clang-17   sparse
loongarch      randconfig-r2306-20261211    clang-24   sparse
m68k                        alldefconfig    gcc-16.2.0
m68k                        allmodconfig    gcc-16.2.0
m68k                         allnoconfig    gcc-16.2.0
m68k                        allyesconfig    clang-24
m68k                           defconfig    clang-22
m68k                           defconfig    clang-24
m68k                   m5272c3_defconfig    gcc-16.2.0
m68k                  m5329evb_defconfig    clang-17
m68k                       mac_defconfig    gcc-16.2.0
m68k                   mvme16x_defconfig    gcc-16.2.0
m68k                       q40_defconfig    clang-24
m68k            randconfig-2000-20261211    gcc-8.5.0
m68k            randconfig-2000-20261212    gcc-8.5.0
m68k            randconfig-2001-20261211    gcc-8.5.0
m68k            randconfig-2001-20261212    gcc-8.5.0
m68k            randconfig-2200-20261211    gcc-16.2.0 smatch
m68k            randconfig-2200-20261212    gcc-15.3.0 smatch
m68k           randconfig-r2101-20261212    gcc-10.5.0 cocci
m68k           randconfig-r2105-20261212    clang-24   cocci
m68k           randconfig-r2108-20261211    clang-17   cocci
m68k           randconfig-r2304-20261211    gcc-16.2.0 sparse
microblaze                   allnoconfig    gcc-16.2.0
microblaze                  allyesconfig    gcc-16.2.0
microblaze                     defconfig    clang-22
microblaze                     defconfig    clang-24
microblaze      randconfig-2000-20261211    gcc-8.5.0
microblaze      randconfig-2000-20261212    gcc-8.5.0
microblaze      randconfig-2001-20261211    gcc-8.5.0
microblaze      randconfig-2001-20261212    gcc-8.5.0
microblaze      randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze      randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze     randconfig-r2100-20261211    gcc-12.5.0 cocci
microblaze     randconfig-r2103-20261212    gcc-10.5.0 cocci
microblaze     randconfig-r2107-20261211    clang-17   cocci
microblaze     randconfig-r2107-20261211    gcc-11.5.0 cocci
microblaze     randconfig-r2108-20261211    gcc-8.5.0  cocci
microblaze     randconfig-r2110-20261211    gcc-16.2.0 cocci
microblaze     randconfig-r2300-20261211    clang-17   sparse
mips                         allnoconfig    gcc-16.2.0
mips                        allyesconfig    gcc-16.2.0
mips                     ath79_defconfig    gcc-16.2.0
mips                     eyeq6_defconfig    clang-24
mips                eyeq6lplus_defconfig    clang-24
mips                      gcw0_defconfig    clang-24
mips                      gcw0_defconfig    gcc-16.2.0
mips                      ip30_defconfig    gcc-16.2.0
mips                  lemote2f_defconfig    clang-24
mips                     malta_defconfig    gcc-16.2.0
mips           malta_qemu_32r6_defconfig    gcc-16.2.0
mips                 maltaaprp_defconfig    clang-17
mips                 maltasmvp_defconfig    gcc-16.2.0
mips             maltasmvp_eva_defconfig    gcc-16.2.0
mips            randconfig-2000-20261211    gcc-15.3.0
mips            randconfig-2000-20261212    clang-22
mips            randconfig-2000-20261212    clang-24
mips            randconfig-2001-20261211    gcc-15.3.0
mips            randconfig-2001-20261212    clang-22
mips            randconfig-2001-20261212    clang-24
mips            randconfig-2002-20261211    gcc-15.3.0
mips            randconfig-2002-20261212    clang-22
mips            randconfig-2002-20261212    clang-24
mips            randconfig-2200-20261211    clang-18   smatch
mips            randconfig-2200-20261211    clang-24   smatch
mips            randconfig-2200-20261212    clang-20   smatch
mips           randconfig-r2100-20261211    clang-22   cocci
mips           randconfig-r2100-20261211    gcc-14.4.0 cocci
mips           randconfig-r2100-20261212    gcc-10.5.0 cocci
mips           randconfig-r2101-20261211    gcc-8.5.0  cocci
mips           randconfig-r2104-20261211    clang-22   cocci
mips           randconfig-r2110-20261212    gcc-11.5.0 cocci
mips           randconfig-r2110-20261212    gcc-15.3.0 cocci
mips           randconfig-r2310-20261211    gcc-13.5.0 sparse
mips           randconfig-r2310-20261211    gcc-9.5.0  sparse
mips                     rb532_defconfig    gcc-16.2.0
mips                    rt305x_defconfig    gcc-16.2.0
mips                 sf19a2890_defconfig    gcc-16.2.0
nios2                       allmodconfig    clang-20
nios2                        allnoconfig    clang-19
nios2                        allnoconfig    clang-24
nios2                          defconfig    clang-22
nios2                          defconfig    clang-24
nios2           randconfig-2000-20261211    gcc-9.5.0
nios2           randconfig-2000-20261212    gcc-10.5.0
nios2           randconfig-2001-20261211    gcc-9.5.0
nios2           randconfig-2001-20261212    gcc-10.5.0
nios2           randconfig-2002-20261211    clang-24
nios2           randconfig-2002-20261212    clang-24
nios2           randconfig-2003-20261211    clang-24
nios2           randconfig-2003-20261212    clang-24
nios2           randconfig-2200-20261211    gcc-8.5.0  smatch
nios2           randconfig-2200-20261212    gcc-10.5.0 smatch
nios2          randconfig-r2101-20261211    gcc-14.4.0 cocci
nios2          randconfig-r2105-20261211    gcc-14.4.0 cocci
nios2          randconfig-r2108-20261211    gcc-16.2.0 cocci
nios2          randconfig-r2109-20261212    gcc-11.5.0 cocci
nios2          randconfig-r2303-20261211    gcc-9.5.0  sparse
nios2          randconfig-r2309-20261211    gcc-13.5.0 sparse
nios2          randconfig-r2311-20261211    gcc-16.2.0 sparse
openrisc                    allmodconfig    clang-20
openrisc                     allnoconfig    clang-19
openrisc                     allnoconfig    clang-24
openrisc    de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                       defconfig    gcc-16.2.0
openrisc        randconfig-2000-20261211    gcc-15.3.0
openrisc        randconfig-2000-20261212    clang-22
openrisc        randconfig-2000-20261212    clang-24
openrisc        randconfig-2001-20261211    gcc-15.3.0
openrisc        randconfig-2001-20261212    clang-22
openrisc        randconfig-2001-20261212    clang-24
openrisc        randconfig-2002-20261211    gcc-15.3.0
openrisc        randconfig-2002-20261212    clang-22
openrisc        randconfig-2002-20261212    clang-24
openrisc        randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc        randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc       randconfig-r2104-20261212    gcc-10.5.0 cocci
openrisc       randconfig-r2109-20261211    gcc-11.5.0 cocci
openrisc       randconfig-r2110-20261211    gcc-16.2.0 cocci
openrisc       randconfig-r2300-20261211    gcc-14.4.0 sparse
openrisc       randconfig-r2311-20261211    gcc-9.5.0  sparse
parisc                       allnoconfig    clang-19
parisc                       allnoconfig    clang-24
parisc                      allyesconfig    clang-17
parisc                      allyesconfig    clang-24
parisc                         defconfig    gcc-16.2.0
parisc          randconfig-2000-20261211    gcc-9.5.0
parisc          randconfig-2000-20261212    gcc-10.5.0
parisc          randconfig-2001-20261211    gcc-9.5.0
parisc          randconfig-2001-20261212    gcc-10.5.0
parisc          randconfig-2002-20261211    gcc-10.5.0
parisc          randconfig-2002-20261212    clang-24
parisc          randconfig-2003-20261211    gcc-10.5.0
parisc          randconfig-2003-20261212    clang-24
parisc          randconfig-2200-20261211    gcc-15.3.0 smatch
parisc          randconfig-2200-20261212    gcc-12.5.0 smatch
parisc         randconfig-r2107-20261211    gcc-16.2.0 cocci
parisc         randconfig-r2109-20261211    gcc-16.2.0 cocci
parisc         randconfig-r2111-20261211    gcc-8.5.0  cocci
parisc         randconfig-r2301-20261211    gcc-16.2.0 sparse
parisc         randconfig-r2307-20261211    gcc-9.5.0  sparse
parisc64                       defconfig    clang-22
parisc64                       defconfig    clang-24
powerpc               adder875_defconfig    gcc-16.2.0
powerpc                      allnoconfig    clang-19
powerpc                      allnoconfig    clang-24
powerpc               amigaone_defconfig    gcc-16.2.0
powerpc                  eiger_defconfig    gcc-16.2.0
powerpc                     g5_defconfig    clang-24
powerpc              microwatt_defconfig    clang-24
powerpc            mpc836x_rdk_defconfig    clang-24
powerpc                 ppc64e_defconfig    clang-17
powerpc                 ppc64e_defconfig    gcc-16.2.0
powerpc         randconfig-2000-20261211    gcc-16.2.0
powerpc         randconfig-2000-20261212    gcc-8.5.0
powerpc         randconfig-2001-20261211    gcc-16.2.0
powerpc         randconfig-2001-20261212    gcc-8.5.0
powerpc         randconfig-2002-20261211    gcc-16.2.0
powerpc         randconfig-2002-20261212    gcc-8.5.0
powerpc         randconfig-2003-20261211    gcc-10.5.0
powerpc         randconfig-2003-20261212    clang-24
powerpc         randconfig-2004-20261211    gcc-10.5.0
powerpc         randconfig-2004-20261212    clang-24
powerpc         randconfig-2200-20261211    clang-17   smatch
powerpc         randconfig-2200-20261211    clang-24   smatch
powerpc        randconfig-r2103-20261211    gcc-8.5.0  cocci
powerpc        randconfig-r2109-20261211    gcc-8.5.0  cocci
powerpc        randconfig-r2110-20261211    gcc-11.5.0 cocci
powerpc        randconfig-r2111-20261211    gcc-8.5.0  cocci
powerpc        randconfig-r2300-20261211    gcc-9.5.0  sparse
powerpc        randconfig-r2305-20261211    gcc-16.2.0 sparse
powerpc        randconfig-r2307-20261212    gcc-16.2.0 sparse
powerpc        randconfig-r2308-20261211    gcc-13.5.0 sparse
powerpc        randconfig-r2309-20261212    gcc-16.2.0 sparse
powerpc        randconfig-r2310-20261211    clang-24   sparse
powerpc               socrates_defconfig    gcc-16.2.0
powerpc                tqm8555_defconfig    clang-17
powerpc                   warp_defconfig    clang-17
powerpc                   warp_defconfig    gcc-16.2.0
powerpc            xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64                   alldefconfig    clang-24
powerpc64       randconfig-2000-20261211    gcc-16.2.0
powerpc64       randconfig-2000-20261212    gcc-8.5.0
powerpc64       randconfig-2001-20261211    gcc-16.2.0
powerpc64       randconfig-2001-20261212    gcc-8.5.0
powerpc64       randconfig-2002-20261211    gcc-16.2.0
powerpc64       randconfig-2002-20261212    gcc-8.5.0
powerpc64       randconfig-2003-20261211    gcc-10.5.0
powerpc64       randconfig-2003-20261212    clang-24
powerpc64       randconfig-2004-20261211    gcc-10.5.0
powerpc64       randconfig-2004-20261212    clang-24
powerpc64       randconfig-2200-20261211    clang-24   smatch
powerpc64       randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64      randconfig-r2102-20261211    clang-22   cocci
powerpc64      randconfig-r2103-20261211    clang-20   cocci
powerpc64      randconfig-r2106-20261211    gcc-16.2.0 cocci
powerpc64      randconfig-r2107-20261211    gcc-12.5.0 cocci
powerpc64      randconfig-r2109-20261211    gcc-11.5.0 cocci
powerpc64      randconfig-r2306-20261211    gcc-9.5.0  sparse
powerpc64      randconfig-r2311-20261211    gcc-13.5.0 sparse
riscv                        allnoconfig    clang-19
riscv                        allnoconfig    clang-24
riscv                       allyesconfig    clang-24
riscv                          defconfig    gcc-16.2.0
riscv        nommu_k210_sdcard_defconfig    gcc-16.2.0
riscv           randconfig-2000-20261211    clang-24
riscv           randconfig-2000-20261212    gcc-11.5.0
riscv           randconfig-2001-20261211    clang-24
riscv           randconfig-2001-20261212    gcc-11.5.0
riscv           randconfig-2002-20261211    clang-24
riscv           randconfig-2002-20261212    gcc-11.5.0
riscv           randconfig-2003-20261211    clang-24
riscv           randconfig-2003-20261212    gcc-11.5.0
riscv           randconfig-2004-20261211    clang-24
riscv           randconfig-2004-20261212    gcc-11.5.0
riscv           randconfig-2005-20261211    clang-24
riscv           randconfig-2005-20261212    gcc-11.5.0
riscv           randconfig-2006-20261211    clang-24
riscv           randconfig-2006-20261212    gcc-11.5.0
riscv           randconfig-2007-20261211    clang-24
riscv           randconfig-2007-20261212    gcc-11.5.0
riscv           randconfig-2200-20261211    gcc-12.5.0 smatch
riscv           randconfig-2200-20261212    gcc-15.3.0 smatch
riscv          randconfig-r2101-20261211    gcc-12.5.0 cocci
riscv          randconfig-r2105-20261212    gcc-10.5.0 cocci
riscv          randconfig-r2107-20261211    gcc-8.5.0  cocci
riscv          randconfig-r2108-20261211    gcc-11.5.0 cocci
riscv          randconfig-r2306-20261212    gcc-16.2.0 sparse
s390                        allmodconfig    clang-17
s390                        allmodconfig    clang-24
s390                         allnoconfig    clang-19
s390                         allnoconfig    clang-24
s390                     debug_defconfig    clang-17
s390                           defconfig    gcc-16.2.0
s390            randconfig-2000-20261211    gcc-14.4.0
s390            randconfig-2000-20261212    gcc-13.5.0
s390            randconfig-2001-20261211    gcc-14.4.0
s390            randconfig-2001-20261212    gcc-13.5.0
s390            randconfig-2002-20261211    gcc-14.4.0
s390            randconfig-2002-20261212    gcc-13.5.0
s390            randconfig-2003-20261211    gcc-14.4.0
s390            randconfig-2003-20261212    gcc-13.5.0
s390            randconfig-2004-20261211    gcc-14.4.0
s390            randconfig-2004-20261212    gcc-13.5.0
s390            randconfig-2005-20261211    gcc-14.4.0
s390            randconfig-2005-20261212    gcc-13.5.0
s390            randconfig-2006-20261211    clang-24
s390            randconfig-2006-20261212    gcc-11.5.0
s390            randconfig-2007-20261211    clang-24
s390            randconfig-2007-20261212    gcc-11.5.0
s390            randconfig-2200-20261211    gcc-8.5.0  smatch
s390            randconfig-2200-20261212    clang-19   smatch
s390           randconfig-r2100-20261211    gcc-14.4.0 cocci
s390           randconfig-r2103-20261211    clang-22   cocci
s390           randconfig-r2104-20261212    clang-24   cocci
s390           randconfig-r2106-20261211    gcc-8.5.0  cocci
s390           randconfig-r2107-20261211    gcc-11.5.0 cocci
s390           randconfig-r2107-20261211    gcc-8.5.0  cocci
s390           randconfig-r2301-20261211    gcc-9.5.0  sparse
s390           randconfig-r2307-20261211    gcc-13.5.0 sparse
sh                          allmodconfig    gcc-16.2.0
sh                           allnoconfig    clang-19
sh                           allnoconfig    clang-24
sh                          allyesconfig    clang-17
sh                          allyesconfig    clang-24
sh                             defconfig    gcc-14
sh                magicpanelr2_defconfig    gcc-16.2.0
sh              randconfig-2000-20261211    gcc-16.2.0
sh              randconfig-2000-20261212    gcc-16.2.0
sh              randconfig-2001-20261211    gcc-16.2.0
sh              randconfig-2001-20261212    gcc-16.2.0
sh              randconfig-2002-20261211    gcc-16.2.0
sh              randconfig-2002-20261212    gcc-16.2.0
sh              randconfig-2003-20261211    gcc-16.2.0
sh              randconfig-2003-20261212    gcc-16.2.0
sh              randconfig-2004-20261211    gcc-16.2.0
sh              randconfig-2004-20261212    gcc-16.2.0
sh              randconfig-2005-20261211    gcc-16.2.0
sh              randconfig-2005-20261212    gcc-16.2.0
sh              randconfig-2006-20261211    clang-24
sh              randconfig-2006-20261212    gcc-11.5.0
sh              randconfig-2007-20261211    clang-24
sh              randconfig-2007-20261212    gcc-11.5.0
sh              randconfig-2200-20261211    gcc-13.5.0 smatch
sh              randconfig-2200-20261212    gcc-10.5.0 smatch
sh             randconfig-r2102-20261211    gcc-14.4.0 cocci
sh             randconfig-r2111-20261211    gcc-16.2.0 cocci
sh             randconfig-r2302-20261211    gcc-9.5.0  sparse
sh             randconfig-r2304-20261211    gcc-9.5.0  sparse
sh             randconfig-r2306-20261211    gcc-13.5.0 sparse
sh             randconfig-r2306-20261211    gcc-16.2.0 sparse
sh             randconfig-r2308-20261211    gcc-9.5.0  sparse
sh             randconfig-r2309-20261211    gcc-16.2.0 sparse
sh                     rsk7264_defconfig    clang-24
sh                     sdk7780_defconfig    gcc-16.2.0
sh                     sdk7786_defconfig    gcc-16.2.0
sh                      se7721_defconfig    gcc-16.2.0
sh                      se7722_defconfig    gcc-16.2.0
sh                      se7780_defconfig    gcc-16.2.0
sh                sh7710voipgw_defconfig    gcc-16.2.0
sh                   sh7785lcr_defconfig    clang-24
sh                     urquell_defconfig    gcc-16.2.0
sparc                        allnoconfig    clang-19
sparc                        allnoconfig    clang-24
sparc                          defconfig    gcc-16.2.0
sparc           randconfig-2000-20261211    clang-24
sparc           randconfig-2000-20261212    gcc-8.5.0
sparc           randconfig-2001-20261211    clang-24
sparc           randconfig-2001-20261212    gcc-8.5.0
sparc           randconfig-2002-20261211    clang-18
sparc           randconfig-2002-20261211    clang-24
sparc           randconfig-2002-20261212    clang-24
sparc           randconfig-2003-20261211    clang-18
sparc           randconfig-2003-20261211    clang-24
sparc           randconfig-2003-20261212    clang-24
sparc           randconfig-2200-20261211    gcc-13.5.0 smatch
sparc          randconfig-r2100-20261212    clang-24   cocci
sparc          randconfig-r2102-20261211    gcc-12.5.0 cocci
sparc          randconfig-r2111-20261211    gcc-12.5.0 cocci
sparc          randconfig-r2111-20261212    gcc-11.5.0 cocci
sparc          randconfig-r2303-20261211    gcc-16.2.0 sparse
sparc          randconfig-r2308-20261211    gcc-16.2.0 sparse
sparc          randconfig-r2310-20261211    gcc-16.2.0 sparse
sparc64                     allmodconfig    clang-20
sparc64                        defconfig    gcc-14
sparc64         randconfig-2000-20261211    clang-24
sparc64         randconfig-2000-20261212    gcc-8.5.0
sparc64         randconfig-2001-20261211    clang-24
sparc64         randconfig-2001-20261212    gcc-8.5.0
sparc64         randconfig-2002-20261211    clang-18
sparc64         randconfig-2002-20261211    clang-24
sparc64         randconfig-2002-20261212    clang-24
sparc64         randconfig-2003-20261211    clang-18
sparc64         randconfig-2003-20261211    clang-24
sparc64         randconfig-2003-20261212    clang-24
sparc64         randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64         randconfig-2200-20261212    clang-20   smatch
sparc64        randconfig-r2102-20261211    clang-20   cocci
sparc64        randconfig-r2105-20261211    gcc-8.5.0  cocci
sparc64        randconfig-r2106-20261211    gcc-11.5.0 cocci
sparc64        randconfig-r2107-20261211    gcc-16.2.0 cocci
sparc64        randconfig-r2111-20261211    gcc-16.2.0 cocci
sparc64        randconfig-r2305-20261211    clang-17   sparse
sparc64        randconfig-r2310-20261212    gcc-16.2.0 sparse
um                          allmodconfig    clang-17
um                          allmodconfig    clang-24
um                           allnoconfig    clang-19
um                           allnoconfig    clang-24
um                          allyesconfig    gcc-16.2.0
um                             defconfig    gcc-14
um                        i386_defconfig    gcc-14
um              randconfig-2000-20261211    clang-24
um              randconfig-2000-20261212    gcc-8.5.0
um              randconfig-2001-20261211    clang-24
um              randconfig-2001-20261212    gcc-8.5.0
um              randconfig-2002-20261211    clang-18
um              randconfig-2002-20261211    clang-24
um              randconfig-2002-20261212    clang-24
um              randconfig-2003-20261211    clang-18
um              randconfig-2003-20261211    clang-24
um              randconfig-2003-20261212    clang-24
um              randconfig-2200-20261211    gcc-14     smatch
um              randconfig-2200-20261212    clang-24   smatch
um             randconfig-r2101-20261211    gcc-14.4.0 cocci
um             randconfig-r2109-20261211    gcc-12.5.0 cocci
um             randconfig-r2300-20261211    clang-17   sparse
um             randconfig-r2301-20261211    clang-17   sparse
um             randconfig-r2304-20261211    clang-17   sparse
um             randconfig-r2309-20261211    clang-24   sparse
um                      x86_64_defconfig    gcc-14
um                      x86_64_defconfig    gcc-16.2.0
x86_64                       allnoconfig    clang-19
x86_64                       allnoconfig    clang-24
x86_64                         defconfig    gcc-14
x86_64                             kexec    clang-22
x86_64                             kexec    clang-23
x86_64          randconfig-2000-20261211    gcc-14
x86_64          randconfig-2000-20261212    clang-22
x86_64          randconfig-2000-20261212    clang-23
x86_64          randconfig-2001-20261211    gcc-14
x86_64          randconfig-2001-20261212    clang-22
x86_64          randconfig-2001-20261212    clang-23
x86_64          randconfig-2002-20261211    gcc-14
x86_64          randconfig-2002-20261212    clang-22
x86_64          randconfig-2002-20261212    clang-23
x86_64          randconfig-2003-20261211    gcc-14
x86_64          randconfig-2003-20261212    clang-22
x86_64          randconfig-2003-20261212    clang-23
x86_64          randconfig-2004-20261211    gcc-14
x86_64          randconfig-2004-20261212    clang-22
x86_64          randconfig-2004-20261212    clang-23
x86_64          randconfig-2005-20261211    gcc-14
x86_64          randconfig-2005-20261212    clang-22
x86_64          randconfig-2005-20261212    clang-23
x86_64          randconfig-2006-20261211    clang-22
x86_64          randconfig-2006-20261212    clang-22
x86_64          randconfig-2007-20261211    clang-22
x86_64          randconfig-2007-20261212    clang-22
x86_64          randconfig-2008-20261211    clang-22
x86_64          randconfig-2008-20261212    clang-22
x86_64          randconfig-2009-20261211    clang-22
x86_64          randconfig-2009-20261212    clang-22
x86_64          randconfig-2010-20261211    clang-22
x86_64          randconfig-2010-20261212    clang-22
x86_64          randconfig-2011-20261211    clang-22
x86_64          randconfig-2011-20261212    clang-22
x86_64          randconfig-2100-20261211    gcc-14     cocci
x86_64          randconfig-2100-20261212    clang-22   cocci
x86_64          randconfig-2100-20261212    clang-23   cocci
x86_64          randconfig-2101-20261211    gcc-14     cocci
x86_64          randconfig-2101-20261212    clang-22   cocci
x86_64          randconfig-2101-20261212    clang-23   cocci
x86_64          randconfig-2102-20261211    gcc-14     cocci
x86_64          randconfig-2102-20261212    clang-22   cocci
x86_64          randconfig-2102-20261212    clang-23   cocci
x86_64          randconfig-2103-20261211    gcc-14     cocci
x86_64          randconfig-2103-20261212    clang-22   cocci
x86_64          randconfig-2103-20261212    clang-23   cocci
x86_64          randconfig-2104-20261211    gcc-14     cocci
x86_64          randconfig-2104-20261212    clang-22   cocci
x86_64          randconfig-2104-20261212    clang-23   cocci
x86_64          randconfig-2105-20261211    gcc-14     cocci
x86_64          randconfig-2105-20261212    clang-22   cocci
x86_64          randconfig-2105-20261212    clang-23   cocci
x86_64          randconfig-2200-20261211    gcc-14     smatch
x86_64          randconfig-2200-20261212    clang-22   smatch
x86_64          randconfig-2300-20261211    gcc-14     sparse
x86_64          randconfig-2300-20261212    clang-22   sparse
x86_64          randconfig-2301-20261211    gcc-14     sparse
x86_64          randconfig-2301-20261212    clang-22   sparse
x86_64          randconfig-2302-20261211    gcc-14     sparse
x86_64          randconfig-2302-20261212    clang-22   sparse
x86_64         randconfig-r2104-20261211    gcc-12.5.0 cocci
x86_64         randconfig-r2104-20261211    gcc-8.5.0  cocci
x86_64         randconfig-r2105-20261211    clang-22   cocci
x86_64         randconfig-r2108-20261212    gcc-15.3.0 cocci
x86_64         randconfig-r2303-20261211    clang-17   sparse
x86_64         randconfig-r2307-20261211    gcc-9.5.0  sparse
x86_64         randconfig-r2308-20261211    clang-24   sparse
x86_64         randconfig-r2311-20261212    gcc-16.2.0 sparse
x86_64                          rhel-9.4    clang-22
x86_64                          rhel-9.4    clang-23
x86_64                      rhel-9.4-bpf    clang-22
x86_64                      rhel-9.4-bpf    gcc-14
x86_64                     rhel-9.4-func    clang-22
x86_64                     rhel-9.4-func    clang-23
x86_64               rhel-9.4-kselftests    clang-22
x86_64               rhel-9.4-kselftests    clang-23
x86_64                    rhel-9.4-kunit    clang-22
x86_64                    rhel-9.4-kunit    gcc-14
x86_64                      rhel-9.4-ltp    clang-22
x86_64                      rhel-9.4-ltp    gcc-14
x86_64                     rhel-9.4-rust    clang-22
xtensa                      alldefconfig    gcc-16.2.0
xtensa                       allnoconfig    clang-19
xtensa                       allnoconfig    clang-24
xtensa                      allyesconfig    clang-20
xtensa                  common_defconfig    gcc-16.2.0
xtensa          randconfig-2000-20261211    gcc-11.5.0
xtensa          randconfig-2001-20261211    gcc-11.5.0
xtensa          randconfig-2002-20261211    clang-18
xtensa          randconfig-2002-20261211    clang-24
xtensa          randconfig-2002-20261212    clang-24
xtensa          randconfig-2003-20261211    clang-18
xtensa          randconfig-2003-20261211    clang-24
xtensa          randconfig-2003-20261212    clang-24
xtensa          randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa          randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa         randconfig-r2100-20261211    clang-20   cocci
xtensa         randconfig-r2103-20261212    clang-24   cocci
xtensa         randconfig-r2104-20261211    clang-20   cocci
xtensa         randconfig-r2107-20261212    gcc-11.5.0 cocci
xtensa         randconfig-r2108-20261211    gcc-12.5.0 cocci
xtensa         randconfig-r2109-20261211    gcc-8.5.0  cocci
xtensa         randconfig-r2111-20261211    gcc-11.5.0 cocci
xtensa         randconfig-r2111-20261212    gcc-15.3.0 cocci
xtensa         randconfig-r2304-20261211    clang-17   sparse
xtensa               smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
