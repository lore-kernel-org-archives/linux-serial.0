Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169032;
	b=yFe0ntp35Tj3sVbC69srfFwfNgCDlmvqu8eMVp0/0zcJISce5QIHIJHx9Z2tN3TFe66K
	 XcY3Ze0I0ws5zDu3q16aubxAj5GSdLuTR1/PkOjjpMvfgzUwLQ18ZD9mQDHPNH1Yc/qfa
	 tJhBhZhTDxAy1tl0titNajFklqBPIgOHqwF2R5VCkmdc01dcrl6lWSww1WGuNOXCNfnFS
	 ohtuTe/nyYYp+Kp6r/ol2qvhLUkkdS6xwZhqonu/OwmfG/0TinLTD9SqfGQv9sKc5uAHT
	 DlRCxy8n0s7zQyoXR835ZETXWfl7PETMW0Nc9TR0Y61C70VdVa1qlbskG5dtLcoKvFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169032;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=d9jy+g5chAn9pbH2/mAhqdYgpCSCucBHAHY5LlKJNcM=;
	b=iTpgUTWDfqLcm0fYkKn8kUaVHW2ezIIDRacSk69xnYwI/lQkBZJxAV/mCI+idPLVJeUf
	 xlKUvOf3BasWSTcw4E2o868KNTe7jFFj1VDvGNnKiY+ymDP3rYfg0Saq3gNBKkJ4eg7zK
	 iSKCFBOoszw5Iciq0BXPeeCKaWG5b5CR84DrHBxBEOjAbyV7GKd+67Y4JC2L/Y6XARGSd
	 DEu2adU5qoAwukZcAtlzdljfKvdP6tuOZFHKTTGAdKvs18NhRJ6CGjKc2cpk0NGzzXMcz
	 k0iHo1m6N4Y98X5hMiyfWv+YPsxkwgo2w7I/PwatgjmMVuDT8MIjwGI7EoCvFurzHIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="asr8+0a/";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88B9606A31D;
	Sun, 13 Dec 2026 13:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=asr8+0a/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797169032; x=1828705032;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=d9jy+g5chAn9pbH2/mAhqdYgpCSCucBHAHY5LlKJNcM=;
  b=asr8+0a/nkJYYIgIpkgAAeTuN/VPIY4e2QQTi028HEfm7jaljoOmvsmm
   nwTIdK2WPXeTBHJsvi8S4VBBbbld0uviBNQS0QFpvKgf3zD5VPZwuofjH
   z8OFxWiU5jUZKpFyqVGaHcFVhRLVU3ayMwreaTTet0/PRG6wHL4bqNfpm
   dKKMdR7hhQe5dJPHAug6tjBwWy66eVviOKkrmEAX6xtWSmSAGeMY+6czN
   0NaRJTaJI06OJ1dvv0DV99kb3tiqGI3IgmECbWdYE8FpXh4n0xUx9nhX/
   HArG7I3yosrSW+2QP89OAFyMoPqiEfzPIc0FqEalx8wp36WtVJf7Cr4Ew
   Q==;
X-CSE-ConnectionGUID: KEtcgapRTke3RXk4vuxJAQ==
X-CSE-MsgGUID: As7gViOZTiKE578StkN+wQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6213509"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6213509"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:37:12 -0800
X-CSE-ConnectionGUID: 2pJ2K24RTqq3JGHCCcujig==
X-CSE-MsgGUID: kIhfbVv0Tue361rSjBtHLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16388025"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:37:07 -0800
Date: Sun, 13 Dec 2026 15:37:05 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Tony Lindgren <tony@atomide.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Petr Mladek <pmladek@suse.com>,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH] serial: 8250: Pin runtime PM across RS485 stop delay
Message-ID: <ax6fgXBDJDCaWQ19@ashevche-desk.local>
References: <20261213022423.117892-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261213022423.117892-1-shanshanzhang711@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 10:24:23AM +0800, ShanShanZhang wrote:

You sent a few more patches nearby to this area. Are there dependencies?
Are they substitute each other? Don't do this mess, if you want independent
patches to be sent, do it in a few steps and not like a rain to the mailing
list.

> The RS485 stop-delay hrtimer is not marked HRTIMER_MODE_HARD.  On a
> !PREEMPT_RT kernel it therefore runs in hard interrupt context.  Its
> callback takes the 8250 runtime PM guard, which calls
> pm_runtime_get_sync(); if the device is not active, the runtime PM core
> can wait and the callback can sleep in atomic context.
> 
> Commit 8700a7ea5519 ("serial: 8250_omap: Drop pm_runtime_irq_safe()")
> removed the irq_safe runtime PM flag which had previously made the
> callback's synchronous get safe.  The generic RS485 stop-timer path was
> not updated at that time.
> 
> This is reachable on UART_CAP_RPM hardware, currently OMAP, when the
> hardware falls back to software RS485 and a nonzero RTS-after-send
> delay is configured.  After the last FIFO byte is written, the stop
> timer may be armed and the TX runtime PM reference can be dropped
> before the timer callback accesses the hardware to deassert RTS.
> 
> Keep an atomic noresume runtime PM reference for the armed stop-delay
> window.  At that point the device is already active by the normal TX
> or stop_tx reference, so no synchronous resume is needed.  Track the
> reference with a new rpm_held bit and release it from the stop timer or
> from the em485 destroy path if the timer is cancelled first.  Use an
> asynchronous autosuspend put, which is atomic-safe.  This preserves the
> existing RTS timing and avoids sleeping in hard IRQ.

Write the commit message yourself, do not use AI for that.

-- 
With Best Regards,
Andy Shevchenko


