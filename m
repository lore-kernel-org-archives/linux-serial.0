Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035385;
	b=1Urc/rlPz45d616soPFXuy3f+GoZp9lShatTLWRRb6H2CkO+MF+/NIuw3qvWkReoevW3
	 t/MszuGDzBBnCqUes94FJg5aN21uD4ebg6y9crXhycxlK51KBq1snmaT+0ir7xGPL6Pvj
	 R6LwIvwxW3xLTg5g8oSe5GEWpK/Wx5l2I9kSgyEKKf0gP+sj4+2qgxO0Ekm6GPxd77ZME
	 NdrGi9zzwurVsHvFj70jpNuaFXlbQNtvYcOWBoM0873MKRFlAPtnJ8xcR21U16Wgk4ikd
	 bhfoWxtDMILWgUCKE/NGdNYXkswJex3e8UFtoNSBPRRUQ0wWvkO+WOxEJWMU2uP1xTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035385;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=FgYzzsd9sGtgSe2vyMwQqoH9IobPBOiZ3+2+AQ5UmjM=;
	b=l2cv3Xz2IHCuFS3xRNSjNTFjUufA/GH4wB+hAqjoDJ9cg86Tb7SccYvl95u9ilEqSwrv
	 SUG/JVAPDVKGmrrG4vhUQsOZvARG7COqsKPtbOoq3TI0T2zswYf+80HuKVVaGjE6gl8xE
	 OHSKgYdY1uI8WetAD37ENsfxQqYSInG/TaoBpCDTkj+dfuL2njJqgLDLHcl1CFgawfkrf
	 O43dgsNAKJgSEKPZK4hka1hGhfKnA8R1VIgpgVlkBNfjZcMDxxGFoJ/e2MT9gFKXcaLvR
	 sgt0oYsZriWLpQBmNyoX9zvH5P4xTBNFEi9+cJGQERLnKzw8qjJU2gQKk2FbOwXkq6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wn1htZ64;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B4A606A31A;
	Wed, 23 Dec 2026 14:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wn1htZ64
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798035385; x=1829571385;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=FgYzzsd9sGtgSe2vyMwQqoH9IobPBOiZ3+2+AQ5UmjM=;
  b=Wn1htZ642s8M88xZ4KPyWtAh7ssbPwUfOw0MYbfuMmugCQ8y7g4d2t69
   wWZ01MCC2ORuyJjWpVkJyuNVfZE/IP1sgKfhWUeEPXJxhJdhXc62nadgD
   wXyu9uiIwPH2djdOKA3mglkk26rxejWVQf2wXwTeSy7MGt/XDCTKrQRS2
   63S/aG6H862aUNNIV9HWu/ecrTID08DLIY827KLoXxT3tUCueYnEhrgpg
   /ljVGvmORkMWGtcX5IldcvjlwbIyj68qW67EcJGJ7MQ+lqlgTrYXOFlxE
   Z8oYpB5n5KwXUE2eo3ahbhADQphKPxEJ1R4otnqX20qNrXiAd6hBiynJR
   g==;
X-CSE-ConnectionGUID: riBwT+QnTvqunriDCbEsIQ==
X-CSE-MsgGUID: V874Ky2xTS+delFhAXLqBw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7290361"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7290361"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:16:24 -0800
X-CSE-ConnectionGUID: DzxllRmoSJuzkC9xyLgKmQ==
X-CSE-MsgGUID: E9ekJKy7TKGnpA1FlmHzgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19188408"
Received: from zzombora-mobl1 (HELO localhost) ([10.245.244.189])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:16:21 -0800
Date: Wed, 23 Dec 2026 16:16:18 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Keeping <jkeeping@inmusicbrands.com>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Tony Lindgren <tony@atomide.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: [PATCH v19 02/26] serial: 8250: keep RS-485 direction through TX
 DMA completion
Message-ID: <ayvXsiqBVerHj2yx@ashevche-desk.local>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-2-40097e38d7bc@gmail.com>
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
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-2-40097e38d7bc@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 22, 2026 at 08:31:44PM -0700, James Hilliard wrote:
> A flow stop can switch an RS-485 port to receive while TX DMA is still
> refilling the UART. Conversely, DMA completion with an empty software
> FIFO can leave the port in transmit mode if no interrupt finishes the
> turnaround.
> 
> Wait for TX DMA to finish before checking the transmitter and arming
> the post-send delay, and do not extend an active stop timer on
> repeated stops. Route restarts through start_tx() so new data respects
> direction and pre-send delay, and arrange a final THRE interrupt when
> nothing remains to send.
> 
> On DesignWare, save and restore the live modem control register
> (idle_mcr) across loopback isolation so an active RS-485 RTS level is
> preserved. On OMAP, request that final interrupt for software RS-485
> even without runtime PM, apply deferred register updates without
> dropping RTS back to idle, let THRE send a pending x_char ahead of DMA
> and drain the IRQ with disable_irq() while clearing delayed_restore on
> shutdown.
> 
> Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")

> Cc: John Keeping <jkeeping@inmusicbrands.com>
> Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
> Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
> Cc: Tony Lindgren <tony@atomide.com>
> Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

No, please move these Cc to be after '---' line below. This will reduce a noise
in the Git history while keeping the rest working as expected (the message will
be sent to those people).

Same for the rest of the patches.

> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

-- 
With Best Regards,
Andy Shevchenko


