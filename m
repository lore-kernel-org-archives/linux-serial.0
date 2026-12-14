Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267587;
	b=iUZBaaTrnp12wFxaP5loHN2O0ImMikg4cZjLuL4HXhdU1WlDXISHCs/1G94Zs+j/jPhK
	 RMV3zPfNdt5+AM7JclUvD6YTyysefKtUm9JrFUHRLuUEx8OgVHbKVmRSYbJ7ZHnHY3uGq
	 UJPomFV/uZYWGpdjdLYQ0ebgTRQAYkK992ge9KObFW7p+RWnVN71OuqAcCRI9+DutokFv
	 /y0huRYfmwL8S5hK8T0LKyDpqwETyizcZZfLh2ricAapx4890tz97B4EkI0rSjUG+iVQb
	 A/hvuzAkmkhRR9F4kRRUstf8YrVXc9p/m0i9CY9TDcBTCTRJ5Ir2ZKHNLJVXDyMh+ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267587;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=oNfcR6o/ibVysoiIdPwru0cEXLCWlp84C8B3NpzW0gQ=;
	b=mwJroOlTF34Uiuq1BpLT2B5wjvBTqG5EsBmtu/uKMZpHLYCd9yMEvcVR9ju/TEkwbYSH
	 Jpj5u+HC+ibTNbHRtYyKlLoYxBbFlps3wDeIftazIPpw6ambMRw21XzhhSfoVsOV8lyyz
	 ryWtXPLJ6lWNHJAkPdcvLOLxVop3/r9LIKQmKdC/06ywJwringBseviuMIlmUnmAfubCM
	 c3IsoZ15hO7oAnCwZp8ladULhl+bDgKJsbaFbKkZ1VupADfM0v8Oe4/g7FAaPYxJgYvWE
	 Rp7wTv5gbN//Jh6R2VjBEbpblu4zQWtpTcWrrqlldv8FJaciDKQDn4po0okOXKUpfuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VNeE4fOW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DC0606A327;
	Mon, 14 Dec 2026 16:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VNeE4fOW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AA9F1F00936;
	Mon, 14 Dec 2026 16:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797267586;
	bh=oNfcR6o/ibVysoiIdPwru0cEXLCWlp84C8B3NpzW0gQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VNeE4fOWtc+JTzEu/I/gZDjVZ6Kw3HCeShbt1Jpvb4sp0noZFl2rIfhWyqqQPmFpQ
	 ghXWLazx5tskuhO53msAn69M63CH6t7gPlsKKvD+n5g4YJXEiRk+n8zAh+StWuTZKE
	 2RQ3oG48KMrZy2yZmuSSOOv1CAP9Vf7sPCoWqj3c=
Date: Mon, 14 Dec 2026 17:47:19 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	"Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>,
	Vinod Koul <vkoul@kernel.org>, Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Raul E Rangel <rrangel@chromium.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] serial: 8250_mid: lock RX DMA timeout flushing
Message-ID: <2026121411-guru-parted-a57f@gregkh>
References: <20261204-submit-serial-8250-mid-rx-lock-v1-v2-1-7c773895f58d@gmail.com>
 <2026120446-unmanaged-divinely-cd16@gregkh>
 <CADvTj4o4CRQBqARWaJXT6GeDXzUSeZ4z3VUgXSHNTYsPrm-W5g@mail.gmail.com>
 <CADvTj4ocX0HKCQP8BRHGw37s7xCQsiVYF2SLBCrPG8F7tQK=MA@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CADvTj4ocX0HKCQP8BRHGw37s7xCQsiVYF2SLBCrPG8F7tQK=MA@mail.gmail.com>

On Mon, Dec 07, 2026 at 11:23:54AM -0700, James Hilliard wrote:
> On Fri, Dec 4, 2026 at 1:12 PM James Hilliard <james.hilliard1@gmail.com> wrote:
> >
> > On Fri, Dec 4, 2026 at 3:07 AM Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > <snip>
> > >
> > > Wait, why are you sending multiple patches for 8250 that are NOT in a
> > > series?  What order are you expecting me to apply these in?
> >
> > I posted them separately because the two series that build on them
> > need different fixes. These independent patches actually do not
> > depend on each other and can be applied in any order.
> >
> > The series that depend on them however do require their listed
> > dependencies to be applied first.
> >
> > >
> > > Here's how they look in my mbox:
> > >
> > >    1 N T Dec 04 James Hilliard  (2.4K) [PATCH v2] serial: 8250_mid: lock RX DMA timeout flushing
> > >    6 N T Dec 04 James Hilliard  (3.5K) [PATCH v2] serial: 8250: release the transmit PM reference on shutdown
> > >    8 N T Dec 04 James Hilliard  (2.1K) [PATCH v3] serial: 8250: calculate TX length before preparing DMA flow control
> > >   10 N T Dec 04 James Hilliard  (1.6K) [PATCH v2] serial: 8250: account for partial receive DMA delivery to TTY
> > >   12 N T Dec 04 James Hilliard  (2.1K) [PATCH v2] serial: 8250: check DMA channel configuration errors
> > >   13 N T Dec 04 James Hilliard  (7.2K) [PATCH v2] serial: 8250: prevent DMA callbacks from restarting a closing port
> > >   15 N T Dec 04 James Hilliard  (2.7K) [PATCH v2] serial: 8250: clear RX trigger callbacks when removing a port
> > >   18 N T Dec 04 James Hilliard  (6.5K) [PATCH v5] serial: 8250_dw: preserve BUSY-safe fractional divisor programming
> > >
> > > What's the odds that's the correct order?  (hint, not likely....)
> >
> > The order in your mbox works. I checked the posted patches against
> > tty-next, and any order gives the same result. It's the two later
> > series that need some of these fixes first: DMA cancellation [0] uses
> > six of them, and H616/A523 [1] uses the DW divisor and RX trigger
> > callback fixes.
> >
> > [0] https://lore.kernel.org/r/20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com/
> > [1] https://lore.kernel.org/r/20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com/
> >
> > > Please send these as patch series.  Think about the reciever of your
> > > patches please.
> >
> > I didn't think the individual patches needed an ordering note, since
> > none of the eight conflicts with or depends on another.
> >
> > In general when I'm sending patches where there are dependencies
> > or ordering requirements those will appear in the b4 metadata as
> > prerequisites and/or in a cover letter or patch notes.
> >
> > I didn't put the 8 patches in a series because I didn't want to imply
> > that they depended on each other or imply that they needed to be
> > reviewed/applied together or in a specific order.
> 
> Let me know if you still want me to combine these into a series even
> though they should apply just fine in any order individually.

Yes, they all need to be in a series.
