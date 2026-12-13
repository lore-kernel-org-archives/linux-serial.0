Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797167804;
	b=ye2kGPQHEf5WS4xnGPcJN02WxDALzRlhGBK12O7YJFJEayM71HUfq5j5IfWGpOKNRvw5
	 oSsKaHDN+jVz0rll6hvzbmarXUnqNolQHSDNi+8TT7rhd2c4OaSOX3P5xZlWI7LkEN7m7
	 jV8qhx8aSDVq++/Grvaq4MwciDHGjNmYffNRxOC6k1w8/+LdyIKZmPWLzxzM3e/f+rkU7
	 +o8HQb6ewCQfIxb0sixUV8Q2DYb9XKKORkpj/LCxyhAv9A87ySEO1fPeuDdGs96fD054j
	 kTge57kT3TRYffPxDhJZ8AeN4S0ZnvsgRZXtTxHeX9WrkfumVDtg4hevt31KVryqDiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167804;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=+I/ng0tNl/TTmT5ze9M/zvqalIHoRkTuqB7ukFvD7ak=;
	b=hiX7qe1nHOH74IJOLniyDPel8y8p3DZvlzsPKChUPblRqbhUQ/ta2wQYYueEwo0zMnix
	 /CkYYV7qxpv3CTC6gE97axM3IbhG/1zHdZ+nj5QmMFlCOhxA8sdWHGgjkQHLzUAA4FD9Q
	 HFrneI42rXxwT9Fu5ig4IQgQtP8rv1Z4Jq5oK3qHofVUogHJPt1OILkqR0k04BKI2FSAs
	 GIMIw1za9wY2EEGqh6NESored3DNlE9IeoJ6TNYw8bcSQZtAOWG6pA8Bj5SW3UCvv0L+i
	 vqYqiPBHmiT19IFJls972WrCpA8r8QYHWU9vZgM77wohci80Cn7lFQc5B+6VR40FsXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CFUAj8+x;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E40606A327;
	Sun, 13 Dec 2026 13:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E40606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CFUAj8+x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797167804; x=1828703804;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+I/ng0tNl/TTmT5ze9M/zvqalIHoRkTuqB7ukFvD7ak=;
  b=CFUAj8+xMu8aa9XJf4Vp9UWOiUze3hGWHQapzXs8pCzd3qvpjZZMzMG5
   Oyp/pGUUTBboK6TRkGVKC5V9jbp5ZM2jmRnZzcK1Wi2J6GLl7Sws0sE9L
   WadUqcIcZ82FlXTfiQE5anBEXmbOf/5UTWHGJxiOv5SWU8WCEhSimLwKv
   QEqf/shjoofwCxbCWcYUff1XTK03ddnvafdwS3ju+m+R1D+9Vd7W4L+WC
   Wz1EJcXfd09YqFPajzmLAHYdxIyrsaWhkUHeES2mw9e7LsEoo26wJ7mk6
   92eFbaOoECJBgGgUbGZH+RNm7FpgVXe8C0RYVT7K9cyttLTo2B3OIGWC5
   A==;
X-CSE-ConnectionGUID: l8e1Hzx8SCy7Q09X9TIerA==
X-CSE-MsgGUID: /f37YU9/RemZBVS2mGstKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6117350"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6117350"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:16:43 -0800
X-CSE-ConnectionGUID: naF5zZRyQoGdzs3bZCWIig==
X-CSE-MsgGUID: YpzwwbaqQ++/lFONc44yiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16182546"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:16:39 -0800
Date: Sun, 13 Dec 2026 15:16:37 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: gregkh@linuxfoundation.org, jirislaby@kernel.org, michal.simek@amd.com,
	linux-serial@vger.kernel.org, kees+treewide@kernel.org,
	soren.brinkmann@xilinx.com, jakub.turek@elsta.tech,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] serial: xilinx_uartps: register clk notifier after
 port setup
Message-ID: <ax6atQ9dN2QESZ4h@ashevche-desk.local>
References: <20261213-b118-v2-v2-1-d9883f7f5d4b@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b118-v2-v2-1-d9883f7f5d4b@stu.pku.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 04:21:17PM +0800, Yuanfu Xie wrote:
> clk_notifier_register() can run the rate-change callback before
> cdns_uart->port is assigned, so a clock change in that window
> dereferences NULL in cdns_uart_clk_notifier_cb().  Register the notifier
> after the port is set up.

...

> +#ifdef CONFIG_COMMON_CLK
> +	cdns_uart_data->clk_rate_change_nb.notifier_call =
> +			cdns_uart_clk_notifier_cb;
> +	if (clk_notifier_register(cdns_uart_data->uartclk,
> +				  &cdns_uart_data->clk_rate_change_nb))
> +		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
> +#endif

Now this is done after uart_add_one_port(). It means that the user which
changes the baud rate during this window may not get the correct baud rate
settings. Please, test on HW this change before continuing.

-- 
With Best Regards,
Andy Shevchenko


