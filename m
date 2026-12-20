Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797766096;
	b=KKwr2SEueNbBnMuM7u4uQO1azO4ZWKPP3EpH1nU/2nh8X5Pb7RrUE1vv//+UW24ziWHl
	 hpvaB+mZXAg9JfeXgVljBw6EM7uHZ82WLch8nOOzprVK1TUR+wTqrbcixP4oslSMPnaTz
	 VnETXo9yFfgj222XNniR83lueLOlejutAAuNDedk/7yb0WFudwLDAPLRfJJQDai3Xg3RD
	 Cd2GrulGIaMFaSi6No9aBRnmmgARBuhTn247eXkxmZvZp11Pdeg4FbziMVowOC2mzyErf
	 im50jgJR+kqNAzrO6TnWsrGaaQZkrBFIq5dh971uNSTOrGD8o5Q3LfBUl+OCAG4o+ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766096;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=vGgnXA4LqmmwhYdd5fz5iTu40U6LDs6RTqmsFKbSzB4=;
	b=urQGkbucr3DvEqbo3BprNtIUgtw1+8XOWTnh8Gb369Cx80ShnSKV6f+gCD7+1exwvY1F
	 TGgAcXFPXAhif6lGR/rrJnGGBfLBySioU/kIjpAjCLy1GZotnp9XmQ78FKGj5iUCHLbxE
	 CgBZKkeAbW2jKrwJbNWOsxxU2LGvIJQXTqJffNA1Yy2qkMIxYkiIoTbjPGRo4uIxrDQn9
	 FW4zQeZ4FiFomxvgTUpV50fll8nUPYy8dGEus75z7Bfb16grRTuvFdzm8UbU9cYUkga+/
	 alEzUgUQLtzZzvOWMWasFw8rLZYty2LqCeLkl2Xa+lMs0A9uvjGAJlZIjMVEqlyjflg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SRVP7oZ9;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33879606A31A;
	Sun, 20 Dec 2026 11:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33879606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SRVP7oZ9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797766096; x=1829302096;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=vGgnXA4LqmmwhYdd5fz5iTu40U6LDs6RTqmsFKbSzB4=;
  b=SRVP7oZ9wvh3E7D1Hyu9Kx94NC2nJOJXfcBiQEAzl/Hcrat0w6RtBP5Y
   gwecJHLoeuc9wY/dZ0OvewHKbEjQb9dL1vi+4kfSFBDpSlQlHpxDF8fsj
   pRVNgL0+SPG4fLqtRBmac6nCFIqDsTUrPWN5KCkGk6DSD7EXIMlrdkuz9
   TQo0i8dTJTbigvRMhYLqM+2ZAM0Ssx/s1ckLbW+fGEXOK+S/iS2irxihZ
   DUNwJYiEhML36KeE40hGqUDh6fP7VacxqNLSaaF1ITdc1dfWxHmgB8l7C
   McRmw78t5qq1E56kbCksZ3BJYKW9ulVxSSRyZeMtqrKgBKX2qcNtvzcM/
   Q==;
X-CSE-ConnectionGUID: nPQ6pdmlT5WPuE6+T5YUwg==
X-CSE-MsgGUID: QRcu2sbXSiijEorwm9jSRg==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6791846"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6791846"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:28:15 -0800
X-CSE-ConnectionGUID: 8cTROva2TVeHWOEzbM5/MA==
X-CSE-MsgGUID: 5ul84ubxRwGhf3cSskxfTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18351782"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:28:13 -0800
Date: Sun, 20 Dec 2026 13:28:11 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Imre =?iso-8859-1?Q?V=E1radi?= <varadi@v-m.hu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Yegor Yefremov <yegorslists@googlemail.com>,
	Stefan Roese <sr@denx.de>, Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: Re: [RFC PATCH v4 1/3] serial: 8250_dw: set UPSTAT_AUTOCTS only when
 auto flow control is on
Message-ID: <aye7y_XyQuKwuQGe@ashevche-desk.local>
References: <20261219225522.14866-1-varadi@v-m.hu>
 <20261219225522.14866-2-varadi@v-m.hu>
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
In-Reply-To: <20261219225522.14866-2-varadi@v-m.hu>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 11:55:20PM +0100, Imre Váradi wrote:
> dw8250_do_set_termios() sets UPSTAT_AUTOCTS whenever CRTSCTS is
> requested, before serial8250_do_set_termios() decides whether
> UART_MCR_AFE is set. UPSTAT_AUTOCTS tells the serial core that the
> hardware handles CTS: uart_softcts_mode() then returns false and CTS
> changes are not acted on in software. Commit 0a6c301a2db2 ("serial:
> 8250: Auto CTS control by HW if AFE enabled") added the flag because
> the DesignWare UART raises no modem status interrupt on CTS changes
> while auto flow control is enabled, so the software path cannot work
> in that mode. The flag is only right when UART_MCR_AFE is actually set.
> 
> serial8250_set_afe() leaves UART_MCR_AFE clear when the port lacks
> UART_CAP_AFE. On a DesignWare port that is the case when the CPR
> register does not report AFCE_MODE, or when there is neither a CPR
> register nor a cpr_value and the port is a plain 16550A. With CRTSCTS
> such a port has CTS flow control neither in hardware nor in software.
> 
> Set UPSTAT_AUTOCTS after serial8250_do_set_termios(), and only when it
> left UART_MCR_AFE set, as brcmstb_set_termios() already does. Update
> the flag under the port lock, which struct uart_port requires for
> changes to ->status. byt_set_termios() in 8250_lpss calls
> dw8250_do_set_termios() and is covered as well.
> 
> The next patch makes serial8250_set_afe() leave UART_MCR_AFE clear when
> RTS or CTS is a GPIO. Without this change, a DesignWare port with GPIO
> modem lines would then lose CTS flow control entirely. The Sashiko AI
> review of v3 of this series reported that [1].
> 
> This follows from reading the code. I have no DesignWare board with a
> flow-controlled port, so it was build-tested only.
> 
> [1] https://sashiko.dev/#/patchset/20261219192433.98708-1-varadi@v-m.hu?part=1
> 
> The change was analysed and prepared with the help of an AI coding
> assistant (Claude, Anthropic); the submitter reviewed the result.

There is the same issues with this commit message as per my other relies.
It should be squeezed to the point, written by a human, and cleaned from
the stuff that usually goes to the cover letter (such as AI assistance
related paragraphs).

-- 
With Best Regards,
Andy Shevchenko


