Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272659;
	b=HfsixIhQU/TStxUdSctxB3yRyco/fAOLZcK4dUA2RYHMmRTsl9StHgKFOyr9xHPXYt6K
	 7Wcohq9jRzi6vkfhJbo9e28O0PcwXEm+u9s+24HpK77Q1ljo8KO2rwH0K3qIV8v1QMcoc
	 6bKyqtcpj+D79INOHECjrhtmO0jO42rpzG/vgVbvQH6Bsw+PW43HXootOU0+nOyQEYtvE
	 tm0hgWFgwadSVQmqwFlwiEw6XN1VmDUp5glHa+nQ9Z6JbxEn0GHUCpUPrBiAnmvuTy8g8
	 lnMGVnafAlIQcjbFbPHP9pQTPwhmL2H7/wt32m7eVNZK8n0KZHSZlLi4mQY3NL3wXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272659;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=i6acOVw8ObzamLdfd7WE6Gra/MeEviJGhEybJb3eMWg=;
	b=pGMTTmDROuXnqhWIdajQHUybStjzylpvrGEvjxMDFm4wLNrtRHv+Ynmbdj0FmO9JbVcc
	 +c6afFHDe+z43dFDuj/Kp7/DNASa8ybsTYepMkPOLjK6miurbjdNFqeFRS4D68uJcbv+o
	 zZ3AUB6E6zQH0Dr1m+nmHjAs1P+M17aYUZ9bVskC05QDpLZ97XKo/w22QJxPYsukuQm1O
	 WrQ5YyCYKwvR+WUgK+ynPdJYsphdKZELeeKAytSB8k2dNHMwqc6Ipv7A4Ls/rV4b0bzOW
	 4FKByDM7jtD7esYB6YxMn7dSAxosBrty2QjiRzn8QW2gZYzbuoA7JSYKuLtmY09VHIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kFjGWJSE;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E96606A31D;
	Mon, 14 Dec 2026 18:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kFjGWJSE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797272659; x=1828808659;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=i6acOVw8ObzamLdfd7WE6Gra/MeEviJGhEybJb3eMWg=;
  b=kFjGWJSEVRMJGzdd92Bkxlmw/UxvxvbF/Mkql+hNcw7srMY0dyh9FHFt
   GY4B4XZLncLqGeAB61PdRFi6pj8Cb35Bl+pG13Fk+DUslkbbn0hhN/f25
   IcGaYug++fybm/OqTKvNwByqVIWK8JrNx7qpO3aO2I0gKJdIUW8koYmAm
   SC0JEjgUaXqVWdB+/yWKgSz5k0fU+tTXjRBIrfufBF04LU7fjCsuL3WZ7
   aypVURFPkIsxyJ2e2hMDhFSuP+oTxOo4VseniUq8ykDN5JOVm+6AvkW6s
   KU/IKADWePqwNE/bbfHKFVS0dWv4ykCM+UZuOSN0MV9keRSFgHudgPg4t
   Q==;
X-CSE-ConnectionGUID: mjt8gIYeReGGxF0h3DfmfA==
X-CSE-MsgGUID: HPHl4XboQAWfUJl6GDhVJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6295498"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6295498"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:24:18 -0800
X-CSE-ConnectionGUID: H0oEH0zTTVChHqka5rnC0Q==
X-CSE-MsgGUID: a5T4x0m/Tvi/7LwHF+nXlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16739031"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:24:17 -0800
Date: Mon, 14 Dec 2026 20:24:14 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Message-ID: <ayA0ToQoWc7K332G@ashevche-desk.local>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev>
 <ax0FbCZrYomZaZlt@ashevche-desk.local>
 <20261213212818.21672-1-joseph@telaak.dev>
 <ax-ygBnSd5hm7Uy9@ashevche-desk.local>
 <20261214093152.59086-1-joseph@telaak.dev>
 <2026121420-ice-parcel-6020@gregkh>
 <20261214171951.84166-1-joseph@telaak.dev>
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
In-Reply-To: <20261214171951.84166-1-joseph@telaak.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 12:19:51PM -0500, Joseph Telaak wrote:
> On Mon, Dec 14, 2026 at 05:53:37PM +0100, Greg Kroah-Hartman wrote:
> > You can't hang platform devices off of a pci device, sorry.  Please fix
> > the firmware to be sane.
> 
> Got it. This is a weird embedded box and the vendor firmware doesn't
> describe anything hanging off the UARTs, so I put them in DT and that's
> why they're polled. I'll go about it a different way. Please drop this
> patch.

If it has an ACPI (as far as I understood it does) I may help you with crafting
the missing bits.

-- 
With Best Regards,
Andy Shevchenko


