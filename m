Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247105;
	b=JcNjhM5w5AOCi85VSjoUVayRk3ZlQvCdoqV+lz/GiOCT1virt1XaxHmfaJHBXZRL7kF6
	 WqbvispQx5/V8VxfdI8X8pO2Y89y8WzxrghYEGOfKg7sqsMAjEG8I+K5CaiOFoK0OrCi4
	 0pYwx+24q3bD4EZGIIJjmxMaD5Ovx2rvI2R1+v3xjBRyoW7nBHnuR7IG+LXM7rsU7JRBp
	 G8sT5a2o8007mfdIerLdhMSLeY8IYPlFMkneqSLKyYmwmwHawQQwLs+IeIofLTvfMH/03
	 rmvYTqirqbf0iJ/apSg9PBLqEHIonadapmJW811gP+ze7hH05UjCsO4Kaz0THm3AYyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247105;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=UpNfYDQ5yzWeYkffH5HlHkCoP6jrGvbMDiQqzMsw4lw=;
	b=PvoJtAVZYZZmuYLsS5EpGaazzhzNdSI8vBNzF6F6S+fIhOBJJCoy2UvxLL1G2+qGIuIE
	 2qiSTwCrRkI23A/ROW6AGicVu2KZVIHBtx5lfMbASl+LtBGMW0nSPKFs1oNHZNOkSomHP
	 gcgYlrt7Z2Udf2Qh56Y2zVFqPrXOrPKqgPb9PoT6TaSoPDYgK2PvET5AER9igBbzewC1S
	 zy0h/zpEp2eo7dSQcsbE1FjPSjubETGJbwhQhGr39SbXWH6y0LgpFpkXR9DZL3H0L9ES3
	 SOxTptuZi5R2H962LnFk+8rDOFUCCRZeb7qJmLa4yLN7PbE7BwV6eJAPDaXHZrsGMkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D0vj+yjg;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C14F606A685;
	Mon, 14 Dec 2026 11:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C14F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D0vj+yjg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797247106; x=1828783106;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UpNfYDQ5yzWeYkffH5HlHkCoP6jrGvbMDiQqzMsw4lw=;
  b=D0vj+yjgssNBMy5yk7XaEGbV7iElMbQdzqSilVJuhmz9wwkfCOa+BpbV
   01OI9SqqAh7vPt220ZJA3Et8/+h2n3ou0KlcQjAsJf8xf97397Oz9Qsb/
   3YwmO2Dch7UPy2BuzTDMkHrs64nFUkPpO0/JPqEDv+hRQGWUPnrkhX4KB
   yQvO+TPwhN5om3hcgSuGDvx1pIM365s6vGgJkDyZRkDvoSGsjFM5olSUo
   LIrNmmHTt24X/luLsiLRFaKET0P02PDFNJW39SnI580yGDoE4/pu2C4+s
   FgIgjCbmNlYR/5029XKULeTv+bDU4ZIPQlVIxThbQC+mFBoX5kjQmAnra
   Q==;
X-CSE-ConnectionGUID: J91NeMR9RWCoNXqmHUlRMg==
X-CSE-MsgGUID: xrplV79FQXuxLAf6EdxHlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6264834"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6264834"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:18:25 -0800
X-CSE-ConnectionGUID: oCvkhVHNSY+YRKop0mQw1Q==
X-CSE-MsgGUID: Su7FGwzCSoq5BVSL+1XLNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16821822"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:18:22 -0800
Date: Mon, 14 Dec 2026 13:18:20 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Freimut Diener <f.diener@pengutronix.de>
Cc: Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250_dw: Skip DMA setup when no DMA resources
 are described
Message-ID: <ax_QfJm-gOeSOhCJ@ashevche-desk.local>
References: <20261214-8250_dw-skip-undescribed-dma-v1-1-6557b6dd6617@pengutronix.de>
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
In-Reply-To: <20261214-8250_dw-skip-undescribed-dma-v1-1-6557b6dd6617@pengutronix.de>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 11:05:07AM +0100, Freimut Diener wrote:
> Only prepare DMA for DT-described UARTs if the dmas property is
> present to avoid unnecessary DMA requests and warnings during
> port startup. Preserve the existing behaviour for non-DT platforms.
> 
> Currently, the driver prepares DMA for every UART with a non-zero
> FIFO size, regardless of whether DMA resources are described in
> the device tree. Opening a UART without DMA properties results
> in the following warning on the ROCK 5T:
> 
>   dw-apb-uart feb40000.serial: failed to request DMA

So, it's harmless one, but okay, I can agree that it might be annoying.

> The change also allows DMA setup for kernel console ports to be
> skipped by omitting/deleting the DMA properties from their device
> tree nodes, avoiding the following warning:
> 
>   dw-apb-uart feb50000.serial: forbid DMA for kernel console

No, this should stay as it deliberate action that user needs to be informed of.

...

> -	/* If we have a valid fifosize, try hooking up DMA */
> -	if (p->fifosize) {
> +	/* Skip DMA setup for DT devices without DMA resources */
> +	if (p->fifosize && (!dev->of_node || device_property_present(dev, "dmas"))) {

This looks like a hack. Can we avoid using specific firmware node type and
property?

>  		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
>  		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
>  		up->dma = &data->data.dma;

-- 
With Best Regards,
Andy Shevchenko


