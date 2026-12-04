Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384919;
	b=TFcA8OZhG6IVpjG6sKrysJTvs03NFzNN31BkXi9n1nYELhNtGm0OrYQWLqrpenl2iLir
	 xW5U9pTZl4NnRMBipdfao7NCHiSB5brgkUBOMnjx4GFtYcK3xQVz48a2tBvxRuHiHmgeN
	 KRo4Z/PZ8zgs1+0zqkz+04+SskJhc0A8Z85o4FkpsGKAWAJbFvU3eT/3qkHDzEyysVk8v
	 rnXiFFdE70Qz003mIhyhUs8L4rlaUpceFmTY/vcBWWcgqqq1Q+Z1t7MnXoDZDebzsIuBt
	 nY+OQwmnlHJfo5uVyv2lRFKAGlPmkLxcrkr1ByZhxbwWFLFPdaumaSLPIq2O6XnQLaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384919;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=QI0L53a4piHzw5vyBRrX726e9BjKXMMiq8po6JtJdSI=;
	b=k+qlUrmKE5FohKI+jDzv3Asd1OlSjtxHJfbU02i8oOl3PRdo6KPWrcpkR2t2dnnM66Xq
	 l+ISx5zxOF/lEM9AAU3XOGmWzQG2UTvwH/cDBXmpPRgl01c1lkWdoAV7qPbH2FQQRO5p1
	 i2uoe6d5mNJ1JDhXv47lq7EOY3eblEyM04wDV7zt/n2AzIz8ZuyyZgiKcU35ePeCP/1zv
	 Q9UE/+DU/B7+hZEU4KqglEMGFj3mkf3WRf6V2x/C/gCBqcCYyogMYZWMWLJ9AkRt6IQVN
	 yfUF5mPDaVunWGR9KSuwbeW1HY/oLnH9mIW2LiajSKUtYsGF+on/S8usI+8WwMJSiZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N6gp4bz3;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7C2606A322;
	Fri,  4 Dec 2026 11:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E7C2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N6gp4bz3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796384920; x=1827920920;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QI0L53a4piHzw5vyBRrX726e9BjKXMMiq8po6JtJdSI=;
  b=N6gp4bz3l3jsx7l8+0EpheCC62KEa1PkN78nWE05Mn9YOnmv/Q0NVK9t
   4wl9ziJvqnYck2kuIgeI0iPJL0Kn9NdSquNtl/0rezoOoswJp9m2nTFPw
   i3TklZ0MjlqrfDxdhwxcRLoohkEitbKs0bz5mYgd5CArgZo7T6oIPj8M/
   30Ar9vwXKACH/HAKVLOMOpzmk8mgATm1CfMJAox7uU9p2l3xcMvI4NaSS
   rSVzRcKCKVU/L3EUiN4+QelveG5Ocrr0pEIVPMH7zfqq5zeqzad3ZV897
   C72yprm6sE/VYcHYNH4nrPGU8AtWmf//EAUN9E09ny3H6YdVzkFD13pYj
   w==;
X-CSE-ConnectionGUID: 6EcDv/QjRUaHpT4cYrKMog==
X-CSE-MsgGUID: qJsg6O5FR5anaEeeEAOBGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5375791"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5375791"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:48:39 -0800
X-CSE-ConnectionGUID: gn9Oa6qLSIe/kKmqArrQvQ==
X-CSE-MsgGUID: yVt729MQT7yAFQkZH3AviQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14256329"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:48:33 -0800
Date: Fri, 4 Dec 2026 13:48:30 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Dave Hansen <dave.hansen@intel.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Kees Cook <kees+treewide@kernel.org>,
	John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Yi xin Zhu <yzhu@maxlinear.com>,
	Rahul Tanwar <rtanwar@maxlinear.com>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: [PATCH 0/6] x86: Initial support for MaxLinear Lightning Mountain
Message-ID: <axKojnh5Pm33SbEh@ashevche-desk.local>
References: <cover.1796234065.git.daniel@makrotopia.org>
 <5aaff514-3d8a-4b37-92a4-a1eddcdb2d32@kernel.org>
 <33fd9b3e-7b43-4361-a7a1-25c383aa627c@intel.com>
 <5446abf8-83e8-46e5-8916-fd193a72c611@kernel.org>
 <c106be31-44cc-43c6-a7fb-0941ca52f7f1@intel.com>
 <c4d4fa75-6b96-4240-aefc-afc16ccb5f14@app.fastmail.com>
 <axKoKL6pQkHmxc85@ashevche-desk.local>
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
In-Reply-To: <axKoKL6pQkHmxc85@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 01:46:56PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 11:35:28AM +0100, Arnd Bergmann wrote:
> > On Thu, Dec 3, 2026, at 16:17, Dave Hansen wrote:
> > > On 12/3/26 07:06, Krzysztof Kozlowski wrote:
> > >>> I honestly don't have a strong feeling about it either way. Grepping
> > >>> shows only one other existing .dts file in arch/x86 and it's from 2010,
> > >>> so ancient history:
> > >>>
> > >>> 	arch/x86/platform/ce4100/falconfalls.dts
> > >>
> > >> Thanks for pointing this - it should be moved to the same place, e.g.
> > >> arch/x86/boot/dts... or this code here should be moved to
> > >> arch/x86/platform/. The first option is however more common across
> > >> entire kernel.
> > >
> > > Are we asking Daniel to move it, and then basically follow the pattern
> > > that X86_INTEL_CE uses?
> > 
> > We could also consider removing Sodaville/CE4100 altogether.
> > I looked at the platform a while ago while doing some patches for its
> > serial port and noticed that it was never actively maintained after
> > the initial merge and support for Groveland/CE4200 follow-up
> > never got merged. The later Evansport/CE5300 is a PC-style platform
> > rather than using fdt.
> > 
> > The only references I can find to Sodaville in products are for
> > the 2011 Google TV, which predates the upstream fdt port, so it
> > appears that neither Google/Sony/Logitech nor the aftermarket
> > hacks ever used what we have upstream.
> 
> There are few consumer electronic devices were available on the market based on
> this SoC. I even have a device, but it uses some signed kernel and there is
> some way to work it around, but I haven't had time to actually do something
> about it. I have heard that there were platforms with easier way to run custom
> kernels on it. If somebody finds a device, I would be ready to check what's
> going on there.

Also note, it was not the single x86 with DT. There were OLPC and the most
recent one (from 2017?) SpreadTrum x86-based SoC.

-- 
With Best Regards,
Andy Shevchenko


