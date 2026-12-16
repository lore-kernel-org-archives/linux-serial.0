Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437764;
	b=cJ5VmkqOIcIBFURxbR0mIRrgyNGx0UJ/gywpio7pj8qC0S0i+ikmLg/rQrvTRd9Fczyy
	 MOfI7NkUorQ48hj+NEEQE3HBu6tzbmUB5LnqEnfaAqG48mmJSW4DdYsvwZw8FQuumdvzl
	 wbMj/ILuyN8n+DsL6C+m967CDzglC064QYj20wM+yG6q/cp48mbVhw2cdokxoUuVlhMgQ
	 CeG8BeQ9bYg2doxBBcE6u++BswrAxhHKHeLRAnJlN+XpLdLbELTjW5jRXAog9SrlG8CEE
	 n4WoUROdEBPgaxLrbIJE4TzxEP+e6T1+cBLn8pHfflPY1IM9vPDryN+T9pZqyhhfGug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437764;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=IimC1V2o7pCjz/XQq+9qdaFPFy51Nm7ThoNd/+eEhZI=;
	b=rChRZ2f84l9hFQ5sa+9EQwjYgyYmoRY37YTGSGsDOjXaJVjtfbQVphhLFV6kT7K6Txoa
	 Lnqe2tAR/WYZvWFhcGBdEqOf+qUDPhYG+5ePilrtSBUt67KKGmf90WBcQoWmjaC+A8Ei/
	 cp0MXNWKCbUjm/yOxOFkkDJj0uMSvBsBdn+2Euhlj7QOGkn8tnnI0/zIHM5WpHBRV+NT3
	 c6Ptp7ArMs2iU9lCJ3HCM5n5rIX2ods3Suatqt0SVi5J8G3QrY893q9HNEJernKffJLQG
	 0+1Mqp21rXqXuyOOm8KgqOVpoWkYwmXvEdTp/JOBrs9YaFHXuOu57jDAkiqCPomILJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nVSXP2RP;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9319E606A322;
	Wed, 16 Dec 2026 16:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9319E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nVSXP2RP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797437764; x=1828973764;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=IimC1V2o7pCjz/XQq+9qdaFPFy51Nm7ThoNd/+eEhZI=;
  b=nVSXP2RP8lQXh3dsWAh6KMnUlXabSjVpEk50dDxHTE41vlukFRaPOV0c
   PMJbRcgQ7oEkHL0FEQ/EZ8GhP7+25hT28mr/WBLk4sULqVtEfDHmg31Kz
   rq8bpfiNA/dG70PKmYruxT7be82YhDyM77Q7xmy/Pis6Ow4ia8FOjUbQT
   FPhvGMLs1AslxcUyKg4ACFLestzZDZBgKJHYEuDYxxgtvykIimqKWNvIm
   8slv/PZWvPHgMS/mu6TO3uDqNZyWYfeDmuiaU4q3sQDihgoJwQZNCNvq4
   aJtpIBy/P4fsPHivfcAgs9Ggy5/G5hf/8ivx8z9riy7GN31JCZAsrauy7
   Q==;
X-CSE-ConnectionGUID: TMnrmpxWQD2kGwh/gip+7w==
X-CSE-MsgGUID: yrnljMv0QuieME/46/tL7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6487621"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6487621"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:15:58 -0800
X-CSE-ConnectionGUID: YhMUbDXrRuChGx9iQo8w/w==
X-CSE-MsgGUID: OFbtEnJ4TPCfGjp/BgaKpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17176348"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:15:56 -0800
Date: Wed, 16 Dec 2026 18:15:54 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: keep driver capabilities in autoconfig
Message-ID: <ayK5Ol0vfYbNjlWq@ashevche-desk.local>
References: <20261216153555.3036905-1-angelo.compagnucci@gmail.com>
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
In-Reply-To: <20261216153555.3036905-1-angelo.compagnucci@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 04:35:55PM +0100, Angelo Compagnucci wrote:
> The driver sets some capabilities, and autoconfig() does not probe for
> them:
> 
> - UART_CAP_RPM
> - UART_CAP_IRDA
> - UART_CAP_MINI
> - UART_CAP_NOTEMT
> 
> autoconfig() clears the capabilities and sets only the ones of the
> detected port type, so it drops these bits. No warning is printed, as
> the warning compares the detected bits against the expected ones.
> 
> autoconfig() runs at registration when the port type is not fixed. It
> also runs on ports with a fixed type on TIOCSERCONFIG, as
> uart_do_autoconfig() always asks for UART_CONFIG_TYPE. Today:
> 
> - At registration, DesignWare UARTs whose CPR reads 0 or reports no
>   FIFO lose UART_CAP_NOTEMT. With SIR and no FIFO in CPR, they also
>   lose UART_CAP_IRDA.
> - On TIOCSERCONFIG, the BCM2835 mini UART loses UART_CAP_MINI, the
>   Microchip Core16550 loses UART_CAP_NOTEMT, and DesignWare UARTs lose
>   UART_CAP_NOTEMT and UART_CAP_IRDA.
> 
> UART_CAP_NOTEMT tells the em485 code that the UART has no interrupt
> when the shift register is empty. The em485 code then stops the
> transmission on a timer, one frame after the FIFO is empty. Without
> the flag, __stop_tx() waits for a TEMT interrupt that never comes. RTS
> stays asserted after the first transmission and later writes block.
> On the Allwinner T113-S3 this keeps an RS485 transceiver driving the
> bus: the board can send but never receive.
> 
> Keep the bits that the driver set when autoconfig() finds a UART.
> Restore them after the warning check, so they don't trigger it. When
> no UART is found, leave the capabilities at 0, as before:
> serial8250_do_startup() then sets the defaults of the port type, if
> the user sets one later.

...

> +/* Set by the driver: autoconfig() keeps them */
> +#define UART_CAP_DRIVER_MASK	(UART_CAP_RPM | UART_CAP_IRDA | \
> +				 UART_CAP_MINI | UART_CAP_NOTEMT)

Doesn't this meant those should be split from UART_CAP_* completely and be
driver specific ones? In such a case we wouldn't need to mask/unmask/handle
the mixture of the two.

-- 
With Best Regards,
Andy Shevchenko


