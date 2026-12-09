Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796859568;
	b=kqXXHKs3BDfPGj0Sb5vweisd9MDN3X/rjK+HqXiFE3qBVuQIw0RSYc6nhfQxlA4wKL1/
	 hsbfdLVrhwbb5ic7lJV1lmoRQHp/r1k0ycdF4pQq6V3E3Qsk9qeJouD6sLl65qb97KFIo
	 QvoGWkvRE2WDwfhVWqYfNIeyfoajgxdG1/bcFmzdC3wqHKlGae35qZH6MNAwlgZjBGeWK
	 cBS7vqPnpg0knp8GmcaPBzXOHFIWlexIOUwIMkmicd4BV2S0FQqrPmKgi9zteZ/LYFEax
	 1TdZ/PPYJwnEyXrj2X9wl5tftxAuU2qBlZNqNyNG3JRKOyoXUo34/W7maRyrk/sbmRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MVO/1IbGNQafWR948CcuQW+FVVUFIYXXCRlc0gti6dI=;
	b=49Y+QK9DDNl9YijqEwNgWcv0NWnKgXXAjSJ17HadXAFfDUG7X2mrw5+q4AXmYpfTtfnC
	 /cgRZbCz75SDYdyr+hOBM9lne8S4zUfcGx0jZK/BTQvN+nqAOBGj14JszZKDyYjN+Wa0n
	 UMXSTOrZHkKU21yMCudMtvUSfIpOQ4ZmjmNq6eQgJOYNcpsHXzrcJ6VKCUeCwMFlWcDHP
	 VHjrS+CnsbPB2ytIWGdSLK8YugW2XfUUwKF3HHXvHIyGGcl3hIf7S26Slk2/3Tpc8i8b0
	 5IONAlu9tR1jtQ419ST8avIqXchTrlNqs1VYoQzjisPX0I1ndEgEEAAc49y7O0uSDNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WaMG5F5r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC7D606A31A
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 23:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WaMG5F5r
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so2445718a12.2
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 15:39:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796859567; cv=none;
        d=google.com; s=arc-20260327;
        b=hBWztYBZ6ONKotn8lw4FVdPGXqc2wFlyZg+zbIo/Vu9qzEVqEBx41tml1/NgN6fQNu
         7DD/03ciF4sM0Hj5IKWjnsUG2k5XiSUL1Y4nuV/aK9X8vPJFr5IoxIXzyXQiG97JDlbA
         yJ2FvQAwfZxUn3s9heluPJ+ZP8jtMP7kdq9xtk5TvLsLA7lBKJ+rJ2uAL2IEOJiHPAdG
         sJ32fevo8OPluFBfcyu+RCS4x2bRiKU5NmsraTZ9l7MVSN0sEm8sdkBbozv/13ecEj4X
         vYU9CpByTg6FdU+aunPHwvv7hlc63B5Lb7Kcb8PfWoJZaPQ7PfsbJtTTpMPCzMYefrzv
         iqYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MVO/1IbGNQafWR948CcuQW+FVVUFIYXXCRlc0gti6dI=;
        fh=/QP+n2O4Hyc4wPS4zFFRlhIZQ4uvqm/l12+HjjpmfsY=;
        b=K7Q6zaNvU1EAjswHk6+nsMrSvBEsiXgxVugFd29iKcC0eHkoo6Tvs3iJq4xbgIJXxM
         qoUC4OT/4g12fyaYiXB3qnMDyDroMUgYR2fRnU2pI16xtQFtZc0ngU1Gw3Rnon38mAiE
         Sr74Q57t3jxTwLEsat4HdRBPQqMqGsXoXeTrU96TIROLH7ac3FiqWvlScpiA5yzyo16Z
         LGBj8OKoDgKuWWtZBqkcMZLjObEnusbe9lMtOd8foOY8KUx7pnBZkVsRV5a8c4/lm1Kh
         K4TC6xFiueKGmX/x3T+XZVJJtpoBcLMdVD8F6MW1O3a7E4sLJ94PkX2GmiEpPs4haXeB
         /G0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796859567; x=1797464367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MVO/1IbGNQafWR948CcuQW+FVVUFIYXXCRlc0gti6dI=;
        b=WaMG5F5rRva68uNXG/ze+HdMFaINigs9bhthYHtu4KvnZf3AvPFBie6A717X411pUw
         x4M9v/HmjPmEGMusHxTSSdmQUKCQqKFlwvp/knCbXZSqk7NVb3lWQoPraBK/Jz4s9enf
         QNs4VxtWacfDUt+6c8gYtP9tDMj8W7VdS/LyMoMvw1pWSLRdGPBAeIiRGRB7iI3rSJ2o
         3rg7gpfPeKaHQLEWmun7+LaiLpRWA4lEx8TNe9U5w4iFNtkd83vIXTlvEP8ygFrenFcE
         yMa2HGYkpveV8iaCjkHDA8OnRdO1djxdhiILG5fjOrrsw57nhvBbleOfjhfihUvJluZy
         lZHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859567; x=1797464367;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MVO/1IbGNQafWR948CcuQW+FVVUFIYXXCRlc0gti6dI=;
        b=ebTQCiiFa0w2xTzwPTF+vCAHN96lEdsaRjZ/6EzfIb3lHqeGm0H+FIBGAvaFTMmTrL
         VgBd6aUqYyoTaMoobWt9BbncwaQ49SCGxZVGOSFoHFsQfKZMQm5n8qPbS0J+3K35FpXI
         +/D/eaketVZMaFn8oru5HerHsv6wX0e3Wg6VeX5J8H/l7fY18ePbgghi1jqLj9r0ECjS
         FZqykVnSP3O0GB0LV7oztkggYS0biQ184EVQE+TjNYFGbm8cs65/TkfUik595AGwTHUQ
         M0J49SO9YwydKQXA3KBI41ESBJTCT1lqerCPA6/dTU9y2XNQJxBeXt06YFSf8P7mX2iJ
         6SMw==
X-Gm-Message-State: AB4q+uEgOLzb0B4H53bN8Ayny1I80IL+TDCfqwfaFfMpAw8CGXN/yGPq
	gb+q/5DHL13AdhinC8pnJwkHerzfN2svuhmlJ5nAVicNV7STdG+AzVe8ZG0WnU+hjMjnSCGQ7Er
	oR0Vg4+cZwODTDDmVztqmgXloMC8hGLTdDXFn
X-Gm-Gg: AZFdTZdXJ0rc5O2GxOXnZJrVaJ2rTZ1wTRjnc9rI3GtB79umuS+BQsww1mPgfZZNIxb
	vLaPdGLeXbVzVNMalxJO+pQ+XppxTVpEfSmfj3VG3r3DyWCsp8GBHAZ5nN1q0VuAKa52TOCvnnp
	51idMVoOInJmME2cd7vYhEQlH95PtF+43kZCA+LuMvUPZOUem3vRP6/rVEM7xy15q/DLAhfblAr
	vt33lopFBoqVlNLD0HVpBYrouGyOCcfQIuaxbe6Qs1v1oOu6jJqHZduUuIHjyvcXMvnLtJ8N85m
	+T95q6z5czA9kJg/BW2wLqX012TLFeV83txr0G28I+rJOfakaMEMHPpXE3TSip2tGU0GtpZjeB9
	RovSCjroRZFC2k32iXC5ePH1D19FJJja91lh1ndNtzeU7UD3oZc3Uiv2a2+cWZr0t7cQmgWLqeT
	J7Vy3qvO3CCSnjGo7Bnh2bPrJ6wXqXG9SIT+t0b6cauAd1RkCWDcdJicxVPxl20S25HpqOdW5+O
	eK2Dcq4rBfa/hfJXp5x5zCf8YngtN0+4fp0ViZdJvJ00GxyYw==
X-Received: by 2002:a05:6402:5107:b0:6ba:201b:ca31 with SMTP id
 4fb4d7f45d1cf-6be5d677a2amr2511694a12.6.1796859566636; Wed, 09 Dec 2026
 15:39:26 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209222517.14081-1-rosenp@gmail.com> <sashiko-outbox-259803@kernel.org>
In-Reply-To: <sashiko-outbox-259803@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 9 Dec 2026 15:39:15 -0800
X-Gm-Features: Aa3M54odQn5sKSHTr3y_Eg8sA8u1tO-nUxdNglI5SJhp4W0FbWuQSHG-pOk488U
Message-ID: <CAKxU2N8YBFfCv7F7toyQT0dhcX6odkZ4hkPRXa8TJGNNxr9aAw@mail.gmail.com>
Subject: Re: [PATCH v2] serial: arc_uart: Use platform IRQ helper
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:35=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] serial: arc_uart: inaccurate commit message claim on
>   irq_dispose_mapping()
> --
>
> commit 581a0b352af740d68e1d8716c756dd923a8d3767
> Author: Rosen Penev <rosenp@gmail.com>
>
> serial: arc_uart: Use platform IRQ helper
>
> This commit switches arc_serial_probe() from irq_of_parse_and_map() to
> platform_get_irq() and moves the IRQ lookup to the start of probe.
>
> > Avoid calling irq_dispose_mapping() by letting the platform_device
> > machinery handle it.
>
> [Severity: Low]
> Is this accurate about platform_device handling irq_dispose_mapping()?
Only in the sense that irq_of_parse_and_map needs it and
platform_get_irq does not. Missing irq_dispose_mapping is
pre-existing.
>
> For DT devices, platform_get_irq() calls platform_get_irq_affinity() ->
> of_irq_get() -> irq_create_of_mapping(), without storing the IRQ on the
> platform_device or registering any teardown callback.
>
> Neither platform_device_release() nor drivers/of/platform.c calls
> irq_dispose_mapping(), and arc_uart.c did not call it before this patch.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209222517.14=
081-1-rosenp@gmail.com?part=3D1
