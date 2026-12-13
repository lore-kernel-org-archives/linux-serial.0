Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168864;
	b=jNX308BuHJOgSpM6RCl7hu3tuXl8xbOjbxVaiZw2lAsQl1AKaZ9/fNyhZM2mx/a6XfNx
	 lksf/h8QhFLQk1bFdhvgo2oxPW5a2D39PpsdoCKBI50qhtp2KSXaXakgPPk3o72QZkhIW
	 FZMtGKcfJjTWMjNkKEAp5utJCI7GWUwCG0g/tffnn77vUrjE5+UcJFelaINowA1PvlzV3
	 QgQDeSceWMy5Fmj5emiKRTX/nlI1iULwIflFzXGspLr/P9JlSgNBlfG5E9SqcT2o42u6F
	 mJsGHwFrZpUPs5jnzmt2+tI1dfFvWaGQfCWfbbdpdXMFP9rKV2kSg8NFuPyZ4Jrbp9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168864;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=iv/L3g2RyQhIovuIx9dlzTdexFuCg8ZNqZlG1O81Lpc=;
	b=u26KZDca9eM01TdLPI3CjKS/IVQQbs1wm0TBF63a2DdwY5xDaP5fHssP63ZIG5qzawdd
	 ggOejYfkBrOVFjpYJ/6gk2N8reeLWtOApDWj68CdK3uSfFLfPkcCQ4TjWvYN1DJfZNt/P
	 9xJtyu/VDP668wWzDxEB+RHrnpE8BdLlDBqTEG1jjmjNtUs+2uqH0dxRvOHLkmRrw1gXq
	 MCPoF/X871iOOHoVoPSMWi8YO4e4jKLt7omrGOs9ZECLU6I8RZyYnZuqEUw9kOK826dCG
	 H8R55Bp4smH9srPN4y59l/rZvsnjnW4F9kR5Ie42clurfcN3uy1DZW/oCSeQSJaGiyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j9kWLDaI;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98F2606A327;
	Sun, 13 Dec 2026 13:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B98F2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j9kWLDaI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797168864; x=1828704864;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iv/L3g2RyQhIovuIx9dlzTdexFuCg8ZNqZlG1O81Lpc=;
  b=j9kWLDaIduvRVeJ5BdXUbm61O0LGEMA49G9duuBtN6wJWdbVOfsXA0Ui
   frQFA2fz3eEk5lz7tSu5F9baSL/jwgy508QKyveqLBYvAlavfOGlamjgn
   IY711Ten2zP6vmKWudJGO6ROLKnXA/BOykZfLjJWS2HBj20QUxG4xqvo+
   sZSd9zObazBK9CI5W0NKEtogIa3y3wzDQbbIUgGadFbJbInSIWm8Tqqzo
   KqKiSnKN5J88y5dsOWdAq227OFHa/8ZF2K0RxgRt3NMG/zpYqgBEAfJSW
   WXcLXzEIiJqa34nnP83RVoOHHvSGgQRC2c1lLcQGi0iz+S5IuaN81dwDD
   g==;
X-CSE-ConnectionGUID: U2RPU5KYQX6TT/FV2voUSA==
X-CSE-MsgGUID: mMx4JrTFSXGayckFWy2lCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6197697"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6197697"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:34:23 -0800
X-CSE-ConnectionGUID: b4UoTqL+QtG0ltQkOi4ToQ==
X-CSE-MsgGUID: Xrnhn71RTV6iBuFylyhGug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16453532"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:34:20 -0800
Date: Sun, 13 Dec 2026 15:34:17 +0200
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
Subject: Re: [PATCH v2] serial: 8250: Fix RS485 stop-delay runtime PM and
 cleanup
Message-ID: <ax6e2Q1Tr0hzKrVd@ashevche-desk.local>
References: <20261213022423.117892-1-shanshanzhang711@gmail.com>
 <20261213030458.123667-1-shanshanzhang711@gmail.com>
 <20261213102746.202567-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261213102746.202567-1-shanshanzhang711@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 06:27:46PM +0800, ShanShanZhang wrote:

Do not reply with a new version into the thread with previous version.

> The RS485 stop-delay hrtimer is not marked HRTIMER_MODE_HARD, so on a
> !PREEMPT_RT kernel its callback runs in hardirq.  The callback previously
> used the 8250 runtime PM guard, which calls pm_runtime_get_sync().  Since
> 8250_omap no longer marks runtime PM irq-safe, that synchronous resume can
> sleep in hardirq.
> 
> serial8250_em485_destroy() is called with the UART port lock held from
> rs485_config paths.  It called hrtimer_cancel(), which waits for a running
> callback.  Both em485 callbacks take the same port lock, so waiting under
> the lock can deadlock.
> 
> Keep a noresume runtime PM reference for each armed stop-delay window.  The
> device is already active when the timer is armed, so the noresume get does
> not sleep.  The stop callback now touches hardware only after checking that
> its instance is still attached, and it releases its reference with an
> atomic-safe asynchronous autosuspend put.
> 
> Cancel without waiting in the destroy fast path.  Only when a callback is
> already running, detach the em485 state and defer waiting, cancellation and
> freeing to a work item.  Stale callbacks no longer touch hardware or resume
> the device before checking attachment.  Export a flush helper and use it
> before system suspend and after unregistering a port so delayed cleanup
> cannot race with suspend, port removal, or slot reinitialization.
> 
> This also fixes the runtime PM reference leak when start_tx_rs485()
> successfully cancels a pending stop-delay timer.  If the callback is
> already running, it consumes the reference instead.

Write the commit message yourself (yes, it's fine to use AI as translator, but
not okay to use it to create the whole message without editing and reducing it
to the point).

> Changes in v2:
> - Merge the two v1 fixes because they operate on the same em485 state and
>   cannot be applied independently.
> - Replace the synchronous runtime PM get in the stop callback with a
>   noresume reference taken while arming the timer.
> - Track stop-delay references so cancellation and stale callbacks cannot
>   leak or resume from hardirq.
> - Add a fast destroy path with hrtimer_try_to_cancel(); defer waiting only
>   when a callback is already running.
> - Export and call the cleanup flush before suspend and after unregister.
> - Update the Fixes tags to the commits that introduced the hrtimer and
>   removed OMAP runtime PM irq-safe operation.

This is located in a wrong place.

> Fixes: 6e0a5de2136b ("serial: 8250: Use hrtimers for rs485 delays")
> Fixes: 8700a7ea5519 ("serial: 8250_omap: Drop pm_runtime_irq_safe()")
> Link: https://lore.kernel.org/all/20261213022423.117892-1-shanshanzhang711@gmail.com/
> Link: https://lore.kernel.org/all/20261213030458.123667-1-shanshanzhang711@gmail.com/

We don't want to see unreferred Link tags. What are they for?

> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

...

>  static enum hrtimer_restart serial8250_em485_handle_start_tx(struct hrtimer *t);
>  static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t);
> +static void serial8250_em485_destroy_work(struct work_struct *work);

Are you sure there is no better place for this? At bare minimum don't group the
new call with TX handling one.

>  void serial8250_clear_and_reinit_fifos(struct uart_8250_port *p)

...

> +/*
> + * The noresume references are taken only while the device is already active.
> + * They prevent it from autosuspending before the stop-delay callback has
> + * deasserted RTS.  The asynchronous put is safe in the hardirq callback.
> + */
> +static void serial8250_em485_put_rpm_refs(struct uart_8250_port *p,
> +					  struct uart_8250_em485 *em485)
> +{
> +	unsigned int refs = em485->rpm_refs;
> +
> +	em485->rpm_refs = 0;
> +
> +	while (refs--)
> +		pm_runtime_put_autosuspend(p->port.dev);

Why all this? The reference counting is done inside runtime PM. This looks like
a papering over the issue which happens somewhere else.

> +}

...

> struct uart_8250_em485 {

>  	struct hrtimer		*active_timer;  /* pointer to active timer */
>  	struct uart_8250_port	*port;          /* for hrtimer callbacks */
>  	unsigned int		tx_stopped:1;	/* tx is currently stopped */
> +	unsigned int		rpm_refs;	/* pins active across stop delay */
>  };

When modifying data structures always run `pahole` and act accordingly.

...

Overall the impression is that there is a minimal understanding of what's going
on and how this code is supposed to work. The change itself is cumbersome and
hard to follow. Try to split it to several steps.

-- 
With Best Regards,
Andy Shevchenko


