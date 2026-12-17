Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540016;
	b=BO3OIkDJfWu3Fc2BwXaj82u3flz/DyqX6+KZ+MR1wJkhSmktT6QiNpgEhpfbpd1/FUXr
	 vcJ3ok7yclwTOB1hlCj67WHi2S7fuF7QFbQcezM2wSN7gFD1J+5bHSp7J6sg39K+51Gl5
	 EaneKRJsQhsT4+L7opm1h14N+J2FFS1zxTqKO64ygKlnj7MlGIWp1pbqs6PbUr3tvjm2W
	 gCd/tyeY+YHnNItW3M5XmA4yTkI99NcX9l/SUW4xcdsVIx5qjoWrK8dQanRfHznE8dWhG
	 4vBfze7pMfXh8OMKkvUA6lTw7ii6S4dOqenF8mhGgJdKbZ2rixvwjo6q4tNhsL/OpPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
	b=yR0fjUEPmz38qW1l5IB4m5LUs24AaJEXesVbrDXIpdnwlM25pNvCbiZx4T8vGKReZs6r
	 LY5q+hlqW+mDlL+xIkPdcm0rV0k08i0ttXj/BRDoFvrPg83DYqGAXp2NSBWuBGfAS/Vht
	 f6BPaJnLdWu0sZ1w9OgS6DGqbQodBsVgl/PHZDI1FomBjRyaYuQ/07zcK/G7frNayEks9
	 VJBW4MnE9SItfIIC6ljSdIlDtytadWtceh083FYDWwjdB9NF/sinqB7dKL8ijy5aVC/zs
	 0b//GdRWsEMLYXdpW9RR3T1UCShMqFCGQE4flM8MC76mv5uuQJhZsdQF9f7BjTo9j5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI7yBAP2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488C7606A32C
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 20:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 488C7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI7yBAP2
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f03ccb1e11so350126e0c.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 12:40:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540015; cv=none;
        d=google.com; s=arc-20260327;
        b=Kqn5R8wg05cJSi/1OIO0d8nzvC9mrHxOMbvB8pFWaaslefTqlFT1R6HSvx+T7uhqJZ
         Hc+RAmmtENrWVHefKfSxyMvw0TqqtRQxbzunxV4SrE97FZiwJfbZugxLu2l6cpqV5lrX
         eBkkYuIqWoMEPqKzI73jc7l9EecHuMfhoV/fghu6TKpCOPrkGhO5Hp8Pzj8bC5vTy5UU
         RL558vYtrmdNWO5x+e5Tjho792hu2b5xVs1DHaGfXQ+MwpuxugUNUdRoiHCG1DAP1lzR
         whkvt6OCTUBfp0OS+hezfqLMFKk+HDBAm6As4G6qt6pgcejkEYz2ZCXZVHjo9WCErnyn
         lS7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        fh=Hzjj7d2Y2qLWId06nmAKKQyRDurga2d5XodXmDncieo=;
        b=Zig+kwR3Gz4wlCjKGqNMI56biWD79aNM5AbUPN8XTmDF2Na6oAa/Hycwp17Zk0I0iw
         Ik1x+XZXUwBg3f8t39JM/iDttWZnqP3W45k2ZXc0OWERLdEsSe7K+BZIMHDtxvXRCbn6
         7/7J9VeJoTzrv/GT/RGo9L2Zc375k9qDkmvTKGPl4VLShlr3Uo44vqdQucp2y5bnVe/r
         WXDhVBvgpDsP6d767TlcVirMylVx5xyJa8s325AQK6oaH/bLeYEl+5Z3rHfO/jrfIwP3
         PYTH9fAU2xCL9llgN0qRYbgzAALBbyMSjUQu2XiyKnglRGJ2+3UwC4U31qjE290HddEK
         Vugg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540015; x=1798144815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        b=rI7yBAP2gmBXkBUjrr6X+wOGtRtIz/GyyHvl4EIAT2ryK6GwUs30xJY+pTL721I/J1
         PPKfBRhtMnpSS5TU+Tq8cBRKKqW753OXEuLaNgn0UqGeDaLlnj3cE6ioO0dcnCNyI9cL
         FGkLUzaFBErT5KvPx36KJK8vvfQEP/d7aS3XWby536FCpXyxI3GLu9wxPzZwTHWh9Rwb
         KMq8qBpGyRL2rw4tdY0lNc+f3K01phdrqSKhAkM5K+c2v1LUF7SiBrNv3O01MQdEcfuU
         blhffzIbJY6U5WO4ZoOgoO5hcraSbTCA1NuOzSSXaIxJilHZl/ytBCndbN+WQo5uCZOP
         qI1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540015; x=1798144815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        b=L3Ae2qEUInYRgwVkjbEAKydemkJxtSjM2UwqviwqMK4bnw8c6y32fg5e2aL9nbFcrb
         CAm0CCK+LNnbIx+37R31+W91xZ4GkwCy8tzVF3m9aVa/MFxXXwiqK1SGA/I9uTso3qQi
         YUjUPDgnJQc8n2xFDsDi39qS5IPoObdWoIdhAy08UYVRjbPxMspY0OPX6+RU5A0tSh1O
         eg8KvKZ2u0JEqXOmrY/EdZBhAs/2muE3Lqi8lMjSsKK+Na0cieqXUjRJfv4iyqv1cnaB
         GonNIjeSCSazOm/lkatx33JlwTv0CC9mLopUa1CzdiCdKNwjc1D92SAkcVVg3z2bpF3U
         SwRg==
X-Forwarded-Encrypted: i=1; AL+hErEW6VAFv2OCPA59NPlSd4blhy5BbhUgFzFDEyYs6whCJCctCwlz7/sfAMVkYXsRrWzBBtSu/u6tiCNbOCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdwPjjFOvxu9j4SbowCQ+YXnmLWK4SmiQzQuXzisppWRxyH0iG
	HO4+715kih6tHg8fvTL+WyIxWPjhLYnGNTPqbcfINbmw0gI05QYXtwNIEc4PVjtHiDmATlFYoHw
	WEDwzFloZbOOA98Vkwzw6WNaFRf9XB9E=
X-Gm-Gg: AZFdTZe+RfQxXEhWUACiEKKjyavzz6YXq+Rj6lNAf4qBWooUbc9H77c4//pw0JABqSF
	Pm6RB6XV51GvD4Ia7rxKSa/I+pUNrHRmMN/arEMJqqNIDWYvHdoVw48T3HWsER1rZmdD+ORkAYe
	B16AMLobmahOJFppruozsxpkzM7qYEKNbudwTOzyhX+ZSTwYb4k1KtqqHJ8LUCGjdGellTV8V0N
	1SJiq2xzvo7luyT6LHNv4kyyuOTe2v/pCoZ/m5bp0Ha2iD0edLRCm+Q6Cx5X0uZ4qk2kIWSOcnM
	O+bASplqi1XBGCN6Z0gGoWnh91AnXS3GYNdfBhYFHA/LiQhdB/pR4rXdyzHyJ5vlnuJ28P5RaQo
	WulW9Osa17o49ok3wsn3+b9juajfj2AqSOLZXh1trk7h/0qdIxoZ6phIUVkrbPhl1S8dJkVpxm6
	87sUKwPu++mJmfCqjrsbbuZuN+H1KzbhkuV5KXUmA+bPODECinVhsMTA+etBmj35G16U/auG3ws
	B4yee4vUQvfOYS0MzxudFLu3mRXMfBthZFyAEBuYS7tY0nw2vc4
X-Received: by 2002:a05:6122:ec6:b0:5f0:3a96:d156 with SMTP id
 71dfb90a1353d-5f1bfb65087mr1768925e0c.7.1797540015202; Thu, 17 Dec 2026
 12:40:15 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
 <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com> <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
In-Reply-To: <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 13:40:04 -0700
X-Gm-Features: Aa3M54phfNFWBdfQhZ4X7ymQM-5pPDc6gHV4E4AexVKvKHhanjjp4myNbJTHT_g
Message-ID: <CADvTj4qM=XGUOaAdNqZFAY1dpPbkZk9K=79MMLBE2Qa7E5uhSw@mail.gmail.com>
Subject: Re: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
To: wens@kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	Angelo Compagnucci <angelo.compagnucci@gmail.com>, Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:29=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wro=
te:
>
> Hi,
>
> On Fri, Dec 18, 2026 at 2:58=E2=80=AFAM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> >
> > The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWa=
re
> > component parameter register does not report the FIFO depth. Its option=
al
> > register layout also differs from the generic DesignWare integration.
>
> I had my coding agent go through all the datasheets I have and also did
> some testing on the boards I have. It seems that the H6's and H616's
> UARTs are the same. So this generation should start with H6:
>
>
>   "allwinner,sun50i-h6-uart", "snps,dw-apb-uart"
>
>   "allwinner,sun50i-h616-uart", "allwinner,sun50i-h6-uart", "snps,dw-apb-=
uart"
>
> I mostly mapped out the basics for all the SoCs for sunxi using the
> datasheets. I'd prefer if we have a bit more time to do all the SoCs
> together, and not have to have awkward ordering (in terms of the history
> of sunxi SoCs).

I was keeping most separate just to avoid too much churn when
working on this series, looks like it's merged now so I can try and
prepare a followup adding the rest of the SoCs.

Should the driver itself have SoC specific matches for all compatibles
or just ones that need different compatibles due to needing different
size FIFO's for SoC's without FCC based FIFO sizes?

>
> Here's what the diff would look like based on the current information I
> have:
>
> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.ya=
ml
> b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@ -51,6 +51,30 @@ properties:
>    compatible:
>      oneOf:
>        - items:
> +          - const: allwinner,sun5i-a13-uart
> +          - const: allwinner,sun4i-a10-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - enum:
> +              - allwinner,sun7i-a20-uart
> +              - allwinner,sun8i-a23-uart
> +              - allwinner,sun8i-a83t-uart
> +              - allwinner,sun8i-h3-uart
> +              - allwinner,sun8i-r40-uart
> +              - allwinner,sun8i-v3s-uart
> +              - allwinner,sun9i-a80-uart
> +              - allwinner,sun50i-a64-uart
> +          - const: allwinner,sun6i-a31-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - const: allwinner,sun50i-h616-uart
> +          - const: allwinner,sun50i-h6-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - const: allwinner,sun60i-a733-uart
> +          - const: allwinner,sun55i-a523-uart
> +          - const: snps,dw-apb-uart
> +      - items:
>            - const: renesas,r9a06g032-uart
>            - const: renesas,rzn1-uart
>            - const: snps,dw-apb-uart
> @@ -59,6 +83,13 @@ properties:
>            - const: renesas,rzn1-uart
>        - items:
>            - enum:
> +              - allwinner,suniv-f1c100s-uart
> +              - allwinner,sun4i-a10-uart
> +              - allwinner,sun6i-a31-uart
> +              - allwinner,sun20i-d1-uart
> +              - allwinner,sun50i-a100-uart
> +              - allwinner,sun50i-h6-uart
> +              - allwinner,sun55i-a523-uart
>                - allwinner,sun60i-a733-uart
>                - ambarella,cv75-uart
>                - anlogic,dr1v90-uart
> <------- cut ------>
>
>
>
> > Add a specific compatible to identify this fixed configuration, retaini=
ng
> > snps,dw-apb-uart as a fallback.
> >
> > Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> >  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.=
yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > index f380cb0237a9..35555f3bd309 100644
> > --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > @@ -59,6 +59,7 @@ properties:
> >            - const: renesas,rzn1-uart
> >        - items:
> >            - enum:
> > +              - allwinner,sun50i-h616-uart
> >                - ambarella,cv75-uart
> >                - anlogic,dr1v90-uart
> >                - brcm,bcm11351-dw-apb-uart
> >
> > --
> > 2.53.0
> >
> >
