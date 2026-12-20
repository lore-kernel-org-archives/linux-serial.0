Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765883;
	b=UT2CAfOObfYTbCZtt5i3G0I285RTVBlNESpU5LZD2UTRhksW9tsliyhRFvHh09wSLUnt
	 wPqOrqD8Jc/aBzAbgF7zhlkAH/lHvVeECVhyjoKQmgV3tD19qBOyPbrTTkLBbvzgBwlzU
	 OXHT34Qdf7iws3REgpX7LX+78bMuOjF5RGKE0Os5QcCXN0CKXvhuYsgEidTbAc9/2JgS8
	 exbUbKDpxkuq9B1KEg1JC6GIqrqAXwMBINP8wgzloFdJ6WkUxmmW1Qxod8SuGS0C1/16s
	 q3TTgLzWKpZinzOuw8OXOH4aP03ufYucR7hxY3GUpis2u5C7n+OLLi6E404gY/aPFgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765883;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=gFoVFqCjTKZlWAiF8x0MTUKiafpjkYMz3S61cUV82gE=;
	b=fsjHBbcsffcMsLqgOcr0UhGoPQGl5iUsiZ0Tl/2vtJloFKzrPgWWQS9C6uBdDEz4vQQk
	 Oo6eQNQK5/OaLQ1xeNlYnW4bpzKIYjCZuZ6p5WS9BSezM10DjjFw6YutkDQRLXG1evI3m
	 EyRYZhMB5H5XWZCedcWbF3giST5ug/fCRyla5j5Rn59fr28ERQCLG+GBo+NiSYcn5OJL/
	 Ud27tcbwUUuuCsYmJ8LZ8/3xJ1yoxT9NKFoF2bcOyyYw9AQIg+YJZWkzilYm36dokOdO2
	 K8dtVsZycJ75rjZLozOcfSuzMuOyx8Baf5BmT4lre0+CfPQumZryPqDylrZ+04w0gNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dtLxf0mh;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1550606A31A;
	Sun, 20 Dec 2026 11:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1550606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dtLxf0mh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797765883; x=1829301883;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=gFoVFqCjTKZlWAiF8x0MTUKiafpjkYMz3S61cUV82gE=;
  b=dtLxf0mh6/SN319ng+bnxtQ5XFPmwoPCBrS5eybKyRJf/AGRZIpvG87Q
   W9VsV09NJHTe7nrearDxLIuxzvTzITJxmRqC3ukQYurYvlbsPYeheZWRa
   96FTnJVnQtH7gSvaH1X7jDjHHNmlS17Ohcrv57lxjVuXDXMkkaxlVbnLr
   VhvtK56t2NyDO/jJfcPoode1ZEIUwPuwxJaNkZhcdvDgCyNeFGgeIZ45j
   gJxsMB1aUKzCljcS8xGspD8n/iLaNGWcE7E6ju/idmjHc7qeDi1mWiXs9
   bxooDzQC8jp3opbqkrOZpixc18Yk5UGR9Z1+AqLQ33HD4jwFxn22YdG7/
   Q==;
X-CSE-ConnectionGUID: /zd9acT3QkORVoKsVek4dw==
X-CSE-MsgGUID: Jk2IH/dKTZi7fpBH9a5PlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6752022"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6752022"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:24:43 -0800
X-CSE-ConnectionGUID: Nlxw6dwiQAOq591yzGc+zA==
X-CSE-MsgGUID: JyIrR9VBTFu6NqlVMy8+TA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18516002"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:24:40 -0800
Date: Sun, 20 Dec 2026 13:24:36 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Imre =?iso-8859-1?Q?V=E1radi?= <varadi@v-m.hu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Yegor Yefremov <yegorslists@googlemail.com>,
	Stefan Roese <sr@denx.de>, Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: Re: [RFC PATCH v4 0/3] serial: 8250: enable auto flow control for
 XScale UARTs
Message-ID: <aye69PzhkEjIZJVO@ashevche-desk.local>
References: <20261219225522.14866-1-varadi@v-m.hu>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219225522.14866-1-varadi@v-m.hu>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 11:55:19PM +0100, Imre Váradi wrote:
> The 8250 core never enables MCR-based auto flow control on XScale-type
> UARTs (PXA, MMP, SpacemiT K1), because uart_config[PORT_XSCALE] lacks
> UART_CAP_AFE. On an Orange Pi RV2 (SpacemiT K1) this causes RX overruns
> on the Bluetooth UART and a failed Bluetooth setup (10 of 36 boots).
> Patch 3 adds the capability.
> 
> Patches 1 and 2 are fixes that patch 3 depends on, found by the Sashiko
> AI review of v2 and v3:
> 
> - Patch 2 (new in v3) leaves UART_MCR_AFE clear when RTS or CTS is a
>   GPIO, because hardware auto-CTS on an unused native CTS pin can stop
>   the transmitter.
> - Patch 1 (new in v4) makes the DesignWare driver set UPSTAT_AUTOCTS
>   only when UART_MCR_AFE is set. Before, it set the flag for every
>   CRTSCTS request, so with AFE off the serial core skipped software CTS
>   flow control too. That already affects DesignWare ports without
>   UART_CAP_AFE, and patch 2 would extend it to DesignWare ports with GPIO
>   modem lines.
> 
> Both were found by reading the code and were build-tested only.
> 
> Other users of UPSTAT_AUTOCTS/UPSTAT_AUTORTS and UART_MCR_AFE in
> drivers/tty/serial/8250/ were checked. 8250_omap, 8250_mxpcie and
> 8250_bcm2835aux manage the flags together with their own flow control
> setup. 8250_lpss and the sunxi variant of 8250_dw go through
> dw8250_do_set_termios() and are covered by patch 1. 8250_bcm7271 sets
> UPSTAT_AUTOCTS when UART_MCR_AFE is set but never clears it; this series
> does not change that.
> 
> Question for reviewers:

Slow down first! You have got comments in v3. Do not send a new version earlier
than 24h+ after the last settled comments given.

-- 
With Best Regards,
Andy Shevchenko


