Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796636659;
	b=REB2o1hEYvZ7OTdBa5Lod+Fma4Ns103qtM1DrZUaYXjyLV/Kpf+LR6vnRS4TjVZXtEdi
	 UBCFh7IWhYHa1PKJaeFXK1c9WQkw37ngsmiy2JUNXfVC/0O/Fq2lHjiSPXYOejA/vNqXw
	 6R5gH9sr4QiR6MKKZ6ZgQ/6ldjeRwUtVSWm6iyxcGCUld6uFzFkWL7OPpZTYUvR0/G27n
	 BR4RVwxs96bncJohPXKtTyWSP0dM/ggDwDEHprlgo4IYLoT+B8wEZeftIi6QE5g4T7Qze
	 uyd7YtUtorn38Pg8WiyweZ92W7/JXwU6gQI2edPMEXhvrrgR/obT6ouZ3dfr2vv49Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
	b=YjQS1lJByd8doFoUxIzaUBGdLDnCMUmR+Dj8DzRXEZnwNoCYfYR6JuUwWUHoZlG29f8K
	 3ReS4/CnP2l6CJC35qlUlu25qzV6pO1LrDJxH1Kb9ZLbpD8es0mQMJSAi1uQlsgOs3avU
	 uwXkjL79MZDR+3g3G0cciMc7hto2JmkcWqrSlFUaoskkz58ksO3mnlBd+95hhVhcTatvJ
	 NYU8C1v9fn2yDwT9gXjyuAbu0LeaWi2SZurTQHwosCYW24LYExVK4+IVfYazXGrs53cVf
	 uNs8oo7OlKeJODngBlU9Qjtk1fhLUtdXvhMDFkl9yWlCh1LeFzIl5bX5AIctMo/9agQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Jjb6PA/C";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D132606A322
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 09:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D132606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jjb6PA/C
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552751333so126297366b.3
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 01:44:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796636658; cv=none;
        d=google.com; s=arc-20260327;
        b=iprlaJGd86VPapG+dpsqu2qFx0IzrSkRhX1m3MKt7bhKgGIV74O1HdnjOTUt2M88R0
         Hxi06Teo8Q1v1WPQnskfdd5d28b+zelZ3yYo9Kpyna7/naMnudKEY0N9EX4WCuf68hx9
         umnv2AsbvbHwQsHKtsUnutr8YXvc+wm3Ahcq1yu9ADJP+Virt78y4n5aZk/oXC1Mk/of
         Q3dkvADFvc1tJ/JTXAtgjKV9mwF7YK6HzVU8RySYRT95ntl9sTYe+6TERzNSV0/j8jde
         vPkv8adbLOTxjCTPdSGtROq1OnwHXQkCVbM/0YdbFd2odZoshNmYyzM86y3jJacBbQQZ
         wt9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
        fh=32OdSjIJbeYIzbpr5lpXULqTNpJDS+Z9KMvROQTqHEo=;
        b=Xiuh+xrGdSw32V5t9OCKJhlNQ1wQchnzutMd8N4x1/+rbf+aFcwqzo0ljtQvNuLWRd
         r9qzx0zynl1xJ1OX70hoSIOcvinss3LFfnsbkYxNxPAyv6jPFHXXRjjxuC8gDPbWV1Jb
         Yh1Zc5HvONu7gGfkG5ZPtkPhl1H3jBA8sg4gqzXliqY82+m6B89AtysYh8tkBohAyOE9
         h1j71Jh1ZfbvZiizDWBxdOekxHlsrP8NPjsXkKdI3xlULxjIHLnhX74bpVhIujAD3ecf
         AvAcxKv9GyCYo/tF70A0AvtSO5acnGG0pDwyFBFPGRoOXA+6unlhp/aMl0CvK+kJbEAa
         K0MA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796636658; x=1797241458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
        b=Jjb6PA/CIVvZCZApzHQNRWjoT1OVNaKp8Twu3PRrKw7Bz6GJeOtnlBBxOUg+F17Jri
         TZtIuKPw9CPNEvR8pUd+Pa8w63y3j9IJI7I5OqIUbbYBX0XlIXgKNAt1hlEKBMk9zAQl
         lWalWWzO7D3vFU/2YtyYwprgj14s1DQnUKS3OvCnlSOAyN7GXn9LSaNrJE87h9IIqlqA
         R7pRuHtvoWz/Pj14MRsv3hgnI0ZlYn+rNamGwGIVWKhSf6Ak3cYOLu6En67gvs6H/syh
         8mxaOJxZBsFxVUMFKYTI9P9eSFlY3BXbVHVk0IC38Gqx0LpJEkLPt3PhRurryUI0XTQd
         1fNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636658; x=1797241458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
        b=sAgaGLpZckz1VLqwINfPYNR2A+6l/6FyZqK9kBHK5hUdQyn7rkKkkQQdNSSXuh6NE8
         6sCr0AXDx8W6LkmULfKc4PD0LyTNVy69mgDX6gmUcX86i2aV2IAAfFM2ajluYEAmV8uJ
         o/ew43CcTN7VU3DFCRSND0MgzrWB+ssygTmBgdhp+t9W+R96SUy/k6gpXyWtWU5XOs7a
         Q7+wosqcy7jxTdAIDSHKYOMp4sA6ihU1AAVq/36gGg0UxThJ0Ap0+NNg9xj93FoxZeb/
         /JxN1MWm/g4DMSgYPJ39ZnO6bfLF93iLRKx9TKK1rRfmaZcreUwZPLWLw/YcBnTMgfav
         V+VA==
X-Forwarded-Encrypted: i=1; AL+hErHmcVx8AzliJmeBpY+No54VAaakXKP45VtcEzTsHW5KUpZHKUR3jR7PMLq3d41zkos4FV5NL0Xqc8IIpkg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+1Ktt4pTYuJ/OX9f+Z1bGurx7S2q0jZe/mDMOxLegEm+G5Ad3
	JwWE6zNIDMqDmtytNyh9hUnCl3G3zAvJrleIXOJrDzMSTL/4iM5dgOSH30KGfAdHjYeXf6xdmuX
	1WLKKImAna+wmo4uvcego6A46J2FstnokJ2dCK2A=
X-Gm-Gg: AZFdTZdUVigT3O/dFtMUTuG7kF5B8DK0CFioA35jJLexh6QZIsZW0WhPiJrkhQFsZYS
	gPywKHs+pIJIAm/jjhkVLpI2GN1fiaWsoHmKg3/yFcB8+l4+aJq7Lpvpa8jaw2y0IOw3XpALAY3
	EofcA1cfpg2TrYcit4PPicdVi4OpkW5ofXaD7l7aW0y8n8IKY63gAOGAyFVEeAuLH4a5fDwWPiU
	4wJOOOd9kF3t4vwr1IxzDX90O2liluHtG2Bz6Riuwf3Ippq2A79fBOc2ItQYQCl2PMV4uC0Fsm3
	46lqc4TLszkyqQyG+M4Vjk8AkG+BM79aYnYAktNqmreQtUniSI6R4c/BxKbWs5/Gewx2vL9HyK0
	58nXKq9LurhX32qaIqL1t5zQt7tNGf561Jmmn/P3Mt5uleVgcPdwj6IbcsV3CIIS86UhcmcLPl3
	QA5DKGoO6V5lCq9GObWqHPIYkKpbo2hxN9XQ4gy4oZesUO
X-Received: by 2002:a17:907:926:b0:c54:e214:d303 with SMTP id
 a640c23a62f3a-c54e214d470mr273494166b.31.1796636657770; Mon, 07 Dec 2026
 01:44:17 -0800 (PST)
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
 <CA+=Fv5RN-LnnAbR74dHLc+htqiM37RnhV6Qsfp8cZW08Cb4YsQ@mail.gmail.com> <1bc856e1-2970-4ed9-ac15-bc87fbf33214@app.fastmail.com>
In-Reply-To: <1bc856e1-2970-4ed9-ac15-bc87fbf33214@app.fastmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 7 Dec 2026 10:44:05 +0100
X-Gm-Features: Aa3M54rBWqGu8SHir7yTTxWZvauPbmKsBo6eC9ey4cU2Yef1o83a9woKyHX91Xg
Message-ID: <CA+=Fv5RYvo-QYc5i=nhyiJ3j_6Hpa8SiyE7pz6AcZ4rzyOWcOQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Thorsten Blum <blum@kernel.org>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert, Arnd, Thorsten,

On Mon, Dec 7, 2026 at 10:36=E2=80=AFAM Geert Uytterhoeven <geert@linux-m68=
k.org> wrote:
>
> Hi Magnus,
>
> On Mon, Dec 7, 2026, at 00:27, Magnus Lindholm wrote:
> > I found two things to fix:
> >
> > - SERIAL_8250_DETECT_IRQ depends on SERIAL_8250_LEGACY, but the new
> >   symbol is SERIAL_8250_ISA. After correcting that, I also built the
> >   full Alpha kernel and modules with IRQ autodetection enabled.
>
> Indeed.
>
> > - I'd make SERIAL_8250_ISA depend on SERIAL_8250 and keep the existing
> >   #ifdef CONFIG_SERIAL_8250 in jailhouse.c. With the posted patch,
> >   built-in jailhouse.o references serial8250_set_isa_configurator()
> >   even when the 8250 driver is modular or disabled.
>
> Indeed. I got SERIAL_8250_ISA=3Dy with SERIAL_8250=3Dn.
>
> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds

From the Alpha side, I like moving the table into the 8250 driver.
My Alpha defconfig has SERIAL_8250_PNP=3Dy, and the compiled table for
ttyS0 through ttyS3 was byte-for-byte unchanged with Arnd's patch.
Thorsten's shared constants would fit in both the common table and
the Alpha Super I/O code. Would that combination work for you both?

Given the possible change from ttyS4 to ttyS1 on x86_64, I'd keep the
current probing default when moving the table. We could then consider
changing that default in a separate patch.

Regards,
Magnus
