Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439346;
	b=1LsSIbDrvUw0ivL4MKzJEXmEOD3hTXUR7cJxrcgV6YPjLou1Wl7mcAhD4aXOtnloH16c
	 0ehVDqfWVCrmiTNPgCBn3PwHJkjLQhHitQTTPDcRg3rpDok1Cd/FOi6B/R5ZRksDzGYwZ
	 OvVhy0wQF8nsD3bS/priKylS1xPOg+puC9+clsrItJ51E/4IHp50LteN7kv+lOj6FxPMT
	 BxCJ/Mqb+VFDuHmX7y+p98DUq9s9Lwf8h97NvRSX6ePYmFPT7MuChTzoFuFOFikH+p+K5
	 XwepGT1rrsptMS+RB1n7ocvMp1EEpXIPaeAcpRyyQ/bxRxdsDA3m86RbcJDgvJsTVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439346;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=osywjmhWbyIcu6FDZE0iEc9DkoKRcG7Hj+ORxQoWKEk=;
	b=NwUaKjRZBhrNDphOq4VpIsWyjPERLL7b/KmKyCciZVB9cUUk7duK3V8W9fOs2/m1coZk
	 BNKAPRFdIiPGTb/xPv3sNQ9tF3RWnfaXeYESCgdm9SIind4pzEmhE2Fj/DcrqWk7PNyHk
	 tT3GJug33QFsLl+LOlo+f2oXx8ivYvLzV3jW3ynU39IBx+x1GRcJxepSI6vZneepGYwhE
	 5EL3prxpYCyyrJ+O8+lyxUzw/YbSUYYEoPi9UYRemlI46xLLOUSrENt4BQ5+M4PX5/S+h
	 0N/RVGcZb7NVwBWx0H2Hx1wLzaTluKUkp9F0Su0SKu7ROYaqSBJzB6hM/FsOc1w5/MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EDjACwB3;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70918606A320;
	Wed, 16 Dec 2026 16:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70918606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EDjACwB3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797439346; x=1828975346;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=M8jT7Pfbft4u+Bb5OB1CL4ILFM/Fb/x+6y7h59xgZnc=;
  b=EDjACwB39v565mG1qtuDOI/lE+3CggaDOjLJfppi98H9wGmck30RCL6X
   P+duChCg//8VDWK6jBbmACkytscVb99lup/DwPXq1/jFLLBjqOdV0m60l
   ieUeHCndjlwf470BS7Pu5BuQavWtl0BtN9HeIxSuUY0f4cFiw5tDfcifo
   8TMnYRb81lSz5T4E4hoJ2r2FbYJknjtMgg/j/zxyiT3cv0Bb7siNVU0KC
   hzmXnt0+wSi1NIM3Gh8YH7LUD+k1Bl6HBmtgGIkYA/dAUFi4c9P01DfVx
   VzXn91ambqvjCDKj6AwZLC17xCS0R0zF6TXF5ABot7PMC5ob5gzqZM21v
   w==;
X-CSE-ConnectionGUID: MaRcv1ImQsaRTy/FjO3Giw==
X-CSE-MsgGUID: cAudX0GyQmunKl1YIR/agA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="1298724"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1298724"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:42:25 -0800
X-CSE-ConnectionGUID: iPIKL+kAQ6qFsMIylXEI/A==
X-CSE-MsgGUID: uZs1NImfSSWorIe7nLfXCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17161714"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:42:23 -0800
Date: Wed, 16 Dec 2026 18:42:20 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: keep driver capabilities in autoconfig
Message-ID: <ayK_bDnXynK8dUNv@ashevche-desk.local>
References: <20261216153555.3036905-1-angelo.compagnucci@gmail.com>
 <ayK5Ol0vfYbNjlWq@ashevche-desk.local>
 <20261216162316.3209205-1-angelo.compagnucci@gmail.com>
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
In-Reply-To: <20261216162316.3209205-1-angelo.compagnucci@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 05:23:16PM +0100, Angelo Compagnucci wrote:
> On Wed, Dec 16, 2026 at 06:15:54PM +0200, Andy Shevchenko wrote:
> > On Wed, Dec 16, 2026 at 04:35:55PM +0100, Angelo Compagnucci wrote:

...

> > > +/* Set by the driver: autoconfig() keeps them */
> > > +#define UART_CAP_DRIVER_MASK	(UART_CAP_RPM | UART_CAP_IRDA | \
> > > +				 UART_CAP_MINI | UART_CAP_NOTEMT)
> >
> > Doesn't this meant those should be split from UART_CAP_* completely and be
> > driver specific ones? In such a case we wouldn't need to mask/unmask/handle
> > the mixture of the two.
> 
> Do you mean moving RPM, IRDA, MINI and NOTEMT to a new field of struct
> uart_8250_port, with their own prefix, that autoconfig() never touches?
> Would that be the right approach?

New or old but used for driver characteristics. I don't remember by heart
what's there, the struct is quite a big.

> One bit is mixed: PORT_16550A_FSL64 has UART_CAP_NOTEMT in uart_config[],
> and autoconfig() can detect this type. Should NOTEMT stay in the table for
> FSL64, with the em485 code testing both fields, or do you see a better
> way for it?

I don't know why they put it there, perhaps to workaround the same issue
you are trying to fix? Better to Cc authors of that code and stakeholders
to see what they think about it.

-- 
With Best Regards,
Andy Shevchenko


