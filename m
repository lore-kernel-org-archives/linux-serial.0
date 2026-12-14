Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266174;
	b=Zskz2kF3npGEWbZ6xbdWVk0raxTJROq/3hxVt0/x1t+3lHi5wxlB5b1tOr1idrtxEeHa
	 tmtvUpNb/LB0z1dmEkkHFlMK/NSqnzpEgYTACFwc1eWrU5AlrMJa/0lsL7VnI90LJwYK1
	 V/kvckZCMl1YV8QuR2PDg8UC5vRdFMQR3oDkJmJvGhTrfm4cPP/i0pkCwAv0DAbMaUuIn
	 r/VeR/kTXC4Lg8lTeGuKOmjKewdyJfg224QeX8KFDx5qWmcw7ztCCIU9PEbFQStw/PUBL
	 zgItGphxlnNt/cLhVXghgp89Oazwcs8UewnUoN2jpVCIh/5pGpQkYcBp1dtdw2qTA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266174;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5CpvlBzRwxk6hSzByosubZMrU30RxNGg1zn4/WtnFRE=;
	b=eZ468xlSE93ylqkOZtIh/t0IRBOR1ELt0ykKrW510bIHEqdOJ4O6QTUceliK7mW35GNT
	 f4I51A9+cCeum5jkyYgaInKbhlc3yaTPnQ3oA3u3AAHw77R/lRQZ7hkZrelH8venNFuNs
	 Auv+FGK34s4b3KbehdnaFjmwxgb9MzrI2v+SCyPgBgPi9BBN8Ti6E/LXv5sKdtzRbWFFJ
	 hV03+VODvwmozPgmaB6iETji/nKSXZz/g9HiBfnb5h65YqvX4qXrk+VTArlpL9FH077RN
	 R9ijrxQCBPd6B7IWv0AMS/EmxIxtImsPoFKVn9OBQQ3COtcND24oC72m5y37mHAn2Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="GeKm/ePr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AB1606A31D;
	Mon, 14 Dec 2026 16:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GeKm/ePr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 301FC1F00936;
	Mon, 14 Dec 2026 16:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797266174;
	bh=5CpvlBzRwxk6hSzByosubZMrU30RxNGg1zn4/WtnFRE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GeKm/ePrIionFF4/tmVCFPpgisji+P31/VA8zxP9h06ciCOrann9TZgU/oGO6np0A
	 jGyYpAE8JpRw/FGn+DWneOpI/+6gbFSAE+7wGAiDhqMEHdIk0FWRH9Adsb2rgB/Hux
	 3Bt1Fec2jrvviPSIus4iJ0NUpRL3FPyPKWxWOXtc=
Date: Mon, 14 Dec 2026 17:33:52 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Lee Jones <lee@kernel.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Ingo Molnar <mingo@elte.hu>,
	Alan Cox <alan@redhat.com>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 05/10] serial: 8250: Hold hash_mutex across
 serial_link_irq_chain()
Message-ID: <2026121441-unstable-bouncing-0990@gregkh>
References: <20261207165913.619240-1-lee@kernel.org>
 <20261207165913.619240-6-lee@kernel.org>
 <2026120822-patriarch-drainage-6701@gregkh>
 <20261208084645.GO12361@kernel.org>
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
In-Reply-To: <20261208084645.GO12361@kernel.org>

On Tue, Dec 08, 2026 at 08:46:45AM +0000, Lee Jones wrote:
> On Tue, 08 Dec 2026, Greg Kroah-Hartman wrote:
> 
> > On Mon, Dec 07, 2026 at 04:58:22PM +0000, Lee Jones wrote:
> > > serial_get_or_create_irq_info() releases hash_mutex before returning
> > > struct irq_info *i to serial_link_irq_chain().  A concurrent
> > > serial_unlink_irq_chain() can therefore unlink and kfree(i) before
> > > serial_link_irq_chain() locks i->lock, causing a use-after-free, and
> > > serial_do_unlink() on request_irq() failure mutates the hash table
> > > without holding hash_mutex.
> > > 
> > > Acquire guard(mutex)(&hash_mutex) at the start of
> > > serial_link_irq_chain() and assert it is held in
> > > serial_get_or_create_irq_info() and serial_do_unlink().
> > > 
> > > Fixes: 25db8ad5c567 ("serial, 8250: remove NR_IRQ usage")
> > > Closes: https://sashiko.dev/#/bug/linux-a01c121e-7710-47c2-888a-d9a510eb9341
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Lee Jones <lee@kernel.org>
> > > ---
> > >  drivers/tty/serial/8250/8250_core.c | 6 +++++-
> > >  1 file changed, 5 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
> > > index 42319843cb5b..a14e31d3dd75 100644
> > > --- a/drivers/tty/serial/8250/8250_core.c
> > > +++ b/drivers/tty/serial/8250/8250_core.c
> > > @@ -108,6 +108,8 @@ static irqreturn_t serial8250_interrupt(int irq, void *dev_id)
> > >   */
> > >  static void serial_do_unlink(struct irq_info *i, struct uart_8250_port *up)
> > >  {
> > > +	lockdep_assert_held(&hash_mutex);
> > 
> > Shouldn't this also have __must_hold() if this is the case?
> 
> None of the 8250 drivers use __must_hold().  They only use
> lockdep_assert_held*(), so I followed the local convention.
> 
> Happy to add __must_hold(&hash_mutex) to serial_do_unlink() and
> serial_get_or_create_irq_info() in v2 if you would prefer it.
> 
> Does this mean all of the other calls need it to?  If so, want a patch?

An add-on patch would be great, I'll take this as-is now, thanks.

greg k-h
