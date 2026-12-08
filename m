Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719610;
	b=bibSJjfIHktQikyFELatZjd5Kjf55uO4GlzhiZjJNL2r4xpTS1bmkwLkxTHkuB25Gpb7
	 R1aWCJvQRDaw49NGW0P9o/93hxB6IHpy/d5hGd+7x1v8Od36JS8hAIlAz2atuCXmLvlcU
	 Cx1LICtxZ8o8zjXFMztOrh+GG9GAL3RvNgorMh9XAACNrzr8OIm64SmbNPxAqGJmavtCf
	 8vwFZnKR3dfJDtPq6dVJtSb1kDmHcZLy2XMxXWvsTToN2hBoljvKv7An7pQdOcilhggbt
	 g//Ejr0t9cGgBORGda6UbFDSG6tOfXRFN10sppMnclvOEYVBZ1/u4doxFCDiTLlYzng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719610;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LwLJ2YACNiX3G9vt7EHYxLarrvcq6TyvvrBrdV43CBA=;
	b=bYdIqC9yvEquGCZ5TOOLI3XckIV+a4YDhVcs94qe8qYgu+cBSjKCR1y1T/8rANdBATkp
	 REBukuzczUWfxyrA/2X8V1wqzcdU2zkpLLa3kNAHHwp8mXCsggY+qaXgw/EUJT3v/Dshe
	 uo0OGeipxYIqLnzohgPFEBaiil/t0yLNTkp9g1IcsBjV48/gx2kpWW9EVNgc5WkGlrqQj
	 twQWH+gJRVV4mu2BfDs9xHprvB0zOt9Z+bVqmym48gcNA0CH4MqpI5DnVZfEcRvjyQa47
	 omPGvsll4e/2nFO6ed03kYaMi/tJe8IeXLIwFhA+IPdCKjy8XPHso3jtLq7ZqAFVU+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1EwhvCN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03C6606A31D;
	Tue,  8 Dec 2026 08:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1EwhvCN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32B421F0092B;
	Tue,  8 Dec 2026 08:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719609;
	bh=LwLJ2YACNiX3G9vt7EHYxLarrvcq6TyvvrBrdV43CBA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D1EwhvCNBZVPtsj/Rpe72Q36sIDgPkDPFrZcuFid+Cb9tKwtb++Jii+IxCFN3A06I
	 BxQmSmm3tKJC1SQ2zFBGK737MoSsjNZyWjeNquvmvHP9HRqexBXrmfX6irSexd7m8f
	 pkGxkqiXgNJZtfLy47RoRQk9VEgEZI+S5JorvqiYLZBLuHAcdKtpizqEjIPOJUsXX3
	 zaTmQ/yMDdpe4KRbrJ7GAeLZdBq0VYMIgK/e7zcmi5eJB5WApBYELUBaZtdtQi/dDn
	 klVKzn/5NbPlkOG1jeWS8RU9Ayn46t5zWUxrT0YNsikkQBQXda2s4wdPv8WI3RYIAX
	 K2ZaH1+p2E1WQ==
Date: Tue, 8 Dec 2026 08:46:45 +0000
From: Lee Jones <lee@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Ingo Molnar <mingo@elte.hu>,
	Alan Cox <alan@redhat.com>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 05/10] serial: 8250: Hold hash_mutex across
 serial_link_irq_chain()
Message-ID: <20261208084645.GO12361@kernel.org>
References: <20261207165913.619240-1-lee@kernel.org>
 <20261207165913.619240-6-lee@kernel.org>
 <2026120822-patriarch-drainage-6701@gregkh>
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
In-Reply-To: <2026120822-patriarch-drainage-6701@gregkh>

On Tue, 08 Dec 2026, Greg Kroah-Hartman wrote:

> On Mon, Dec 07, 2026 at 04:58:22PM +0000, Lee Jones wrote:
> > serial_get_or_create_irq_info() releases hash_mutex before returning
> > struct irq_info *i to serial_link_irq_chain().  A concurrent
> > serial_unlink_irq_chain() can therefore unlink and kfree(i) before
> > serial_link_irq_chain() locks i->lock, causing a use-after-free, and
> > serial_do_unlink() on request_irq() failure mutates the hash table
> > without holding hash_mutex.
> > 
> > Acquire guard(mutex)(&hash_mutex) at the start of
> > serial_link_irq_chain() and assert it is held in
> > serial_get_or_create_irq_info() and serial_do_unlink().
> > 
> > Fixes: 25db8ad5c567 ("serial, 8250: remove NR_IRQ usage")
> > Closes: https://sashiko.dev/#/bug/linux-a01c121e-7710-47c2-888a-d9a510eb9341
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> >  drivers/tty/serial/8250/8250_core.c | 6 +++++-
> >  1 file changed, 5 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
> > index 42319843cb5b..a14e31d3dd75 100644
> > --- a/drivers/tty/serial/8250/8250_core.c
> > +++ b/drivers/tty/serial/8250/8250_core.c
> > @@ -108,6 +108,8 @@ static irqreturn_t serial8250_interrupt(int irq, void *dev_id)
> >   */
> >  static void serial_do_unlink(struct irq_info *i, struct uart_8250_port *up)
> >  {
> > +	lockdep_assert_held(&hash_mutex);
> 
> Shouldn't this also have __must_hold() if this is the case?

None of the 8250 drivers use __must_hold().  They only use
lockdep_assert_held*(), so I followed the local convention.

Happy to add __must_hold(&hash_mutex) to serial_do_unlink() and
serial_get_or_create_irq_info() in v2 if you would prefer it.

Does this mean all of the other calls need it to?  If so, want a patch?

-- 
Lee Jones
