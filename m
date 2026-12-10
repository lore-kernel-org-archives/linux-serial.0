Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895806;
	b=BAhE3jKdO97BSeGZ0J7sQpFFqrWhoMoH1kYzv81745IX9mP3O4jLP1yJNosMEChGWhJC
	 zORzbuZBgXPXjf5sRR84fJVvLG+hLWm9OqWaXqgiAaAzPEic6LHrT5NaXQgS/Xvhj+Zcr
	 jlDLHdvu8pal+J5mT5JRDfldl8RPxBQGskQnLjqB3vW85MIcsB/kgywfdUf+e0dqLiT+g
	 ekxydfehXaekk2Znlk9bQ5BXaeE9tuX50OUxsCwZNvlAsefPkVqZR7FvVLUu5gu99lJEi
	 lQViJdP+enjBCEAvWrkL/oL1A6mQX+bHAGdQ7P5+fdLXikBIQpTSmOFaNsminTbVS5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895806;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=ylFKZJNZzjpMSdMbPp29+SX3iHj63oZVtix52AEDZI8=;
	b=N4y4b692A4WgEQckJwWEXW4lSW7OrbCvaM8Um0m6Dg+SdEapUWV+BGtDdFrHefZX6mpQ
	 2O5O+uv2YWi4Om5sI9CSp7GF/LS8qqgrpiuX6Otd2c1q85zDEkVZAgc+tcQAjgVXDb6Et
	 qByEqQZlxeX2jso+C/Vs4E3Wr3Bwlp8Kj4UGccXZx76nXdY/zM+q1PRgqBHkn7RGTUhhw
	 0oVNtprptxzx6qRXO6Y1ma51w95N45HthpIs03M14GPQAAkInqNL/phGOborvSc5DaoJz
	 8Kzb3cnrtvJIKRz758YQyhpZENqWNA7Zhndia+J4IidffHhjL3VWMgIx+TDpu1VlCeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JBgq8djj;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B58606A335;
	Thu, 10 Dec 2026 09:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B58606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JBgq8djj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895806; x=1828431806;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ylFKZJNZzjpMSdMbPp29+SX3iHj63oZVtix52AEDZI8=;
  b=JBgq8djjOgrDpVhYTKcfra2yfZUg7+lQlaUfQvpLVHNvrWIMktWxqu9A
   uGnBN794YrVmKsGAmT3e56cHuuh+uGnxW6LPI7V0nOiCF7Be2mVQHKGI6
   FIH9rMaykjmLqSTd9DjRXR0GNc6sOLXlEBPI3z+HxTtjJ+0ZydHJumQ05
   CEb+kJ15y3hRHAwRtRsg9WHqji5pPBANRJjR+u8PIwcC7+KvUZri05GqW
   mIXyOgjChzuEgdUsqjqNGraxrZrY5H/hPiCguoDOUgfHEHgr4gC2uCXBQ
   VKWnjM7xeu64wktdJ5PCaLkXfzZ/pObEPC4D7y7b7+EveAakDo/lCqIgH
   A==;
X-CSE-ConnectionGUID: QwlIIZalTYKG6lLYPRQd7A==
X-CSE-MsgGUID: kh8Q5H8dQ+OY37Fa6b22vA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5829792"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5829792"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:43:25 -0800
X-CSE-ConnectionGUID: yqrJNUBLS72KHR2NDwMr9g==
X-CSE-MsgGUID: r9uafXDKRIez7wGN2GO1zg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15328600"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:43:23 -0800
Date: Thu, 10 Dec 2026 11:43:21 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Rui Wang <wr574332525@163.com>
Cc: ilpo.jarvinen@linux.intel.com, gregkh@linuxfoundation.org,
	jirislaby@kernel.org, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] serial: 8250_dw: Handle fractional divisor rounding
 carry
Message-ID: <axp0OSNx3yWxPU62@ashevche-desk.local>
References: <20261209113600.446-1-wr574332525@163.com>
 <20261209121737.1855-1-wr574332525@163.com>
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
In-Reply-To: <20261209121737.1855-1-wr574332525@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 08:17:37PM +0800, Rui Wang wrote:
> The rounded fractional divisor can equal BIT(d->dlf_size), which is
> one greater than the largest value supported by the DLF register. The
> driver writes this value directly to DLF without carrying into the
> integer divisor. Since the extra bit is outside the implemented field,
> the fractional part becomes zero while the integer part stays too low.
> 
> For example, with a 29.4 MHz UART clock, 921600 baud and a 6-bit DLF,
> dw8250_get_divisor() returns an integer divisor of 1 and a fractional
> divisor of 64.

Please, provide a code (in python, in shell or in C to confirm that).
I see no such thing with this data.

> The effective divisor programmed into the hardware is 1
> instead of 2, resulting in 1837500 baud rather than 918750 baud. With a
> 14.6304 MHz clock at the same requested baud rate, both divisor fields
> become zero instead of programming an integer divisor of 1.
> 
> Carry into the integer divisor and clear the fractional part when the
> rounded fraction reaches BIT(d->dlf_size).
> 
> The resulting integer divisor must also fit the 16-bit DLL/DLH latch.
> For a 52428795 Hz clock, 50 baud and a 6-bit DLF, the integer divisor is
> already 0xffff and the fraction rounds to 64. Carrying unconditionally
> would produce 0x10000, which is truncated to zero when programmed into
> DLL/DLH. Saturate an out-of-range divisor to UART_DIV_MAX and the largest
> representable fractional value instead. This also covers integer divisors
> that already exceed the latch width before rounding.

Try to write the commit message yourself and squeeze it to the point.
Better to move most technical details to the comment near to the conditionals.

...

>  #include <linux/property.h>
>  #include <linux/serial_8250.h>
>  #include <linux/serial_core.h>

> +#include <linux/serial_reg.h>

Isn't it already guaranteed by the above?

...

>  	quot = p->uartclk / base_baud;
>  	rem = p->uartclk % base_baud;
>  	*frac = DIV_ROUND_CLOSEST(rem << d->dlf_size, base_baud);
> +

This blank line is in a wrong place. With the added code it's better to split
*frac assignment from the quot/rem ones.

> +	if (*frac == BIT(d->dlf_size)) {

The maximum rem can get is base_baud - 1. So, with that one
frac may be equal to dlf_size. Basically anything that is
in a range of [base_baud / 2 ..  base_baud - 1] will give
that saturation. That's what you should explain in the commit
message.

> +		*frac = 0;
> +		quot++;
> +	}

> +	if (quot > UART_DIV_MAX) {
> +		quot = UART_DIV_MAX;
> +		*frac = BIT(d->dlf_size) - 1;
> +	}

-- 
With Best Regards,
Andy Shevchenko


