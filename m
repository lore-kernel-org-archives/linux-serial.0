Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798080226;
	b=FLNDAk4IBZKvLuJ1EfoMXMqFSuy4ROMu01lMZzZ8GbscD/PvHI97430ITZyqfmiA1gPA
	 7id2UGdB87gihWIhsOGE2xU8dxtjGGg+E+FxvBDBdR/PchNTit3C82MNlE3pWlt/TU+A7
	 a9CTMmqQXHf5ydJ91wyDHMMc9Qpr0+JHuxYvJqliabXGwI2jT9P9+XAeqwgKEzeB9c/8x
	 piFMqZSjnZJCAxkW5W9ofg2oMGPJmALf0Say4T0rj57JqGpIHklyKohJNBr0VKVjnQ0Mh
	 IrDWJZdvJSNUkwqv/3T6/OyheunWTc6tI2zkVdjLoUsP13WqJC9jWFx88yVVBHHy9Yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=45z7acVsrQGJXvwOF8XNCxkGZKxLzZKynfyDhI27UAk=;
	b=PeCNeMRRNqEWRsHnNRtWuw/OTp6+kuVkdfZ7NbwkHXRGkMOHeuQjkc0EsYf1ij+hEfBH
	 cUgGg24s76fxnArQnjyR/INoU2/71jAyg+0THMLA7DBmKY9fA6c/HLwaUxz1oTpoaZp7B
	 ykEM0KcORWOLtnWXvBC5UaT9wBux7ixPBUfGdu4HYlz5oslj/lFKP8I1vmyAIewG4xOnk
	 2GoYKpG4CIFoJlVl9dyksJl64S7+OJVkR1d22CEmt53PQPDAF/wwIY3oTJhGckkMvgjdQ
	 IxtZGaY5IJ6Y0NRgv4iUcNaegLqdcPQBGeY9t1QZO97GHKpc8rHy0oNsAT6NFsgHKGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=h7XBp4zC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5FE606A338
	for <linux-serial@vger.kernel.org>; Thu, 24 Dec 2026 02:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C5FE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=h7XBp4zC
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-866668b9765so1147685a34.3
        for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 18:43:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798080224; cv=none;
        d=google.com; s=arc-20260327;
        b=gAiURde/Zo0/NqqMNDo1kjidoLzF9zLvAL4tvrVN3vED+vkMe1VJ/8RvxBCL38OUVA
         ttghtFDeIeIdRMrW3LBEYB1fuYpYkq0byTlJiEo82Mwj0xA/LwvSzFsK5+XT4rQ4FP7P
         foCN7PFAOcb74e7bNMsNalhTkbLqiHyMp8t2N3zcscPyX+AbqWJ4//JxIrYvxvInyeTP
         /rxxp2bbMGGpXT2m5UiMM1ZEIWmNiz2AauyVT3TbSYXWmVwdfZ8VaKCgqjkc4yhqbcRl
         UvgGBzOzUYzxgGSrR0Cr7R4c5UDJSOlfINFfY7r/dZ29EUlyGBX2c0Qrj/mcF0TyYmHL
         KC4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=45z7acVsrQGJXvwOF8XNCxkGZKxLzZKynfyDhI27UAk=;
        fh=wxvBsgkicXIWLOPyJZOZB7WwpCHFYm6M9I40ef5tHnA=;
        b=EDvYvWAI8FYNoA0x+sCjqwTEOmbvnYdqpBrB68rHxDySJVR6ixti1LMuYhjJS+NEHH
         mxm8LXLncoYwiBSwzfHwBrlvG8Cmmsqz+pav+elz553JbOrgxQ0ea4noW0rejf5YB0em
         cy7dcdSW7h18Uyp3ohXf5VRIMLc0GiBBYI7buKLs47R9kgiUJTMDoAw/CibX7gD8F037
         QNOKVOmHK56lwHzt8u6uTbJjmSoseZ32nUBlxumO1EIGLz4KaUH08JqaZkfx8slSOjO1
         Zfia/PZhqk6vmO73CUDW3gsNRGB3epCRe4FMoYqv1EFIicyuOkylJ/1mt3Oj+e1GhuJp
         t/rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798080224; x=1798685024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=45z7acVsrQGJXvwOF8XNCxkGZKxLzZKynfyDhI27UAk=;
        b=h7XBp4zCBaw57mQ5wLl7gTclyxG5v/KtcApyDsCoZX96qSZTeppSnTgIQgqPJ1TxZz
         lMIvn7UoxD8UYl8083PSOJ303+xy+RixLPjmGsgvM/T35ATlbWdPb8BwiVKpj1BAtRK+
         KiTd8vVJuwY39FHwANlzpHw3HuljjfQmGf/l0qZ32cTfdNCuADjPriLu4KDluyxT7WkO
         iEItg+wErq1Bjc283K2DZynqVHXXMjg748J3joekpyYQ2mn5yLVM8pBQCNy8JdZEkSTd
         nAyaUEOoUDdD053Piv9XwZDoVYRfhBAN2FAV1i053yBExPVQtQQ9p9qjuy+jWxcbEYQy
         KOyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080224; x=1798685024;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=45z7acVsrQGJXvwOF8XNCxkGZKxLzZKynfyDhI27UAk=;
        b=fgH0fxLcugXHyNOUH/I4lrmg2IPSqXyP4udtOfbKINYadyaOQCsJggxD2cjUXJ60TQ
         h88PhMk7TqcjPJDk0oark9xur6FRuPLD/GIYfRP5pKogsq9DtRZMeaVjEC4+BZEMKqSe
         xfyQ0i7KKkYgndiqNlGdHq71ZlGLsIpL/LpBRTLAwRWQwrKIcAk3L8IfXSbFjIs8V8Kp
         aW8zeDAc849g7X6bbvs+pi0aJvJbyQAK08CfBredRq3AyZirQItusmxXE7wFQnYsKYRG
         oRlTkUW+P68cLOhCAEGZ0wtTTpTMmpzdx/gmtGBc6/wzYXGeQ/U+pT5Hj0lu+m+yCuyf
         KCRA==
X-Forwarded-Encrypted: i=1; AL+hErEfve2a7sjcjXRTsYNb2TONN1/uLYm4vLfL8wfB2sJRJbA71xooiJccM/tfagNL9Jh66e/wGnPdAx5ffSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvYy0lF63Hsatn16xbVNOA0pv2s/N3oUQ79b/+ByGtTweWG+wb
	XtA/eFKVgzEDsFK/pKFFdnOIdpTLR7QynXcOrU4qUg8TkYjrq81NfN8ubTjtL+PpqwTFTsB/nvv
	Z3VB3miu8HAxggZ9lZdDEN6lDbWEVCIqNeu+5SQQv3A==
X-Gm-Gg: AZFdTZc5wEk/qsoaCb4WAxjTROxrZT8XQt2F9A7URxF28J9EQmyrm3hwLqRh8aFhcNK
	nuDv0gjIsLgKnRYPw3nQUZaWbgRe4yZasaLtM4197SqiXl2kfFIKyU17aePLsnOHFQGahNCKQRX
	XKFafcxncZuDgGZQNzgb6NQFTXCH40EVC4DT9EEifRR0sCZmV4NTOIUJfqEJ/N10we+Jcmj3RRf
	/6/ioAPz3TuJp5/m2q3PirWSsK211Uf+R9IKjhw+1meZTCdM0PlOrt/S2aqG1A1f/kUpzSQkcqE
	Uk4ztcTXCAB5PLKdFtuTiuT+5EcmWWqbE0bf75lx/Wz8i9GgaDwOaVBCjh1p73Y9G+/GgOV5yVt
	mhwktcs3pfBktD4pDw/46ppdmRYiWaAsLjyZFKTkrUkOU2hGA5JteKa+Aa4NW
X-Received: by 2002:a05:6830:2316:b0:863:588:fd47 with SMTP id
 46e09a7af769-86684039ef3mr7322371a34.16.1798080224346; Wed, 23 Dec 2026
 18:43:44 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222120842.67051-1-yangyang.8776@picoheart.com>
In-Reply-To: <20261222120842.67051-1-yangyang.8776@picoheart.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 24 Dec 2026 10:43:32 +0800
X-Gm-Features: Aa3M54pK3vVqyEBzXwj3EV4eO5hp2rk2suVHXROO7OpcbvZJueM12qcpp7K_1mY
Message-ID: <CAEEQ3wnbwmYiZMhGZZxT3+CGihWsyaeEjez1YV9ty1uEQas9ZQ@mail.gmail.com>
Subject: Re: [External] [PATCH] serial: 8250: Clear and disable FIFO before
 clearing interrupts to avoid PSLVERR on reading empty RX FIFO
To: "yangyang.8776" <yangyang.8776@picoheart.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, John Ogness <john.ogness@linutronix.de>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Petr Mladek <pmladek@suse.com>, Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
	Hugo Villeneuve <hvilleneuve@dimonoff.com>, linux-kernel@vger.kernel.org, 
	linux-serial@vger.kernel.org, yang.yicong@picoheart.com, 
	geshijian@picoheart.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yangyang,

On Tue, Dec 22, 2026 at 8:09=E2=80=AFPM yangyang.8776
<yangyang.8776@picoheart.com> wrote:
>
> In serial8250_do_startup(), serial8250_initialize() writes LCR.
> For DW UART, when the UART is busy, LCR writes can be silently dropped.
> dw8250_check_lcr() retries the LCR write up to 1000 times until the UART
> becomes idle. This retry path calls dw8250_force_idle() ->
> serial8250_clear_and_reinit_fifos(), which programs FCR to 0x81 and
> enables the UART FIFO early.
>
> The second serial8250_clear_interrupts() call within
> serial8250_do_startup() then unconditionally reads RBR.
> On DW UART with PSLVERR_RESP_EN=3D1, reading RBR while RX FIFO is empty
> (LSR.DR =3D 0) triggers PSLVERR. This causes a RISC-V badaddr exception
> and kernel panic.

The DW UART issue appears to be independent of the CPU architecture.

Please also take a look at the FIFO handling issues Sashiko flagged.
https://sashiko.dev/#/patchset/20261222120842.67051-1-yangyang.8776%40picoh=
eart.com

Thanks,
Yunhui

>
> Fix it by calling serial8250_clear_fifos() before clearing interrupts,
> which disables the FIFO so empty RBR read will not trigger PSLVERR.
>
> Fixes: aa05931abcfb ("serial: 8250: extract serial8250_clear_interrupts()=
")
> Signed-off-by: yangyang.8776 <yangyang.8776@picoheart.com>
> ---
>  drivers/tty/serial/8250/8250_port.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 36b2b0a2c05c..df1097707adb 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c
> @@ -2382,10 +2382,14 @@ int serial8250_do_startup(struct uart_port *port)
>         serial8250_initialize(port);
>
>         /*
> +        * Clear and disable FIFO before clearing interrupt registers.
> +        * This guarantees subsequent UART_RX reads happen with FIFO disa=
bled,
> +        * preventing invalid read side-effects such as PSLVERR.
>          * Clear the interrupt registers again for luck, and clear the
>          * saved flags to avoid getting false values from polling
>          * routines or the previous session.
>          */
> +       serial8250_clear_fifos(up);
>         serial8250_clear_interrupts(port);
>         up->lsr_saved_flags =3D 0;
>         up->msr_saved_flags =3D 0;
> --
> 2.39.5 (Apple Git-154)
>
