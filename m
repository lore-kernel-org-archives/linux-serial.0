Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.120.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830539;
	b=rVpYeH/WM7I5EeQxZk9JtFUYsSLlTy+yITUii5RktyRlmtjEZnP9uwpqHo0o0F9/srrT
	 NLeCwy1/4Skeond+2PLME/EurB1fZYWCtaDi1FVNTgeuJsU8YBGVq7dVlKfGQjhg1c2vu
	 Fqs5KpQP57l8NolKXFLP0jJ0/DtJAxF5SScTWCi5L2SiXAbslJgMnZ7tyzQeyn1OsMG5N
	 wfpm/UEPKJnFqFVJ+/HtRH/hd9gMWIIWTca4jOSMXFFIgGZwNL1s4oERanxaDhah+FLYh
	 Y2KE9K3x/Fp1BSWxWPeF7BIiWHuDytXQEzXg93lo011k2t2vRFJf986OsB7BQRnC/YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830539;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-Id:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spam_score:X-Spam_bar;
	bh=iYE5DqWD4VcRAaBEbM6TvDC5z5juteUpTose1biIuE0=;
	b=s6uqU8Vy1hm3LbHQffKhATQ2krUR/5Ops8RZwU1lBLX0UroMH0WYje/1Vw4XXcyKqlWR
	 4PuHz2fg5QWuyn/aYISUQDR1u/BhKXMUpOq5KJ+wcZzDqXIApS98FpIFycBlvZWxS/UjM
	 fNtpR0frqwSA3xokI6Hroxs3qW3oQCKwUNh8I10mWm1pXo9p3j95YvKwK6N8MIOOwgYgE
	 FjvYdS8SL9OtDqtoPxz1M/uYN/BW3560FG1QMTu9mOgALVS0xnj/i5VNNEwTyfCFzCixY
	 yE1KSqAKQuqkX5Uh48Ds6uQ2OFCetNPDNtKjiNJVFphb1LxQb8WsELLE8lOiS+lmbWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hugovil.com;
	spf=pass smtp.mailfrom=hugovil.com;
	dkim=pass header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=qVTaJkDs;
	arc=none smtp.remote-ip=162.243.120.170
Received: from mail.hugovil.com (mail.hugovil.com [162.243.120.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629F9606A338;
	Wed,  9 Dec 2026 15:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 629F9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hugovil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hugovil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=qVTaJkDs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hugovil.com
	; s=default; h=Content-Transfer-Encoding:Mime-Version:Message-Id:Subject:Cc:
	To:From:Date:subject:date:message-id:reply-to;
	bh=iYE5DqWD4VcRAaBEbM6TvDC5z5juteUpTose1biIuE0=; b=qVTaJkDsXieZ5kfdjI1EoiEr/P
	zHc2gM3sFwHayiEPNJI/o7MRidpNL4qUnTv+64HZ2bqa43HYlE8XByh2uM4Pnh320Hqf/mRuwSDJv
	6b4NPB+piK/F/ivzLXJyUZDsRx9nnD/IPmIuhc/YkkmaY3PPCTNohKb+fVnfgBfynZIs=;
Received: from modemcable168.174-80-70.mc.videotron.ca ([70.80.174.168] helo=chambers)
	by mail.hugovil.com with esmtpa (Exim 4.98.2)
	(envelope-from <hugo@hugovil.com>)
	id 1xbJhh-000000008In-3zJQ;
	Wed, 09 Dec 2026 10:35:38 -0500
Date: Wed, 9 Dec 2026 10:35:41 -0500
From: Hugo Villeneuve <hugo@hugovil.com>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org, linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: max310x: simplify clock management with
 devm_clk_get_optional_enabled()
Message-Id: <20261209103541.07b80b35f971a2a4748abb3c@hugovil.com>
In-Reply-To: <sashiko-outbox-246237@kernel.org>
References: <20261202162824.34779-1-hugo@hugovil.com>
	<sashiko-outbox-246237@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam_score: -2.0
X-Spam_bar: --

On Wed, 02 Dec 2026 16:40:39 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found no new issues
> in this patch, but noticed 1 related pre-existing issue it does not
> introduce:
> - [Critical] serial: max310x: use-after-free in max310x_remove() [1]
> --
> 
> commit b2a072021bb98e40adfb8c4e05317de478392670
> Author: Hugo Villeneuve <hugo@hugovil.com>
> 
> serial: max310x: simplify clock management with devm_clk_get_optional_enabled()
> 
> This commit replaces devm_clk_get_optional() and manual clock enable and
> disable calls with devm_clk_get_optional_enabled().
> 
> > diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
> > index de8a1f05cf30e..8a71127c29210 100644
> > --- a/drivers/tty/serial/max310x.c
> > +++ b/drivers/tty/serial/max310x.c
> 
> [ ... ]
> 
> > @@ -2105,8 +2094,6 @@ static void max310x_remove(struct device *dev)
> >  
> >  		max310x_power(&s->p[i].port, 0);
> >  	}
> > -
> > -	clk_disable_unprepare(s->clk);
> >  }
> 
> [Severity: Critical]
> This problem wasn't introduced by this patch, but can max310x_remove()
> cause a use-after-free on struct max310x_port [1] by cancelling the
> port work items before calling uart_remove_one_port()?
> 
> drivers/tty/serial/max310x.c:max310x_remove() {
> 	for (i = 0; i < s->devtype->nr; i++) {
> 		hrtimer_cancel(&s->p[i].tx_delay_tmr);
> 		cancel_work_sync(&s->p[i].rts_work);
> 		cancel_work_sync(&s->p[i].tx_work);
> 		cancel_work_sync(&s->p[i].md_work);
> 		cancel_work_sync(&s->p[i].rs_work);
> 
> 		if (test_and_clear_bit(s->p[i].port.line, max310x_lines))
> 			uart_remove_one_port(&max310x_uart, &s->p[i].port);
>     ...
> }
> 
> Because the UART port is still registered and the devm-managed IRQ is
> still active when cancel_work_sync() runs, concurrent tty operations or
> interrupts can requeue the work items before uart_remove_one_port()
> completes:
> 
> CPU0                              CPU1
> max310x_remove()
>   cancel_work_sync(&s->p[i].tx_work)
>                                   max310x_start_tx()
>                                     schedule_work(&one->tx_work)
>   uart_remove_one_port()
> devres_release_all()
>   kfree(s)
>                                   max310x_tx_proc()  <-- use-after-free
> 
> [1] https://sashiko.dev/#/bug/linux-5f8166f2-80f6-4ce1-9c42-cff293ba7fbc

This pre-existing problem has been fixed by Tapio Reijonen and has
been submitted here:

https://lore.kernel.org/all/20261120-max310x-teardown-fixes-v1-1-eb52c8b612df@vaisala.com/

Hugo.
