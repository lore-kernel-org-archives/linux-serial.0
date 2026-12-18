Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602609;
	b=OfZH8/mqLIgnhpFOSMx8Hr+BqqHd2APOjAFWQx5GAoQmUyMkZmwIzodpleC09LEUrYyT
	 C6YblPIxY6WbLmJrdqwMaUPEOkx6kqit2h/BXo3MTsEKwqTadU4G+1RpsaU4buK4pJoks
	 oqqTijIhVEzxclVv8+K53qM4lBhanePo9iMsHcOqy7ZIWdpzrEyCFOthpyEtpv3d3a68u
	 Nnfx6UUDYwEzg7L5MbSY5jgr4b5WuX6wlyirsb0gT/R07vDYLOAIBZZclAZFW3sdvr9vB
	 /Mjoaofhhlsz3qBBWuPYZN1M099VTko+DL0ziWGUBLuK2lXdocxYg2dSCqqiXrsIWpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cAjDKWpqFC9TTBHwzjYvpUV2eSJlHfDnHLCFnfj6nFQ=;
	b=DMtXh7D0cs9wOt7NYBP/bCvk4SsMv2M7IfZ7WorrZZFkWr5yXqrfO3PG2w+OUwXhMeXX
	 vgzOHxtQna3An++pjPyetBpJXdoykYNJWRaKyQ418U6DcNaJFNy5P+2HCyG/ZCBbv7kO3
	 3Ci/+rsI2pPWxBC3EfLTog+ycLa9yvlNUdSa611tB6iOnKMGEE3uDQs3iKuhK8ta5tB6e
	 PwD/uS3qX2BVLhcJasHN2yk+FtW4b9SLZi9ZFUgu8Mehl8kFNH9KLACbLBHnza8TCVrbx
	 Q2FYMYZM1+4wZ29ujNtRMEHnVI86mof1xXwED3ponOxtnfh+IuFei+KNVzFHPON4z5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ooakgO76;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C051B606A331
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 14:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C051B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ooakgO76
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56036ab118dso8667061cf.0
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 06:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602608; cv=none;
        d=google.com; s=arc-20260327;
        b=CHgKztORWEvZAnfmhRXFZB0r2z9FzFFrRdPzbuGGPzc5nhASyMAnQxddq8MuzFXUSv
         vkx7oKIbcy1ahaZIoyjFodurf6XdiMVBsGYHsXmZmyUZbHzT1tOVMo78XEunFM4ZcMp0
         UlwR/y5KOjQmqm6btx3IEqlyERdcmmjVB2xATqVCp3UsE+uLRGULaj9HM0UjgLRx87yI
         njxNhmu83oKOsl7Kk83LNDplYGOQXSAn4CaVOCFWTUGjXcC3uPS6K9Itx1Ht6NWMS21M
         a+DY0e2FjTkapux37zBEG7C7pzjr1g/NgCHoiLv1s90MjjObnhadrBdcOB+/8R+orEpM
         arMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cAjDKWpqFC9TTBHwzjYvpUV2eSJlHfDnHLCFnfj6nFQ=;
        fh=q3ugtF0PqR+b/pHCqH52pCyE2qvjZ4k4fk8SsB2Lx9U=;
        b=DDacaptcYgEmRcW55VMzNUSIY9h+Lmj1FuU/JSs7y1vb75fAdHZuLavGM3viJ7ODxi
         Yza9hc34J7xb6rORUVzFJcuOhtptDKXCuz2c6PSBOsTgk7yBdMyIU5o+0CT8a12YCe78
         KqMTAZyCcy/eiWeDV29RkRF7ZXdQ2o1r6q8uYGci7RVNWWqVEKUcLe0+QDl+oAbvlfqq
         EvhB1kUE9fUXguwEJW0GLV/JZEqpPUVQpEWhETbbYQMHS9WS4RPtWTV5ZfKs8r5Q2ThS
         p2ppsX5p0MFIIRGqUI26/M2cO8/DZ3pZ77yiP9j4UUvHZy1axWhLYZSsoBtdTA4GDHfY
         V9TQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602608; x=1798207408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cAjDKWpqFC9TTBHwzjYvpUV2eSJlHfDnHLCFnfj6nFQ=;
        b=ooakgO76q08+17g8G2mKMW0R1Cgn+3Co1+iCmAXmthAed6kGI0+OHO3kdexIi7N4bu
         ayxPZI6zoKxaUk9VRV5FtjT5GuoMhZEr+3cRKh1yx1rlzjM3Wijhq7lwdF4mq9ls0zFX
         BC+iobMDVk+BTt2BI9sEgGFC2qSGCFQyZMHg+Kj/kVmEoWv4cbgrmkprg4fDzuK2cVRM
         oCaiqsN7mZ+i96y3YvE8a4EgmHcn5cvPsFHx8e20Xd2M4fqxjLfu5zy8Uhizvwj7kMNL
         erb7JKhkDXWjdKbpTl9t0ruHBQnCH+a4beexfS/JNQgVtUUii8rN2rovYFaIMbOvqqyN
         826g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602608; x=1798207408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cAjDKWpqFC9TTBHwzjYvpUV2eSJlHfDnHLCFnfj6nFQ=;
        b=X/c++C3BW54Sx4zu2JcJlAFquJrQApR3VQBjrT4ur48twzcqYe9nxsYtr5crFAz+FU
         h8FXbLP6mkxW4G6uagakeV+mdGNeXaFA4l1ymj61C2roicqsZ6rnx9iRTnv4efM61NvP
         mxoLtYYPjrLD1H8aGLapgJqa/aqZxdnySonLFWE6QaGQNWOKmXhzpvAygDHA9OuTjR1G
         qzoIIq2hbdMe9THbNxEztokPuekqVdgYmCSK8ihJRizbITkajVAo+XIOonPRqYjBexr3
         H48wOwbLsKHTXGEwqKVtw8SmOQ5NAaxUfaNLQBFZf7nYr8A2utV1ecWILpBgXYqagFHk
         plOw==
X-Gm-Message-State: AB4q+uHV3wyStQhOjAQf4Do8/iRJs6QTPs1AYPUZtDe7SxYdUSQkyP41
	OLfCT4RWuyEfj02HSiova0cOKPQavlngpAFy5+LBnOdomjyD53Sn01HRseu2sK2IIMuV+7XEvCi
	I7A4FTjfHRAHk4/KEanmAhSp1zNIXrcgxUbrq
X-Gm-Gg: AZFdTZfN9c4RKNXDBWf1Yzvia6wi5Ywbfi5JDl1YPGmBqZ9XcnduGBjiZISN825PHG0
	W2jDOeMmzibm6hCfC+m+Dg/kqCP++Wnc+7r3TGT8aSJJ46Ws1/1O45ArYUCbsStAxcRBv0iyrPm
	NUXvBOvVVNSXXIWE/V6F0k4RV6nChCXv4duV9HZCaen1LyYHSncfMvsDO72bVKLZzNzN1VY4ge7
	N1TR9GlAygk7mlngBteH3Pkryz23ps4Uvqbw5rE6IWGuiUZmOcqmpdOet3VABpLPHl+/NK4F+qS
	q/oWsaEByQndplRlg2oDVlNJA4t8zQSffrEEGrRtUob3+BLgJUI+ys1p3Ewhoidmsdm+SCk+Q0W
	C6HPpxWp+YtLaPECaGFx3pzM9WTKi1nhwTY/0tvQ6IRAATpiZkm8vho/1sxB3nocc1h7dAquRJ9
	cOCA==
X-Received: by 2002:a05:622a:44b:b0:560:2965:172 with SMTP id
 d75a77b69052e-560508e1fc0mr81442191cf.10.1797602607573; Fri, 18 Dec 2026
 06:03:27 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com> <sashiko-outbox-277820@kernel.org>
In-Reply-To: <sashiko-outbox-277820@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 14:03:16 +0000
X-Gm-Features: Aa3M54oMPl1Fb4gcbdTtrj_5QttjQBG84O6PjYwwhMvIZpeH3Xm6HELALkW-ar0
Message-ID: <CADT+UeAVyMH-Vu9dN=Q-Bt3SwKto2JROcKPXiaKB+F=pH51-7Q@mail.gmail.com>
Subject: Re: [PATCH v2] dt-bindings: serial: renesas,rsci: Document RZ/T2N support
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 1:49=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: serial: commit message contradicts cover note on
>   PCLKSCIn mux
> --
>
> commit c5d9e4538fbc485911079f0672d0e1829373cecd
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> dt-bindings: serial: renesas,rsci: Document RZ/T2N support
>
> This commit adds the renesas,r9a07g076-rsci compatible for the Renesas
> RZ/T2N SoC to the RSCI serial binding with renesas,r9a09g077-rsci as a
> fallback.
>
> > The RSCI IP on RZ/T2N is identical to that on the RZ/T2H (R9A09G077) an=
d
> > RZ/N2H (R9A09G087) SoCs. The only difference is that the PCLKSCIn clock
> > source mux has an external clock input. Hence use the RZ/T2H compatible
> > (renesas,r9a09g077-rsci) as a fallback.
>
> [Severity: Low]
> Does the RZ/T2N PCLKSCIn clock source mux have or lack an external clock
> input?
>
> The commit message says it has an external clock input, while the note
> below --- says the CPG mux lacks one and is handled by the CPG driver.
> Clarifying both that point and that the difference is in the CPG would
> make the fallback rationale accurate in the permanent commit log.

It is a typo in cover letter. RZ/T2H SoC lacks an  external clock
input to CPG mux for serial clk(PCLKSCIn).

Cheers,
Biju
