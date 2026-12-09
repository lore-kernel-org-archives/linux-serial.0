Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.120.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835798;
	b=4E3zya8Cfa88PdNpEhcqpzXbFEOlgyzauAi71f4ZLeFiXgRU9M437ysM/36kTA9KIh1X
	 CWvEu1YpZkO24NJXZz2lt4wdJh7i5xrL3Udw+7AUQi2jN4a9empv2Sbcs64GPA/OPECCP
	 IUyqioyRwU23+cGqMhJXShQWTDEIDfrKgZWDtcYppGo+OumMsDF1t46baKSep9N1LBvmH
	 x4C6xWqUXinF3A6eq9X5TOsk0HPUSgQiukrIgPx/0kd7Si5/UR3mRhBzgOJ0jptNxfJMT
	 uVXxkVR9vDozbQheZKVl03AvOlJhdF/HkoPXRVsMHYACOpsMN2DzMYO0Onrtnj3rUUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835798;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-Id:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spam_score:X-Spam_bar;
	bh=XJWPeM28EDqTClv0si95RfHU+5Y29UkSGULr1xRTRwU=;
	b=3XbrTdOazmCgSwVyqWw8GXyiO+G+KZVCDUlCZqlqdnkHpd0/CPEScvd5v1RZH+CiGc+i
	 XBpH/ASkPbtWAZBgUoVADFI5N4De7pt9M4dx6Ua5dVhWw3ItDH/P0Xd82MZsKjaU0VZMo
	 gKow0LX2MZcSXMbeJlVgxKlFxncN71Qq8aYktmKOy/vuw8QC+WssMC6LnPXULmEhT55c2
	 I4b72TcCCtG/I7lRrCmWJBlGXZFm+g13UjC1pPo/o5FsVma95hISoCQAxGgqyVFKk6iP2
	 0lySvmxdcoHTwH0bpJLiS111oIhev349WT/dQZ87v8heKfLjaseJBLl/hjo7EMMCmig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hugovil.com;
	spf=pass smtp.mailfrom=hugovil.com;
	dkim=pass header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=ixad5qaP;
	arc=none smtp.remote-ip=162.243.120.170
Received: from mail.hugovil.com (mail.hugovil.com [162.243.120.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427F2606A32D;
	Wed,  9 Dec 2026 17:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 427F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hugovil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hugovil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=ixad5qaP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hugovil.com
	; s=default; h=Content-Transfer-Encoding:Mime-Version:Message-Id:Subject:Cc:
	To:From:Date:subject:date:message-id:reply-to;
	bh=XJWPeM28EDqTClv0si95RfHU+5Y29UkSGULr1xRTRwU=; b=ixad5qaPX+f+dGbuD+XEtjiWCL
	A416+vptSOK/GRdg92koZ9uL4f0eXP0zWMDA/DyuLh7BD/MhhvSYE7vWbNRejwenD7TkRUb+WtHPu
	bsPmqX82qG96zzPDUbGNy03Sa2kks/PYfD2MPMclHkxPcELu7TSPsCBMEgTkwt/2pf8A=;
Received: from modemcable168.174-80-70.mc.videotron.ca ([70.80.174.168] helo=chambers)
	by mail.hugovil.com with esmtpa (Exim 4.98.2)
	(envelope-from <hugo@hugovil.com>)
	id 1xbL4R-000000000MG-3eRN;
	Wed, 09 Dec 2026 12:03:12 -0500
Date: Wed, 9 Dec 2026 12:03:14 -0500
From: Hugo Villeneuve <hugo@hugovil.com>
To: Tapio Reijonen <tapio.reijonen@vaisala.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby
 <jirislaby@kernel.org>, Alexander Shiyan <shc_work@mail.ru>, Andy
 Shevchenko <andy.shevchenko@gmail.com>, linux-serial@vger.kernel.org,
 linux-kernel@vger.kernel.org, Hugo Villeneuve <hvilleneuve@dimonoff.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH 1/3] serial: max310x: fix use-after-free on remove
Message-Id: <20261209120314.0fb7f60439c40f7b768f0d20@hugovil.com>
In-Reply-To: <20261120-max310x-teardown-fixes-v1-1-eb52c8b612df@vaisala.com>
References: <20261120-max310x-teardown-fixes-v1-0-eb52c8b612df@vaisala.com>
	<20261120-max310x-teardown-fixes-v1-1-eb52c8b612df@vaisala.com>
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

Hi Tapio,

On Fri, 20 Nov 2026 07:33:30 +0000
Tapio Reijonen <tapio.reijonen@vaisala.com> wrote:

> max310x_remove() cancels a port's timer and work items first and
> unregisters the port afterwards. Until uart_remove_one_port() has shut
> the port down, an open port keeps queuing its tx_work from the
> interrupt handler and from start_tx(), and the RS485 code re-arms the
> delay timer and rts_work from those, so a work item or the timer can
> still run after the cancels, on a port that is being torn down, and
> fire after the port memory has been freed.
> 
> The unregister itself queues work too: the hangup it triggers clears
> DTR and RTS through set_mctrl(), which schedules md_work, so a cancel
> done before uart_remove_one_port() cannot cover it. Tested with the
> port memory zeroed on free, md_work ran after the unbind on the freed
> port and oopsed in max310x_md_proc().
> 
> The interrupt handler is a source of its own. The IRQ enable bits
> only gate the pin, the status bits stay latched regardless, so on the
> single-port parts, where the handler reads the port status on every
> event of the shared line, a status bit left behind by shutdown() can
> still queue tx_work after the cancels. With the IRQ managed by devres
> it was released only after remove() had returned.
> 
> Similar to commit 36672c8d7d14 ("serial: amba-pl011: cancel RS485
> hrtimers after freeing IRQ"), stop the sources before the cancels:
> unregister the ports, so that the shutdown() this triggers stops the
> TX path, then free the IRQ, then cancel the timers and work items. The
> IRQ goes second because the handler loops while a port has status or
> RX data pending and free_irq() waits for it: freed with the ports
> still open under traffic, the unbind blocked until the traffic paused.
> Keep the two per-port steps in helpers; the probe error path needs
> them too, with no IRQ handling since the request is probe's last step.

You should really trim down all your LLM-generated commit messages,
which are huge, difficult to follow and not very concise.


> 
> Fixes: 10d8b34a4217 ("serial: max310x: Driver rework")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
> ---
>  drivers/tty/serial/max310x.c | 47 +++++++++++++++++++++++++++++++++-----------
>  1 file changed, 36 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
> index a0ed70185555eed745d905b36c8b8f162468dd6f..f5b32303353208d9f85ae0b04d38a9abdd398d24 100644
> --- a/drivers/tty/serial/max310x.c
> +++ b/drivers/tty/serial/max310x.c
> @@ -1856,6 +1856,28 @@ static const struct serial_rs485 max310x_rs485_supported = {
>  	.delay_rts_after_send = 1,
>  };
>  
> +/*
> + * Unregister the port before cancelling its work: until the port is
> + * gone, an open port can queue the work and arm the timer again, and
> + * the hangup queues md_work itself. The caller frees the IRQ in
> + * between where there is one. A port that was never registered has
> + * nothing queued.
> + */

Seems to me like you are just repeating parts of the comments below?


> +static void max310x_port_unregister(struct max310x_one *one)
> +{
> +	if (test_and_clear_bit(one->port.line, max310x_lines))
> +		uart_remove_one_port(&max310x_uart, &one->port);
> +}
> +
> +static void max310x_port_cancel_work(struct max310x_one *one)
> +{
> +	hrtimer_cancel(&one->tx_delay_tmr);
> +	cancel_work_sync(&one->rts_work);
> +	cancel_work_sync(&one->tx_work);
> +	cancel_work_sync(&one->md_work);
> +	cancel_work_sync(&one->rs_work);
> +}
> +

It seems to me like these refactors are unnecessary for this bug fix?
They obfuscate the review process making seing what has changed (and
why) more difficult.


>  static int max310x_probe(struct device *dev, const struct max310x_devtype *devtype,
>  			 const struct max310x_if_cfg *if_cfg,
>  			 struct regmap *regmaps[], int irq)
> @@ -2068,9 +2090,9 @@ static int max310x_probe(struct device *dev, const struct max310x_devtype *devty
>  		max310x_power(&s->p[i].port, 0);
>  	}
>  
> -	/* Setup interrupt */
> -	ret = devm_request_threaded_irq(dev, irq, NULL, max310x_ist,
> -					IRQF_ONESHOT | IRQF_SHARED, dev_name(dev), s);
> +	/* Setup interrupt, freed by max310x_remove() */
> +	ret = request_threaded_irq(irq, NULL, max310x_ist,
> +				   IRQF_ONESHOT | IRQF_SHARED, dev_name(dev), s);
>  	if (!ret)
>  		return 0;
>  
> @@ -2093,16 +2115,19 @@ static void max310x_remove(struct device *dev)
>  	struct max310x_port *s = dev_get_drvdata(dev);
>  	int i;
>  
> -	for (i = 0; i < s->devtype->nr; i++) {
> -		hrtimer_cancel(&s->p[i].tx_delay_tmr);
> -		cancel_work_sync(&s->p[i].rts_work);
> -		cancel_work_sync(&s->p[i].tx_work);
> -		cancel_work_sync(&s->p[i].md_work);
> -		cancel_work_sync(&s->p[i].rs_work);
> +	/*
> +	 * The handler loops while a port has status or RX data pending and
> +	 * free_irq() waits for it: unregister first, so that the shutdown()
> +	 * this triggers masks the interrupts and stops the transmitter.
> +	 */

Simplify? 


> +	for (i = 0; i < s->devtype->nr; i++)
> +		max310x_port_unregister(&s->p[i]);
>  
> -		if (test_and_clear_bit(s->p[i].port.line, max310x_lines))
> -			uart_remove_one_port(&max310x_uart, &s->p[i].port);
> +	/* The handler queues tx_work from latched status regardless of IRQEN */

I'm having a hard time understanding this comment... Is it necessary
with the previous comments?

> +	free_irq(s->p[0].port.irq, s);
>  
> +	for (i = 0; i < s->devtype->nr; i++) {
> +		max310x_port_cancel_work(&s->p[i]);
>  		max310x_power(&s->p[i].port, 0);
>  	}

-- 
Hugo Villeneuve
