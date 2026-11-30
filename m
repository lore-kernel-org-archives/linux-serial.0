Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065489;
	b=3BcL+iwPOhDvUayakxhtwurP8LYHmlPJLiWd41C36yDj+AX5hTtQqsS3fGaHtrSHOZbJ
	 Qi6dYblwONGdYp4YexXJf80GQJbIrll46RsFrOEgEczrgE0qxePFuwzpqRILnlLt1yuRf
	 PtEZR1l0qR+kyp+xrqpY3QV9JIdTkIj4qJvWYNEqsuhbOGuD1MCaFLr2mjKhZ/pgR1fJf
	 7hkiUVG4+a197+/rpvWsl4nuoyC5DEm5b6uvpsCVxUXt2xE/b4a5zuN6tnvikPE1Cl9EM
	 UiHBc27aLyYHxnYJs+PgRRzWcDMBAEFPhxSnPdwWvqTNedcOJtqh2Fn0MI4UiHRorCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065489;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ks7luHSOnWptIuNZmB+c15K0vaYSexibuTdbyuEw+eo=;
	b=YKO/O56jHn40kCfN8V1HAeIYhDXmbCeEFlb+O6WwL3bMM7OkeonHcYDVnskgKCTdi5c3
	 Fu9xQiuYrkndsJLsYjdLCBki5sS2vRGITgNBi3v+RYaLR+ubzSV1aZvwsX19ULoOdmYAb
	 qriPnWRSqOjOUW43xyXSGtj+bw3wRDMRRdF/ViBzIlOHvMSTse7vAFDOblxZi6px3J3Yo
	 OGIhMHKsOCQnK60aaoWqrmGc1gd4X/ht2csmndX0eTDQ7AIIhw2IqImgkoCuEwfk8P/MP
	 JYdgk3TH56Vwzlg/W3QlAbRyJyG4l6JlwR7Kw9tXl52Ecz1af3Huv6z1tHYgV7lIICQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GETrFd8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70760606A327
	for <linux-serial@vger.kernel.org>; Mon, 30 Nov 2026 19:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GETrFd8X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95411F00924
	for <linux-serial@vger.kernel.org>; Mon, 30 Nov 2026 19:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796065488;
	bh=Ks7luHSOnWptIuNZmB+c15K0vaYSexibuTdbyuEw+eo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GETrFd8XgDjehwJi6k2+kvKTWEvEgkP9cI0xj29Mggj1SGOJ5xOvnhZwbVVmiABKD
	 zRq5SBwDNqJR87tWOGin4D9Ez3wfVbKCvcGaFxzNw/MyQnfB13Hoi4w0ncTVvm5vHq
	 NX58f60WOVEVZBFdDuB13gWuS2Vf+kZu4Ort1zB2lfiMZA70Ng7Zwv/iJnl89RvQWX
	 QdkQmdIMx565xeRqZ61c7VGrX6m1j26N62mBpiMKfscl8YKBB2vvp3XWB4VBvTm+Tu
	 ju/MvtoL7FUjM/d2KywoWkTTM21rY1q3TVJdduS/Y5yOX7J373yvzD+z9Ulbz4//56
	 sznYnGfXWYZ+Q==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8a52db5f9so13135660a12.3
        for <linux-serial@vger.kernel.org>; Mon, 30 Nov 2026 11:04:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFzE2AE+wasIvd2zTxNjkA/nf4F+Rj87VN+r+7x7xDyNYJ31ooxjSfv6KVyxF8Iy46g1lDT7BIQUgJym0w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MYw0j+JFcxes2o0PXXwR98RiNv2W1sJxrTwhGEaZ9qBy1fp82
	2Vqdy/t2COtuN0z0waftVoUzJxr2D0SzjzfiPzgpgcncUhZW/ZPL6I3eIZaAmINAhBtweXO8f9Q
	M0W7CqLPD9vfFVHAbzpgUBI2jeCuBXg==
X-Received: by 2002:a05:6402:274d:b0:6ba:92c3:fef7 with SMTP id
 4fb4d7f45d1cf-6ba92c4088cmr21897255a12.19.1796065487533; Mon, 30 Nov 2026
 11:04:47 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261009-cv75-uart-v1-0-38c098efaa99@ambarella.com>
 <20261009-cv75-uart-v1-1-38c098efaa99@ambarella.com> <a9e45c44-00ae-4963-b8e5-dbf6ffa18975@kernel.org>
 <6883d29c.81aa.1a16813c5a6.Coremail.zl020895@163.com>
In-Reply-To: <6883d29c.81aa.1a16813c5a6.Coremail.zl020895@163.com>
From: Rob Herring <robh@kernel.org>
Date: Mon, 30 Nov 2026 13:04:34 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+MfGrf+7iYfaB+AKjHxUzXpPhiLxG9wEH214aE+=LMpg@mail.gmail.com>
X-Gm-Features: Aa3M54qtiK73cBOLDpskoRnHiY-RNOF-PEIBuCxE-QxwzjTBWq3NYsDAhGg4bUw
Message-ID: <CAL_Jsq+MfGrf+7iYfaB+AKjHxUzXpPhiLxG9wEH214aE+=LMpg@mail.gmail.com>
Subject: Re: Re: [PATCH 1/2] dt-bindings: serial: snps-dw-apb-uart: add ambarella,cv75-uart
To: zl020895 <zl020895@163.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, longzhao@ambarella.com, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-serial@vger.kernel.org, Linus Walleij <linusw@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Oct 23, 2026 at 4:24=E2=80=AFAM zl020895 <zl020895@163.com> wrote:
>
>
> At 2026-10-09 19:26:32, "Krzysztof Kozlowski" <krzk@kernel.org> wrote:
> >On 09/10/2026 12:59, Long Zhao via B4 Relay wrote:
> >> From: Long Zhao <longzhao@ambarella.com>
> >>
> >> Add the Ambarella CV75 compatible string to the Synopsys DW APB UART
> >> binding. The block is Ambarella IP with a DW-like register map, so it
> >> is described as a DW APB UART variant.
> >>
> >> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> >> Reviewed-by: Linus Walleij <linusw@kernel.org>
> >> Signed-off-by: Long Zhao <longzhao@ambarella.com>
> >> ---
> >>  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
> >>  1 file changed, 1 insertion(+)
> >>
> >> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart=
.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> >> index 49f51b002879..cec5c679f1a9 100644
> >> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> >> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> >> @@ -51,6 +51,7 @@ properties:
> >>            - const: renesas,rzn1-uart
> >>        - items:
> >>            - enum:
> >> +              - ambarella,cv75-uart
> >
> >
> >This depends on vendor prefix patch at least from next point of view.
> >
> >Best regards,
> >Krzysztof
>
> Hi Krzysztof, Greg, Jiri,
>
> Gentle ping on this series.
>
> The ambarella prefix is in linux-next now.
> The driver patch already has R-b from Linus Walleij, Andy and Ilpo.
>
> Please let me know if you have any concerns.

Not sure if Greg is going to look at this since there was some
dependency discussion and it is from before the current rc1. You
should resend this.

If the binding doesn't get picked up by the 7.5 merge window, I will
pick it up since it missing now causes warnings.

Rob
