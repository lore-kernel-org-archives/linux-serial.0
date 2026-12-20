Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765976;
	b=03XUYernWgBx2dOS2Oayvr3VCUVXhT2ly9zbn6K1qmJXs5GcSqCumKWynRldnmryeJnV
	 9LDolsnH9z3tsf7TNdbgB2tTT1U+L96fdgDA8/wz741uFQeXjId56puLMbd7q944e3ZgY
	 Aq6JA0/+AaxoyvqyUFwuADkN/SXeW6yjIqXf1zjqqkO28+6rtqiuAmQzjA6juRTwPYo+4
	 tBV+s6WsFL+BEIrhh0GfnshevqixGFOURL1a70xHGSHfmSuAGDDwIZS0cTAZGwACWki7w
	 gvxSHMhRadxzgCjLpkSQ4/vnQGAJOZbSXZDf+VRwfklbIGJ7sMDm3HrBaCf6pIlASBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765976;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=3CgLa5mMxBxsRomyJ5Kd3cknvWpAAdXJCbaX0uXs52M=;
	b=j9FXT9gawxGvVDM49S6bN0YpujAFGJx8hay/sSDpBlWsMTaVoFhSYlf8gp730vDky2q6
	 qAJF1w+8+428gce6A4+B8I8IkWFZq4KGDnsWlKakNcwNbAuPzC+sVAUprZ0r+7OtzOSzg
	 puuNcJGigLNx2b/ymcMR/aC+AzmNdNZcw2AmHwpx6k/FRZo8s+7EFTUerzAGa/ZhQmal4
	 EvcCGzOEFPWGeGUclKJLnc90uNtOAJvltWQJC9wV8vt9iqDxF52FQZqHzJgq3t0dVY83K
	 TgMq+LPO3RspmLt4N3K8h3pExopvYcbJDOFL5c8ECLRq7QLCh+eQc0kd6+DeKFQvtKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LyBSg603;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D5A606A31A;
	Sun, 20 Dec 2026 11:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LyBSg603
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797765976; x=1829301976;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=3CgLa5mMxBxsRomyJ5Kd3cknvWpAAdXJCbaX0uXs52M=;
  b=LyBSg603C80XTmbbuoCUNVJIOCNK69deL5CtuFUItgofax5DA1aO/xih
   wmVrpj7hHMdTWnSFyIA4c1vj7ByAQW77wjT6ycZkxTGaGkl4lHAdlmYpW
   SHROKc4lXO8+iEEHr0vkg8u0iu5aHiZK/aV+megXCmfXDFluShu8VuRZw
   uzBwI5a04ZPP6r+C+myykuAaR+XMnA+Z6XkcBBf6ATVUUpmui43oV0DuT
   sM+BfBNc4l5wuxf1qonYhgmqeW8UUnCMNIbLHToqybQZPcKP4AUUMwC3F
   s+o4h2cSkZYbsciw7CuoGsWf4WIkKX2fdGzs67pfKbOmq+Qs91nWd0u7P
   A==;
X-CSE-ConnectionGUID: ceRs97AGRIGJVbTwNJf2gg==
X-CSE-MsgGUID: cI9WvHZlT8aL0EkWVqUPfA==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6913941"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6913941"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:26:15 -0800
X-CSE-ConnectionGUID: VYTUG+gxTpyKsj7s8Y5K+Q==
X-CSE-MsgGUID: Fw6NYHEwQhORDxk8Xi7oYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18357745"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:26:13 -0800
Date: Sun, 20 Dec 2026 13:26:10 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Imre =?iso-8859-1?Q?V=E1radi?= <varadi@v-m.hu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Yegor Yefremov <yegorslists@googlemail.com>,
	Stefan Roese <sr@denx.de>, Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: Re: [RFC PATCH v4 3/3] serial: 8250: enable auto flow control for
 XScale UARTs
Message-ID: <aye7UvXI3ttdehsJ@ashevche-desk.local>
References: <20261219225522.14866-1-varadi@v-m.hu>
 <20261219225522.14866-4-varadi@v-m.hu>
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
In-Reply-To: <20261219225522.14866-4-varadi@v-m.hu>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 11:55:22PM +0100, Imre Váradi wrote:
> The XScale-type UART (PXA, MMP, SpacemiT K1, all registered as
> PORT_XSCALE) supports hardware RTS/CTS flow control through MCR[5]
> (UART_MCR_AFE). The legacy PXA serial driver sets UART_MCR_AFE whenever
> CRTSCTS is requested (serial_pxa_set_termios() in
> drivers/tty/serial/pxa.c), but uart_config[PORT_XSCALE] in the 8250 core
> lacks UART_CAP_AFE, so serial8250_set_afe() never sets it. With CRTSCTS
> the hardware then never deasserts RTS when the 32-byte RX FIFO fills
> up, the port relies on software throttling only, and interrupt latency
> longer than the time needed to fill the remaining FIFO space (16 bytes
> above the RX trigger level, ~1.4 ms at 115200 baud) results in RX
> overruns.

Please, do not use AI to write a commit message for you.
Do it yourself (yes, it's fine to use AI for translation and/or refining
it).

-- 
With Best Regards,
Andy Shevchenko


