Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796942982;
	b=AoR9DuJ66Vu+e9iDugHW8lNdSVRvdnrw3gi0gkcTX3U3svV53G+xeC8oawavIJjg1/ey
	 Fb1E9CQylJjgjBnPApWdfcLNKegrxR9XOKaCLsZDqYms8wZy1KkMKMskpR0ylNFJALzKO
	 6a/7r1UpRKh+bgrkjDmxI0/erlw2RkcWqoZRNI5R/E4CAKKwjKh7y5kCn8V7+sNTBWdeK
	 BAASEx7xGT3M4TaA5DHTDSxaUTSl+OGx3YkpxWVwnFBS2hChEHqW0ZzBDLpCig48q8iaz
	 fVffVG6t6Gt12f4mOhXIAnVvpIVAgQsWYSZgGXzaTdjpGAanP8Mf+TioumMjojCeing==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
	b=pfM5+gG9QCQ2EnZWE25lbaNq3TFY3c95LgMtwVNTkJcuRfchhlryEZlZqf6T9/Ps3POG
	 J1K1F9tWjaIyOJJzNXnzcmFOg0PSw5A69BHe9U/IHlPNz1SmIW0jZz8iP+re+PkbZfJmR
	 LTNC2SmXabOVnXnsoLwgOr6QBjNh3r6qDX9+pJaI44mvcow7cAZ1+vjDNYnjiybEv/mlV
	 h+I5J0o2woyIXSTFHO1WOi9t7nj0/gIyosLA18/++GSZG3aN1iRh6UuzOLZZPQzvd0PWN
	 U/1ib1CULjECHJwqMpkshC6p6PepncWk3uQE8SKPCKcmTblyFtWCl/hprMeCRrU1V1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8ApKH2y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F168F606A32E
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 22:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F168F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8ApKH2y
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5552e47aa3so13796166b.3
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 14:49:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796942980; cv=none;
        d=google.com; s=arc-20260327;
        b=cGZv90cORB0nXiutPr3A5VbUkXjW7Iu6v9oCRJfvo7c8Oq2Ss7ZWRPI4Z9HBwvaDZL
         vVWItEOME9VDUEQKwivIyKNKD5sVV97cN8F8saT0mqsxv5CDAVVkfETZg1ht+dj8Iukz
         H4Df2dtmaPMGlIYt50VmkkymzZKFaRslVOV6Fl6IjVN29VFkAgtISKD0xKD6y3sCcHUz
         xtWAtMsWDEQYi5gAfjLQbB5x1MHmL4AR4hOMSCSZp+FzjqyTUfFE8QQ+1GJJmczuqcAp
         IN79sblN0Cn4RWXFJdri7+rSf9AC22FSg6g2kUojHr+r1vqTCOGGoVILt7desrucnITg
         00yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
        fh=zWdhOwBJai/4LLgsBXtmFpotGpxtEFeWJ0CJfVy6+qA=;
        b=CIU1a9JKjblol7rPVelgbM2Z+/5wb95P+NW2DzY5jMr4IEPQspLPbIHr2Xe22XRi/G
         Lxc+fCxz6IAQnQkQ6tdIENUugM8a/DOZMcdn4/WXl6MzspK0HAQjMMgINJYpQetXdCaK
         II+FbDN2gxZoJnaM4kckWBHewLAxRB8pPjM+KUrfIoub3eHPp8E4FS/A5pHb4ffWyJA7
         LUBnpi2IOoqmZ8A0ZDG2ouF8P6EAoZduw+PaI9KGdp6TCMfzQ44mJa3JwMBhsEB558VL
         rmu4+KT6PUd5jOMtAJAtTcyXDWkUBYfT1JIOCWGaVOlD/GUdeoA6mR/chyzm42cR++yB
         4QHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796942980; x=1797547780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
        b=l8ApKH2ys2BmlbjAZtey/TGmfFS1wrKAGe1w6JrgdIvWr2vhmc5TwDk/AjtvabwSgp
         +vk+NBjBW15uSv0EZlkbGmx4HP6ABOPUD9dj609PrHikkJJ7cVN9FwUZLleh05wR9+FY
         R2zInqPiWfNdOA/H8txr/Dp2fi7gx+8gJeizoIP1XZSrFrgGW8DKH5r3GIQ22aAaxffI
         jZQ7wX4Oe/B3j8K1iL4jUIXGSNaP+4wyFn/sHroFNQnRXGeNSMToZr0NtEvwud4yQlDC
         lsF+mKniNupoLCIeD4nilzzHfCAwXilLS/obQY3deN2bxCsLCtIMBL5arCTsS/L0qDdO
         YIpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942980; x=1797547780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
        b=PwSiZbW/XJig78gYPzysYDw1A+CgYOLUU9uGUPH39GjnKXWBeFre0EBhT8zjaT9sJd
         bN6l0ec6agd/hugPYjAzx0dESsD8Sh6dsos4dxj9aO21jb73tcjNVLno5RbOEnwPvE5b
         yPA4ZfKJ73TsbOc9rHc7SrpSVT35HWqZ6op7FjBTq9VA+2b2ZRHLmjjXfhItR6HKh1wO
         wMipoKMpCKxGbEg6wJV8tpBn8q1S2z4meo9KMJhRkIxfgQzhB2ISHzO0h8D0pO5f6S4b
         k/dXjx4wiX4/LwsaJc4EeLFIzU5KAR3cIr4lNlAgo60jpjCHRpAxxLqUGLWX5P9jGvB4
         UxlA==
X-Forwarded-Encrypted: i=1; AL+hErEwnLcvITDvNUwemjNBWZ/VZAe3Q90iSqwAtOJdyEZPnPkSBBieQdilu4bf+C5wY5sQkFIRzj9LSwWOqVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLq7ujeUtHqmLE8bFjWc3mt+JWoKxKs1t6YRld8Rz9++nFl91D
	MyvlFf+fUF2BXa1ZwGu1xLuUn8Pn3XnSvbJnXYVX44gXiqrjhV+CdtrZm/xIkBW9kqHk2YQiJ8M
	WNWVIk6Pf1WMmfr0czu2iCIgXhCeSKys=
X-Gm-Gg: AZFdTZeqLlPivBDQ/CPkDsTnk/hR/klVrYUq8pFnYH87tt5KugQZEzlnP7bgUJdSwAh
	/Z1wVD1ZWz23dqbhDq4uZ452hrf0DDOGAGnyR5q81kTDEoseCvL+ms0rwjhvF/Ek0UG6kQuJPvb
	YyHbIJcIBNlt+txXp7vmlkp4455Aie7/T11zqnMnQejF/SjALx3iSoqOcGZPdp5RAsJQ5ZSYJRt
	iXVor2KTsMZYf7KltqATEBGejfCx1K9MxdmezQNlmjIYm8ed8WjGnIA/mf8eU8Xib0lzF1tZtJl
	gxtcUpLVcuGkJsOGfroznI2JqzZS1+UXGsjdeNl9dIUpONNn8gcdGtySsrcnM5W3RvmV6j/xxtj
	cKwr4ZXpFvo5SrIwfzbTe+r7ay30fqUXDdcq5Uihv310zqExIpSosrn5BfrMAamTQ/i8pAyhE1h
	NCAw7Uiyoava3dhWynwcUtWRo=
X-Received: by 2002:a17:907:1c82:b0:c55:46b8:c9d1 with SMTP id
 a640c23a62f3a-c55d10f85bemr47532066b.10.1796942980061; Thu, 10 Dec 2026
 14:49:40 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205122309.104396-7-blum@kernel.org> <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <axaaB18hgF0mUc7t@kernel.org> <CA+=Fv5RwWN0QtAxY0sZZqC2ostN1rdozHxjQrH9ngjKdGDoZVQ@mail.gmail.com>
 <e0db8b8d-5407-4c5d-8364-9860ed7f4612@app.fastmail.com> <axfcBLWiTMcctQod@kernel.org>
In-Reply-To: <axfcBLWiTMcctQod@kernel.org>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Thu, 10 Dec 2026 23:49:28 +0100
X-Gm-Features: Aa3M54o1TzYEUGlOVPHsqRQDM4rBSetWt9oeCU_J9o6G3PpKS4ArjIGHfdrs-mI
Message-ID: <CA+=Fv5RwQ-F4DH5p=f+tKvoRoXGCZhGXkzxQ3ONbqaNAqzEyQQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
To: Thorsten Blum <blum@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Geert Uytterhoeven <geert@linux-m68k.org>, linux-alpha@vger.kernel.org, 
	linux-m68k@lists.linux-m68k.org, Linux-Arch <linux-arch@vger.kernel.org>, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten, Arnd,

On Tue, Dec 8, 2026 at 11:29=E2=80=AFAM Thorsten Blum <blum@kernel.org> wro=
te:
>
> On Tue, Dec 08, 2026 at 10:31:15AM +0100, Arnd Bergmann wrote:
>
> > Could we keep the constants out of asm-generic/serial.h though?
>
> The constants can be used in many other places, I just left them out for
> now to keep the series manageable:
>
>   arch/arm/mach-footbridge/isa.c
>   arch/mips/loongson2ef/common/uart_base.c
>   arch/mips/mti-malta/malta-init.c
>   arch/mips/mti-malta/malta-platform.c
>   arch/mips/sni/a20r.c
>   arch/mips/sni/pcimt.c
>   arch/mips/sni/pcit.c
>   arch/sh/include/asm/smc37c93x.h
>   drivers/bus/hisi_lpc.c
>   drivers/media/rc/serial_ir.c
>   drivers/tty/serial/8250/8250_aspeed_vuart.c
>   drivers/tty/serial/8250/8250_pnp.c
>   drivers/tty/serial/8250/serial_cs.c
>   drivers/bus/hisi_lpc.c
>   drivers/media/rc/serial_ir.c
>
> Best,
> Thorsten

I think my last reply to this thread misfired, it never made it to the list=
s,
sorry about that, here it is again:

I see your point about other platforms using the same port addresses.
For Alpha, the two Super I/O files already call them COM1_BASE and
COM2_BASE. They also share the IRQ assignments and parallel port base,
so I think Arnd's suggestion of a local header fits those two users.

If Arnd moves the table into the 8250 driver, that takes care of 2/5.
My preference would be to leave both Alpha patches out of this series.
I'd be happy to take the Super I/O cleanup separately through the
Alpha tree. That also leaves the rest of the series independent of
my for-next.

Regards,
Magnus
