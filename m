Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003675;
	b=yYqIsD1so8zKiAeaWwjX0+hINHbadcGYy67kHH96eeqb9SCfLOuiHYQiSNmx3mx5Bnim
	 fYksGDAmzppMinTbuI1lTmX4vp1dwfVmghluZ63t6t8LeZzoS5WjOns+Pfr0vJHDX3BUo
	 IcHSD+qVS2w4Z2HYQCIOGbjrVxxXPZeWphOAaAh+o+oTpdAuKbuYMkpdz2OyrfycbTpuW
	 Bj9lUOwYElYsHgyT2kAgTDN86MzKnTG1d01clpcuh9kdy3wI7ugHMCWUKMHEAoiK9ZP6k
	 C65VE7R3XKooT6OyjOENWYnqoLBq8Jnjs1EMPRzDsLZC61MN+DQLfLyy0L1uKz2XRDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003675;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=L/sql7FJHFXL6IdZJtqiMOmRrJ3g1gBHsPXwwXb2Ro4=;
	b=yNq1mmInF8caRgOLf6FJ6jd1RyUlpgE8Wq/cPKrw9wUzR4uhFVdR0Lhi9qYV0e5SPbtR
	 W+unfj+o2QU79fYoejocr9xImYRcS7krTUZ6eY0xMKREMQxDmgbrwpMOIXJHC5y5TBNi8
	 AYrDdzcqEkB8yu99TqIWz+hH172KbAaR3J5FFRfNtYxwBrnoajhEVQm5c57qbOzc37fGL
	 kVkFY3YmPZgMwCYvHJgOjvkU1RH34WcjcF7zJNrPU4vGecQNTotnSEqpF3LgbukAK7pQr
	 7yVuLwBtHJk565dxYowhaAD/b76KdAUm2NV1ueLv9mRquR0K9MKXxqOXExFiHQ/rqCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K+jOEXlr;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37BF5606A31A;
	Fri, 11 Dec 2026 15:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37BF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K+jOEXlr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003675; x=1828539675;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=L/sql7FJHFXL6IdZJtqiMOmRrJ3g1gBHsPXwwXb2Ro4=;
  b=K+jOEXlrCYsHSLmXGvzYlc0g4IJtTSdFUy6Hl1sSh2u/w7ziInEOzWTV
   v6X/0vmQE/FjD1Ig3ThmWj2LCvjtQ15lh+/KGy5X8HBxJmii4fVweORzu
   FlnYa9Wgn5QzswCaPQSn8YweuXUk/Y7AfLGFzP5kwMeC5ItQqKGmN8KVL
   KZCAdx6i2bM4p70AvvArVEm3L9oPJvN6vSd3D3zdPleavitPWDsjjfHbO
   No78cIsm/8/WRDCpvUjk+ibOdYcepE6wVjDAggTwHDrWAHUE9MbIXuevI
   253RRzuMTstEEZnW1Fuj2TTOiDKvFqbkRYLKO9eoun21CAR+xKSVmXnU6
   g==;
X-CSE-ConnectionGUID: EPDSoHY6QOeBLF+ATyfhPA==
X-CSE-MsgGUID: jgmvEpaXTcaqXfXhEHS1XQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5933087"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5933087"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:41:14 -0800
X-CSE-ConnectionGUID: X7kzD50lRM6EXmUPOwgXsw==
X-CSE-MsgGUID: A0Z64nwdTNe9dvWdX/jv+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15795022"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:41:10 -0800
Date: Fri, 11 Dec 2026 17:41:08 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Palmer <daniel@thingy.jp>, Daniel Palmer <daniel@0x0f.com>,
	Romain Perier <romain.perier@gmail.com>,
	linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] serial: 8250_dw: Add MStar MSC313 quirk
Message-ID: <axwZlCfK5b-sNO5G@ashevche-desk.local>
References: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
 <20261211151247.1591079-2-angelo.compagnucci@gmail.com>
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
In-Reply-To: <20261211151247.1591079-2-angelo.compagnucci@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 04:12:47PM +0100, Angelo Compagnucci wrote:
> 
> The MStar MSC313 and the later MStar and SigmaStar SoCs use a version
> of the DesignWare APB UART with these differences:
> 
> - The USR register is at index 7, not 0x1f.

IIRC the 0x07 is used as a scratch register. There should be no other
(extended) register at offsets 0-7.

> - The CPR, UCV and DLF registers do not exist, but the CPR offset does
>   not read 0. Skip the port setup that probes them, and set the port
>   type and the 32 byte FIFO directly.
> - Gating the baud clock while the port is in use hangs the bus. Do not
>   change the clock rate in set_termios(), like for the StarFive JH7100,
>   because it gates the clock to do that.

It all sounds like a really broken HW (integration).
Where is the pointer to datasheet?

> Add a platform data entry for the "mstar,msc313-uart" compatible.

...

> +	if (quirks & DW_UART_QUIRK_MSTAR_MSC313) {
> +		/* No CPR, UCV and DLF registers to probe */
> +		p->type = PORT_16550A;
> +		p->flags |= UPF_FIXED_TYPE;
> +		p->fifosize = 32;
> +		data->skip_autocfg = true;
> +	}

Can't we provide a hardcoded value of CPR instead of all this?

-- 
With Best Regards,
Andy Shevchenko


