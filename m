Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797773592;
	b=ZG9Qfg3rlUXLpsU+Kqv86T4d+UiBPICzBfClipLswWnaFtGLaCX1j6npvOQwBVrQhGh4
	 PCgCdi9ia8/gSpUnc4BCn3SNhKU2TqMrMUxtCYnw9cRgvXmArHuP2vPp0gdU3+oJya5sm
	 27UM0of9YDLCcNx1+gk0veiQ/JAh55sUryw6rnxJRU1BDjwjNnksWVg8U0SZ4ssyRzYfp
	 pO2BiwPuXva/1m+Wo+Tpdr/AQHnKOZ62p+yKj75tXpK3SqzToIlQUncrh7j068Tek5BYz
	 r/g9CWdi8p4HAtyFNaI7DG5qYBZ6BZPGw04hnjFdOK4l2LbixvEb9hU4zXt0ntAyzJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
	b=i71t9WYqQKB1Yd1Uppj7zNYIDEjgpZAGrdrgYqlmdBtY8AK6WhHSOHm5+C6nMvtXRoBo
	 wXWfAlVKF1AxgjlnyrVtRnWWGCMlGbU+fNLhq8D/xaIearkSCSApX+iyFul8ABzTHPArX
	 DzoF8XZkWugHMPtgQnGTPdxqI4wt3qokcEp4zbd04tULukA4Hqm45RFftOkdvTPanegS3
	 ZtPctIqFbBlOBqEgc9iBMgPE/MFUTawUQreIkUkVY9v243c3iW2onHcxDowRStfxNgIsJ
	 qnK5Kne9qztNejJ8y6EzV0T64fcLTsp9y1+iZHc4blFRGBNRKMiDYRpjr9h5Li+qbXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=E6EtSe9f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AED606A334
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 13:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47AED606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=E6EtSe9f
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ace304021eso34976321fa.2
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 05:33:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797773590; cv=none;
        d=google.com; s=arc-20260327;
        b=G7SRekq5zhEkI3c4slBGrszrwr6WgxZP3IS2i0xh1EX44DlbqCnUVLlpXgraB6XQfA
         tmaQ6I67V0IAI5twM97JEPWf5Dx1PMYAPC9mRW+JZZtzDluH3AFXP2kZR092ECW8DaLq
         LDkx/bvezvwJaP3wwTlBtCBwcNftYbpACyVRTgPlMAK7ryHvRIOaiAocoeBfXDScR2nr
         aRMvVzEzjEBclozoPeG/JmoZ/vIZQxQLHw3xAVUjFnpH11YMR4H8JuB0bZSi0CCbDXDr
         UiLxi6sxdvZ0KVUHWojwV00Kyf0ph/UwJZnEqtxhPk6iqb5xqjeGPmjuvN0HrqFcnMsO
         PZYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
        fh=6ghIdGP9znSdOdfkU56pWZt9wJ9qd8vESfhZjQMjbhw=;
        b=B+9Kndq6LWQOPWSmi1tmOF6ZvpHY+vKWuJoMhW/HL/kuw9SmgfJjvzra3ZhldlYLho
         efwpNPYnoZbQxE6gc+DdOVZ9hhr/QUfMe64+kbGiKIR+dzaD83itHiOq1KEUnsAlcwKr
         WekxJE+2J4G0jCvhT/7wPRSbfmxl5+jNEyxd1K/wRvSvGxV9aW9m3OED18IklfwClmTX
         E3r2B7c/4PKfIDqeXiZCV2jWL9mjfH49NqfBxTGdIHRnMd5K4IgWHCfsoShtheJNzR3c
         QwuOk16wiAzv6WGG8U42JKA4b5TTnt9Cityp015JNNU/ZaSKBc0WvAqlCWkt3NKi2kdT
         3ZRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797773590; x=1798378390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
        b=E6EtSe9f110pxl9B2uuOcaPrS9HWtgetBQm8KQuMZimDPY+RcAaSyBVBPVF9919qx/
         W3gI+L3dUpWhPbwo9dqeu+wX9Q4MKK03bAw/t6ZPCQ3vcfKoWKejtNFESbp/GEnOABdD
         1pIUA3OEiWwOYJO5D/DPnxaXwZtVvarfdJcTmTrAxxnO3gZwWrQPbJ4NP8O4Nrz36BKI
         QAOT35vbuQ6RACSdNi81F7Uv+XmtUrYaFNXKLqypCLOX33l+qAaC4H968D4uG3wP3R0Q
         aWr7+XEO5FfZZrvJ2qD5cfVah7gnBAkHtPbUl4aY86b2/huoXtXhcTWlirLF/1IthVVB
         urrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773590; x=1798378390;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
        b=wWPpW159hO5Zwu7EJ/2M4jR/uddcy8QHRzX/tsB2CFURzRrM5PblLm/PxLkJz2uRnP
         c1cX73otRe+JNZExO6P+bxGgWnLS1eaH/7JRD5YLkeDHJqxicuza1Y4jmp1/jHeucTWO
         XQgT1DRyv4JYnAbVOfdfibb2Xbf7TS+i/NuUt4g+mZ83/Ec2vnpw1uR063n/IcSwr9R9
         HhcgaYRtvYcobFjF8xfkLEkX2h9YX8ItAx43f8HtEwHMKwz2fWdJdQbEEEimN5BODovi
         jCUogvITuh8O98J7jNm1cGC9Urj9ovCLEgqlZBAnbiS2O25oOC10b3SxaxYYnyOjiIt0
         7zfQ==
X-Forwarded-Encrypted: i=1; AL+hErFBJ1rMAHJ9aff9TsrJJiwoow8tBK86YfsqsxoDfMbvvB7ghqzbVuTtk4cnGR4tx9ovrkhahTc/qai4RAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPnvR2UJl3mpdKJKnDcOxCGRK5Ymh8lLFb+khG2K1E6u1CV4ut
	PcQXGwk0v71+KebMJDxs3S09ogMKCkh81KOJaQZkxWq/ueB3kZVD1QQOAxgn4TrKIHz4IVf47Zy
	QvXDvoQpp2K7QA38xpwftzVQ21YhAmSNzE8KDEoPKhw==
X-Gm-Gg: AZFdTZcWJNEICAzw8kMbK4qdRI0mmXZOFqR7Fdb0G4pnCQ5hDth+iE5y3ArklyLlgT0
	oxeRDNnuApxFHYqFZUv7lvvKo8RULPA2gpPOfj6KU5IPslBrmQSGTES1UTUqwai5EgwXwHBImho
	Ibb5HQ9wtfmwv+cnzR13RQHp3VofR1Y+RLADjr4P81K7PwtOqPEJzZnGczRyZaDfF+SbFKuT+V3
	0o4I4qsUmKmWynQL2QS1XsJlIMvTcb/qI6IxKhbUdXla5xwCRkMliJgda7kGzyibIUyz81Qu4PB
	dZyPJ6e5COUAKZTlufPnQgM4+7HiqjyAVvIR/Um/XF+sGvNQTIqOnKyYKTrkYD3ccw4/ZD36WtY
	jZfSflymKJaLq3QiHNzafHum7hjHaQ++9vZrJL5syj5nA4ZGgdjevUTq1Ik/H0hDeOWKoU9gnNY
	AI7INjn+/l773qew==
X-Received: by 2002:a05:6512:3d87:b0:5c3:9936:bad1 with SMTP id
 2adb3069b0e04-5c580a43394mr1163515e87.42.1797773589814; Sun, 20 Dec 2026
 05:33:09 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121639-surrender-nimbly-dc51@gregkh> <20261216161551.1120431-1-admin@hifiphile.com>
 <ayK-cabdeW4cXc6n@google.com> <ayLBOfO01IvIcyfv@google.com>
 <2af4ce31dc8fabe50d7ce1c6c363a14a@gmail.com> <CA+GyqeY7GaS-teamGNV=9BGW3OSfKN3atMgrNQ47-6F994yGCQ@mail.gmail.com>
In-Reply-To: <CA+GyqeY7GaS-teamGNV=9BGW3OSfKN3atMgrNQ47-6F994yGCQ@mail.gmail.com>
From: Zixun LI <admin@hifiphile.com>
Date: Sun, 20 Dec 2026 14:32:53 +0100
X-Gm-Features: Aa3M54qKoklTATLbWc3aekh-aHm_Y6D2kYnYShJd9yrk3yCgf_QbJPP9jV24u7w
Message-ID: <CA+GyqebcOGmLEkTVFRBD1wJqu3AvJjmhLC3pwDeHNEoEV+T1hQ@mail.gmail.com>
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> On Thu, Dec 17, 2026 at 7:05=E2=80=AFAM Dmitry Torokhov
> <dmitry.torokhov@gmail.com> wrote:
> >
> > I put together a patch below following this approach instead of scoping
> > kbd_start() to a single device.
> >

I've tested your patch and it works well on both Wayland and Xorg.

Tested-by: Zixun LI <admin@hifiphile.com>

My LLM checked your patch and raised a concern about programs who set the
LEDs with KDSETLED such as SDL, a keyboard that is connected or released
afterwards keeps its own LEDs instead of showing the ones set with KDSETLED=
.

Thanks,
Zixun
