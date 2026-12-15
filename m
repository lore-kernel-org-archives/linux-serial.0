Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336202;
	b=Wjr7pxFipJJo5rpYN+LMMRENEazTbB98MNdsRZpNJcGM/IPIeyXLO2a82uT7qHFkEoAX
	 SZtHFqzZroK681vS19U+BoqU0yRya0e4+AIqF9sUPi0ABD4lZeKwIC+/YK8G9CYRHHT0K
	 EzkN6PIr1qrXscAwvONgrusb8UxpROnqzImRtDOCfeamon61llgjEbpL+/X2XqA1c8Nog
	 hu3jNzs3XYkce2XMu02H44NgqWWkJ33BqETShi2IBsG3bkJpbIwoq90LmjzMtYXsXP1cM
	 9/AnCQMIcdwGa8ytykO1KuybXfrJfK9VLGE7j2DpxEsdS7z+9Od9Ht2UpIN0Qe55U2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336202;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=3jYHvXM109ESW0SYMofAvoNUmf3fQQKHJ5WQV43YjG8=;
	b=Kmy/eOl1/VNofsjRu2AHP6WHRPdX/AkDespnYyBJMUgleQYfyqqWnKocsT91cvCZjljp
	 DATGX3jFoDpETzplTZ8FehoS25x32n8XsScJiMG3D9JbIY3SGnoqHKpt3RDX6KSAYmy0a
	 1M05XbIsz/0ivpKChjamAEsNupI5BF7Cl35RMhv/MZ1jfQO4/pVtMhtfL310LfXOZqDLK
	 fhmXh9WAaiaQI9mIfPDVf3+XJ0CoqQexzvCFRf5H6PZRwhsy5GqTjLaWHorM2SPU2C23I
	 iIklPAHp0sLBRcM+eVKJafSN0roDlGP1R9Duzv5eSGonaPxOMxiPPMl7NRPvwYOLzjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L4GBLthb;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A18606A31D;
	Tue, 15 Dec 2026 12:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L4GBLthb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797336202; x=1828872202;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3jYHvXM109ESW0SYMofAvoNUmf3fQQKHJ5WQV43YjG8=;
  b=L4GBLthbC5Mk/qs8Ugqt0iPoMUctEDkEwK/P3PRQ4vbDra5HCXN6kIyc
   pqt+DsqauE9Jq6dGAusn4runeq7CwqDEgzHmwmUdrdSzJWHVA8NYzpzwB
   UUldRT5SvrK4MpjN3/2+Bdz4VXZmmBt0bYQeEAYf8SjiiMx72SKQtxxg1
   Fz/7Ncrrj6qXUB07sP1+xbbNgx8xII8sYGXHiKKwe/UznPGRkjz91D5DI
   7vl9e99tzkd0ox3mVRAU8r0lx6x5yiZqk/RWejCFpKKz5JDz6h+W5qBGi
   YJxJZmu4XfMIQ2rnRLBAdjBGd+SitLZlqg1tzgI7e5/uayBGOgPcYcALD
   Q==;
X-CSE-ConnectionGUID: odqHlaewSjqvwTnOq+OpAQ==
X-CSE-MsgGUID: //2+Le1sSwSrVWsEjkHnsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6421082"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6421082"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:03:17 -0800
X-CSE-ConnectionGUID: BFDH13CzSJqjAKN7MZ/ZAg==
X-CSE-MsgGUID: AtPc0xSTS2uokY5D/mHkpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16790316"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:03:12 -0800
Date: Tue, 15 Dec 2026 14:03:10 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Freimut Diener <f.diener@pengutronix.de>
Cc: Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250_dw: Skip DMA setup when no DMA resources
 are described
Message-ID: <ayEsfsfHKgkOdvaJ@ashevche-desk.local>
References: <20261214-8250_dw-skip-undescribed-dma-v1-1-6557b6dd6617@pengutronix.de>
 <ax_QfJm-gOeSOhCJ@ashevche-desk.local>
 <87mrq6u6te.fsf@theta.mail-host-address-is-not-set>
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
In-Reply-To: <87mrq6u6te.fsf@theta.mail-host-address-is-not-set>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 12:22:37PM +0100, Freimut Diener wrote:
> Andy Shevchenko <andriy.shevchenko@linux.intel.com> writes:
> > On Mon, Dec 14, 2026 at 11:05:07AM +0100, Freimut Diener wrote:

...

> >> +	/* Skip DMA setup for DT devices without DMA resources */
> >> +	if (p->fifosize && (!dev->of_node || device_property_present(dev, "dmas"))) {
> >
> > This looks like a hack. Can we avoid using specific firmware node type and
> > property?
> 
> The DT-specific check was intended to respect the absence of the
> optional dmas property without changing behaviour on other platforms.
> 
> I see the point about avoiding firmware-specific checks in the driver.
> Looking at include/linux/dmaengine.h and the implementation of
> dma_request_chan(), I could not find a generic API to check whether
> DMA resources are described without requesting the channels.
> 
> Would you prefer extending the DMAengine API for this purpose,
> or did you have a different approach in mind?

Yes, that sound right. We should not perform this kind of checks in every
driver that may work with or without DMA.

-- 
With Best Regards,
Andy Shevchenko


