Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797444537;
	b=lZwMx6ZzmSq7n6P4eP7ArrQxWBE2ImkElbVN/vYJFSBSUUsXlxtGbzb3TqLYoX1x3emm
	 Imz5UrpLMkMTUYrWmDbsRymD5+n1E1mkJ2UyuYy9QSssh3NprTL58M/3PVYa+khJxREu7
	 Wgdke29grz1J5QZhD9MDWvRAQMDy2E/z5+w8hlrA38JbBG6mGd+3hQ7wdJS9rWPfJMIgm
	 JaepQTHfP9TA6cIieLsBsAumn6/c5+0vuyYXqAI0NLPlTifwEaUGl9qBp+ACJYydYRaRJ
	 /ODuMXX4If+d+sbp4HBYm8uiiugaKdGRxkMh0HHlSeibVMhSvcv69w5IYqOTHSECTVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
	b=r8hlO3vVay9764NhlyiyBfJ0UejvwacmPjbOsAcJAdWZouKGnndOJIwkp2t8+j+baYZp
	 D70pt/4mSXiis2Em+b+0vJnqan3ghjEJnDDzedN+heXHTRZLwy8R7fpJ08Met+9qhs/Ug
	 l4OeyA0IXL8I4qcQHQPfb1ALpI17Q3j0ZgsbxOUPhNAZ9T5ksEVKo0OURmIZ0rZzDiW6s
	 tSE7xaKeHJ8cvbUNKFG5CYclXW5NchsLm+iRVaahqpE4vZorUPzPxHTa8cLbOi5ac0pr5
	 1FeHD5LVqlxn5NTm7MFJMwFyr5DOKKji0eG4VkLamQcDGOBiFvwJE6LRQrxL4/j5wYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVxLnsJl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F694606A683
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 18:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F694606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVxLnsJl
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f0394b923aso1297311e0c.3
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 10:08:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444536; cv=none;
        d=google.com; s=arc-20260327;
        b=H7aIZrQpjymKk0q7DLQp3Xhmm8Ha8Z6IbA3b3/Xpyj4JwbOMt1/tWvcGtT1tTAxF4v
         9sLNi0V/eYdglUas/M3q8lIv8K5xBskxzhsqaxgA0RGSZq4E6p2xMZmYGatJeX6kuSMk
         jrGYD2zZ2BEu/040Kmq6K0VFsN+iDzpctrE+HIUVeTTTu8/Iek0ccJ246dQ7GhJszKwQ
         HacPap6T+Pd7zxHBmztmg6m48XZqxAb55j1rzSCBkz7Rsvc11IAamSwVk/0b8MbCOprJ
         T4mWk1+pFcPVfnSjbd5irf0/Djmh0dj8huaZTSUa8MBR0Ltw252Hf/9XX9KqiVJcpidb
         Q/pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        fh=NBzhnBDgiM1V8UK4CCJN75IPVnt0q+E36lHsjm7K4bQ=;
        b=qaPpQpNLvHem9ksQnHoQyQMDOR5Bb0NVOIyZ1S7gIPhOo6Z8q8DDLEcE7y7oJBTnpA
         MYUQX7R53YZqZnVFW1DWRRsIps2Tz0CZRVrfJBb7z089Y8GTWov5g29K+2+T9tbbhoEk
         EsqiC9owcUWAoJOB2CxRxUjB9uQ5Hw0ltiAu1aLe4BYrqH0709nwPGcfF8JhfpHli2fn
         WjMDfgZIt2mPMW4c/h3/0B+cZeuYKJzH2YsvIO/0pMXPMSADPy6ZC+RanJgIXBU4DvQ+
         Q55wwB34CySRkWn2a9hE+OIX3WEiULqWzJpu6JvorhKsmsRgU/uivbgdWSVkbe6dU2/t
         wJdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444536; x=1798049336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        b=iVxLnsJlQdQPukAEkRUDsqXzWdhQ1BTUqzU5mqWIC+KsHd5PCTzCJoDu7ZpP8lkA/U
         16HYdqL9G9IIBe++NR/6zXSgEkvD8wvaKZXQDsd+sJQxX2TMszwW0GhK6noEnKbYMHlD
         FP4C4+bDejHfUnCj8DIBo7Br8rrLadVpoItQxkUPNR07EFiHi6GD4nkt1nvoYGRHe7Tl
         E+FxV0+ydACcKUmd08IR0trv9H4kcCCuajkXznePjCtvUlE7p5aUSVcCOYhgb4jJvpoh
         FkuxiB5Dagb3//krbyEzvfijQgnymbWGwOUanVLS2H2AhA/WSNw4GXacdNYb3sowW9Kp
         2JTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444536; x=1798049336;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        b=BSJ2U8HECmE93gve3ORJYUGuI77X0no1zuREJBDDm3CN4eNQeAyUlGvZWDJ6gEfsp1
         uwhBrcxEYCjG82AEEbV+nZB/XwQXxVQQXF3mJ6xC+WLPq9QO/aXqrWWNOyqVMSVNF0RH
         cAWU07oAgVxLtN3u+UjGC/i7pO8ZPJGFjtgZp+J+epOMD4mPsiNXr5uIRgXBKbxOX3ln
         D3WKpiVpAHdLQoQmP0P5m2HLhmkksmdGVXFj52MkB83CdPm2ywfWnGFyvwqZZpneN1yg
         1PJSV7i8kSWvSlUzdHRTPwHJ2xfy5EPTVTA4YHnvHvUSP2Cwwv8eIodDkTNUtTlX66pM
         n/ww==
X-Forwarded-Encrypted: i=1; AL+hErH0aOkVi8oUVSsSkKJQ1hBEwUa2FUoIEb9wN5ektU5Xd55qCpihcxFT0lClKkY4HsMrA8HGMEaow8gwHGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXcFmjttXl/fd6IpckhA+14zYs1ay2JriUT56IH6TXFB/D2YPe
	uLdUVkCk5+jkKutaWd7j0A4LZoaIj7n0aMZOG6qFQpSpYpiQfv6uYjPwjkF3IUbnHOqW6tfmNxs
	KzD8I0arsE8PN3I41HkPCqSFH151I0q0=
X-Gm-Gg: AZFdTZdoCio44FjGhqvBzD//U8o/DyHcNjqZfaW1A/C1ucjhAP/k/bj3lcf3TlA62LI
	Q3MxUeTi9Ni+vmGKGSVIHTGJtC0/tcrL2IBIMxqTl53rVmFSj2i8qFg/zzWx5mYD2RrZXWsOmyQ
	PTNI5dxfC4IRd13yRFnNkNI5lCA9jQGijdJfvGN/ZeZuOv3yZKOmfu8Q2kWDFUA2scuG6EFJUvD
	HcBvcM6KZXUsyweyfeVlLZMSNuMDkHpgnjT26I6oUWitVd9TCmvSilMg25don0rBT6ZTVntU0Gy
	mLCG1TIAm8qx3Kuuq/x4Fr1ZwQYaoTD/n2Of8xUipzIpF8Kspmmi0piy9+viRY3MsilJc0h7i9Y
	WXUD3E76wH7MBsDxTdoghBphQYkA6GH1ohbIarw8B64ZJ8ZV4DZqUPL2FuqAIdD9wghYItjA18d
	UPq+NzVmcdk70MLPcEfKeT9DyHWjOFkxfqUwOMeXmgSntjqtv1luXVbhTS0noyg5GMvKoPFHi1q
	AvLAftHCGhOKeq0A0u32uNDMeqZ1DdlOI40Vf+MNQP4glnzGSfKKkGss7C0iuHXr7+8RsUMhMI=
X-Received: by 2002:a05:6122:ec2:b0:5ea:d03c:f0cb with SMTP id
 71dfb90a1353d-5f1ab2f771dmr2393273e0c.0.1797444536185; Wed, 16 Dec 2026
 10:08:56 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com> <ayJPtwzHK0gRStfQ@ashevche-desk.local>
In-Reply-To: <ayJPtwzHK0gRStfQ@ashevche-desk.local>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 11:08:44 -0700
X-Gm-Features: Aa3M54pWphfkZt5vxP350BBnNE0_cgoucvG488XD5WIxwn3TtEzCb9iECh9RhJw
Message-ID: <CADvTj4qfrLuBYfNFr5TLMKk9WQYuywJZuniFjCEcSA0xTOPMtA@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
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

On Wed, Dec 16, 2026 at 1:45=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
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

This particular combined series has only had 2 revisions. I think you
might be thinking of a different series of mine that was also 8250
related.

> You need to do something on your side to make sure one of them is
> kinda stable. Before doing that there is no sense even look into
> them.

Yeah, I was trying to do that...but then I was asked to combine them[0]
which kind of broke Sashiko's pre-existing condition analysis. These
original isolated patches were fairly stable before they were combined.

[0] https://lore.kernel.org/all/2026121411-guru-parted-a57f@gregkh/

>
> FWIW, last 5+ version of the series I just dropped from my mailbox
> without even looking into them (and yes, I was right to expect more
> to come).
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
