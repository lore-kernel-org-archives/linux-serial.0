Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267595;
	b=uhaIY3ATeZg+UqkqyS6+6rB4heI22UIz2abJ8vYZKswn/9gzIrkoaB+bqwI2POyElYhK
	 0wxyfXYntmmnphk5SGrJpGg6mtxCWZgXscQpVBg6YMa0Kgv5nuOppYZ5z3u4C5MkdAPtE
	 Wf5B1cMW0yO2hbnZ4jUm8+ueiW2EAZfmxprDhFuAnajNrfGdWoXLv6XhMHp9yuGxuA/JA
	 TbJvXRQRtvk56GidnfJjmgyUiiYI2HfQVS2hTWfcR6wLRNLw24ydwiICSmxNqIgqzR0ZD
	 v3h6SgGePtEDFC4O+QFolFRObxvqP0nRB2dbNzwXWpX2P50JZ7hIh/ZwU9p9vQSVYEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267595;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E3bphvprgJCuoXxQ/pwYHBURn/vtrAUED8arUjeSYbA=;
	b=xzCDlhsr+FS9bd8JvehDpevLXbsinpxHlzIMy3VlJL3kIChPz1zDoP41PDUghzu4RU4+
	 nHwTKa35Dq4ejxgaQHObvkGgn+VgHXy7HZZVD9UV7azFSLlTKJZLTKHUZ2EQZSjimJ2Zb
	 kzuZ4jtWjAnfyEkp+If6t1TZvMdo41eWqSiT2KgyTt2ZW9BSvr2/8g5x1Gj6wxRw6rJMV
	 4pUmoiOn6h1dlnMJhJG9eCnn9xhfnUhLslO187rx3+Mbp3W0wmQWkvi5juVyrtxbyX+c5
	 0fBejZdVOrTmzAhQGLUAWu67kleDTmorzwlIJJpd33sKdyqfhyd9mzym6h66FM1G/IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="gr/VogeA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D16606A336;
	Mon, 14 Dec 2026 16:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gr/VogeA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E9271F01565;
	Mon, 14 Dec 2026 16:59:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797267595;
	bh=E3bphvprgJCuoXxQ/pwYHBURn/vtrAUED8arUjeSYbA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gr/VogeAuGzcMeva1rORtiTcIyKMBEbSs4yaHUUP6MKdx3hF/OK5I6glRqlTdry/j
	 gQdu1LlId5bjUd7ZghK6nnPz4HWAd8giO68GaylkOHGR9rFw3BRjIyX490WN15wKle
	 Zz/GRIAc4UPvpq0+SSO6jtcPCF2OKOxrAu3bmWac=
Date: Mon, 14 Dec 2026 17:51:48 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Elkin Cruz <elkin@google.com>
Cc: Jiri Slaby <jirislaby@kernel.org>, linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	llvm@lists.linux.dev, irogers@google.com, stable@vger.kernel.org
Subject: Re: [PATCH] tty: hvc: avoid publishing ERR_PTR or waking NULL
 hvc_task
Message-ID: <2026121427-angelic-release-e0f8@gregkh>
References: <20261208234731.1916602-1-elkin@google.com>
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
In-Reply-To: <20261208234731.1916602-1-elkin@google.com>

On Tue, Dec 08, 2026 at 11:47:31PM +0000, Elkin Cruz wrote:
> hvc_alloc() uses atomic_inc_not_zero(&hvc_needs_init) so only the first
> caller invokes hvc_init(), without serializing concurrent or subsequent
> callers. This exposes two crashes in hvc_kick():
> 
> 1. hvc_init() assigns the return value of kthread_run() directly to the
>    global hvc_task before checking IS_ERR(), leaving an ERR_PTR() in
>    hvc_task on failure (or briefly publishing a task that is then
>    stopped if tty_register_driver() fails). A concurrent hvc_alloc()
>    (or a later caller after hvc_init() fails, or an interrupt calling
>    hvc_kick() from virtio_console) then passes an ERR_PTR() or NULL
>    hvc_task to wake_up_process().
> 2. While the first hvc_alloc() is still inside hvc_init(), a concurrent
>    hvc_alloc() skips hvc_init(), registers its console, and can reach
>    hvc_kick() while hvc_task is still NULL.
> 
> Create the kthread unstarted via kthread_create() into a local variable
> in hvc_init(), publish it with smp_store_release(&hvc_task, task) only
> after tty_register_driver() succeeds, and then wake it with
> wake_up_process(task) so khvcd cannot miss a concurrent hvc_kick()
> wakeup while hvc_task is still NULL (if tty_register_driver() fails,
> kthread_stop() cleanly terminates the unstarted kthread). In hvc_kick(),
> order WRITE_ONCE(hvc_kicked, 1) with smp_mb() before loading hvc_task
> via smp_load_acquire() and checking for NULL so Store-Load reordering
> cannot stall a wakeup.
> 
> Fixes: 3e6c6f630a52 ("Delay creation of khcvd thread")
> Fixes: f76a1cbed18c ("hvc: ensure hvc_init is only ever called once in hvc_console.c")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).

With the changes here, you have to find, and then test, this on real
hardware before we can take it.

thanks,

greg k-h
