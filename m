Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798759142;
	b=gL1Z6OMx2DLVNyDetO2NOsAUrNfXRAdMLSPEX3ng5fNEIf1R7kYCsXfVNwIDeZWlUwFH
	 pOQv+hfb3wknnbfb2Yte8rzi7n4PUt/NNcwnxgx/59i7gk7md1NnRGMVjpFq7UdEXZ/wG
	 8FDqJcgeeHdo2EZCjgi3jbjGwuCgmgmgzW8XqBZOyPcRFSxZf0d4YWeLCvbGkyM83y9Dy
	 6Y7vfVzYDhn3wTmOCyTXWmPBkhcicOJGugU9A1lvr75p0wYvwOhMwSHeJMND8J7Xzpr05
	 1WiPDsIXhyR/dmJKz2s6D759Svgi7yBUarmNYzAx5zdEdx1tFtFxKwI2z4E2wq/FGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798759142;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=QPHNMyy/JiimeUt4n453l7irSIEnTW6V6S0yhWNReaU=;
	b=MpZ7ShOsu/tSUpcJBnDORQ1W1v/LbEY7CQcGXJfIPkTfp5YZMhfQAQlwfG5G8vqD1PoK
	 Iemsok6UOgi9bBmEzvaSjhcjFf5VzI9hEr2+eJEjN4XOtwqKbt7Z/b5pJRDFqi4zN7NX4
	 A2ezRnMt5QE0SIxbnSdXjHe6LhUs+jyuoKLLI1tbjUUrkmlQqiNr7upwfR2HIhwlNSkVz
	 iFBVJl4aRRcH82HkwNKIRI1EpUlhw3JHxFNF7aBmUk5fJCKGq1G8S/ssgclJqRlsi3BWI
	 Y6IcLy/lvzaDV0WDxlwrKgmcodP/CQgCWrpTl2qGwL9EVnY8QnWGK4Lth9K1vwU5nSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kz988XcE;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15AC606A31F;
	Thu, 31 Dec 2026 23:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F15AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kz988XcE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798759142; x=1830295142;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QPHNMyy/JiimeUt4n453l7irSIEnTW6V6S0yhWNReaU=;
  b=kz988XcEF9fQx1fG8MvgqRRKXCo5XsZjctubU+mFsNnhPQN0oEi6ZffH
   w6JSVt0Aq6/IOjQdGQf+EH+jtix/egUfjiQay0WmubKbcbxaWBdHCuANe
   UiFljkMKZdY11MdPDChVMPc6SSTQy4B6CSnLAmH1635PGSrfg8s+FEQw7
   zOaWjrZ2sfa+qPQkuNTWcmj1MIx8yIh45tBmj7j4cwL68seG7iHKl1ym/
   CZnKaabVZuRqz6SrILa/+kCCJkxHGIMxVMb1yBYxjP34DSTuJv9NDJK8h
   /vfpaR42qf5wx5dnXLWGi2o0xyXLl6YmKrD3/LzrTBosbca9EjOI2M6Uz
   g==;
X-CSE-ConnectionGUID: tXmyfY8ZQx+MUwE6Jc0zXA==
X-CSE-MsgGUID: JOdIjErCRlCL38b9PkobtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7602166"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7602166"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 15:19:01 -0800
X-CSE-ConnectionGUID: +u8LoTP1TZ+6burKQ70+wg==
X-CSE-MsgGUID: qdXaBGaLQ8adTdVDdyGWZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="22936243"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.150])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 15:18:59 -0800
Date: Fri, 1 Jan 2027 01:18:56 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Sen Wang <sen@ti.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] serial: core: Resume the port before taking the port lock
Message-ID: <azbi4AKayoY9Il-q@ashevche-desk.local>
References: <20261231223927.3577062-1-sen@ti.com>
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
In-Reply-To: <20261231223927.3577062-1-sen@ti.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 31, 2026 at 04:39:23PM -0600, Sen Wang wrote:
> The serial core calls port ops such as get_mctrl() with the port lock held,
> but doesn't make sure that the port is runtime active. A driver can't
> resume the port in these ops, since that can sleep or need the port lock.
> 
> On a BeagleY-AI with Bluetooth on an 8250_omap port, reading
> /proc/tty/driver/serial while that port is suspended hangs the board:
> 
>   BUG: scheduling while atomic: cat/6987/0x00000002
>   Call trace:
>    rpm_resume+0x190/0x668
>    __pm_runtime_resume+0x58/0xa8
>    serial8250_do_get_mctrl+0x48/0x100
>    serial8250_get_mctrl+0x30/0x48
>    uart_proc_show+0x144/0x4f0
> 
> After a bit of digging, this turns out to be a known issue discussed in
> [1], where Tony also suggested the change to be in the serial core instead.
> 
> Furthermore, other similar ops paths have the same problem, replicable in a
> similar setup when:
>   - a serdev driver opens the port
>   - with autosuspend enabled by userspace, and modem control, termios, line
>     discipline and RS485 changes, TIOCMIWAIT, close and system suspend
> 
> They all call get/set_mctrl(), stop_tx/rx() or a similar op with
> the port lock held, and most of those paths don't hang the board, but do
> trigger a BUG as below:
> 
>   BUG: sleeping function called from invalid context at drivers/base/power/runtime.c:1190
> 
> Therefore, resume the port before the lock is taken, and use guard() where
> it holds until the end of the scope. uart_wait_modem_status() uses explicit
> calls, since it sleeps until a modem line change.

Yes, this is the patch to the right direction. I haven't blew off the dust from
my (very) old series in that area to check if this covers all the places.
At least we can start from here.
Acked-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


