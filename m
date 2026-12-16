Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436907;
	b=cqY5VrEZ1Uwyu4UnpUJQF9gr1qjIlgml++4BM2vBkT/nbp9ZKbe9P12ktcoH1WLS9Fru
	 glpNVOibd0hF7jRGmowd5fppWJV8b801nGw4ispSWY9Rhj2FOUXjEfwmawys0/+gclhcP
	 nkIGZmBn/XBQ1+Ks4z/3mjO2zOcJK90Srw3/KP2cHORIlXiEdVwx9NCT9fQGlDvbh8hUc
	 wR1EcwXt1QGiBLSJbBfl3NOWUEctrLXtEXnn0aHarragh7M1VKc5WWQUutYSeodYz+dH0
	 OzXJGk4hHF+9FpLzhULFmhtds/dWUHlf/los2ni3n2My5RmH+uJU60+wa0N1EGLTv7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
	b=W1ABgFMqs1mJZkSGcMDowcuME2/3HXoNkfApsMlnILvsVAQUQixeaQ/ZHf5O/vh4PQ90
	 qC6EdqHsJjXftAr3A4gTv/DMcghSfxZbMODg7AbSUPsO1WI/hNgxc+6ZItpTVZj33E+u2
	 spSXCjvMQF8eJ4cioAhqTJJjHSU4/0kpglBxDMuZpzmiWY8qhW6Zz1m8+585YVReVj+eG
	 U9i5xjYjNrgv+XekLA4qgk4MBLS5vUTcZ1VYTSwKo/tzUMAacud1ieLBinFsyX8hM5IYD
	 u5RZkzx0AiiUQqSTWOg2PJXScT0YpT+aY85bPg7enGHS5o3Xa5PvvrrQz8uqQe5ljQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPDp72ar;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2D8606A327
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 16:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A2D8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPDp72ar
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f0394b923aso1214600e0c.3
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:01:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797436906; cv=none;
        d=google.com; s=arc-20260327;
        b=oYiKjy8GVmaBHyEQA46zNR/1NlZCZWSM3hon1bOhDynA8TUwc29iocYP7LLlRHn6kb
         ItTbxqOFTpeD/j0Hc4NZlaLPjn5aPhfkrorXM2F8hWvrLLIx7ycdkIqkPd3cV2SiA57q
         B16iCuttcCKuvOWAhgllizWaxYmyx4vxAPZHHe84AkKJLH+9JSJEWoFNMSuUPFbE0Irw
         gEZKiSvdu9qgNZopcFBjdhRDgGNoXLk+/9EPhmNyFlt1NFr6mRbfyXKVYAOdRPPQwmJe
         eVKdt6+Hc7IQmyEFH2jd+4H2rGGaRf++UUlshzDjDd7i4y2dvCifmWLfmDfWlQsL3xdb
         Ww9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        fh=YHUlEevRxSIVimnMCuuJY8j5n7JiQXYNRSzV3tm9l0k=;
        b=O8OQYOnn+34vbqu8u0qPR887BHnH7n3Tr3IRuZXvhTkROM1hIwWMxmH7bTg2hhO9+e
         uIpsxW/6j987Cy+lrp5cRQXIdBUsmKpyHuTYZ+PzVokPxx4phzgMwlHI3Ozk+2/0C5qL
         MjmZc+QMxoxDRzToMM9sCNWnzUhZlddgMG+qMkIanib1u7ibV2u32q4utGIVKvqiMNaF
         9h1pdXswYwnFXXBiq3o7ZzOUyrKBgPKyIsKwjpHbMfZi7KfLfolFAHhQkokMWZLc+W0p
         R8tRx6caBroxEJ652P2LPAJ3t6XSVzMAqY0/dK8FpmJAljjPvS82NEXhWP7+G55AQmGK
         aX1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436906; x=1798041706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        b=lPDp72arDPsYfDz35vmocUpvLN9jDVnHzFzkuDT7G0r3RH5zZ2kXnTpeQyP+9l+61Y
         P2JzkNOrnW7lf4sI4kAc6KkzLoa+mk49eJSx3IPxm5GpcShy9+2HvG740PtJEOoDKF9Y
         qK/m6gTemCn7jtQhW4aXlCz9TzynS4LzbHnnNJCLwHbpgLRJbxmVBYQLEyEkxAEqbyIP
         X5Ru6B22TDqwEN+IwC7ooBUXIVOCTmOpb9D4lzvYrKa37NRpOOCWl76zDO5b/kVRplaw
         wKJrGS/t2aKk7K3DxVw6s1APyApH2quIEEe98ODwLgytn/U2/Y5C3+owk0abXW8r/du2
         NTOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436906; x=1798041706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        b=ik7rLq9Wd8GwUpCKUwxzmsk0pZP9ifQEDSKw9gJp6DOkcnpSo9ecwC+mCMil5WCQKX
         3bbW/jh4i14vAg24zs9d8q0GWctBTX4G/NnG+1+UJ3HQqHQqF8ZlTgOjQffVaU+aL8Dn
         XxutMRhsxEzC+PJ+R5FM3jqNlHG+DmK5NRoBw73tLNFz/XZ3GRAzrN2NGm3xzc06WMo7
         m3iKXVLwgONxU/KjwDDIdhiSKTCDUz6OiDhwyMtmBZqMLw7oin9x0cSlVZEH5G8KVRvO
         D7euT4wA+yaNFDSh9GVeQr46tHlm1IgKI35NDUtcCIf2kCsfuU4RyNQpjI2FtZSo7rza
         oVrQ==
X-Forwarded-Encrypted: i=1; AL+hErGvBY0kZ6v7T/H+0NDERGhfGcnwMMIAbpRZ9me+FlqCBzkeWBQN4EMrkr87Ki9Z6aCs97QSAXDwtWoty3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCX/CAGYfBb7P3hKV9wVyD2Mnq0FsrFC1PIswO+ofMVci5IzPM
	+7saoEiq/m5wP/NI6LtcMtaKWK/ZsoT7Pv4vItrngdMotZBZtQQJsl+llHaYjvaLjjQ2l/tAV2t
	PU1M5sT8JzoIEv/UgKM0zzZGLjkpJh/U=
X-Gm-Gg: AZFdTZfSavojww1y7isuxP2JWfJ+oNG7VtJL047tYnvaQBFrzr8jRsRHH8wCJsNGF7l
	t0AaVp2UG3pm1qNruQoiaLQTSjAsvgDGaFxgvAtyuUO8MtI24UcIt03Px1FysKdl3FsHnaZ63nx
	zW3m9HLUfG8W84kGh0nFvHyi2kn82/sgVDz1Zzcj8B9bk2GB+Uu3ZVkHYBR6NQqYaQfIVbUUW0C
	KPFzkM/OMhnGT5fOXzKeSt73Cxc780o2uGP8VUzO/MrsplWvz76P4XTionjauT/0liqJLNtNhNl
	/Z9t6ptN2wYu0qvjA4d2pmUMMiCxh2zLI1ODMntIBg7nN4PGJCg9Xov020mu7YwgXNjmI0g0aQB
	vlJlngs4GSILz1e1vLCt7Yn7tN9vj4vlnwMBgJASvC3HalMVU7y8D42x9QiTNUMZN345QPZvv5u
	mcZLussqwlqKcykzn6CSxF+kbTrCFJ6WtJbrHds46+yAkldlvTadofh8WK3v8up2auZvoVyby32
	MJO+hKWyfTphi72ALfH2L43VX80WFZVm6BxyqgDUuiIzV6kdrOH
X-Received: by 2002:ac5:c76e:0:b0:5f0:2897:6e96 with SMTP id
 71dfb90a1353d-5f1ab6ad8b0mr1690982e0c.19.1797436904647; Wed, 16 Dec 2026
 08:01:44 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
In-Reply-To: <2026121609-stinging-audio-9594@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 09:01:33 -0700
X-Gm-Features: Aa3M54qq5IDsMjV5-nj5Mez5-tct7hG5Y5C8uskmpAssi16BHCmswyltIa5GpGs
Message-ID: <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jisheng Zhang <jszhang@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:52=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 16, 2026 at 10:45:43AM +0200, Andy Shevchenko wrote:
> > On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> > > This series combines eight previously posted 8250 submissions and
> > > applies directly to tty-next.
> > >
> > > Patches 1-5 prevent a reused port from calling the previous driver's
> > > divisor or RX trigger handlers and fix baud rate changes on busy
> > > DesignWare UARTs.
> > >
> > > Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
> > > account for dropped input and fall back to PIO if DMA setup fails.
> > >
> > > Patches 9-10 program the Renesas RZ/N1 UART with the length of the
> > > current DMA block, including when the transmit buffer wraps.
> > >
> > > Patch 11 accounts for completed transfers and stops DMA callbacks
> > > from restarting a closing port. Patch 12 lets serial core shut down
> > > OMAP ports on removal so shutdown cannot race the first open.
> > >
> > > Patches 13-15 keep software RS-485 direction changes in sync with
> > > the transmitter across timer expiry, DMA flushes and live changes
> > > to the port configuration.
> > >
> > > Patch 16 blocks late TX starts during shutdown, honors the RS-485
> > > post-send delay and releases the transmit runtime PM reference.
> >
> > It's already like 20 versions of this series and still counting...
> > You need to do something on your side to make sure one of them is
> > kinda stable. Before doing that there is no sense even look into
> > them.
> >
> > FWIW, last 5+ version of the series I just dropped from my mailbox
> > without even looking into them (and yes, I was right to expect more
> > to come).
>
> Yeah, frankly I'm just ignoring these as it seems like nothing is being
> tested locally and they are using us for a CI service for some reason.

I have been testing with local sashiko runs as well, but it doesn't
seem to always match up well with the public version running on the
list, that could be due to different model configurations though.

> Perhaps a LLM gone rogue?

You asked me to combine many of the patches into a single series which
seems to have made the sashiko bot more prone to picking up additional
pre-existing issues in surrounding code. I had kept patches split up before
to narrow the scope of the issues sashiko picks up.

There also seems to have been some change recently which greatly
increased the amount of issues sashiko seems to flag in general so
patches that weren't previously getting flagged all of a sudden started
getting flagged with new issues.

>
> {sigh}
>
> greg k-h
