Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946619;
	b=pS4f2iWTkziVTM24BjFYd5lqd+yGD9+CC6MxxY1pGe5iZ3jXsIxx+D3Gn5CQmGmXQfel
	 TGA2xuovmYKLaW2T2dSpHwRgquMoK/EtUABsGXKhIunVVB01QO4bsPjJXzhm9XFXfD6QQ
	 HXAIFCGlSH2OjvAlf5iVP1yumXN8DarxcW1uyIDVieU7Tzr49g0AtfqGFy2w0EDWEF4AO
	 8SLO/KZacv+NbU6el7PAPlrgAaZGO5pP/5CfPnG+5e28feX1+e74jIK47JMrCSxGVJ1OB
	 gxJBNvJtXjD5rB5dfQZONQaQLjR4KLXRtOSFwd90jkSmR2+xAhKRqi0a1uwBeJx++Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946619;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=aOKU98v0Q0//xU68R5apRmITOjyt8QN0rIJ/PJlWNM0=;
	b=TAfjC7Qx42UJZJVdEBA0Rojqq2ryd+KvcExzqhNr2IqIi2N154koPomJWP/kdqs6agT0
	 OEOBdnOiCW1wAPoMqgvCdPEhPHmz4Zc9Hnn8tKijA9xR9yxDoNlii/nKRfzT7Y8oaIGXS
	 DIKU7iB+u+m9cxL/WG2ROONfJhxUZ7WsaZ1l36H/11DeWuHcKn1GyQ0PQJFzKIX0Tgh9t
	 nk97bhajfG22B8c6CFxmiNr/RiJ9imxAg66st18FoPcBeVd0Ue4M5eI2Czh2EEiA+F4C+
	 tXLa0UzKGwtUOh6r01kJbOTguat1UxLb9xkYw20WvJLGd1WaKlm27mhzXjbvcNwWPhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="T61/Pwvw";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5E9606A31A;
	Tue, 22 Dec 2026 13:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T61/Pwvw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797946618; x=1829482618;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=aOKU98v0Q0//xU68R5apRmITOjyt8QN0rIJ/PJlWNM0=;
  b=T61/PwvwQqn6YXd4G01zLpHjUwrlp3HLpyclpAUtasK/d51ciH5++fmD
   8K2S2YZ/rP3wjSN4G48kJk+4j4PCZbDC710I45vSY0XF6SXanANKwXqAO
   ZD7KY2vJ/suD+jJTv/t9qIg08mlYfq9oqs3qCoA0Qwutx1ElvJOZlHK2w
   RTC0FB4iq2PAEyc245KuTlCj453KCouFDtalQKUaYUwMcD2kSaSoiB1/D
   JTzyiHyFM5/wG6fddarbKN6aLRqGFIObvRgfeR7dAcIn8FYmQTA9TGuBW
   QsjBx0ITaPszDHBtoFCIFMrLUSJ0X3U4KtHvsz/DmYLYAj/gXjBqFDL0U
   w==;
X-CSE-ConnectionGUID: lk7s7aJnS8yl+UdHIP6vdg==
X-CSE-MsgGUID: hlq/HBiyTtyswR6LOSBQZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6967200"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6967200"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:36:57 -0800
X-CSE-ConnectionGUID: WH/urcu4SOCG6trEJQ2cmw==
X-CSE-MsgGUID: 0MCLfSwCR+yjLc4pIduY8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19219963"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:36:54 -0800
Date: Tue, 22 Dec 2026 15:36:52 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: "yangyang.8776" <yangyang.8776@picoheart.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Petr Mladek <pmladek@suse.com>,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	yang.yicong@picoheart.com, geshijian@picoheart.com
Subject: Re: [PATCH] serial: 8250: Clear and disable FIFO before clearing
 interrupts to avoid PSLVERR on reading empty RX FIFO
Message-ID: <ayp89Eg0QnUJaxbc@ashevche-desk.local>
References: <20261222120842.67051-1-yangyang.8776@picoheart.com>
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
In-Reply-To: <20261222120842.67051-1-yangyang.8776@picoheart.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 22, 2026 at 08:08:39PM +0800, yangyang.8776 wrote:
> In serial8250_do_startup(), serial8250_initialize() writes LCR.
> For DW UART, when the UART is busy, LCR writes can be silently dropped.
> dw8250_check_lcr() retries the LCR write up to 1000 times until the UART
> becomes idle. This retry path calls dw8250_force_idle() ->
> serial8250_clear_and_reinit_fifos(), which programs FCR to 0x81 and
> enables the UART FIFO early.
> 
> The second serial8250_clear_interrupts() call within
> serial8250_do_startup() then unconditionally reads RBR.
> On DW UART with PSLVERR_RESP_EN=1, reading RBR while RX FIFO is empty
> (LSR.DR = 0) triggers PSLVERR. This causes a RISC-V badaddr exception
> and kernel panic.
> 
> Fix it by calling serial8250_clear_fifos() before clearing interrupts,
> which disables the FIFO so empty RBR read will not trigger PSLVERR.

...

> Signed-off-by: yangyang.8776 <yangyang.8776@picoheart.com>

Use your full name here, please.

...

>  	/*
> +	 * Clear and disable FIFO before clearing interrupt registers.
> +	 * This guarantees subsequent UART_RX reads happen with FIFO disabled,
> +	 * preventing invalid read side-effects such as PSLVERR.
>  	 * Clear the interrupt registers again for luck, and clear the
>  	 * saved flags to avoid getting false values from polling
>  	 * routines or the previous session.
>  	 */

So, just make a separate comment, no need to group comments and then leave
the code with a few calls, it's much harder to maintain and read.

> +	serial8250_clear_fifos(up);
>  	serial8250_clear_interrupts(port);

-- 
With Best Regards,
Andy Shevchenko


