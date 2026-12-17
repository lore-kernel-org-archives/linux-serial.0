Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534617;
	b=TnxYZFK3kxxB0eRt0ZxAS3UBFdcBrhMm3TuiOYIwpjdzb4xQZgZTmJBkyWUYQugczvNA
	 0un+nFHFYTQ9mryzua+DngKi8FDevY1V9CQEM2ClEMDoTw/e0TLxVjCuguwBlz7f8iHr5
	 i+IaIlfopl/kktlf5cZ3WVzaAhYPrCFhHIBioehzko8AoGgNvPSxp9i+A9Sw6nqsW0zpe
	 VFMdEOnfvCXbwLp69V6FA7v4/g7JeylrjvF8+W12VRtL1xn4G10jVjiTewXc1+A9Zx0as
	 UFYOF6OrXlXmhpsC6S2OdaJAmwU/fbLDrNLnkFAkZK3PirCtPZVRCmcyJU2lOuspOOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
	b=ZOMdOqGkGEsPgoFm+59Wf+TBNKJCxDknpdXZ/DWXCakw/dlLYDDaJDPufz+trXl5+XV5
	 ZIwi8VIGrAxFYzlUBQZEbUOfD9iKLtluVbsuM/d25+Sw6vZixQEuDXhYMvi9gTlgWJreu
	 hLa/+EXqx21wRGy4FO8pIJpx7Qvxp0CL+KJd2o6IqDAj8treZ7Iws+ftyWotB1YIbjzMb
	 RxibAxEVeGVjnlI5B1N0n6Z0Hd6JHATXy2T3X07hp34hEX9honiPl7BMUxgpduqw8hzcW
	 5OzsRBY7J5m41GRV+xaRuZ3AAkmLnPpU2098FlCPs/9mPSsVp6uGB0EtFXwHZxycnZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNW9lVCk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DDA606A331
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 19:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22DDA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNW9lVCk
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f04cf66b67so359211e0c.3
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 11:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534616; cv=none;
        d=google.com; s=arc-20260327;
        b=ZsLGEhUgJeyDuIU3i+piahPgpk+HtCsEGRCYBKA1myhvACV8stLWJYQruB0IeMLql2
         u+Wc2P0EX4moqMaFIHdY7i3cUgfKtjGd6NWo1xqycj8AKrXjeJX1/yy5l+lGASuFLJje
         VCRE0xRirkwVEHJNMJc4XTNWPYnwdxokJQWLVDP5nMdr17Q4HS6WOaF4GMUIaSEaHYYo
         SBYQC7AH+HoLD2WrslIyVQ76QahkzwcybEQ9kDrdxQhUU2vuOGjPFMg+ZlWWEOixWLjh
         IlShiQalWVL++oPsUmSI0E/jvB5EcPV/mV1o8bEFo19NP9JokzdnSyLx2+GjFXJrizfU
         NmNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        fh=FF/SgzyaCxaOZ0iKSblHe+X6yp168JzcOzrQ26IabLM=;
        b=FfqkXb8rvpjLXj8t2vZjXVgjEbzKYk0hV7nX7xlAavDzIr2D4kC1ZBIyDyO7qUEUIL
         z1bjrmhcn/TH7n29HgqPU+/TOEhiPMVFQi3LSeyz9CkUnBM3E+1r13ONL2D0+9TJScgm
         aXgCAfKgJRpawqmbR9Xu7SEj55GKCp6yTS2f+ZSaTYtL/4fBJOzO28x09DF2hmz/Ce0R
         +ZwXuJ6m/DmkgCwJNU9wlxfwG18auAC5X1lQPkatcCSvxfJvVVIKqAwbCWh//H6LYEuL
         l02c7t9h8dS5W0v9O+x647wyspnHpgNXMOuTXkc+ufK1nxrntT5nXWw+Sj1lj/qr6JE8
         E2wA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534616; x=1798139416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        b=RNW9lVCki5BxbzrtB63nn3qV6cfvJfiDaiQFbm3lQW3RKNdhGn8LWSa8LUywFLSUKR
         za3f9cqbOcq+XifV912Q5lGKRfumnKCYnpiNEdvMfozXJe6EQy3l317mts++Dia3fbf7
         5U4CLGg2G7xNJywbAQPxefFfc9SZ0TRR+xAur/kjHb6jOVOUDKAs5HC3YaPIjZQgDfFF
         1TAlVlaEg5pYOPEH3BHI0BAjYjuRpmX0oFoZeKPw4Akwi3Xfcv7nA62+1/RQh4tB2q8L
         MGWiX8r5r4TQ9r0WuNI6C0WahgsYILdKjfh1Wo7B0ZXgUsCymV8fEHECWV3EZXKzWsuL
         cTew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534616; x=1798139416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        b=s6IEkZ+3KPNO4ilLkIJPmyX2MDPWbrMkwgh+w7KUZu4ms4VDIfrt1Wx288R5s1yad5
         ZIZ1nuLE53IcyFtb/RgwW36Z25u18c6gUWYEKSDCjUKYvNgPofnyOD68OAWEPcPERQf3
         bhuqycPpd3+qFF8YW1sxnnlhgRrA3ViOvHNQD93UgtlBvgKuaOYecGYDNdJP6iENvr3m
         hn8fbTQMOcvxMnPiytxkvFQlKN9MqG2hP835EfAzVlg56VJ9hF/VMSSAqbr/huWoZuQX
         DJ53MqRwjQJLfWX12eBErCmL+We+CSrS2XRmlaXXRC6sZ4aYtJ+seo4EKU8LTGcpv5sP
         /mOw==
X-Forwarded-Encrypted: i=1; AL+hErFoky7wQ5EMBjOQkPyenXhCHBTKEEMMqEWyoJDwDixx0p+uhVtmBF5LVTptY1SEqUaN+OMNGsWGoMFMm14=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCUqntZSLuaExXljbamMAjpfg16wxP+GgT1mMvO723cHc7khoC
	Rw9v0ToADndqXHk6yobQlcCDXhKSqinEsU/5f3C6ZRN3qBO/V2SXArA2coMRgFjNAjL4EVvV9Kl
	98sgwwTZkR+3MDjFH+F/O++O+Z8NwkEo=
X-Gm-Gg: AZFdTZeSoccQC2jC8stZLFLdwajhRAEgic07HftnZIm327Z/EHDHpkaBDdTY/Uy1Ip1
	Gwz69FS5WAUBUe/+lCEnne8Rg5IO0NmL1cHHFbord9pQJyWSROOy47MQcxpKzSlDqOtBIUQRoPQ
	cEHWdj8SbO9TR4eMzAqQ/oe3pyr5xPY4uCprGFceDuiRIa0Md+EwGy5JQlp6QzC4z/kKSZRm/9n
	q2JzBv/D8EYur1TpkRUXNAEiof8p4SprMLxc8nmkVXaj52e1c7WCsQi4GGidSJ3fUbtJfelV/ml
	BmtcErsp+PUz2v53ZQEOxCFamWaV2U+CFmpkQLOFBWy5TbJRFGlM+OkpI4zk7hmjefTHYIsMPO7
	x4Gk4/o19lnbSobGyHl1TH+whFJgX25kAr2mzWA8PWjpdWQM/kRVwQXFOTUEvXSkUgU0ViOrDPC
	A8asACDBJGuYy0mfjMKOBGHx4+qo3nwv4gUAVmRk2Ojqr2VfXus/0YOiGL3IeDgNXOHpgHMlNLU
	0OW3Eyup56ibr17LGl/pPnuJGn+tmM7AYUqVJ7Z0UQADStSiZew
X-Received: by 2002:a05:6122:8f0d:b0:5f1:a88d:c159 with SMTP id
 71dfb90a1353d-5f1bfb63fa5mr1845027e0c.5.1797534616012; Thu, 17 Dec 2026
 11:10:16 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
 <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 12:10:04 -0700
X-Gm-Features: Aa3M54okbulSmajx1LcVjzePrdfM7c7IFXmDtkngKLIJaWsc4r13rAh_PtEDgS4
Message-ID: <CADvTj4pswFZkdpbJdU4gzZdMo_tXAfR5WLuWcgaxYKNb+VDprw@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:25=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> > This seems like it might overlap with what this series of mine does?:
> > https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-52=
36b215cfdb@gmail.com/T/
>
> Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
> H616 patch, but without the RX trigger work.
>
> The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
> reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
> A523 setup as it is, with only a new compatible.
>
> Would you like to add the D1 to your series, or should I send it on top
> of your series?

Added D1 support to my series[0].

[0] https://lore.kernel.org/all/20261217-submit-h616-uart-fifo-v1-v15-0-619=
03c94db4a@gmail.com/T/
