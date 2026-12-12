Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064050;
	b=UdhcAVfUx7y74eCOzUcgBfpaaYNWtlckvR7tohqejKwXC+kiioGdq2sf6IFs7BeX3FpL
	 ph9XOApXkx9lgDt1ASD1PvjC8FkR3y0Ipr9qVSi9Qzo4+yWMgcC4cfFf+a40WNqmQfOTX
	 piULpJ1LztR8ZyT+HLqR5nN9ka3oYqjXz7pLEhLhmbbulsaS+y/HmRm1+A6VED+BwH0/R
	 5imybECFTvZbuq2iG3OlBhP+M/ZUg2ComLEWIn8TCqVkfs/g5aPc3jBl+vtNt4y41gt3g
	 dZqpTJUSHhika1TqilOaRjw2pSoXhvB5WX499JST+UEQcQKNwilHwoZBeXA0zyuR+Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064050;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=g4C6hC1rTbUvoQnN72iC136ZmWQWkNvLi4lT7UA+THo=;
	b=kB3BTiTJecMQMhQChmTboB0sW60+REx7PkYqtjS12tVly1yMaKiHnuo0r1LdwQ6PbVrL
	 rGQcg2D6SLOs3xbcW2PpNLAdYMYwzU9v+SpGNvldkvzx8N73Z7irtxx0GWIS099gp8UCy
	 obi1wPzSO81Qg28codUFsqWCRTUbsgjX5unsJMJxF5QiBJ/Kqe7CW5gSPcIKuUgI5cPZp
	 KBaV+AVzYfyECEc7gXuzpB+uMc2M2cg+OU5P2xzYX7y2a/Gv74J5O1gN7/QdAzjbWbvNr
	 pDt8I0GooPs5FF1c5enkzd4utxVY5tPZHr3fRX6l2zKTuVlC86zNRxZ/gfheauqMpfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EFOUqO2S;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A31606A31A;
	Sat, 12 Dec 2026 08:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EFOUqO2S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797064049; x=1828600049;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=g4C6hC1rTbUvoQnN72iC136ZmWQWkNvLi4lT7UA+THo=;
  b=EFOUqO2S6i40xqb2Am5USHhGkBZOO07KYz3PS4iFZLYy5IQ6naRTiS40
   48QsyyG1ywM+EA86s6CBu1Ve2PXk/2J0BXMziu/l4TneckHbMzR84gDF4
   bXwMdoUdQbtRLizxNkkRhNNlfNqGZ7vIAwYR7Cua67/j8Hz/ysRGxnLvQ
   V31iwerxmfcIFpsf/xgOox4k8ziprI0sXiHP3L567J3+AGHfJRT8ra1HI
   zv4ClRRAY6+CxrvAKY8u3IK4k/tuZk1KCUBCTZs+WuTOOL/b0SKl2+EZ8
   tlxz1rxfveKI7uGTus1yKuP0zicrjFP9yUNHCulpWTG4aIGPd8mM+IoLp
   g==;
X-CSE-ConnectionGUID: JnjtuqH9SuCUksefMfQV4g==
X-CSE-MsgGUID: Zg8JSKgiQCmuUeZhTn6waA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6001305"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6001305"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 00:27:29 -0800
X-CSE-ConnectionGUID: m4CvdBdbR1yArTsXmH2bmQ==
X-CSE-MsgGUID: 7g2OQ/NqQr24gUKHwE7sNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="15846454"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 00:27:27 -0800
Date: Sat, 12 Dec 2026 10:27:24 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Message-ID: <ax0FbCZrYomZaZlt@ashevche-desk.local>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev>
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
In-Reply-To: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 07:51:52PM -0500, Joseph Telaak wrote:
> serial8250_THRE_test() returns early for a port without an interrupt,
> before it even looks at UPF_BUG_THRE, so a polled port whose UART does
> not report THRE in the IIR never gets UART_BUG_THRE. serial8250_timeout()
> then services it through the IIR alone: serial8250_handle_irq() sees no
> interrupt pending and returns, and the transmitter is refilled only when
> a receive or modem status interrupt happens to be pending.
> 
> The XScale UARTs of the Intel CE5300 behave this way. The CE4100 has the
> same erratum and works around it with its own serial_in in
> 8250_ce4100.c, which is installed only for the ports that platform code
> sets up.
> 
> Move the transmit step of serial8250_handle_irq_locked() into
> serial8250_handle_thre(), and call it from serial8250_timeout() with the
> LSR while THRI is enabled. A UART that reports THRE in the IIR has been
> serviced by then, so this adds an LSR read per poll while transmitting.
> The backup timer is no substitute: it would replace serial8250_timeout()
> and so stop receive and modem status handling, and its check for queued
> data would leave THRI set after the last character instead of stopping
> the transmitter.

> ---
> Tested on a CE5300 whose XScale UARTs are polled (irq 0): a
> microcontroller on one of them answers its commands at 460800 baud,
> and without this change it receives nothing. Built with W=1.

Wow, which variant of quirks does this use? I mean if it from CE4100 family?


-- 
With Best Regards,
Andy Shevchenko


