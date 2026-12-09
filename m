Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791091;
	b=s0dKI28ucfZzwj9W5r3rk7B1SgsUIkXP6WHs3kc9zxm9KJHMAskBOmRZn4VS3Ixwh3GT
	 6r514t0aM4tpkcKqvWBen3WiFvNsrXZGYroKOBKJokdNrmjFhSSVxPy6EoNSE/Vf8v2CY
	 6FyIe6gt09iuxhIxrf5hS3t6hKa+uLtGqEHAlkPJ1paQVcrdEmomgbe/XkrLyz2WovaCB
	 UNXa9AYpqy3yH2lUDcOVprKQFfaLXRMXOhC6y+5sqJcus/4fzZDA5CivzlnYPqkvKrh1n
	 rjy+Yp6lGsfMeoqUdlS5FD3xHX+22lMWqz+ner9Uo5qv1OsB+s+pbe7PqEJ7YTfkLFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791091;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ukCQCUaCLIMO4cpjzGZqzeYHjaPdgXiOmAdo6nIi+W8=;
	b=31hRiTWnWB4326bAb66W8LGhL8sdeH0MRXL49yweZRbCMrVj63WROacffdVyVw/Ybgzo
	 /eh3xIn/zyCUKYPWl6FbxBBJ3UihHEY98zZWJbhtyZ1STorg5HOhs49MK7vd6lNW48mM/
	 BfuqB+pbOMercD5Z08Nqx8JgNwIqKq/qqkLNMzmEp2q8soqCwzkFLjgLsV1ZkdrqQ0QrD
	 j2hDFIL4kgfDIcCtIefFQw+EcFI1tXeD0mpdJpofizo6xEn0qCw6qxom+UrRLPkpdREjH
	 uX44he4PURgo5RbbYRka9eiTYplsPrRHL3B0Y2peti6EsOZMAESGGOW6h0gg9FT2wfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=auD6u+Zt;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6656B606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 04:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6656B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=auD6u+Zt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796791091; x=1828327091;
  h=date:from:to:cc:subject:message-id;
  bh=ukCQCUaCLIMO4cpjzGZqzeYHjaPdgXiOmAdo6nIi+W8=;
  b=auD6u+ZtHHgHf0Qi/aGTqWl/9w8p/d8IYXtKstzEPUBqIP7jLLNxnvjR
   Os3PtzIC1nKMGndVOBY3PEXNlJjupMszyY76SYKFZzFKZYWUqwyXJXQQ3
   0in30uB6vrOgleIHOEkmIZJjrrkbxTCakQyDJE7KUW3tSe2hJG8vrbPCD
   X1XzDyR/1zLNFli+7f0BPxhfoKi+p3CIIIezjqn8VkFeo32W6uMlGI2Rg
   qsimGmsyHzM9rnddikMc3tkx1oSXmKCfa+XOfxIIpg+1UlfnjAgk5zJpm
   bgxMdxj2udAjfHsWHwOVIsyZro+hHs4PiVw/5n9V/aGBkuAaDLMOlaDjk
   Q==;
X-CSE-ConnectionGUID: KVCAv8sXSpePJ2sotTBdJw==
X-CSE-MsgGUID: ggSsEw+fRHWD0oV+ax27IA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5756071"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5756071"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:38:11 -0800
X-CSE-ConnectionGUID: q5pwNZRVROC9wd7rDjRmeA==
X-CSE-MsgGUID: Zk6ASyNGQcKL3ZZcMmqdcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15556947"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa001.fm.intel.com with ESMTP; 08 Dec 2026 20:38:08 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb9RJ-000000001lx-3KVK;
	Wed, 09 Dec 2026 04:38:02 +0000
Date: Wed, 09 Dec 2026 12:37:33 +0800
From: kernel test robot <lkp@intel.com>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: linux-serial@vger.kernel.org
Subject: [tty:tty-linus] BUILD SUCCESS
 9af3fc0f7ea64aeb53e17959d3249c6ff5ce6cfc
Message-ID: <20261209123733.ePvQ96rs-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-linus
branch HEAD: 9af3fc0f7ea64aeb53e17959d3249c6ff5ce6cfc  tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on G3L

elapsed time: 773m

configs tested: 577
configs skipped: 17

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
alpha                randconfig-r2102-20261208    gcc-10.5.0 cocci
alpha                randconfig-r2103-20261208    gcc-12.5.0 cocci
alpha                randconfig-r2108-20261208    gcc-16.2.0 cocci
alpha                randconfig-r2110-20261208    gcc-16.2.0 cocci
alpha                randconfig-r2301-20261208    gcc-12.5.0 sparse
alpha                randconfig-r2305-20261208    gcc-12.5.0 sparse
alpha                randconfig-r2306-20261208    gcc-14.4.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                             hsdk_defconfig    gcc-16.2.0
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                  randconfig-r2100-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2104-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2105-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2106-20261208    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261208    gcc-16.2.0 cocci
arc                  randconfig-r2111-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2302-20261208    gcc-12.5.0 sparse
arc                  randconfig-r2302-20261208    gcc-8.5.0  sparse
arc                  randconfig-r2305-20261208    gcc-8.5.0  sparse
arc                            tb10x_defconfig    clang-19
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                      am200epdkit_defconfig    gcc-16.2.0
arm                          axm55xx_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                             mmp2_defconfig    clang-19
arm                           moxart_defconfig    clang-19
arm                        multi_v4t_defconfig    clang-19
arm                         multi_v5_defconfig    gcc-16.2.0
arm                         mvebu_v5_defconfig    gcc-16.2.0
arm                         mvebu_v7_defconfig    gcc-16.2.0
arm                          orion5x_defconfig    clang-21
arm                           pxa910_defconfig    clang-24
arm                              pxa_defconfig    clang-24
arm                              pxa_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261208    gcc-12.5.0 cocci
arm                  randconfig-r2103-20261208    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261208    gcc-9.5.0  cocci
arm                  randconfig-r2107-20261208    clang-21   cocci
arm                  randconfig-r2107-20261208    clang-24   cocci
arm                  randconfig-r2107-20261208    gcc-9.5.0  cocci
arm                  randconfig-r2110-20261208    gcc-9.5.0  cocci
arm                  randconfig-r2111-20261208    gcc-11.5.0 cocci
arm                  randconfig-r2111-20261208    gcc-8.5.0  cocci
arm                  randconfig-r2308-20261208    clang-24   sparse
arm                  randconfig-r2309-20261208    clang-17   sparse
arm                         realview_defconfig    clang-17
arm                         spear3xx_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                randconfig-r2101-20261208    gcc-8.5.0  cocci
arm64                randconfig-r2106-20261208    gcc-14     cocci
arm64                randconfig-r2107-20261208    clang-24   cocci
arm64                randconfig-r2109-20261208    clang-24   cocci
arm64                randconfig-r2109-20261208    gcc-8.5.0  cocci
arm64                randconfig-r2301-20261208    gcc-12.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261208    clang-19
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2001-20261208    clang-19
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
csky                 randconfig-r2100-20261208    gcc-10.5.0 cocci
csky                 randconfig-r2103-20261208    gcc-14     cocci
csky                 randconfig-r2105-20261208    gcc-12.5.0 cocci
csky                 randconfig-r2107-20261208    gcc-8.5.0  cocci
csky                 randconfig-r2108-20261208    gcc-16.2.0 cocci
csky                 randconfig-r2109-20261208    gcc-16.2.0 cocci
csky                 randconfig-r2303-20261208    gcc-8.5.0  sparse
csky                 randconfig-r2311-20261208    gcc-13.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261208    clang-19
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2001-20261208    clang-19
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon              randconfig-r2103-20261208    gcc-12.5.0 cocci
hexagon              randconfig-r2105-20261208    gcc-13.5.0 cocci
hexagon              randconfig-r2105-20261208    gcc-8.5.0  cocci
hexagon              randconfig-r2106-20261208    gcc-11.5.0 cocci
hexagon              randconfig-r2110-20261208    clang-24   cocci
hexagon              randconfig-r2110-20261208    gcc-14     cocci
hexagon              randconfig-r2300-20261208    gcc-8.5.0  sparse
hexagon              randconfig-r2301-20261208    gcc-8.5.0  sparse
hexagon              randconfig-r2307-20261208    gcc-14.4.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261209    clang-22
i386        buildonly-randconfig-1001-20261209    clang-22
i386        buildonly-randconfig-1002-20261209    clang-22
i386        buildonly-randconfig-1003-20261209    clang-22
i386        buildonly-randconfig-1004-20261209    clang-22
i386        buildonly-randconfig-1005-20261209    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2100-20261208    clang-22   cocci
i386                  randconfig-2100-20261208    clang-23   cocci
i386                  randconfig-2101-20261208    clang-22   cocci
i386                  randconfig-2101-20261208    clang-23   cocci
i386                  randconfig-2102-20261208    clang-22   cocci
i386                  randconfig-2102-20261208    clang-23   cocci
i386                  randconfig-2103-20261208    clang-22   cocci
i386                  randconfig-2103-20261208    clang-23   cocci
i386                  randconfig-2104-20261208    clang-22   cocci
i386                  randconfig-2104-20261208    clang-23   cocci
i386                  randconfig-2105-20261208    clang-22   cocci
i386                  randconfig-2105-20261208    clang-23   cocci
i386                  randconfig-2200-20261208    clang-22   smatch
i386                  randconfig-2200-20261208    clang-23   smatch
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2302-20261208    clang-22   sparse
i386                 randconfig-r2101-20261208    gcc-12.5.0 cocci
i386                 randconfig-r2300-20261208    gcc-12.5.0 sparse
i386                 randconfig-r2304-20261208    gcc-12.5.0 sparse
i386                 randconfig-r2305-20261208    gcc-8.5.0  sparse
i386                 randconfig-r2309-20261208    gcc-13.5.0 sparse
i386                 randconfig-r2311-20261208    clang-24   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-22
loongarch                            defconfig    clang-24
loongarch                 loongson32_defconfig    gcc-16.2.0
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261208    gcc-9.5.0
loongarch             randconfig-2200-20261208    clang-18   smatch
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch            randconfig-r2102-20261208    gcc-13.5.0 cocci
loongarch            randconfig-r2103-20261208    gcc-13.5.0 cocci
loongarch            randconfig-r2107-20261208    gcc-16.2.0 cocci
loongarch            randconfig-r2108-20261208    gcc-11.5.0 cocci
loongarch            randconfig-r2108-20261208    gcc-14     cocci
loongarch            randconfig-r2109-20261208    gcc-16.2.0 cocci
loongarch            randconfig-r2110-20261208    clang-21   cocci
loongarch            randconfig-r2307-20261208    clang-24   sparse
loongarch            randconfig-r2308-20261208    clang-17   sparse
loongarch            randconfig-r2310-20261208    clang-17   sparse
loongarch            randconfig-r2310-20261208    gcc-11.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                          apollo_defconfig    clang-19
m68k                          apollo_defconfig    clang-24
m68k                                 defconfig    clang-22
m68k                                 defconfig    clang-24
m68k                         m5272c3_defconfig    clang-19
m68k                         m5272c3_defconfig    gcc-16.2.0
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2200-20261208    gcc-8.5.0  smatch
m68k                 randconfig-r2100-20261208    gcc-12.5.0 cocci
m68k                 randconfig-r2103-20261208    gcc-13.5.0 cocci
m68k                 randconfig-r2106-20261208    gcc-8.5.0  cocci
m68k                 randconfig-r2107-20261208    gcc-8.5.0  cocci
m68k                 randconfig-r2108-20261208    clang-21   cocci
m68k                 randconfig-r2109-20261208    gcc-9.5.0  cocci
m68k                 randconfig-r2303-20261208    gcc-8.5.0  sparse
m68k                 randconfig-r2308-20261208    gcc-13.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-22
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze           randconfig-r2102-20261208    gcc-8.5.0  cocci
microblaze           randconfig-r2300-20261208    gcc-8.5.0  sparse
microblaze           randconfig-r2303-20261208    gcc-12.5.0 sparse
microblaze           randconfig-r2305-20261208    gcc-14     sparse
microblaze           randconfig-r2307-20261208    clang-24   sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath25_defconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    clang-17
mips                          cobalt_defconfig    gcc-16.2.0
mips                      decstation_defconfig    gcc-16.2.0
mips                           eyeq6_defconfig    clang-21
mips                       fuloong2e_defconfig    gcc-16.2.0
mips                            ip28_defconfig    gcc-16.2.0
mips                      loongson2k_defconfig    clang-19
mips                 malta_qemu_32r6_defconfig    gcc-16.2.0
mips                         maltaup_defconfig    clang-21
mips                     maltaup_xpa_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2002-20261208    gcc-15.3.0
mips                  randconfig-2200-20261208    clang-17   smatch
mips                 randconfig-r2101-20261208    gcc-12.5.0 cocci
mips                 randconfig-r2101-20261208    gcc-13.5.0 cocci
mips                 randconfig-r2302-20261208    gcc-8.5.0  sparse
mips                 randconfig-r2308-20261208    gcc-13.5.0 sparse
mips                 randconfig-r2311-20261208    gcc-13.5.0 sparse
nios2                             alldefconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-22
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                randconfig-r2101-20261208    gcc-12.5.0 cocci
nios2                randconfig-r2104-20261208    gcc-12.5.0 cocci
nios2                randconfig-r2108-20261208    gcc-16.2.0 cocci
nios2                randconfig-r2109-20261208    gcc-14     cocci
nios2                randconfig-r2110-20261208    gcc-11.5.0 cocci
nios2                randconfig-r2111-20261208    gcc-9.5.0  cocci
nios2                randconfig-r2302-20261208    gcc-11.5.0 sparse
nios2                randconfig-r2306-20261208    clang-24   sparse
nios2                randconfig-r2309-20261208    clang-24   sparse
nios2                randconfig-r2311-20261208    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc          de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc             randconfig-r2102-20261208    gcc-13.5.0 cocci
openrisc             randconfig-r2103-20261208    gcc-10.5.0 cocci
openrisc             randconfig-r2103-20261208    gcc-12.5.0 cocci
openrisc             randconfig-r2110-20261208    gcc-16.2.0 cocci
openrisc             randconfig-r2305-20261208    gcc-12.5.0 sparse
openrisc             randconfig-r2309-20261208    gcc-11.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc               randconfig-r2101-20261208    gcc-13.5.0 cocci
parisc               randconfig-r2106-20261208    clang-21   cocci
parisc               randconfig-r2106-20261208    gcc-16.2.0 cocci
parisc               randconfig-r2108-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2109-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2304-20261208    gcc-11.5.0 sparse
parisc               randconfig-r2306-20261208    clang-24   sparse
parisc64                             defconfig    clang-22
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       bamboo_defconfig    gcc-16.2.0
powerpc                    currituck_defconfig    gcc-16.2.0
powerpc                      ep8248e_defconfig    gcc-16.2.0
powerpc                         fsp2_defconfig    gcc-16.2.0
powerpc                    lite5200b_defconfig    gcc-16.2.0
powerpc                      mpc5200_defconfig    clang-24
powerpc                  mpc837x_rdb_defconfig    gcc-16.2.0
powerpc                   mpc885_ads_defconfig    gcc-16.2.0
powerpc                       pcm030_defconfig    clang-21
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc              randconfig-r2100-20261208    gcc-12.5.0 cocci
powerpc              randconfig-r2100-20261208    gcc-13.5.0 cocci
powerpc              randconfig-r2107-20261208    gcc-16.2.0 cocci
powerpc              randconfig-r2110-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2111-20261208    clang-21   cocci
powerpc              randconfig-r2111-20261208    clang-24   cocci
powerpc              randconfig-r2304-20261208    gcc-8.5.0  sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                      taishan_defconfig    clang-19
powerpc                      tqm8548_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261208    gcc-8.5.0  cocci
powerpc64            randconfig-r2101-20261208    gcc-14     cocci
powerpc64            randconfig-r2110-20261208    gcc-8.5.0  cocci
powerpc64            randconfig-r2301-20261208    gcc-11.5.0 sparse
powerpc64            randconfig-r2301-20261208    gcc-14     sparse
powerpc64            randconfig-r2301-20261208    gcc-8.5.0  sparse
powerpc64            randconfig-r2304-20261208    gcc-14     sparse
powerpc64            randconfig-r2309-20261208    gcc-13.5.0 sparse
powerpc64            randconfig-r2310-20261208    clang-24   sparse
powerpc64            randconfig-r2310-20261208    gcc-14.4.0 sparse
riscv                             alldefconfig    gcc-16.2.0
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261208    clang-17
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2001-20261208    clang-17
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2002-20261208    clang-17
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2003-20261208    clang-17
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2004-20261208    clang-17
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2005-20261208    clang-17
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                randconfig-r2108-20261208    clang-24   cocci
riscv                randconfig-r2109-20261208    gcc-11.5.0 cocci
riscv                randconfig-r2110-20261208    clang-24   cocci
riscv                randconfig-r2111-20261208    gcc-16.2.0 cocci
riscv                randconfig-r2300-20261208    gcc-12.5.0 sparse
riscv                randconfig-r2303-20261208    gcc-12.5.0 sparse
riscv                randconfig-r2306-20261208    gcc-13.5.0 sparse
riscv                randconfig-r2308-20261208    gcc-14.4.0 sparse
riscv                randconfig-r2310-20261208    gcc-13.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-21
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2000-20261208    clang-24
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2001-20261208    clang-24
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2002-20261208    clang-24
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2003-20261208    clang-24
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2004-20261208    clang-24
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2005-20261208    clang-24
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2200-20261208    clang-17   smatch
s390                  randconfig-2200-20261208    clang-24   smatch
s390                 randconfig-r2104-20261208    gcc-13.5.0 cocci
s390                 randconfig-r2105-20261208    gcc-12.5.0 cocci
s390                 randconfig-r2107-20261208    gcc-11.5.0 cocci
s390                 randconfig-r2109-20261208    gcc-16.2.0 cocci
s390                 randconfig-r2302-20261208    gcc-12.5.0 sparse
s390                 randconfig-r2303-20261208    gcc-11.5.0 sparse
s390                 randconfig-r2309-20261208    clang-24   sparse
s390                 randconfig-r2309-20261208    gcc-14.4.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7705_defconfig    gcc-16.2.0
sh                                j2_defconfig    gcc-16.2.0
sh                           kfr2r09_defconfig    gcc-16.2.0
sh                           lboxre2_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2200-20261208    gcc-13.5.0 smatch
sh                   randconfig-r2100-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2101-20261208    gcc-10.5.0 cocci
sh                   randconfig-r2102-20261208    gcc-14     cocci
sh                   randconfig-r2104-20261208    gcc-10.5.0 cocci
sh                   randconfig-r2105-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2107-20261208    gcc-14     cocci
sh                   randconfig-r2109-20261208    clang-21   cocci
sh                   randconfig-r2111-20261208    clang-24   cocci
sh                   randconfig-r2111-20261208    gcc-16.2.0 cocci
sh                   randconfig-r2302-20261208    gcc-14     sparse
sh                   randconfig-r2306-20261208    clang-17   sparse
sh                   randconfig-r2306-20261208    gcc-13.5.0 sparse
sh                           rsk7203_defconfig    clang-21
sh                           sdk7786_defconfig    gcc-16.2.0
sh                            se7206_defconfig    gcc-16.2.0
sh                            se7780_defconfig    clang-21
sh                   sh7785lcr_32bit_defconfig    clang-21
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261208    clang-20
sparc                 randconfig-2001-20261208    clang-20
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                randconfig-r2104-20261208    gcc-13.5.0 cocci
sparc                randconfig-r2104-20261208    gcc-14     cocci
sparc                randconfig-r2105-20261208    gcc-12.5.0 cocci
sparc                randconfig-r2307-20261208    gcc-11.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261208    clang-20
sparc64               randconfig-2001-20261208    clang-20
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261208    gcc-11.5.0
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64              randconfig-r2104-20261208    gcc-12.5.0 cocci
sparc64              randconfig-r2108-20261208    gcc-9.5.0  cocci
sparc64              randconfig-r2111-20261208    gcc-16.2.0 cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261208    clang-20
um                    randconfig-2001-20261208    clang-20
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2200-20261208    gcc-14     smatch
um                   randconfig-r2100-20261208    gcc-12.5.0 cocci
um                   randconfig-r2100-20261208    gcc-14     cocci
um                   randconfig-r2101-20261208    gcc-8.5.0  cocci
um                   randconfig-r2102-20261208    gcc-8.5.0  cocci
um                   randconfig-r2104-20261208    gcc-12.5.0 cocci
um                   randconfig-r2104-20261208    gcc-8.5.0  cocci
um                   randconfig-r2105-20261208    gcc-10.5.0 cocci
um                   randconfig-r2106-20261208    gcc-8.5.0  cocci
um                   randconfig-r2107-20261208    gcc-16.2.0 cocci
um                   randconfig-r2108-20261208    clang-24   cocci
um                   randconfig-r2111-20261208    gcc-14     cocci
um                   randconfig-r2300-20261208    gcc-14     sparse
um                   randconfig-r2305-20261208    gcc-11.5.0 sparse
um                   randconfig-r2310-20261208    clang-24   sparse
um                   randconfig-r2311-20261208    clang-17   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261209    clang-22
x86_64      buildonly-randconfig-1001-20261209    clang-22
x86_64      buildonly-randconfig-1002-20261209    clang-22
x86_64      buildonly-randconfig-1003-20261209    clang-22
x86_64      buildonly-randconfig-1004-20261209    clang-22
x86_64      buildonly-randconfig-1005-20261209    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                   kexec    clang-23
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2000-20261208    clang-23
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2001-20261208    clang-23
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2002-20261208    clang-23
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-23
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-23
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-23
x86_64                randconfig-2006-20261208    clang-22
x86_64                randconfig-2006-20261208    clang-23
x86_64                randconfig-2007-20261208    clang-22
x86_64                randconfig-2007-20261208    clang-23
x86_64                randconfig-2008-20261208    clang-22
x86_64                randconfig-2008-20261208    clang-23
x86_64                randconfig-2009-20261208    clang-22
x86_64                randconfig-2009-20261208    clang-23
x86_64                randconfig-2010-20261208    clang-22
x86_64                randconfig-2010-20261208    clang-23
x86_64                randconfig-2011-20261208    clang-22
x86_64                randconfig-2011-20261208    clang-23
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64               randconfig-r2105-20261208    gcc-14     cocci
x86_64               randconfig-r2106-20261208    clang-24   cocci
x86_64               randconfig-r2106-20261208    gcc-16.2.0 cocci
x86_64               randconfig-r2300-20261208    gcc-11.5.0 sparse
x86_64               randconfig-r2311-20261208    gcc-14.4.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                                rhel-9.4    clang-23
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    clang-23
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                           rhel-9.4-func    clang-23
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                     rhel-9.4-kselftests    clang-23
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    clang-23
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    clang-23
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-23
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   nommu_kc705_defconfig    clang-17
xtensa                randconfig-2000-20261208    clang-19
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2001-20261208    clang-19
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa               randconfig-r2102-20261208    gcc-12.5.0 cocci
xtensa               randconfig-r2103-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2106-20261208    clang-24   cocci
xtensa               randconfig-r2108-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2109-20261208    clang-24   cocci
xtensa               randconfig-r2304-20261208    gcc-8.5.0  sparse
xtensa               randconfig-r2306-20261208    gcc-11.5.0 sparse
xtensa               randconfig-r2307-20261208    clang-17   sparse
xtensa               randconfig-r2307-20261208    gcc-13.5.0 sparse
xtensa               randconfig-r2308-20261208    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
