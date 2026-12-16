Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420235;
	b=KBk/1yVQ9pjhRPnEHVVdO12zHAHnxKw08vejDX+70O7KR0z2gam4IURBlhVRABrM89OB
	 dAvvvWVaZpOkdxWS1UK9lgDb3UTPCZublfVZOuEc1P2Vz/f9vnYHHbVwFHL1NBJIBQ2MC
	 wLCGszfDJ2n2I3q85v2Q2jPPWGrJwXYVYmDiOxhKbH7NlD/L0KCaxvpT2lekejmLFljwf
	 EBG8a2W8MPZpFQt4kTerF6TOV2WAhy3IecGEsGWk2Zr08ad6rZQMTui/eEzzUxmxtlEQ2
	 LQy5PKhG5/dBRdA9gh/VYmqydjqiD0EbdTUiNp5XgpLMrogHryvpds5OVlmJXfObr0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420235;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=/o505xYF/mj+i9AcE0uwFRjrAybCHcA4icnMn0/u2ZE=;
	b=CDMxee+PUwaVS5d+Aa5r53/ql0om74LJT8DBbBae2aMbztFSH0RAzvBGJgwYTqeeOWbT
	 ifvdSvKsVS8GrEzMkva3N46haCbJWMErhvia2eJMUl9JH00yCO984POSiNKDIxrAl015Z
	 UJwA/tjsO8PpTYaD4bFMWeGxY9SKR1pw3Cr16cRT6tiWuvRfTcTzhTWKNSVTMqTXlCzGm
	 OInYOjeS4fnh41KgVQn3QULstSjDyAC95N6Okc/AIDYYCeoyX9B1WbPNQjnZy4Zo+RDGC
	 b8Jw+ZtC28vrB1eC92eO5AyQPBR5xaASet5cDPhhhCYj9RjHYzOmNCGJYlbHXLmlBaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eGJz7Ylv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=4Hch6sZ7;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F76606A327;
	Wed, 16 Dec 2026 11:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F76606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eGJz7Ylv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=4Hch6sZ7
Date: Wed, 16 Dec 2026 12:23:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797420232;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/o505xYF/mj+i9AcE0uwFRjrAybCHcA4icnMn0/u2ZE=;
	b=eGJz7YlvW6AXQCG/elef9kEJUOSIbDrrQlOhu0Q7qsccl7vik6xFBkqzIjROP+cvWJdyhR
	VzjByLxxqnefdAvdr4cpoZqokgaCmuiJfcuIPgAKDpWdetTZJYlupZXARza3wX+29lUkG2
	XtT87t2VlA3lG2maIJbw0klMNHxk75fUnifyg+bIbgEcFz83VMFCcfhzUjXVM9kb5ybumg
	IdzqqOrxdZMBY7qavjUAhrYPk9cdaFS/GUFabOklLcUZL3CiWAarQH3YCpnKClzBj889ct
	Y5RvTfKF5CTQJW98GShWgtuztYppb5kEuUnBc3a6pVclgy+0okWncNZrjMqQKg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797420232;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/o505xYF/mj+i9AcE0uwFRjrAybCHcA4icnMn0/u2ZE=;
	b=4Hch6sZ7+/qg+Rhwne84wr2aAmOLS3CYc8METrHkYX+RFNuyIkSRd9F45uHKupiSum02RI
	+PpjQabpFp5LO/Cw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v3 3/3] serial: pic32: Allow RX and TX IRQ handlers to be
 threaded
Message-ID: <20261216112350.vTfif23I@linutronix.de>
References: <20261216094352.137749-1-shanshanzhang711@gmail.com>
 <20261216094352.137749-4-shanshanzhang711@gmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216094352.137749-4-shanshanzhang711@gmail.com>

On 2026-12-16 17:43:52 [+0800], ShanShanZhang wrote:
> --- a/drivers/tty/serial/pic32_uart.c
> +++ b/drivers/tty/serial/pic32_uart.c
> @@ -228,8 +228,12 @@ static void pic32_uart_stop_rx(struct uart_port *port)
>  {
>  	struct pic32_sport *sport = to_pic32_sport(port);
>  
> -	/* disable rx interrupts */
> -	disable_irq(sport->irq_rx);
> +	/*
> +	 * The serial core may call this callback with the port lock held.
> +	 * Use disable_irq_nosync() because disable_irq() would wait for a
> +	 * threaded RX handler that may be waiting for the same port lock.
> +	 */
> +	disable_irq_nosync(sport->irq_rx);

This looks wrong. Why not mask the interrupt source instead doing this?
And this is independent of the IRQ_F flag removal. It can also happen on
!PREEMPT_RT.

Sebastian
