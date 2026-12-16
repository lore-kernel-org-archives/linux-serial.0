Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410753;
	b=XpeUBrIXWGtcCcLP0WFWQq5QFWrHmDsiCAPV5D08y0QD+gChQ9Vkq30K1VuTW1CrqDV+
	 fQie+xZWPh81UHZ4gy7m3zJk8P1+DqK61zdr7Qp7Cu8lt2jT3AcqXvqHx+qcHvg0oQaWQ
	 p+b7aj8rlZZYy8n7peohawF5Em1AhiVcCUJ9lNd5fj+rtdaaczVAU5FTc3fV23SjMLXx0
	 3C9PG2rFk5pncSZTQS2zqLAb1ejMbyoj8Gv/k2oK9r+Gsh/aj+Bt+lYDW8U6wFJjbMjKQ
	 YAoJgtwMCI7UC5RCcNiHR8QDbokZ42lOB9bLdkgHglTyLBs/4urEA+ga94vA4IB3Vyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410753;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=yXx/Z/ErIwfOfOiA7WzX6Bu6Hppk7ALX3KfhO4o6rnk=;
	b=vNCzjhaKCUJZrMFki7182IpSnbis5kFQopqN6K2wFQIC0WFMDMZiKW3q9aoNeIzLJ3vd
	 kyYgvlzOYuJ1VPbGsBr6QbPFatjc3yQ8jMEUmyQWXk5xCOretsI2a+Z7X1348nwU2qx3a
	 lGUTL4t3+cGMSeznHe4V/3r752XyQdiVU3kAv93NVIvdF2JpxQm9KagisSMe6qOR71V2w
	 Wdhe3E1Ci9czDJvSk13hlfy3B8KygM9VrsKNfOFv9/S4U0eKuRpMYLYlpQHANb8n7SpGK
	 JS1pfI93jtXLP5r5FHRdO/qrrOoL5z+tYH39kP+0z2rZkCJb9KERPxTyRli0ExbdT/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqJhYH21;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87581606A31F;
	Wed, 16 Dec 2026 08:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87581606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqJhYH21
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410753; x=1828946753;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=yXx/Z/ErIwfOfOiA7WzX6Bu6Hppk7ALX3KfhO4o6rnk=;
  b=YqJhYH21SC31TNu2BUWk9BxRQujcloJKZVsrwVneKiPQdvD846jd4L7D
   MDgbNP+DUFxKw7bCQwulC+SyYHVEPkoHbB6Ss7psMZwcFKbfPklkev7HR
   9UCyNm7s54QpDWlsoGc5qMlSjcfQiP6SlrsqYiUtAYggSl7evIPzCKkNB
   VyksAvOa6i0Om1qg3itqw4FHS/ARY1pHT9A2hYzGpSHsRuV5XaW5HX2d6
   TbAT3giFexLPzOm6r9YikByev/PL5UTNFTTrYXjxQpMCk5f7F5rawzjqe
   rZWf/7eeuiBM6qfzQb1ZS69sE8MjIRyh8nZpsbD9Xm4ksdTow4afUl4o4
   g==;
X-CSE-ConnectionGUID: z1qTDvyOS/qlOgoewqRO4w==
X-CSE-MsgGUID: DdwsYLJoTo+sN2ILV2gSmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6351993"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6351993"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:45:52 -0800
X-CSE-ConnectionGUID: ZzPiPMYpTbekznmR6Zj9hA==
X-CSE-MsgGUID: v3whdB+wTfWsssEjMdJS1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17234634"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:45:46 -0800
Date: Wed, 16 Dec 2026 10:45:43 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jisheng Zhang <jszhang@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>,
	Raul E Rangel <rrangel@chromium.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>,
	"Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Ferry Toth <ftoth@exalondelft.nl>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Tony Lindgren <tony@atomide.com>,
	"Matwey V. Kornilov" <matwey@sai.msu.ru>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	John Keeping <jkeeping@inmusicbrands.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and
 DMA handling
Message-ID: <ayJPtwzHK0gRStfQ@ashevche-desk.local>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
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
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> This series combines eight previously posted 8250 submissions and
> applies directly to tty-next.
> 
> Patches 1-5 prevent a reused port from calling the previous driver's
> divisor or RX trigger handlers and fix baud rate changes on busy
> DesignWare UARTs.
> 
> Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
> account for dropped input and fall back to PIO if DMA setup fails.
> 
> Patches 9-10 program the Renesas RZ/N1 UART with the length of the
> current DMA block, including when the transmit buffer wraps.
> 
> Patch 11 accounts for completed transfers and stops DMA callbacks
> from restarting a closing port. Patch 12 lets serial core shut down
> OMAP ports on removal so shutdown cannot race the first open.
> 
> Patches 13-15 keep software RS-485 direction changes in sync with
> the transmitter across timer expiry, DMA flushes and live changes
> to the port configuration.
> 
> Patch 16 blocks late TX starts during shutdown, honors the RS-485
> post-send delay and releases the transmit runtime PM reference.

It's already like 20 versions of this series and still counting...
You need to do something on your side to make sure one of them is
kinda stable. Before doing that there is no sense even look into
them.

FWIW, last 5+ version of the series I just dropped from my mailbox
without even looking into them (and yes, I was right to expect more
to come).

-- 
With Best Regards,
Andy Shevchenko


