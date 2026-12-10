Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917429;
	b=JoxRzzit+6CfXw7h/0HKF8LvdM+rnAHNKNTDcPNvHy4+oSh0u8NwvziqfthltGFVshnq
	 VoZF6KDke0+LYQtNefY9NjXIX+4yijcGF9TrorTNDiwIPa9TdK0iYOGmitSqOglKhV9yY
	 6fIZu+4OR7sP+ZxG3J+o6skbFs9BOqnjPojy7MQjOlVdt5f4sMMLCYmsVxmzSLvb+vbex
	 +hltKRlZndivpDgCcHgebZ1l8Q+AtDqbkrxpn1gOUmi+cs4rbccaGW/O5yhFJvQW4lm2j
	 BzRWzHtL+cqM2swYhR+mK6KqV0rqJhYcNWBzB6BqLntx/IGruGj0vWbM60HScovGVVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917429;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=d6Pi9LLj3tJQdD/mqVZXiVKQ6l8Wa0dXDI0DLWuyAZg=;
	b=pA2MnRVjlIEjk5Qwxb/DdjJIOfBQ3IHLN9RjNxmP/Ys1QAfg8ue5kcSVJoAcGCaSIN/k
	 I6MrTozML5rpIycBKQbm/qKyABrothPkVm9g9EPZOk5xaYJUTjEjvZcR9g+hmt4bCzU7x
	 4UZ+X1Fujn2duL4mOtERWyXLqiC4oz4WaucZy3fN2vKbJTs0XqDzs9EQ2Z7lMaC8XjveR
	 R6NwYJFouYapJJl6nI8PXwFlMoAS+o08lQNnsfFLA9pOk93O+g6HQ4HJWMrVZAKVgDCU1
	 qQRrPmF1BI5qvbmN1/gy9Cut7WFos0Ei2AttOV7C98J/TUljuLqncnIztQUKc5JRt9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MqNAZN3M;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B77606A33A;
	Thu, 10 Dec 2026 15:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B77606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MqNAZN3M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917429; x=1828453429;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=d6Pi9LLj3tJQdD/mqVZXiVKQ6l8Wa0dXDI0DLWuyAZg=;
  b=MqNAZN3MiWF18cPrpTP01LVzOohfVwR1uQuZDnfyG1jg4sDC+X2ZSTRk
   o0dY8PDHK07Peu0Y+l/G3UOkpKsXg0YbzHKvmZqH3OH4kZXhO71euzE4i
   DEIVxD5sojfCQwNb/bMLkt/EMCvxOkpWjN9qAD4RQhG2MmH8uc0hhH7GP
   riVgPmfRlJ8K+8HjRtt7TNkoFEfVk/crbmE4CoMb0aWmWtTbOJmywqaUO
   821TDYGSHUrMJQeBvMlWwl+es84EtgaaGmgMQT23wuF5UKFupEINSjO5I
   U368ungxS77lZwpl8+OVHjnzbgDdw1+3GtzHJULJmcLnS5DO0Gq8V+sks
   A==;
X-CSE-ConnectionGUID: 03IESo3xTvyYMf0Ht52Ofg==
X-CSE-MsgGUID: e3vUK3gTQJSjoQEXQmpJfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5813147"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5813147"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:43:48 -0800
X-CSE-ConnectionGUID: D6CBfRBlRvO2ikkGVBQeNg==
X-CSE-MsgGUID: VFUVfY3zSmS2blv5VuGF+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15643264"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:43:46 -0800
Date: Thu, 10 Dec 2026 17:43:43 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Rui Wang <wr574332525@163.com>
Cc: ilpo.jarvinen@linux.intel.com, gregkh@linuxfoundation.org,
	jirislaby@kernel.org, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] serial: 8250_dw: Handle fractional divisor rounding
 carry
Message-ID: <axrIr1ESIQmVjWMW@ashevche-desk.local>
References: <20261210113646.418-1-wr574332525@163.com>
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
In-Reply-To: <20261210113646.418-1-wr574332525@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 07:36:46PM +0800, Rui Wang wrote:
> Rounding can produce a fractional divisor of 2^dlf_size, which does not
> fit DLF. For example, a 14740000 Hz clock at 921600 baud with a 6-bit
> DLF produces quot = 0 and frac = 64. Only the low six bits of 64 are
> stored, so DLF becomes zero. With DLL/DLH also zero, the baud generator
> is disabled and serial communication stops.

No, just explain the condition what will lead to this, id est the reminder
of the division by base_baud can be bigger than half of the denominator
and hence the close rounding saturates the result up to the 1, which is
outside of the limits for fractional piece of the respective HW register.

(Something like that using more or less plain English.)

> Carry into the integer part and saturate at the largest representable
> divisor to avoid overflowing the 16-bit DLL/DLH latch.

...

>  	quot = p->uartclk / base_baud;
>  	rem = p->uartclk % base_baud;
> +
> +	/*
> +	 * Rounding can produce 2^dlf_size, e.g. 64 for a 6-bit DLF.
> +	 * Only the low dlf_size bits are stored, so this would become zero.
> +	 * Carry the extra bit into the integer divisor instead.
> +	 */
>  	*frac = DIV_ROUND_CLOSEST(rem << d->dlf_size, base_baud);
> +	if (*frac == BIT(d->dlf_size)) {
> +		*frac = 0;
> +		quot++;

This should embed the below check, no? Or do you expect that quot
can overflow even before this increment?

> +	}
> +
> +	/*
> +	 * DLL/DLH hold 16 bits, so a divisor of 0x10000 would become zero.

Does it stand for all variants of DW 8250 IP?

> +	 * Clamp both parts to the largest supported divisor.
> +	 */
> +	if (quot > UART_DIV_MAX) {
> +		quot = UART_DIV_MAX;
> +		*frac = BIT(d->dlf_size) - 1;
> +	}

-- 
With Best Regards,
Andy Shevchenko


