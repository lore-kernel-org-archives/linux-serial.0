Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437821;
	b=MsKc0tnWGJYWNsyhPvhidsmxbROd9PMLNGDpW8gNxb2IiaFGYwPGiI2FmdBpalpGAwsW
	 CftT1kqsyEF97yqbQUsCYxZmA8UOET8fal1crhnypAjAwOrjTw2jyRtkxJ+mAlYK5QSen
	 03NCmX+GcUJdmQX+uIhQbf0I70d/dyh0j6opirFzm0veZwvNx7VySGNuwmekMfTo/ME9c
	 xv/Mm0A3yn9NOrlsvBQQKUu2uEfUhm6zI6bFr627EVqHPxKjN9rGN7/NLr/yWCJzTWt4R
	 UL2rSbNt7zqmicT0gtkyoalCZ6fb87hyTVYi0b3FhgJjjh2SwyImF4rml66viYDfheg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437821;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+oNaePpEi9khDSCh5JbbsCBPfHWE4zIPuJGU2dzwijg=;
	b=MmBFlJ+hqOt6SGnOGRwO0UuYdyaBpVlFK5rq/bpOBKK8+w3svrW5QdG7wpJnZxk0Lflm
	 q3Yn6g9BoEFNR3Xr/fYRdk5a6hhkQJi5DVdiBeAAI0wg7NAF2a3RYSH//Hiu7dyBgh/eh
	 zG/qVnQCHdqQu0OhC85OjcF1k+7F41DCJhs93IpFOUmByZpfmhEYD5uHipXcpTspTZeik
	 yIbSMT31EuloY3Wngu39VcCFLzKqBBWrJk53SiPZ09UOydf1si29c8PabK2XOZhVtybnn
	 0hDZKdniBh0ZVzEc+XTDJQvRSKTSTJNqgs31u8BDmVbY2HIcqJg9LV3TE8vlut7XQQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WDHZaxlz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6131606A31D;
	Wed, 16 Dec 2026 16:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WDHZaxlz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D09EE1F00936;
	Wed, 16 Dec 2026 16:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437821;
	bh=+oNaePpEi9khDSCh5JbbsCBPfHWE4zIPuJGU2dzwijg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WDHZaxlzZxA+7UhgcJGeQ/f2KDkYZXSo4eM36Nu1WgI41vlpfmbQve4fKyhXChOo1
	 oaodQh00NEXav4jqQ1Dr1CCTK2nIO+DXw9uQ8kHppotmaU0MLFpR6Zv/d2Nai4KoZ3
	 v4+e6dvfR4M0wLtw+/rKayLZSzDw8uWz2oWgoPoI=
Date: Wed, 16 Dec 2026 17:09:15 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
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
Message-ID: <2026121630-duct-subduing-f71a@gregkh>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local>
 <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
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
In-Reply-To: <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>

On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > Yeah, frankly I'm just ignoring these as it seems like nothing is being
> > tested locally and they are using us for a CI service for some reason.
> 
> I have been testing with local sashiko runs as well, but it doesn't
> seem to always match up well with the public version running on the
> list, that could be due to different model configurations though.

Perhaps, also due to not good enough testing?

> > Perhaps a LLM gone rogue?
> 
> You asked me to combine many of the patches into a single series which
> seems to have made the sashiko bot more prone to picking up additional
> pre-existing issues in surrounding code. I had kept patches split up before
> to narrow the scope of the issues sashiko picks up.

Putting things in a series shouldn't have messed with sashiko, as the
underlying issue is still there.

The point is you are "churning" out patches faster than we can review
them, which implies that you are not actually testing them and they are
being created by a llm, not a person :(

Take some time off, relax, there's no rush here.

thanks,

greg k-h
