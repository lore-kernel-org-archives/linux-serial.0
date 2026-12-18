Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621463;
	b=e9dY5bjtx+ZaaeU9dDy9yvxrqU075q7f/UqTFv5/h8yaBe/KdV0ZQHKAhS8v3izsEGZk
	 78kJTS5fu+438mGd+cplcmNty3B2cPE5oWrcOM38zveL6qQ1sSpZaClujl1txvoHFU0qq
	 WO6nzG/ZhxAeqG4UloPZ+bJNbqg5uZcvWpN/DfYuO2sTOCU6c4DpLi8IrG0jLxc4a+JuG
	 /Pg3clxxmhScy3ZHS6LkJu4dANISoH0d9VFEy6gM515qyUi6K1tWqp72mvt9XUmpd7+z6
	 YNHl9R4mAsrFxunHXk8fltHw/6hJyEZhapySuUmiB/1vAjWqTrmlM6PKp4zweLwQXPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621463;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NFkr2UgCHnPIjbsduZyr0r3R8cJo0wO4txFsGpzjwkQ=;
	b=vsRFVHhsIb6oQ+IU69k5itXWmUDtGwlAjnocLngnyWraEN0B97MGp12IH7EsH2auWx2+
	 yLQWAPeg/Vq1jbEF5EORCDNOXxNf/h2Ev33Wi/UD64v/kOPyM7FSSmsmXATIYG8SjsEfj
	 h4ZuGYbrtq8RAkd/E0NcRG51yghsuAdn/J7ZvaqVwocmklxLKdHRK5g6uf7feFyf+0vsD
	 Oj7sd306OoaWUdhSsUIF9vQY5F9yAi7nxkbsZFBlE5xCLeEWpXTp1dz/HjgiyKhB0AIdl
	 8rzAxtMrfOtnwlfbKW84MpQZG7flfEHg5rCMeRGuVRAYlKg/wrexDJksCtCX6SyNt0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aokMhInM;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37403606A32D
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 19:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37403606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aokMhInM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797621463; x=1829157463;
  h=date:from:to:cc:subject:message-id;
  bh=NFkr2UgCHnPIjbsduZyr0r3R8cJo0wO4txFsGpzjwkQ=;
  b=aokMhInMlxWYQDenN9NNlm3PIq6Nbf7uzAX5ic0tDf+Ab7HUx+reeHDJ
   tEia+xMce2J8Xzr+fmPqqV5RaNg82aLA5a0D65yKid8P4N++2KUPSdOG5
   YihTGhlTjOfT9ex7xr9Yh9aYRDyuBWBln2XVfPbsppVt/Vw1GicOgK2H8
   7h4XpEazWJCOAAdduNilA5TQWbFjs/S1m2p2oOQcfFN1fEmigSjqZl+aI
   47LCxX+atmGNr1KMEnVmgxkPitjuznaZ6ClnW7NaiWP48gY/IJ/IkW2Ng
   jCyUndN+BjZliMX8rR8Oh3oQwJbxxBNU1hYesNsnPGBSqlQzYo65gyvqe
   w==;
X-CSE-ConnectionGUID: HxD2SIs7SIKgeKiZUZXsow==
X-CSE-MsgGUID: 9PxkBDOQRVKFlucaMra4BA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6713099"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6713099"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 11:17:42 -0800
X-CSE-ConnectionGUID: Y2zzu3soRSqUJ2BCUasrgw==
X-CSE-MsgGUID: p9gyGaoETv2WLnq7VeYXhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18383407"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 18 Dec 2026 11:17:40 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xedST-00000000RmF-3CWZ;
	Fri, 18 Dec 2026 19:17:37 +0000
Date: Sat, 19 Dec 2026 03:17:35 +0800
From: kernel test robot <lkp@intel.com>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: linux-serial@vger.kernel.org
Subject: [tty:tty-next] BUILD SUCCESS
 058bd97c012b94ddd5e8d8473d0f0763d6627969
Message-ID: <20261219031735.7f7c5koM-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
branch HEAD: 058bd97c012b94ddd5e8d8473d0f0763d6627969  s390/fs3270: Use guard()s

elapsed time: 2488m

configs tested: 888
configs skipped: 7

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261216    gcc-10.5.0
alpha        randconfig-2000-20261217    gcc-8.5.0
alpha        randconfig-2000-20261218    gcc-16.2.0
alpha        randconfig-2001-20261216    gcc-10.5.0
alpha        randconfig-2001-20261217    gcc-8.5.0
alpha        randconfig-2001-20261218    gcc-16.2.0
alpha        randconfig-2200-20261216    gcc-14.4.0 smatch
alpha        randconfig-2200-20261217    gcc-15.3.0 smatch
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
alpha       randconfig-r2101-20261216    gcc-16.2.0 cocci
alpha       randconfig-r2101-20261216    gcc-8.5.0  cocci
alpha       randconfig-r2102-20261216    clang-20   cocci
alpha       randconfig-r2102-20261216    gcc-8.5.0  cocci
alpha       randconfig-r2102-20261218    clang-17   cocci
alpha       randconfig-r2105-20261216    clang-24   cocci
alpha       randconfig-r2105-20261216    gcc-16.2.0 cocci
alpha       randconfig-r2107-20261218    clang-24   cocci
alpha       randconfig-r2108-20261217    gcc-8.5.0  cocci
alpha       randconfig-r2109-20261218    clang-24   cocci
alpha       randconfig-r2110-20261216    clang-24   cocci
alpha       randconfig-r2302-20261216    gcc-11.5.0 sparse
alpha       randconfig-r2304-20261216    clang-24   sparse
alpha       randconfig-r2305-20261216    gcc-8.5.0  sparse
alpha       randconfig-r2307-20261218    clang-24   sparse
alpha       randconfig-r2308-20261216    clang-17   sparse
alpha       randconfig-r2309-20261216    gcc-16.2.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261216    gcc-14.4.0
arc          randconfig-2000-20261217    gcc-11.5.0
arc          randconfig-2000-20261218    gcc-8.5.0
arc          randconfig-2001-20261216    gcc-14.4.0
arc          randconfig-2001-20261217    gcc-11.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2002-20261216    gcc-14.4.0
arc          randconfig-2002-20261217    gcc-11.5.0
arc          randconfig-2002-20261218    gcc-8.5.0
arc          randconfig-2003-20261216    gcc-14.4.0
arc          randconfig-2003-20261217    gcc-11.5.0
arc          randconfig-2003-20261218    gcc-8.5.0
arc          randconfig-2004-20261216    gcc-14.4.0
arc          randconfig-2004-20261217    gcc-11.5.0
arc          randconfig-2004-20261218    gcc-8.5.0
arc          randconfig-2005-20261216    gcc-14.4.0
arc          randconfig-2005-20261217    gcc-11.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2006-20261216    clang-17
arc          randconfig-2006-20261217    clang-24
arc          randconfig-2006-20261218    clang-24
arc          randconfig-2007-20261216    clang-17
arc          randconfig-2007-20261217    clang-24
arc          randconfig-2007-20261218    clang-24
arc          randconfig-2200-20261216    gcc-10.5.0 smatch
arc          randconfig-2200-20261217    gcc-8.5.0  smatch
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc         randconfig-r2100-20261218    gcc-13.5.0 cocci
arc         randconfig-r2102-20261216    clang-17   cocci
arc         randconfig-r2104-20261216    clang-24   cocci
arc         randconfig-r2104-20261218    clang-17   cocci
arc         randconfig-r2107-20261218    gcc-11.5.0 cocci
arc         randconfig-r2109-20261216    clang-24   cocci
arc         randconfig-r2303-20261218    gcc-14     sparse
arc         randconfig-r2305-20261218    gcc-14     sparse
arc         randconfig-r2306-20261217    gcc-12.5.0 sparse
arc         randconfig-r2311-20261216    gcc-16.2.0 sparse
arc         randconfig-r2311-20261216    gcc-8.5.0  sparse
arc                   tb10x_defconfig    gcc-16.2.0
arm                         defconfig    gcc-16.2.0
arm                  exynos_defconfig    clang-17
arm              footbridge_defconfig    gcc-16.2.0
arm                   h3600_defconfig    clang-17
arm                    hisi_defconfig    clang-24
arm           milbeaut_m10v_defconfig    gcc-16.2.0
arm                  pxa910_defconfig    gcc-16.2.0
arm                     pxa_defconfig    gcc-16.2.0
arm          randconfig-2000-20261216    gcc-8.5.0
arm          randconfig-2000-20261217    clang-17
arm          randconfig-2000-20261218    clang-18
arm          randconfig-2001-20261216    gcc-8.5.0
arm          randconfig-2001-20261217    clang-17
arm          randconfig-2001-20261218    clang-18
arm          randconfig-2002-20261216    gcc-8.5.0
arm          randconfig-2002-20261217    clang-17
arm          randconfig-2002-20261218    clang-18
arm          randconfig-2003-20261216    clang-17
arm          randconfig-2003-20261217    clang-24
arm          randconfig-2003-20261218    clang-24
arm          randconfig-2004-20261216    clang-17
arm          randconfig-2004-20261217    clang-24
arm          randconfig-2004-20261218    clang-24
arm          randconfig-2005-20261216    clang-17
arm          randconfig-2005-20261217    clang-24
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2006-20261216    clang-17
arm          randconfig-2006-20261217    clang-24
arm          randconfig-2006-20261218    clang-24
arm          randconfig-2200-20261216    gcc-16.2.0 smatch
arm          randconfig-2200-20261217    gcc-13.5.0 smatch
arm          randconfig-2200-20261218    gcc-10.5.0 smatch
arm         randconfig-r2100-20261216    gcc-8.5.0  cocci
arm         randconfig-r2106-20261216    clang-19   cocci
arm         randconfig-r2106-20261216    clang-24   cocci
arm         randconfig-r2108-20261218    clang-24   cocci
arm         randconfig-r2109-20261216    gcc-10.5.0 cocci
arm         randconfig-r2109-20261218    gcc-11.5.0 cocci
arm         randconfig-r2300-20261216    clang-24   sparse
arm         randconfig-r2301-20261216    clang-24   sparse
arm         randconfig-r2306-20261216    clang-17   sparse
arm                 socfpga_defconfig    gcc-16.2.0
arm                 wpcm450_defconfig    clang-24
arm                 wpcm450_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261216    gcc-8.5.0
arm64        randconfig-2000-20261217    clang-17
arm64        randconfig-2000-20261218    clang-18
arm64        randconfig-2001-20261216    gcc-8.5.0
arm64        randconfig-2001-20261217    clang-17
arm64        randconfig-2001-20261218    clang-18
arm64        randconfig-2002-20261216    gcc-8.5.0
arm64        randconfig-2002-20261217    clang-17
arm64        randconfig-2002-20261218    clang-18
arm64        randconfig-2003-20261216    gcc-14.4.0
arm64        randconfig-2003-20261217    gcc-16.2.0
arm64        randconfig-2003-20261218    gcc-16.2.0
arm64        randconfig-2004-20261216    gcc-14.4.0
arm64        randconfig-2004-20261217    gcc-16.2.0
arm64        randconfig-2004-20261218    gcc-16.2.0
arm64        randconfig-2005-20261216    gcc-14.4.0
arm64        randconfig-2005-20261217    gcc-16.2.0
arm64        randconfig-2005-20261218    gcc-16.2.0
arm64        randconfig-2006-20261216    gcc-14.4.0
arm64        randconfig-2006-20261217    gcc-16.2.0
arm64        randconfig-2006-20261218    gcc-16.2.0
arm64        randconfig-2200-20261216    gcc-13.5.0 smatch
arm64        randconfig-2200-20261217    gcc-12.5.0 smatch
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64       randconfig-r2100-20261216    gcc-8.5.0  cocci
arm64       randconfig-r2101-20261216    clang-20   cocci
arm64       randconfig-r2103-20261217    clang-17   cocci
arm64       randconfig-r2106-20261216    gcc-8.5.0  cocci
arm64       randconfig-r2106-20261218    clang-24   cocci
arm64       randconfig-r2108-20261218    clang-24   cocci
arm64       randconfig-r2109-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2111-20261216    gcc-13.5.0 cocci
arm64       randconfig-r2111-20261216    gcc-8.5.0  cocci
arm64       randconfig-r2302-20261216    clang-24   sparse
arm64       randconfig-r2303-20261216    gcc-8.5.0  sparse
arm64       randconfig-r2304-20261216    gcc-11.5.0 sparse
arm64       randconfig-r2307-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2308-20261216    gcc-9.5.0  sparse
arm64       randconfig-r2308-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2309-20261216    gcc-8.5.0  sparse
csky                        defconfig    clang-24
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261216    gcc-12.5.0
csky         randconfig-2000-20261217    gcc-13.5.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2001-20261216    gcc-12.5.0
csky         randconfig-2001-20261217    gcc-13.5.0
csky         randconfig-2001-20261218    gcc-16.2.0
csky         randconfig-2002-20261216    gcc-14.4.0
csky         randconfig-2002-20261217    gcc-16.2.0
csky         randconfig-2002-20261218    gcc-16.2.0
csky         randconfig-2003-20261216    gcc-14.4.0
csky         randconfig-2003-20261217    gcc-16.2.0
csky         randconfig-2003-20261218    gcc-16.2.0
csky         randconfig-2200-20261216    gcc-16.2.0 smatch
csky         randconfig-2200-20261217    gcc-11.5.0 smatch
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky        randconfig-r2101-20261217    clang-17   cocci
csky        randconfig-r2103-20261216    clang-24   cocci
csky        randconfig-r2103-20261216    gcc-16.2.0 cocci
csky        randconfig-r2104-20261216    gcc-8.5.0  cocci
csky        randconfig-r2107-20261216    gcc-8.5.0  cocci
csky        randconfig-r2109-20261218    clang-24   cocci
csky        randconfig-r2301-20261216    gcc-8.5.0  sparse
csky        randconfig-r2302-20261216    gcc-11.5.0 sparse
csky        randconfig-r2302-20261216    gcc-14.4.0 sparse
csky        randconfig-r2305-20261216    gcc-14.4.0 sparse
csky        randconfig-r2306-20261218    gcc-16.2.0 sparse
csky        randconfig-r2307-20261216    gcc-9.5.0  sparse
csky        randconfig-r2307-20261217    gcc-12.5.0 sparse
csky        randconfig-r2310-20261216    gcc-16.2.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261216    gcc-12.5.0
hexagon      randconfig-2000-20261217    gcc-13.5.0
hexagon      randconfig-2000-20261218    gcc-16.2.0
hexagon      randconfig-2001-20261216    gcc-12.5.0
hexagon      randconfig-2001-20261217    gcc-13.5.0
hexagon      randconfig-2001-20261218    gcc-16.2.0
hexagon      randconfig-2002-20261216    clang-24
hexagon      randconfig-2002-20261217    clang-24
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2003-20261216    clang-24
hexagon      randconfig-2003-20261217    clang-24
hexagon      randconfig-2003-20261218    clang-24
hexagon      randconfig-2200-20261216    clang-24   smatch
hexagon      randconfig-2200-20261217    clang-24   smatch
hexagon      randconfig-2200-20261218    clang-24   smatch
hexagon     randconfig-r2100-20261216    clang-24   cocci
hexagon     randconfig-r2101-20261218    clang-17   cocci
hexagon     randconfig-r2103-20261216    gcc-8.5.0  cocci
hexagon     randconfig-r2107-20261216    gcc-10.5.0 cocci
hexagon     randconfig-r2107-20261217    gcc-8.5.0  cocci
hexagon     randconfig-r2109-20261217    gcc-8.5.0  cocci
hexagon     randconfig-r2110-20261216    gcc-8.5.0  cocci
hexagon     randconfig-r2111-20261216    clang-19   cocci
hexagon     randconfig-r2306-20261216    gcc-16.2.0 sparse
hexagon     randconfig-r2309-20261216    gcc-9.5.0  sparse
hexagon     randconfig-r2311-20261218    clang-24   sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261216    gcc-14
i386         randconfig-2000-20261217    gcc-14
i386         randconfig-2000-20261218    clang-23
i386         randconfig-2001-20261216    gcc-14
i386         randconfig-2001-20261217    gcc-14
i386         randconfig-2001-20261218    clang-23
i386         randconfig-2002-20261216    gcc-14
i386         randconfig-2002-20261217    gcc-14
i386         randconfig-2002-20261218    clang-23
i386         randconfig-2003-20261216    gcc-14
i386         randconfig-2003-20261217    gcc-14
i386         randconfig-2003-20261218    clang-23
i386         randconfig-2004-20261216    gcc-14
i386         randconfig-2004-20261217    gcc-14
i386         randconfig-2004-20261218    clang-23
i386         randconfig-2005-20261216    gcc-14
i386         randconfig-2005-20261217    gcc-14
i386         randconfig-2005-20261218    clang-23
i386         randconfig-2006-20261216    clang-23
i386         randconfig-2006-20261217    gcc-14
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2007-20261216    clang-23
i386         randconfig-2007-20261217    gcc-14
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2008-20261216    clang-23
i386         randconfig-2008-20261217    gcc-14
i386         randconfig-2008-20261218    gcc-14
i386         randconfig-2009-20261216    clang-23
i386         randconfig-2009-20261217    gcc-14
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2010-20261216    clang-23
i386         randconfig-2010-20261217    gcc-14
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2011-20261216    clang-23
i386         randconfig-2011-20261217    gcc-14
i386         randconfig-2011-20261218    gcc-14
i386         randconfig-2012-20261216    clang-23
i386         randconfig-2012-20261217    gcc-14
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2100-20261216    clang-23   cocci
i386         randconfig-2100-20261217    gcc-14     cocci
i386         randconfig-2100-20261218    clang-23   cocci
i386         randconfig-2101-20261216    clang-23   cocci
i386         randconfig-2101-20261217    gcc-14     cocci
i386         randconfig-2101-20261218    clang-23   cocci
i386         randconfig-2102-20261216    clang-23   cocci
i386         randconfig-2102-20261217    gcc-14     cocci
i386         randconfig-2102-20261218    clang-23   cocci
i386         randconfig-2103-20261216    clang-23   cocci
i386         randconfig-2103-20261217    gcc-14     cocci
i386         randconfig-2103-20261218    clang-23   cocci
i386         randconfig-2104-20261216    clang-23   cocci
i386         randconfig-2104-20261217    gcc-14     cocci
i386         randconfig-2104-20261218    clang-23   cocci
i386         randconfig-2105-20261216    clang-23   cocci
i386         randconfig-2105-20261217    gcc-14     cocci
i386         randconfig-2105-20261218    clang-23   cocci
i386         randconfig-2200-20261216    gcc-14     smatch
i386         randconfig-2200-20261217    gcc-14     smatch
i386         randconfig-2200-20261218    gcc-14     smatch
i386         randconfig-2300-20261216    gcc-14     sparse
i386         randconfig-2300-20261217    gcc-14     sparse
i386         randconfig-2300-20261218    clang-23   sparse
i386         randconfig-2301-20261216    gcc-14     sparse
i386         randconfig-2301-20261217    gcc-14     sparse
i386         randconfig-2301-20261218    clang-23   sparse
i386         randconfig-2302-20261216    gcc-14     sparse
i386         randconfig-2302-20261217    gcc-14     sparse
i386         randconfig-2302-20261218    clang-23   sparse
i386        randconfig-r2103-20261216    clang-20   cocci
i386        randconfig-r2106-20261218    gcc-11.5.0 cocci
i386        randconfig-r2110-20261218    clang-24   cocci
i386        randconfig-r2111-20261218    clang-24   cocci
i386        randconfig-r2301-20261216    clang-23   sparse
i386        randconfig-r2301-20261218    gcc-14     sparse
i386        randconfig-r2302-20261218    gcc-14     sparse
i386        randconfig-r2303-20261216    clang-24   sparse
i386        randconfig-r2304-20261218    gcc-14     sparse
i386        randconfig-r2310-20261216    gcc-9.5.0  sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261216    gcc-10.5.0
loongarch    randconfig-2000-20261217    gcc-8.5.0
loongarch    randconfig-2000-20261218    gcc-12.5.0
loongarch    randconfig-2001-20261216    gcc-10.5.0
loongarch    randconfig-2001-20261217    gcc-8.5.0
loongarch    randconfig-2001-20261218    gcc-12.5.0
loongarch    randconfig-2002-20261216    clang-24
loongarch    randconfig-2002-20261217    clang-24
loongarch    randconfig-2002-20261218    clang-24
loongarch    randconfig-2003-20261216    clang-24
loongarch    randconfig-2003-20261217    clang-24
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2200-20261216    gcc-13.5.0 smatch
loongarch    randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch   randconfig-r2103-20261218    gcc-13.5.0 cocci
loongarch   randconfig-r2106-20261216    clang-24   cocci
loongarch   randconfig-r2108-20261218    gcc-11.5.0 cocci
loongarch   randconfig-r2109-20261216    clang-24   cocci
loongarch   randconfig-r2110-20261216    clang-24   cocci
loongarch   randconfig-r2110-20261216    gcc-13.5.0 cocci
loongarch   randconfig-r2111-20261216    clang-24   cocci
loongarch   randconfig-r2302-20261217    clang-24   sparse
loongarch   randconfig-r2303-20261216    gcc-11.5.0 sparse
loongarch   randconfig-r2305-20261216    clang-24   sparse
loongarch   randconfig-r2311-20261216    gcc-8.5.0  sparse
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    clang-22
m68k         randconfig-2000-20261216    gcc-10.5.0
m68k         randconfig-2000-20261217    gcc-8.5.0
m68k         randconfig-2000-20261218    gcc-16.2.0
m68k         randconfig-2001-20261216    gcc-10.5.0
m68k         randconfig-2001-20261217    gcc-8.5.0
m68k         randconfig-2001-20261218    gcc-16.2.0
m68k         randconfig-2200-20261216    gcc-11.5.0 smatch
m68k         randconfig-2200-20261217    gcc-10.5.0 smatch
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k        randconfig-r2102-20261216    gcc-14.4.0 cocci
m68k        randconfig-r2103-20261216    clang-20   cocci
m68k        randconfig-r2105-20261218    gcc-13.5.0 cocci
m68k        randconfig-r2107-20261216    clang-19   cocci
m68k        randconfig-r2111-20261218    clang-24   cocci
m68k        randconfig-r2303-20261216    gcc-11.5.0 sparse
m68k        randconfig-r2306-20261218    clang-24   sparse
m68k        randconfig-r2307-20261216    gcc-8.5.0  sparse
m68k        randconfig-r2309-20261218    gcc-16.2.0 sparse
m68k                   sun3_defconfig    clang-24
microblaze               alldefconfig    gcc-16.2.0
microblaze                  defconfig    clang-22
microblaze              mmu_defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261216    gcc-10.5.0
microblaze   randconfig-2000-20261217    gcc-8.5.0
microblaze   randconfig-2000-20261218    gcc-16.2.0
microblaze   randconfig-2001-20261216    gcc-10.5.0
microblaze   randconfig-2001-20261217    gcc-8.5.0
microblaze   randconfig-2001-20261218    gcc-16.2.0
microblaze   randconfig-2200-20261216    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze  randconfig-r2100-20261218    clang-17   cocci
microblaze  randconfig-r2104-20261216    gcc-8.5.0  cocci
microblaze  randconfig-r2106-20261216    gcc-8.5.0  cocci
microblaze  randconfig-r2111-20261216    gcc-8.5.0  cocci
microblaze  randconfig-r2300-20261217    clang-24   sparse
microblaze  randconfig-r2302-20261216    gcc-11.5.0 sparse
microblaze  randconfig-r2303-20261218    gcc-10.5.0 sparse
microblaze  randconfig-r2306-20261216    gcc-8.5.0  sparse
microblaze  randconfig-r2308-20261216    gcc-16.2.0 sparse
microblaze  randconfig-r2309-20261218    clang-24   sparse
microblaze  randconfig-r2310-20261216    gcc-8.5.0  sparse
microblaze  randconfig-r2311-20261218    gcc-16.2.0 sparse
mips                     allmodconfig    gcc-16.2.0
mips          cavium_octeon_defconfig    gcc-16.2.0
mips                 cobalt_defconfig    clang-17
mips                 cobalt_defconfig    clang-24
mips                 db1xxx_defconfig    gcc-16.2.0
mips                   ip27_defconfig    gcc-16.2.0
mips                   ip32_defconfig    gcc-16.2.0
mips              loongson3_defconfig    gcc-16.2.0
mips              maltaaprp_defconfig    clang-24
mips          maltasmvp_eva_defconfig    gcc-16.2.0
mips                maltaup_defconfig    gcc-16.2.0
mips                   mtx1_defconfig    gcc-16.2.0
mips         randconfig-2000-20261216    clang-24
mips         randconfig-2000-20261217    gcc-9.5.0
mips         randconfig-2000-20261218    clang-24
mips         randconfig-2001-20261216    clang-24
mips         randconfig-2001-20261217    gcc-9.5.0
mips         randconfig-2001-20261218    clang-24
mips         randconfig-2002-20261216    clang-24
mips         randconfig-2002-20261217    gcc-9.5.0
mips         randconfig-2002-20261218    clang-24
mips         randconfig-2200-20261216    clang-23   smatch
mips         randconfig-2200-20261217    clang-24   smatch
mips         randconfig-2200-20261218    clang-21   smatch
mips        randconfig-r2100-20261217    clang-17   cocci
mips        randconfig-r2103-20261218    clang-17   cocci
mips        randconfig-r2107-20261216    gcc-13.5.0 cocci
mips        randconfig-r2108-20261216    gcc-10.5.0 cocci
mips        randconfig-r2108-20261216    gcc-8.5.0  cocci
mips        randconfig-r2111-20261217    gcc-8.5.0  cocci
mips        randconfig-r2302-20261216    clang-24   sparse
mips        randconfig-r2304-20261216    gcc-8.5.0  sparse
mips        randconfig-r2305-20261216    gcc-11.5.0 sparse
mips        randconfig-r2305-20261217    clang-24   sparse
mips        randconfig-r2307-20261216    gcc-8.5.0  sparse
mips        randconfig-r2308-20261216    gcc-8.5.0  sparse
mips        randconfig-r2309-20261216    gcc-8.5.0  sparse
mips                   xway_defconfig    clang-24
nios2                 10m50_defconfig    gcc-16.2.0
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261216    gcc-10.5.0
nios2        randconfig-2000-20261217    gcc-8.5.0
nios2        randconfig-2000-20261218    gcc-12.5.0
nios2        randconfig-2001-20261216    gcc-10.5.0
nios2        randconfig-2001-20261217    gcc-8.5.0
nios2        randconfig-2001-20261218    gcc-12.5.0
nios2        randconfig-2002-20261216    clang-24
nios2        randconfig-2002-20261217    clang-24
nios2        randconfig-2002-20261218    clang-24
nios2        randconfig-2003-20261216    clang-24
nios2        randconfig-2003-20261217    clang-24
nios2        randconfig-2003-20261218    clang-24
nios2        randconfig-2200-20261216    gcc-8.5.0  smatch
nios2        randconfig-2200-20261217    gcc-8.5.0  smatch
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2       randconfig-r2102-20261216    gcc-8.5.0  cocci
nios2       randconfig-r2102-20261218    gcc-13.5.0 cocci
nios2       randconfig-r2104-20261217    clang-17   cocci
nios2       randconfig-r2110-20261218    gcc-11.5.0 cocci
nios2       randconfig-r2300-20261218    gcc-14     sparse
nios2       randconfig-r2301-20261216    gcc-14.4.0 sparse
nios2       randconfig-r2304-20261216    gcc-14.4.0 sparse
nios2       randconfig-r2306-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2308-20261216    gcc-8.5.0  sparse
nios2       randconfig-r2308-20261218    clang-24   sparse
nios2       randconfig-r2309-20261216    gcc-8.5.0  sparse
nios2       randconfig-r2311-20261216    gcc-9.5.0  sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261216    clang-24
openrisc     randconfig-2000-20261217    gcc-9.5.0
openrisc     randconfig-2000-20261218    clang-24
openrisc     randconfig-2001-20261216    clang-24
openrisc     randconfig-2001-20261217    gcc-9.5.0
openrisc     randconfig-2001-20261218    clang-24
openrisc     randconfig-2002-20261216    clang-24
openrisc     randconfig-2002-20261217    gcc-9.5.0
openrisc     randconfig-2002-20261218    clang-24
openrisc     randconfig-2200-20261216    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc    randconfig-r2100-20261216    gcc-14.4.0 cocci
openrisc    randconfig-r2100-20261216    gcc-16.2.0 cocci
openrisc    randconfig-r2104-20261216    gcc-14.4.0 cocci
openrisc    randconfig-r2107-20261216    gcc-8.5.0  cocci
openrisc    randconfig-r2109-20261216    gcc-8.5.0  cocci
openrisc    randconfig-r2110-20261216    clang-19   cocci
openrisc    randconfig-r2301-20261218    gcc-14     sparse
openrisc    randconfig-r2302-20261218    gcc-10.5.0 sparse
openrisc    randconfig-r2303-20261217    clang-24   sparse
openrisc    randconfig-r2303-20261218    gcc-14     sparse
openrisc    randconfig-r2306-20261216    gcc-9.5.0  sparse
openrisc    randconfig-r2309-20261217    gcc-12.5.0 sparse
openrisc    randconfig-r2310-20261216    gcc-16.2.0 sparse
parisc                   allmodconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261216    gcc-10.5.0
parisc       randconfig-2000-20261217    gcc-8.5.0
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2001-20261216    gcc-10.5.0
parisc       randconfig-2001-20261217    gcc-8.5.0
parisc       randconfig-2001-20261218    gcc-12.5.0
parisc       randconfig-2002-20261216    gcc-13.5.0
parisc       randconfig-2002-20261217    clang-24
parisc       randconfig-2002-20261218    clang-18
parisc       randconfig-2003-20261216    gcc-13.5.0
parisc       randconfig-2003-20261217    clang-24
parisc       randconfig-2003-20261218    clang-18
parisc       randconfig-2200-20261216    gcc-8.5.0  smatch
parisc       randconfig-2200-20261217    gcc-13.5.0 smatch
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
parisc      randconfig-r2101-20261216    gcc-14.4.0 cocci
parisc      randconfig-r2105-20261216    clang-20   cocci
parisc      randconfig-r2300-20261216    gcc-11.5.0 sparse
parisc      randconfig-r2301-20261216    gcc-11.5.0 sparse
parisc      randconfig-r2304-20261217    clang-24   sparse
parisc      randconfig-r2305-20261216    gcc-11.5.0 sparse
parisc      randconfig-r2306-20261216    gcc-8.5.0  sparse
parisc64                    defconfig    clang-22
powerpc                  allmodconfig    gcc-16.2.0
powerpc              ep88xc_defconfig    gcc-16.2.0
powerpc                fsp2_defconfig    clang-24
powerpc            gamecube_defconfig    gcc-16.2.0
powerpc             mpc512x_defconfig    clang-24
powerpc             mpc5200_defconfig    gcc-16.2.0
powerpc         mpc836x_rdk_defconfig    clang-24
powerpc         mpc837x_rdb_defconfig    clang-17
powerpc          mpc885_ads_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261216    gcc-11.5.0
powerpc      randconfig-2000-20261217    clang-17
powerpc      randconfig-2000-20261218    gcc-8.5.0
powerpc      randconfig-2001-20261216    gcc-11.5.0
powerpc      randconfig-2001-20261217    clang-17
powerpc      randconfig-2001-20261218    gcc-8.5.0
powerpc      randconfig-2002-20261216    gcc-11.5.0
powerpc      randconfig-2002-20261217    clang-17
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2003-20261216    gcc-13.5.0
powerpc      randconfig-2003-20261217    clang-24
powerpc      randconfig-2003-20261218    clang-18
powerpc      randconfig-2004-20261216    gcc-13.5.0
powerpc      randconfig-2004-20261217    clang-24
powerpc      randconfig-2004-20261218    clang-18
powerpc      randconfig-2200-20261216    clang-24   smatch
powerpc      randconfig-2200-20261217    clang-21   smatch
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc     randconfig-r2103-20261216    clang-17   cocci
powerpc     randconfig-r2104-20261216    clang-20   cocci
powerpc     randconfig-r2104-20261216    gcc-16.2.0 cocci
powerpc     randconfig-r2106-20261216    gcc-13.5.0 cocci
powerpc     randconfig-r2106-20261217    gcc-8.5.0  cocci
powerpc     randconfig-r2108-20261216    clang-24   cocci
powerpc     randconfig-r2300-20261216    clang-23   sparse
powerpc     randconfig-r2300-20261216    gcc-11.5.0 sparse
powerpc     randconfig-r2300-20261218    gcc-10.5.0 sparse
powerpc     randconfig-r2303-20261216    clang-24   sparse
powerpc     randconfig-r2304-20261216    clang-24   sparse
powerpc     randconfig-r2308-20261217    gcc-12.5.0 sparse
powerpc     randconfig-r2308-20261218    gcc-16.2.0 sparse
powerpc     randconfig-r2310-20261217    gcc-12.5.0 sparse
powerpc     randconfig-r2311-20261216    gcc-8.5.0  sparse
powerpc            socrates_defconfig    gcc-16.2.0
powerpc             taishan_defconfig    gcc-16.2.0
powerpc             tqm5200_defconfig    gcc-16.2.0
powerpc              tqm8xx_defconfig    clang-17
powerpc                warp_defconfig    clang-24
powerpc64    randconfig-2000-20261216    gcc-11.5.0
powerpc64    randconfig-2000-20261217    clang-17
powerpc64    randconfig-2000-20261218    gcc-8.5.0
powerpc64    randconfig-2001-20261216    gcc-11.5.0
powerpc64    randconfig-2001-20261217    clang-17
powerpc64    randconfig-2001-20261218    gcc-8.5.0
powerpc64    randconfig-2002-20261216    gcc-11.5.0
powerpc64    randconfig-2002-20261217    clang-17
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2003-20261216    gcc-13.5.0
powerpc64    randconfig-2003-20261217    clang-24
powerpc64    randconfig-2003-20261218    clang-18
powerpc64    randconfig-2004-20261216    gcc-13.5.0
powerpc64    randconfig-2004-20261217    clang-24
powerpc64    randconfig-2004-20261218    clang-18
powerpc64    randconfig-2200-20261216    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261217    clang-17   smatch
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64   randconfig-r2105-20261217    clang-17   cocci
powerpc64   randconfig-r2106-20261218    gcc-8.5.0  cocci
powerpc64   randconfig-r2304-20261216    gcc-11.5.0 sparse
powerpc64   randconfig-r2307-20261218    gcc-16.2.0 sparse
powerpc64   randconfig-r2310-20261218    clang-24   sparse
riscv                    alldefconfig    gcc-16.2.0
riscv                       defconfig    gcc-16.2.0
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261216    gcc-15.3.0
riscv        randconfig-2000-20261217    gcc-8.5.0
riscv        randconfig-2000-20261218    clang-17
riscv        randconfig-2001-20261216    gcc-15.3.0
riscv        randconfig-2001-20261217    gcc-8.5.0
riscv        randconfig-2001-20261218    clang-17
riscv        randconfig-2002-20261216    gcc-15.3.0
riscv        randconfig-2002-20261217    gcc-8.5.0
riscv        randconfig-2002-20261218    clang-17
riscv        randconfig-2003-20261216    gcc-15.3.0
riscv        randconfig-2003-20261217    gcc-8.5.0
riscv        randconfig-2003-20261218    clang-17
riscv        randconfig-2004-20261216    gcc-15.3.0
riscv        randconfig-2004-20261217    gcc-8.5.0
riscv        randconfig-2004-20261218    clang-17
riscv        randconfig-2005-20261216    gcc-15.3.0
riscv        randconfig-2005-20261217    gcc-8.5.0
riscv        randconfig-2005-20261218    clang-17
riscv        randconfig-2006-20261216    gcc-8.5.0
riscv        randconfig-2006-20261217    clang-21
riscv        randconfig-2006-20261218    gcc-9.5.0
riscv        randconfig-2007-20261216    gcc-8.5.0
riscv        randconfig-2007-20261217    clang-21
riscv        randconfig-2007-20261218    gcc-9.5.0
riscv        randconfig-2200-20261216    gcc-8.5.0  smatch
riscv        randconfig-2200-20261217    clang-21   smatch
riscv        randconfig-2200-20261218    clang-17   smatch
riscv       randconfig-r2101-20261216    clang-17   cocci
riscv       randconfig-r2101-20261216    clang-24   cocci
riscv       randconfig-r2105-20261216    gcc-14.4.0 cocci
riscv       randconfig-r2107-20261218    gcc-8.5.0  cocci
riscv       randconfig-r2108-20261216    clang-19   cocci
riscv       randconfig-r2109-20261216    gcc-13.5.0 cocci
riscv       randconfig-r2111-20261216    gcc-10.5.0 cocci
riscv       randconfig-r2301-20261216    gcc-11.5.0 sparse
riscv       randconfig-r2301-20261218    gcc-10.5.0 sparse
riscv       randconfig-r2305-20261216    clang-24   sparse
riscv       randconfig-r2307-20261216    gcc-8.5.0  sparse
riscv       randconfig-r2309-20261216    gcc-16.2.0 sparse
riscv       randconfig-r2310-20261218    gcc-13.5.0 sparse
s390                     allmodconfig    clang-24
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261216    clang-20
s390         randconfig-2000-20261217    gcc-8.5.0
s390         randconfig-2000-20261218    clang-24
s390         randconfig-2001-20261216    clang-20
s390         randconfig-2001-20261217    gcc-8.5.0
s390         randconfig-2001-20261218    clang-24
s390         randconfig-2002-20261216    clang-20
s390         randconfig-2002-20261217    gcc-8.5.0
s390         randconfig-2002-20261218    clang-24
s390         randconfig-2003-20261216    clang-20
s390         randconfig-2003-20261217    gcc-8.5.0
s390         randconfig-2003-20261218    clang-24
s390         randconfig-2004-20261216    clang-20
s390         randconfig-2004-20261217    gcc-8.5.0
s390         randconfig-2004-20261218    clang-24
s390         randconfig-2005-20261216    clang-20
s390         randconfig-2005-20261217    gcc-8.5.0
s390         randconfig-2005-20261218    clang-24
s390         randconfig-2006-20261216    gcc-8.5.0
s390         randconfig-2006-20261217    clang-21
s390         randconfig-2006-20261218    gcc-9.5.0
s390         randconfig-2007-20261216    gcc-8.5.0
s390         randconfig-2007-20261217    clang-21
s390         randconfig-2007-20261218    gcc-9.5.0
s390         randconfig-2200-20261216    gcc-11.5.0 smatch
s390         randconfig-2200-20261217    gcc-10.5.0 smatch
s390         randconfig-2200-20261218    clang-17   smatch
s390        randconfig-r2100-20261216    clang-20   cocci
s390        randconfig-r2104-20261218    gcc-13.5.0 cocci
s390        randconfig-r2105-20261218    gcc-13.5.0 cocci
s390        randconfig-r2108-20261216    gcc-13.5.0 cocci
s390        randconfig-r2110-20261216    gcc-8.5.0  cocci
s390        randconfig-r2300-20261216    clang-24   sparse
s390        randconfig-r2301-20261216    gcc-11.5.0 sparse
s390        randconfig-r2302-20261218    gcc-14     sparse
s390        randconfig-r2303-20261216    gcc-11.5.0 sparse
s390        randconfig-r2305-20261218    gcc-10.5.0 sparse
s390        randconfig-r2308-20261216    gcc-16.2.0 sparse
sh                       allyesconfig    clang-24
sh                 ap325rxa_defconfig    clang-24
sh                          defconfig    gcc-14
sh                edosk7760_defconfig    clang-17
sh                  kfr2r09_defconfig    clang-17
sh                  lboxre2_defconfig    gcc-16.2.0
sh           randconfig-2000-20261216    gcc-16.2.0
sh           randconfig-2000-20261217    gcc-9.5.0
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2001-20261216    gcc-16.2.0
sh           randconfig-2001-20261217    gcc-9.5.0
sh           randconfig-2001-20261218    gcc-10.5.0
sh           randconfig-2002-20261216    gcc-16.2.0
sh           randconfig-2002-20261217    gcc-9.5.0
sh           randconfig-2002-20261218    gcc-10.5.0
sh           randconfig-2003-20261216    gcc-16.2.0
sh           randconfig-2003-20261217    gcc-9.5.0
sh           randconfig-2003-20261218    gcc-10.5.0
sh           randconfig-2004-20261216    gcc-16.2.0
sh           randconfig-2004-20261217    gcc-9.5.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2005-20261216    gcc-16.2.0
sh           randconfig-2005-20261217    gcc-9.5.0
sh           randconfig-2005-20261218    gcc-10.5.0
sh           randconfig-2006-20261216    gcc-8.5.0
sh           randconfig-2006-20261217    clang-21
sh           randconfig-2006-20261218    gcc-9.5.0
sh           randconfig-2007-20261216    gcc-8.5.0
sh           randconfig-2007-20261217    clang-21
sh           randconfig-2007-20261218    gcc-9.5.0
sh           randconfig-2200-20261216    gcc-10.5.0 smatch
sh           randconfig-2200-20261217    gcc-16.2.0 smatch
sh           randconfig-2200-20261218    gcc-16.2.0 smatch
sh          randconfig-r2103-20261216    gcc-14.4.0 cocci
sh          randconfig-r2105-20261216    clang-17   cocci
sh          randconfig-r2106-20261216    gcc-10.5.0 cocci
sh          randconfig-r2106-20261218    clang-24   cocci
sh          randconfig-r2110-20261216    gcc-10.5.0 cocci
sh          randconfig-r2110-20261218    gcc-8.5.0  cocci
sh          randconfig-r2300-20261216    gcc-8.5.0  sparse
sh          randconfig-r2305-20261216    clang-23   sparse
sh          randconfig-r2307-20261216    clang-17   sparse
sh          randconfig-r2307-20261216    gcc-16.2.0 sparse
sh          randconfig-r2311-20261218    gcc-13.5.0 sparse
sh                  rsk7201_defconfig    gcc-16.2.0
sh                   sh2007_defconfig    gcc-16.2.0
sh                sh7763rdp_defconfig    clang-24
sh                     shx3_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261216    clang-24
sparc        randconfig-2000-20261217    clang-24
sparc        randconfig-2000-20261218    clang-22
sparc        randconfig-2001-20261216    clang-24
sparc        randconfig-2001-20261217    clang-24
sparc        randconfig-2001-20261218    clang-22
sparc        randconfig-2002-20261216    clang-24
sparc        randconfig-2002-20261217    gcc-14
sparc        randconfig-2002-20261218    clang-17
sparc        randconfig-2003-20261216    clang-24
sparc        randconfig-2003-20261217    gcc-14
sparc        randconfig-2003-20261218    clang-17
sparc        randconfig-2200-20261216    gcc-16.2.0 smatch
sparc        randconfig-2200-20261217    gcc-11.5.0 smatch
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc       randconfig-r2100-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2101-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2102-20261216    clang-20   cocci
sparc       randconfig-r2107-20261216    clang-24   cocci
sparc       randconfig-r2108-20261218    gcc-8.5.0  cocci
sparc       randconfig-r2109-20261216    gcc-8.5.0  cocci
sparc       randconfig-r2110-20261218    clang-24   cocci
sparc       randconfig-r2111-20261216    clang-24   cocci
sparc       randconfig-r2300-20261216    gcc-14.4.0 sparse
sparc       randconfig-r2302-20261216    clang-23   sparse
sparc       randconfig-r2304-20261216    clang-23   sparse
sparc       randconfig-r2304-20261216    gcc-11.5.0 sparse
sparc       randconfig-r2307-20261216    gcc-16.2.0 sparse
sparc       randconfig-r2309-20261216    clang-17   sparse
sparc       randconfig-r2309-20261218    gcc-13.5.0 sparse
sparc       randconfig-r2310-20261216    gcc-8.5.0  sparse
sparc               sparc64_defconfig    clang-24
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                  alldefconfig    clang-24
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261216    clang-24
sparc64      randconfig-2000-20261217    clang-24
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2001-20261216    clang-24
sparc64      randconfig-2001-20261217    clang-24
sparc64      randconfig-2001-20261218    clang-22
sparc64      randconfig-2002-20261216    clang-24
sparc64      randconfig-2002-20261217    gcc-14
sparc64      randconfig-2002-20261218    clang-17
sparc64      randconfig-2003-20261216    clang-24
sparc64      randconfig-2003-20261217    gcc-14
sparc64      randconfig-2003-20261218    clang-17
sparc64      randconfig-2200-20261216    gcc-15.3.0 smatch
sparc64      randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64     randconfig-r2100-20261216    clang-17   cocci
sparc64     randconfig-r2102-20261216    clang-24   cocci
sparc64     randconfig-r2107-20261216    clang-24   cocci
sparc64     randconfig-r2108-20261216    clang-24   cocci
sparc64     randconfig-r2301-20261217    clang-24   sparse
sparc64     randconfig-r2303-20261216    gcc-14.4.0 sparse
sparc64     randconfig-r2310-20261218    gcc-16.2.0 sparse
sparc64     randconfig-r2311-20261216    clang-17   sparse
um                       allmodconfig    clang-24
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261216    clang-24
um           randconfig-2000-20261217    clang-24
um           randconfig-2000-20261218    clang-22
um           randconfig-2001-20261216    clang-24
um           randconfig-2001-20261217    clang-24
um           randconfig-2001-20261218    clang-22
um           randconfig-2002-20261216    clang-24
um           randconfig-2002-20261217    gcc-14
um           randconfig-2002-20261218    clang-17
um           randconfig-2003-20261216    clang-24
um           randconfig-2003-20261217    gcc-14
um           randconfig-2003-20261218    clang-17
um           randconfig-2200-20261216    clang-24   smatch
um           randconfig-2200-20261217    gcc-14     smatch
um           randconfig-2200-20261218    clang-17   smatch
um          randconfig-r2102-20261217    clang-17   cocci
um          randconfig-r2102-20261218    gcc-13.5.0 cocci
um          randconfig-r2103-20261216    gcc-8.5.0  cocci
um          randconfig-r2105-20261216    clang-20   cocci
um          randconfig-r2107-20261218    clang-24   cocci
um          randconfig-r2110-20261217    gcc-8.5.0  cocci
um          randconfig-r2111-20261218    gcc-11.5.0 cocci
um          randconfig-r2304-20261218    gcc-10.5.0 sparse
um          randconfig-r2306-20261216    gcc-16.2.0 sparse
um          randconfig-r2306-20261216    gcc-8.5.0  sparse
um          randconfig-r2310-20261216    clang-17   sparse
um          randconfig-r2311-20261216    gcc-16.2.0 sparse
um                   x86_64_defconfig    gcc-14
um                   x86_64_defconfig    gcc-16.2.0
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261216    gcc-14
x86_64       randconfig-2000-20261217    clang-23
x86_64       randconfig-2000-20261218    clang-23
x86_64       randconfig-2001-20261216    gcc-14
x86_64       randconfig-2001-20261217    clang-23
x86_64       randconfig-2001-20261218    clang-23
x86_64       randconfig-2002-20261216    gcc-14
x86_64       randconfig-2002-20261217    clang-23
x86_64       randconfig-2002-20261218    clang-23
x86_64       randconfig-2003-20261216    gcc-14
x86_64       randconfig-2003-20261217    clang-23
x86_64       randconfig-2003-20261218    clang-23
x86_64       randconfig-2004-20261216    gcc-14
x86_64       randconfig-2004-20261217    clang-23
x86_64       randconfig-2004-20261218    clang-23
x86_64       randconfig-2005-20261216    gcc-14
x86_64       randconfig-2005-20261217    clang-23
x86_64       randconfig-2005-20261218    clang-23
x86_64       randconfig-2006-20261216    clang-23
x86_64       randconfig-2006-20261217    gcc-14
x86_64       randconfig-2006-20261218    gcc-14
x86_64       randconfig-2007-20261216    clang-23
x86_64       randconfig-2007-20261217    gcc-14
x86_64       randconfig-2007-20261218    gcc-14
x86_64       randconfig-2008-20261216    clang-23
x86_64       randconfig-2008-20261217    gcc-14
x86_64       randconfig-2008-20261218    gcc-14
x86_64       randconfig-2009-20261216    clang-23
x86_64       randconfig-2009-20261217    gcc-14
x86_64       randconfig-2009-20261218    gcc-14
x86_64       randconfig-2010-20261216    clang-23
x86_64       randconfig-2010-20261217    gcc-14
x86_64       randconfig-2010-20261218    gcc-14
x86_64       randconfig-2011-20261216    clang-23
x86_64       randconfig-2011-20261217    gcc-14
x86_64       randconfig-2011-20261218    gcc-14
x86_64       randconfig-2100-20261216    gcc-13     cocci
x86_64       randconfig-2100-20261217    gcc-12     cocci
x86_64       randconfig-2100-20261218    clang-23   cocci
x86_64       randconfig-2101-20261216    gcc-13     cocci
x86_64       randconfig-2101-20261217    gcc-12     cocci
x86_64       randconfig-2101-20261218    clang-23   cocci
x86_64       randconfig-2102-20261216    gcc-13     cocci
x86_64       randconfig-2102-20261217    gcc-12     cocci
x86_64       randconfig-2102-20261218    clang-23   cocci
x86_64       randconfig-2103-20261216    gcc-13     cocci
x86_64       randconfig-2103-20261217    gcc-12     cocci
x86_64       randconfig-2103-20261218    clang-23   cocci
x86_64       randconfig-2104-20261216    gcc-13     cocci
x86_64       randconfig-2104-20261217    gcc-12     cocci
x86_64       randconfig-2104-20261218    clang-23   cocci
x86_64       randconfig-2105-20261216    gcc-13     cocci
x86_64       randconfig-2105-20261217    gcc-12     cocci
x86_64       randconfig-2105-20261218    clang-23   cocci
x86_64       randconfig-2200-20261216    clang-23   smatch
x86_64       randconfig-2200-20261217    clang-23   smatch
x86_64       randconfig-2200-20261218    clang-23   smatch
x86_64       randconfig-2300-20261216    gcc-14     sparse
x86_64       randconfig-2300-20261217    gcc-14     sparse
x86_64       randconfig-2300-20261218    clang-23   sparse
x86_64       randconfig-2301-20261216    gcc-14     sparse
x86_64       randconfig-2301-20261217    gcc-14     sparse
x86_64       randconfig-2301-20261218    clang-23   sparse
x86_64       randconfig-2302-20261216    gcc-14     sparse
x86_64       randconfig-2302-20261217    gcc-14     sparse
x86_64       randconfig-2302-20261218    clang-23   sparse
x86_64      randconfig-r2101-20261216    gcc-8.5.0  cocci
x86_64      randconfig-r2102-20261216    gcc-16.2.0 cocci
x86_64      randconfig-r2104-20261216    clang-17   cocci
x86_64      randconfig-r2104-20261216    clang-20   cocci
x86_64      randconfig-r2105-20261216    gcc-8.5.0  cocci
x86_64      randconfig-r2105-20261218    clang-17   cocci
x86_64      randconfig-r2108-20261216    gcc-8.5.0  cocci
x86_64      randconfig-r2109-20261216    clang-19   cocci
x86_64      randconfig-r2300-20261218    gcc-14     sparse
x86_64      randconfig-r2302-20261216    gcc-8.5.0  sparse
x86_64      randconfig-r2303-20261216    clang-23   sparse
x86_64      randconfig-r2304-20261218    gcc-14     sparse
x86_64      randconfig-r2305-20261218    gcc-14     sparse
x86_64      randconfig-r2310-20261216    gcc-8.5.0  sparse
x86_64      randconfig-r2311-20261217    gcc-12.5.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa               common_defconfig    gcc-16.2.0
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261216    gcc-12.5.0
xtensa       randconfig-2000-20261217    gcc-13.5.0
xtensa       randconfig-2000-20261218    gcc-16.2.0
xtensa       randconfig-2001-20261216    gcc-12.5.0
xtensa       randconfig-2001-20261217    gcc-13.5.0
xtensa       randconfig-2001-20261218    gcc-16.2.0
xtensa       randconfig-2002-20261216    clang-24
xtensa       randconfig-2002-20261217    gcc-14
xtensa       randconfig-2002-20261218    clang-17
xtensa       randconfig-2003-20261216    clang-24
xtensa       randconfig-2003-20261217    gcc-14
xtensa       randconfig-2003-20261218    clang-17
xtensa       randconfig-2200-20261216    gcc-16.2.0 smatch
xtensa       randconfig-2200-20261217    gcc-13.5.0 smatch
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa      randconfig-r2101-20261216    clang-20   cocci
xtensa      randconfig-r2103-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2104-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2105-20261216    gcc-8.5.0  cocci
xtensa      randconfig-r2111-20261218    gcc-8.5.0  cocci
xtensa      randconfig-r2305-20261216    gcc-11.5.0 sparse
xtensa            smp_lx200_defconfig    gcc-16.2.0
xtensa                 virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
