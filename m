Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796363868;
	b=DYG026CT6SGPzY/bMhak0dq7tJo06aXpleAjCPhVRAQI3AikeAzEV0UN2qKmNHKiERk8
	 j4XBS2pAeDGFF/kH0J7sXJ+kcwlSOXVKnaEfWjmsZtq3Ny6bzjzl3tP8AW6nnGmjcLCmb
	 4lAG4V66JGpfjphw/I/CCSqbLE/pXWTWGt6hoJ9B9D/jDWBoHdzz8yIdvPY+YJGYayTmL
	 Kd6hWT1/P69w0fubMXkHuvoQNdWDhGhxorCdCN8XItEeJuAsA/XneUsI/x8P/IzQe8AQr
	 rRJKl/BV8bxKkjC1OBjfj3e958LUB704A8AFX9jpfNMaxiPUmSV6qa9djMXlUXQWVKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gO0F7gPcIOuF2iO5KTtv/T0iaozp+rbgvJYsRePN6w4=;
	b=wRyZQ1klNDo4iKMD6Qx2oPICSuuzIn1F4ZTkqSklfM3V+JT4b1+6VTRgZHsnUZgDYqPr
	 LeN4/i5EqxnMmz4Mocp6oCCR3VHERELarlr3S5tXb7wtVzCCoyrxW2I3oVl5TzVmatps6
	 9bjtjXw2bbjFbLVKW1znGboW3jhaQfXSXTogugAM3IrHH6PmCZFCLamxa5YdW9KteL4rp
	 uZ2SejcPzCufdP2qGpXIPl4wTHlF3pJrkK4AoQ07HYnD+LKmAWsTgSteBKywoKTuIEj8L
	 /gqyWIKOJbDlUJ2NXPrgi6ifIsr7zFx0CHwbRuCzJ2s0FEaroC9IXk3DC/U/Sb4gwKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySpqJT5j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B06E606A322
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 05:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B06E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySpqJT5j
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5f67966adso5021967b3.3
        for <linux-serial@vger.kernel.org>; Thu, 03 Dec 2026 21:57:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796363867; cv=none;
        d=google.com; s=arc-20260327;
        b=i84wHR6QluY0cbQUEsmK2REBt2BTk4M7UAJKWWo/qYr1yxnp5RC4rJbHXV89shyVBs
         sRAi51C/rKDdTpcKUDq76rO3wFxHJeOyjq2LitGdZOxuRPW92rOXBBV++DAq1IhhDFjN
         3npJOF27gEL4ExnWEN3caMGGK4irBS6iPk6vAJSqvvewYq2zeV1kHcLUi6JtUiTcpg6Q
         HD0Y8KlEFFoTNdcKUkivgPeZH0Lw/Iz++97Xzo+boi37rrxSJH1liaM9MsvTNIcrhS6A
         daaAnYsjwXmX4qyi/xGNACFH0c+13IKgTh/s+OA9vKGgrKLkisBzKI3hG/b4vad61tEo
         Slcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gO0F7gPcIOuF2iO5KTtv/T0iaozp+rbgvJYsRePN6w4=;
        fh=yqb566JQErFgIv66lJPwVKO9cE52UphUtMcZWDH/FsI=;
        b=CuTa266JW+Abay32ZcSeJYJJI8/K36iszwCH8GU7Dti/mvWMpyAxfBNV1QGIP32iy5
         +4RvtCF8tH/AXijFc7ry3JVM6KlJQ4JpGIY4RMpYMssuxhrGsb7TWxO+dJ/t2mOKqHF8
         4Dlquj692wQ6vJS0f5puUP76PSqpxIt2p06KOJSvfQg3BOFPsKbiO8EV7jwaLy7jLuUt
         8sOy1Lm6F+wxKDkjYp8yilpDg4GJljrnNci6DkuOBcLSz4Qmxlnyxy5UPMJohwi8Xz5B
         pLsXoAGSjxVHDS56Vwb9beSBBTzo7/VlwLMeU88rxPMSJCICGSIHAtbXnpT64njuUTcR
         57Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363867; x=1796968667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gO0F7gPcIOuF2iO5KTtv/T0iaozp+rbgvJYsRePN6w4=;
        b=ySpqJT5jJK4p139e58rCdU9V0DnVsnQrx76L26cimU0+8qfv+s+bGQ6gHL8oW/1pub
         cYQpxBgjt2mv95nA+pnPIBwgNAGfUmpqIQtdz7QGCcs2ITAFmbWnY3ZAb1h6FfBgZxgr
         AV3UOy5KT1h6RUSnswZzjYfibkHnF1RYY/ABf+8wiAnRXZ0MCxUUum2icJr2JH2TP+U8
         V3KUENluhAv8GPIWhBGuhBidtK9jAfeOM8oT+NoVSVIjzA1DB+6DfW89+z8HEs+twvy/
         3g2wLkJF9SaJ4bF1BaXNXNi5x29jB+ngPprVCOU0hqdqCy5k3nMdVch47hRQc1xXikcz
         kFPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363867; x=1796968667;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gO0F7gPcIOuF2iO5KTtv/T0iaozp+rbgvJYsRePN6w4=;
        b=Ga6p/uzwtQ5f+CjKdQySQ5gnQivcn/tn+UEYNxnC3TqX7zSsy6cJQVvNERHmaBuqKJ
         OLE9IjSfVjr8GBeCxkENCLFV5Hi/3oYjnq9Hk5ae5u+Hbg3vW/3FyU2wJu2yp/fc9zsI
         Mjab/n0V4J5UKsjMfZjHo0fJXqlkSoe8z8wg1N08HLJpVuU5IhG2gRkqgKglXoMYTYqj
         +5CqUI78au0zdMffpDXwaCFbCHXQqB3K2455AGky6SwQmvWim+/vO971ur1QE8F5BEXR
         fohRrXIJ6F9Muq4xtkt65/W4gMJ/2u0Orpf3rRJ9fpxjJ31H637HWMerxcP9TvUYnl/H
         FX+Q==
X-Forwarded-Encrypted: i=1; AL+hErG0KSZ82PxjgtvqBf1umgsX46VxlG03cvaANH6W1zkzKzIWQmWNE/7h2crUamsBk75HIr45AjcqG06WcCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCE10+UDAuSmYr1oUroyGKrojpAE3zgTFtWUL9ti0BF4/lMB3H
	Cc+FfquOe9o0zSKOUY6tJQfDCvqoanlkUyddLbCJWgbpn0KTgS+9tm+YxZkNLcpRBguk2NKS7Nh
	IhqgXqb+CeS5CBvbpiFeQ7YKumR15HU4=
X-Gm-Gg: AZFdTZd7jAG0eHSou7mRXk0RUetaNMBzB816u4BNxuUR1tvalqqtNpuBSSUz552PmWa
	svUxmHzOvOsWFaN5xmw0CHeFXfOi/8NKwiNMDtRF1QZ4vOFGx4vR1nLyBmCMHZXKAubHIXJ590P
	udNWGTbiGTtgsLf0QPTkbgXfWHRtG9UwLsNMisLZ7qMnegBLKROYk/ZjYB8Th/GuenwiSomvvPz
	tLBFJSzLluk/v3hdsc5ivoXoPW18YwqnDjuFxrVEMd/XGIXPBZjn6hCoXb1LYrsRah+4AvJVX3K
	U43nKhk2XXvpGJgrvctRNx84CKBrIXpHjXyd8LdSt50WmwEc9H+ORgfPzCpa9wETUhCpw92Nr2K
	WIYoqNh3pLVW/O28nL2Wd5WxHnzhOmtF+lpet3Q==
X-Received: by 2002:a05:690e:1202:b0:67d:c046:4f83 with SMTP id
 956f58d0204a3-67f6ec58bdemr568208d50.30.1796363867011; Thu, 03 Dec 2026
 21:57:47 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-uartlite-remove-clk-v2-1-920d6ba90074@mbzuai.ac.ae>
In-Reply-To: <20261203-uartlite-remove-clk-v2-1-920d6ba90074@mbzuai.ac.ae>
From: Shubhrajyoti Datta <shubhrajyoti.datta@gmail.com>
Date: Fri, 4 Dec 2026 11:27:35 +0530
X-Gm-Features: Aa3M54rrhZ0TWCOsdF6wAMyM55fBy5a7T65nigRMqLdd3zs9A9-24x23aMsWIVg
Message-ID: <CAKfKVtG=OD=wXMqX28NAdswMXCvYwY+EB9L1=z=g4=LYuRKfpQ@mail.gmail.com>
Subject: Re: [PATCH v2] serial: uartlite: Disable the clock after the port is removed
To: arina.kharlamova@mbzuai.ac.ae
Cc: Peter Korsgaard <jacmet@sunsite.dk>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:40=E2=80=AFPM Arina Kharlamova via B4 Relay
<devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:
>
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> ulite_remove() calls clk_disable_unprepare() before ulite_release().
> When the port is open, ulite_startup() holds a second clk_enable(), so
> the clock is unprepared while still enabled, and then
> uart_remove_one_port() runs ulite_shutdown(), which writes
> ULITE_CONTROL and calls clk_disable() on the unprepared clock. For a
> console port the clock is gated before the console is unregistered.
>
> The device can also runtime suspend during the remove. The
> pm_runtime_put_sync() that the driver core calls before ->remove()
> arms the autosuspend timer, or suspends at once when
> autosuspend_delay_ms is 0. ulite_runtime_suspend() then disables the
> clock a second time, and after ulite_release() it dereferences the
> cleared drvdata.
>
> Hold a runtime PM reference across ulite_release(), so the device is
> resumed and cannot suspend while the port is torn down. Disable the
> clock after runtime PM is disabled, and only if the device is not
> runtime suspended, then unprepare it.
>
> Fixes: 14288befeb57 ("tty: serial: uartlite: Add clock adaptation")
> Fixes: 5bbe10a6942d ("tty: serial: uartlite: Add runtime pm support")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> I noticed this while reviewing a related fix in the same driver. With
> the help of an AI coding assistant (Claude); I reviewed the analysis and
> the fix. Compile-tested only, not tested on hardware.
> ---
> Changes in v2:
> - Disable and unprepare the clock after ulite_release(), so
>   ulite_shutdown() and the console unregister run with the clock on
>   (Sashiko review).
> - Skip clk_disable() if the device stayed suspended because
>   pm_runtime_get_sync() failed.
> - Fixes: add 14288befeb57, which added the clock calls in this order,
>   instead of 6a7ce07d6cb7.
> - New subject.
> - Link to v1: https://patch.msgid.link/20261201-uartlite-remove-clk-v1-1-=
bdffc49566f6@mbzuai.ac.ae
> ---
>  drivers/tty/serial/uartlite.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/tty/serial/uartlite.c b/drivers/tty/serial/uartlite.=
c
> index b9a14dc2f2fd..b6d5cd462886 100644
> --- a/drivers/tty/serial/uartlite.c
> +++ b/drivers/tty/serial/uartlite.c
> @@ -893,9 +893,13 @@ static void ulite_remove(struct platform_device *pde=
v)
>         struct uart_port *port =3D dev_get_drvdata(&pdev->dev);
>         struct uartlite_data *pdata =3D port->private_data;
>
> -       clk_disable_unprepare(pdata->clk);
> +       pm_runtime_get_sync(&pdev->dev);
>         ulite_release(&pdev->dev);
>         pm_runtime_disable(&pdev->dev);
> +       if (!pm_runtime_status_suspended(&pdev->dev))
> +               clk_disable(pdata->clk);
> +       clk_unprepare(pdata->clk);
> +       pm_runtime_put_noidle(&pdev->dev);
>         pm_runtime_set_suspended(&pdev->dev);
>         pm_runtime_dont_use_autosuspend(&pdev->dev);
>  }

  Minor comment from AI

  pm_runtime_get_sync() returns a negative errno on failure but the
return value is not checked. While there's nothing useful to do in a
void remove path, a dev_warn() or a print can be added.


  Reviewed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

>
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261201-uartlite-remove-clk-9dfc2176f6c9
>
> Best regards,
> --
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
>
>
