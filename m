Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239429;
	b=e82jen9jZFd1x6q5wntfLGTlwAoAbFXK+CvZv/hFWHzTVu7HcUhH8km6iI2VXt5ZAbFY
	 Jq4N6GFsvcSkxDa6L5zlwFPKOUoqAMYE7P2DNJYxdReMxy3TGaLN0QhGBHwa+UEyStG2q
	 lcypGcRcuuOnlOMmar7tCxOC67n9vgGl1mJhWvLT3/D38yYwPBpSAY6vKRNRUP62Gurpg
	 ERA4/Ej744+47fA0yoDVI9BfDLshyOt5Qlev1l7LE9CSis+lcjTKYjQSczs7nntZBtNzD
	 CLYT4K/IZisqBz7fK9tRRWm+I9ttaNi4daWNNN4i+GYo5IiryJXBEApn5Z9kDYiwncA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239429;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=FoEK1cXLj1xVF/WHWKF0uJdf0cg1uYlblLL3UjFAjvQ=;
	b=urwNNzNsEOOVBkPtH9Yca3loQAw20AVKsuFNi04Vo4k2Zt/Vs+H06xw/j3BRX9lz0Lkv
	 /dJPn80YTTS7EcjE2vwxWaomrhgs+s3TvyLU7hq4dw2Wm118Kg0pmaSDc8F/OcytVcCw1
	 Zqn5es72ySulstwzLwrCK11rzp8Qvm+ERTnU0EnMP7SYH1ywCAG43Qi4Iek1y/dPS/h91
	 mXgPXGD4d5x2GGX2n8sUZPIVFjIK5R+KYsnN6nD4VM4rrmnCUiZClGfG7Y27RdYKh9upx
	 XPBDx5nbBuuoP4axNnOiW/YPTrdjWYi+xgtYgUISthY/zXdpoT9yCL6SFFqC6Y4Jyug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=foFhp4Ff;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E726606A32D;
	Mon, 14 Dec 2026 09:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E726606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=foFhp4Ff
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797239429; x=1828775429;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FoEK1cXLj1xVF/WHWKF0uJdf0cg1uYlblLL3UjFAjvQ=;
  b=foFhp4Ff57iQFolL2pZU9L0s9z1Qbp1lHg8st2fRk55F6tCwRQh0ogtd
   wcPe3GQh69oFyH7hPUii7ENpHwRBQq9OBhUEEWml9XwwC0FEhODpPfuJ0
   ZhTsubzom+TviYpUxOcItzKHiNPqJJ/lgZPaB9MxiWlMEJYI6i3vwdjfQ
   ELEHxDJDKbSpH9CaXoAQbJA1bCd3MtVa6wM3SZNsvgdNOKJboQnjmKTVR
   rgtP2kT6eAHaXwfrXUZeFofa+02RvLtr1fUIsC2bv7knVXrPvWVR9Z0td
   6uPhQajAtTpURhY0Bij6yMz/dv90g9d1cvuqJAFOC6oml3YV4BOU/dMLL
   g==;
X-CSE-ConnectionGUID: M7i+RKWIQ/yVb454OB/HdA==
X-CSE-MsgGUID: wOPLUMMdSl2bGS7ddsrElg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6370879"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6370879"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:10:28 -0800
X-CSE-ConnectionGUID: AXv2onZZTI+dsQcBnbxsFA==
X-CSE-MsgGUID: kdi4/mDHQu6wPWj05OaKsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18225857"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:10:26 -0800
Date: Mon, 14 Dec 2026 11:10:24 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Message-ID: <ax-ygBnSd5hm7Uy9@ashevche-desk.local>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev>
 <ax0FbCZrYomZaZlt@ashevche-desk.local>
 <20261213212818.21672-1-joseph@telaak.dev>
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
In-Reply-To: <20261213212818.21672-1-joseph@telaak.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 04:28:18PM -0500, Joseph Telaak wrote:
> On Sat, Dec 12, 2026 at 10:27:24AM +0200, Andy Shevchenko wrote:
> > Wow, which variant of quirks does this use? I mean if it from CE4100 family?
> 
> Yes, it's the same XScale UART as on the CE4100, but none of the CE4100
> quirks apply here. The IIR workaround in 8250_ce4100.c is installed by
> sdv_serial_fixup() from the CE4100 subarch setup, and X86_INTEL_CE
> depends on X86_32. This runs a 64-bit kernel, and the UARTs are
> described in DT as "intel,xscale-uart" on the legacy I/O ports, so they
> go through 8250_of as plain PORT_XSCALE with no interrupt (the IRQ is
> routed through ACPI, which DT can't name).

Wait, it has ACPI tables as well as DT? Or I didn't get the last part in the
parentheses about ACPI.

-- 
With Best Regards,
Andy Shevchenko


