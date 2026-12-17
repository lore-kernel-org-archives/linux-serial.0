Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498251;
	b=KmKnNrPDYFmVo5Ec8BrFUiaEvcD8kchPNSfW5F8AZ4aBWNs6DUT3KlBx1r5746RbK7RB
	 P/mEVoN05p8Qz5C4CZvZ+XbIolSEtG3OgDPLAG8SGlrSvaLQ2zT/alk/IJ0adTCZckHU9
	 yo02IdXoI2HJ1/BNl2u8roC0JVUnNe6EDZRbIbqujrVoVGUFRgljGF8tcMBCRf9W/wWWA
	 T39m8SivPu8kx9dJiviGGe9WUqrOBo1Y+h/X1oiqohS38nZiU9KzGGSlKo33+5zvvZgrM
	 ndq6+Wqm/C8ag5YuPDFK3E+WffA/RWEppKMiJxB2h4RM4vwghLXL/9ofVkDyulDoazw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
	b=DkDBQROzw+usupuPPOOFURjk3g3MRzlXaXEjizux9jCGNarKZ/YNxrfT9guH5r+r9s7a
	 McvJUx7kGjDOYnHClZVqC/ZF/tKkRnZmjSOxknnIUBPLoyyThaj3Kfkq3JnDX0qTqbS+1
	 3scQuP9K+hMc4W8BX0Tj7PZ6ljegeeBiqsBsBuk3dF/OUkMcDMDFO0TLTiON75J1vwDO9
	 l95T0jlCwdYmv7bRH/twoBKC1s2MiusHOWw/O0ej/UkXBDao2p7L2JQ0ugMvBEVLdrBlT
	 bNdDsLsnwAjDqZzAOzDcjJT+RKWGypVAUW6pBqMY+GHqnrWkyE1AVELs7Sei5oQ+HFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzCiYMDH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AC6606A681
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53AC6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzCiYMDH
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7db39aa0479so281345137.1
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 01:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498249; cv=none;
        d=google.com; s=arc-20260327;
        b=TP+9FzvyrUDDDFLxVEGYbn3MOIuolNDt+9+oKvnzt8zFJ2pnmAjD+2qtvYIx4yQkjl
         3Mkej0kIQJegJYSIlSakZtQX33BnUgMFkx362QeLQnwomjZXj875Urk0Gyo6h3TwKBFi
         TFvHWM6cQtDpl2pjs65GD3mtOwu2uT/g18cFb4+Vz6GJbqoYFfmba9Fa2TOu3B4qr+Xz
         7TJYTWjUoJH5c7jiBQ3v/2IICbZNtHDMDB5BVFKH0u2/Y+2C9VmW9wOfeS1R56C56T2A
         ML+pNDmnAo+zULQoB4x3zIvQqKI5xyN6LxPE6aVlkMRYJ/5r9EiMbg2zUZsL5wt55Gpt
         NOtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        fh=yM/tPCznG3fnr6iaAtF7754OeDrJIL0HKJ2i/U20mx4=;
        b=SgAOnadlP0fzHdfDl1Weahk2o/qhEeIP9fCx5KEjcXLA4AQ4q0ni9pxBhbJRwQUupZ
         WLmWCTNOy1jAxGhFMp2+I517xIUcR18YFCCKYmMCYgu1gd/ck1SFJw8OI2ikKwmbBmJ0
         PWn3e6LZ/Vsol7WhXrQ6myU7ru+XDWsgHl4Ia769LLrp9ymChzhjFgT7mmIDJFUSbkC6
         cHcJAFkheRV7UEpi/zlxbFlAtd0WSpquqL9AO531tNCq0Kvo7YdthF4zin8l6yat2VXa
         dipNY7nWLhvaqvv70vVv4bZKVoqsCAQO95OiAg+4L9ZRWOgcgFJZ6sWYJMPlL41FqkGn
         Ityw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498249; x=1798103049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        b=MzCiYMDHHAu98czSWGgnHkvsiDNL94fgQTOUNI/qI1U/qHjCu9OeOShJxjkFG8m5f0
         nhwb55JQVIEiy6v8C0y14ceZMzbS9Xn6WjgM1QCUZMajo60/tqRo0ZynndEh4hVxuwSx
         vwMMNL8n4MXFFlTg1qIXwY9hNjzn+ykekrVnODUskB8R2nVCu4woD4ESWJzgK9P2V4Y5
         m1pAP3/DiDzpVjpKxlm2rq+/piPLSwKgGY+BAkfWC0iZOmCjOWsDxQvK45LSkyaH1Xqk
         iQ/KJw1VCAgZFfn1xKCuIwHeC4RbWn9FlIhTaoRzg9qU0WZPye4/Ylx/VWoz17qKUhlH
         g6Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498249; x=1798103049;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        b=ShFMPY783+i506MKqQKwiUJbZYswxiCyrY8CdXjbHGRJjlLncx6WyFxSMjEsGbee+b
         MeRix7Zz9xtS46dPFjmqMltCot8US8m0KoIqZWPtCIia44kXTvzL0W3mxyc6s5PpLtk6
         X9yCE3YdJz/YppvGLp1cmzUB0Ppccwul5ONdBEw//dlnh+0/Xm+NH9Ir+WdvgbaR08oc
         arJgrNEXfxUwyV1h30VYYkaxXFy3JZl2MgAmPpJtOyag9jLLVllQnbV27WZhV948ssBr
         8BMnP/qkFmYVdEalCDQcUehnSS4OoVCfQSCRKyubB8E2XyOwNBVQNltVr8DCyhYNXT7z
         Utfg==
X-Forwarded-Encrypted: i=1; AL+hErG3vJ+XPxp33MYJaJXWY6EDAa+NhnSk6gw/AVknQQRtI2OZm3Dc1MW0QWvMPsRz0sRkyPDHq6gIU4Hi8o4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvCmV1FuFFWQYsRs3LCPgXhbMZYg7UIh8pIF7XF8JkE7avJxd1
	/4NHPxCm4jtYggK/EgABg6K3x6YieETJdtFkCRKLgcpARMYliM1T7+K02TMAWi8vxppP3cuTg3k
	2JMyau2lMcUnIFPHSZhJ8mROEBxV8nvI=
X-Gm-Gg: AZFdTZeEWjEHw4IQv1+K7keNPL1dWGSoyKaOd/bArm5Rn5pY4+SRYebJw52sGc2Byjk
	kMlBoNZSuZB2LWjYwHzFziozPvpTE3cEL5DRLE5ZsjVh3pwEEC0cFYxBgYMFB72xrdSSIpWfHzo
	pLjrb3dkb3CYzVcIwwXCQMNmuge8tSm12Fb9c7RiXHZo7aChHioFOLa8iRMwRXJdGsNH3B+jOgq
	w7T+DevDRmB0VDZOXFb85a6EdE/RcXLj5G7EFjtSpSJrex6lQyx81CoWyyKkfHz3EIj2fwfYVVP
	QJTIQjUEE1v2c76y4eCPaiznTRo41BG/RWw+DTpZwgbpZPHlV0jpw7BgYoNpfGM3k57ZoaDzZOw
	mtPUZQOtIdn/Ybe0WAAhOlef4Gz6gfRmT+O115CUhwmi+zls+P2nudiXZT1/eRnB2fZFVSjmhUX
	1w4RTmZkV3l/4VGUx+0v0zWshrw+NDlrIJ9A+X5Tek8bGIbnCg4HWptuOSkynF43XrenH5XGCAP
	h8iQaOJgb/s2Cd3YTN2Mf5BIPWJZHrl7RHjwedYiSSxJs2vkA97
X-Received: by 2002:a05:6102:3747:b0:7ba:b5ea:c4b8 with SMTP id
 ada2fe7eead31-7dd6bed8a48mr194683137.1.1797498249219; Thu, 17 Dec 2026
 01:04:09 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 02:03:58 -0700
X-Gm-Features: Aa3M54q_tB1UXvTN-tb4cMDQM2OvQG8qEL_VAF00MnD6NYJxOx3YPnvT7mgE5no
Message-ID: <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:43=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> The UARTs of the D1, D1s, T113 and R528 do not implement the CPR
> register, so the FIFO size and the features can't be read from the
> hardware. Add the "allwinner,sun20i-d1-uart" compatible to the six
> UARTs, so 8250_dw can use fixed values. Keep "snps,dw-apb-uart" as the
> fallback.

This seems like it might overlap with what this series of mine does?:
https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-5236b2=
15cfdb@gmail.com/T/

>
> The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.
>
> With 8250_dw, these UARTs become 16550A ports with a 64 byte FIFO,
> auto flow control and DMA.
>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/ris=
cv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> index 13b1e57166040..ab023fd1b26f8 100644
> --- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> +++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> @@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
>                 };
>
>                 uart0: serial@2500000 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500000 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -334,7 +334,7 @@ uart0: serial@2500000 {
>                 };
>
>                 uart1: serial@2500400 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500400 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -347,7 +347,7 @@ uart1: serial@2500400 {
>                 };
>
>                 uart2: serial@2500800 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500800 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -360,7 +360,7 @@ uart2: serial@2500800 {
>                 };
>
>                 uart3: serial@2500c00 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500c00 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -373,7 +373,7 @@ uart3: serial@2500c00 {
>                 };
>
>                 uart4: serial@2501000 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2501000 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -386,7 +386,7 @@ uart4: serial@2501000 {
>                 };
>
>                 uart5: serial@2501400 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2501400 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> --
> 2.53.0
>
>
