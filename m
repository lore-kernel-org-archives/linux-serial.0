Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425562;
	b=grtHSRP75vJ4VYKjSkrAis+zbbhPaKzOFXXcz6eaHWTlwnuTuyoEQWcJgYsywCnTVMLv
	 calKktsekflTG2pEstEnNiqXbqskAMZrU7iUjXqCFX+W7BNTnz9KS8vwiuvCV3UHqxjZ6
	 wbtHrXzl0saNtgcXOrbbnCyzKV6WdnP+vH/3B8ZIMvE1ZK7mQJuveDra9hwpKKj1JCdMX
	 8Qf6/OPe+78tVzlwlwNlm3cdNdjmBto5eVGw/JrAJEWuDGVO4ypY84ZG6WXEx61APXwS5
	 Ty9G4+1LdtVMTfyovOWjiZxLarOybekhF1TboiMqO4bjViRGF/dsu+4VqfGt3/3IOzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425562;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xkFNfqgjdiJ4OAUAa3TvSk7USYYYdYgeP1OjKiCKzFY=;
	b=fYIV0TgdSbAkRkNM9igYna283tT5LcYnvGKtvFdShjFJ4lpjavCEOl/VwAuSTGI7fa6f
	 kKAmLVT1F3CGUrqk2yzOAodDrOXyHNBzBZ4vN32/nQ1vEEAFua0oW1BaG7VF2yKkzuEjH
	 TFQ9dBHKEYMHZLMMNCZIJbJwtIj3/HNXgl2mbihJxuPyI440Jh3yf3p/eFHKcqiExvFki
	 yIxhnUBQTP6hvPsnYYpgz4ResSTpaElyjRHjw84NtlUO0MsUnz3+FbqjHkDqjlmSTE0UJ
	 FShuc38vu7v21KbkJ8YDll7iJLBvxWJ/87GtR5TsrF8VIuUgY4WXaM1WR0PEC4jvQuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="nDLGNR/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D43606A321;
	Wed, 16 Dec 2026 12:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nDLGNR/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80C1A1F00936;
	Wed, 16 Dec 2026 12:52:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425562;
	bh=xkFNfqgjdiJ4OAUAa3TvSk7USYYYdYgeP1OjKiCKzFY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nDLGNR/rRxUY6ew9rKDOPmrFKXkgYscZbjJiNw+XOWxYa733X15C1VjCElXP8wmqw
	 TwcMHNoPwe7ZTlRp9LGsJf2iYcMw2ozS0PAsrykbkAlltv4MjT+Cliu3Lh976eD+YB
	 2T6vA7VKtbTCXtj/htHfS8lYBAwRJvHJRUPjAYdc=
Date: Wed, 16 Dec 2026 11:03:54 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jisheng Zhang <jszhang@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>,
	Raul E Rangel <rrangel@chromium.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>,
	"Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Ferry Toth <ftoth@exalondelft.nl>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Tony Lindgren <tony@atomide.com>,
	"Matwey V. Kornilov" <matwey@sai.msu.ru>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	John Keeping <jkeeping@inmusicbrands.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and
 DMA handling
Message-ID: <2026121609-stinging-audio-9594@gregkh>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local>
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
In-Reply-To: <ayJPtwzHK0gRStfQ@ashevche-desk.local>

On Wed, Dec 16, 2026 at 10:45:43AM +0200, Andy Shevchenko wrote:
> On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> > This series combines eight previously posted 8250 submissions and
> > applies directly to tty-next.
> > 
> > Patches 1-5 prevent a reused port from calling the previous driver's
> > divisor or RX trigger handlers and fix baud rate changes on busy
> > DesignWare UARTs.
> > 
> > Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
> > account for dropped input and fall back to PIO if DMA setup fails.
> > 
> > Patches 9-10 program the Renesas RZ/N1 UART with the length of the
> > current DMA block, including when the transmit buffer wraps.
> > 
> > Patch 11 accounts for completed transfers and stops DMA callbacks
> > from restarting a closing port. Patch 12 lets serial core shut down
> > OMAP ports on removal so shutdown cannot race the first open.
> > 
> > Patches 13-15 keep software RS-485 direction changes in sync with
> > the transmitter across timer expiry, DMA flushes and live changes
> > to the port configuration.
> > 
> > Patch 16 blocks late TX starts during shutdown, honors the RS-485
> > post-send delay and releases the transmit runtime PM reference.
> 
> It's already like 20 versions of this series and still counting...
> You need to do something on your side to make sure one of them is
> kinda stable. Before doing that there is no sense even look into
> them.
> 
> FWIW, last 5+ version of the series I just dropped from my mailbox
> without even looking into them (and yes, I was right to expect more
> to come).

Yeah, frankly I'm just ignoring these as it seems like nothing is being
tested locally and they are using us for a CI service for some reason.
Perhaps a LLM gone rogue?

{sigh}

greg k-h
