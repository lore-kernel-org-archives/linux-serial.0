Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797710360;
	b=UYB1Oq42fVe0BQiV1qA3/ifXMorGDKOzCOsKGKV8whejb99luBNH+JmDQpJAe/E3MfZA
	 vrK+Uxm/4TwCBhSG6QdMW5dRj+ZNfUZS4+IT6LAq6dKpblqp2ATNDvje/yJEIWDjiSu+o
	 ZKDsQ72sxcfHWtc5XlE5COKg3S7h0v+fgdxeLgus3lfz7OUWc3rlcLeGDl5RV97fX8AzV
	 YO35D6JWzHrNo4yu/t9R1Vw9OsIs5EMUiZePR1OS0ntqidRs7kM2ZwuG71mJgDhnXdAet
	 QrfI314WElSK62fxE4noa7Bebi4xD9z2H2tJb+Njrj1oF8RRkbElPtWuJmOah8IZSUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797710360;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sqykB8my+vl5NmurqgAVfXojbHl2L8vusp+g7yQXMNs=;
	b=M8eNccI89nuOEOCQkHm0/+k0ZbRrltQVwnWBhac0b368J/3VV2iPphjkfzqF+3oLijdU
	 G1n7s1+nAjwku7VPVCwr4lByHd/OGMtGrDW3jTi+h7Lsh6A7AVMZ2TW+d/xmOhZVkoa4d
	 W0c4RAkHxC8vwrCGa86S78kPrKqKTF2oHfa9i0XF+AdOOshkr+x96gqqqRCKCIQx4eIDW
	 2UVzve/Uzb3A441Ub23RPGvESOBROKU0BtvXtKr7P0T/oqLVwyUjh5x38S5HtO6pFUgoz
	 LlZ2nZzxDr+8VXu/azeNDdQI//XjqHDZKss1zV71WSwefYR9gKdqNx42VziKEmTdBcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oKA4nklI;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B82606A32F;
	Sat, 19 Dec 2026 19:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19B82606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oKA4nklI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797710359; x=1829246359;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=sqykB8my+vl5NmurqgAVfXojbHl2L8vusp+g7yQXMNs=;
  b=oKA4nklIQaq3fGfmo8dl58Xj/TLhb1/51llmJmcvd2zRWcidQVT6/ds5
   bi/cNOdWW9q1lbUPmplxmNcOX9P0gOsqy/fS0oes45v9PIX0kcGQDgOYH
   wvdSWfOPVEQbBKbs1J0EmsfjuHc9uf9hhO8Owlrb3ym1moJE2s+sVunk4
   7o/ajY/OUP1nfjFmHMACM/VphAWH6PcjrTEPm59ZFbsZqI9Y6wyr0l7Yt
   nLV5EUBDge0qIs/1CQ1aDolWCEVMMpFbkzq46sdlWe4oSecdDutCmd+Wb
   3tvSBKa69o5gWMamGv3nANJBWiUH3UhQATdlULcUyl04okLDFdhqmo0jN
   Q==;
X-CSE-ConnectionGUID: Xhc2IFh9QZq4g5UllxS4dg==
X-CSE-MsgGUID: 7koUwe+tQ9meRUgpcISxVA==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6753795"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6753795"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 11:59:18 -0800
X-CSE-ConnectionGUID: FOXAwH6DTImk7SIHZlCbtw==
X-CSE-MsgGUID: aKQQvst6QL+CWrlJDOC6vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18226530"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 19 Dec 2026 11:59:15 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf0aF-00000000Tsp-0CiE;
	Sat, 19 Dec 2026 19:59:11 +0000
Date: Sun, 20 Dec 2026 03:58:14 +0800
From: kernel test robot <lkp@intel.com>
To: ShanShanZhang <shanshanzhang711@gmail.com>, gregkh@linuxfoundation.org,
	jirislaby@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
	rostedt@goodmis.org, andriy.shevchenko@intel.com,
	hvilleneuve@dimonoff.com, u.kleine-koenig@baylibre.com,
	ilpo.jarvinen@linux.intel.com, whiteberg@arista.com,
	john.ogness@linutronix.de, ansuelsmth@gmail.com,
	wangfushuai@baidu.com, crescentcy.hsieh@moxa.com, matwey@sai.msu.ru,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Cc: oe-kbuild-all@lists.linux.dev, baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: Re: [PATCH] serial: 8250: Fix RS485 timer cancellation deadlock
Message-ID: <20261220034942.1DJfTBcX-lkp@intel.com>
References: <20261213030458.123667-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261213030458.123667-1-shanshanzhang711@gmail.com>

Hi ShanShanZhang,

kernel test robot noticed the following build errors:

[auto build test ERROR on tty/tty-linus]
[also build test ERROR on usb/usb-testing usb/usb-next usb/usb-linus linus/master v7.4-rc7 next-20261218]
[cannot apply to tty/tty-testing tty/tty-next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/ShanShanZhang/serial-8250-Fix-RS485-timer-cancellation-deadlock/20261213-110458
base:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-linus
patch link:    https://lore.kernel.org/r/20261213030458.123667-1-shanshanzhang711%40gmail.com
patch subject: [PATCH] serial: 8250: Fix RS485 timer cancellation deadlock
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261220/20261220034942.1DJfTBcX-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220034942.1DJfTBcX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261220034942.1DJfTBcX-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/tty/serial/8250/8250.ko: symbol 'serial8250_em485_destroy_flush' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
