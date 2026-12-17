Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535109;
	b=tzVCYIKV4KvsuuATC1ihc4WGYtJM0HyDqvDRc1k929t0QLqQKnH87c+LGawvxU5s4J+F
	 0vtkAq+phQMGbqFqYrAKySNOa4SRrFGo0iwrrz5oAakoOZ9Qe+0d7QvMCbh4e4K670Y+i
	 I1csQEH6FRBQlPUqWsV/yrkU+tLZZeJKZHkWzUJ4B2QiQyffHrNTOLYgWJ9bq9stE4hq6
	 HFP+4qXwFbNIJlY50xBaXVkcNXtjvY25iGtOIyyx+/ss+7IU4ZFGkoV8c5nBY6rXJO2yc
	 p/GI7yu8UPzVHgtrqa2H4jECWa9qI37oRzrmpJ0XtSY8sNPOzR0dmxAnqXBaay5yC0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535109;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=GcPDTaNR8a2khjbLRkFlZdsv0Y+bcbrlAknkxCNj4iM=;
	b=a3DRPuxqiHrNsObAreiJDDQcv+/M/6WN995/JUqghknkfN2HfsQY/2JDhbODutTU9QkZ
	 0vaOlMAuzhmQG7wtNAJY2mYhuol1M3XrJjol1B7BHJL3IJ/tCT2782rgTWCdn7Pi+bUOf
	 ncHjDJeS7Arl+sewWDegvw2RVaqonX86jY3KJEktpJnMLIuJHwqTxUS4C7nrVQok2JR/O
	 HJyQNgCR9FD9dvFPHfocvVOSJ5JnVA1DtYxc+7GVK+2IAnhF0yasjIdmYAAfrV88rYitB
	 JN59MKJADF5tqsxWP9YYssggBC5HsgBlps5IjRb5ED1EeIDVnpEgdvrvkEhPi/lFfvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=h7wnLWdY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=B1+7uWmg;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E2C606A33D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 19:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E2C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=h7wnLWdY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=B1+7uWmg
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id BF9281380704
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 14:18:22 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 14:18:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797535094;
	 x=1797538694; bh=GcPDTaNR8a2khjbLRkFlZdsv0Y+bcbrlAknkxCNj4iM=; b=
	h7wnLWdYwciYHVbOTuRFhAWK1Cth+s+HMCjGDZp2qMtLRRfjiiIRRSEMrBuNN6ZP
	RWGhcmz7tZMKv0Vw/384akyJ3m58W7lSti89w+AzuYajrKF9H+/3fxK8HwIuPF8d
	9nxLlO0THl4+YmRkVQ+0T4ZQ7x4LPCv+mCB8WOHWlB+2KzoKopQ7Ti0XUPOMvLNF
	w3bcCDjNq5E2ueHe3JTynNa4U5ccJI4cJMayVSqGZr/5fIto0VDkiMemsSe0QSWh
	vTwQIKP/w+qLke828MposDHR67iTlRNHrjnPys5mFqCEvgJ2hek1nt/rzb+MKjS8
	EeIrkefHuNCEk7c41bZYyQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797535094; x=
	1797538694; bh=GcPDTaNR8a2khjbLRkFlZdsv0Y+bcbrlAknkxCNj4iM=; b=B
	1+7uWmgjkxjxG7v1Je8C3DY67zFecZABaOir7oxCrjvRE+HBqaH0K6MTROd1Lwr/
	35V8xz3GKnnD8dwfKk1WM/94GC9VR+xHqStI4nJq0ByM6OQ7OuoaOVjB8YuItN9g
	+kvTUoZ7kMxru7INXWJ/o7NNGMeJbkgmvHv7TSVKDt5U4OCWJ1o7a+r/Lf6ydm1l
	5sRJyapjzuYdOy932DLkO2wwIoYOkVA8l+j0UObLgnX+qATLSfx/mtNbCdysfwQn
	fZOn38EzEaPPKyASokt1Yr6tnLTlRn/sFkwjwCZf9uGXW3RPNeT8W6161snF6j9B
	aCoXJNOCmdj3czKof6W/A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797535094; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXNlcmlhbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:gmK1fYPMibyocSo059nj9sUs8VoTqzO1DEC50jr3tWuTk8u
	xzCCfbN2kQyF/SxIOJVLBYZwF3OYSiwKlwLlJy+l1SpcDlktHtMKydue5GmjxpKj
	Mo/Y1Vd35+iTYK2qmq/hasq6g1969eV54FvZ0MmQyd78GgG49C8il7SuIU1fJFtJ
	jR6F1IAaZ2jen/B8kr/yNDAvKcwhxo0/OGO2K0M38u07AvEa22bZrWE6wEs5CO0O
	5MC/wQdUmwP7vG+gQYvWsliRQfKCvEU3t/NkzAvxgbi9tm12b4DbbsGEZmqiP6g5
	mMW1o6uod8E5tMsS09qZAaqkZEu6Ajk2decKFvw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:NcInxaOyFAfc/SLNFV+6eRffHnXb4E1hRgLGrJ3eAkQ=:UE4wwWrNBNmq8XBh9thwTUCjUCDSFsaaYuZg2jooYD8=;
X-ME-Sender: <xms:cjUka-o8xaAabaFjQgCNX7fnTK36AOIlmPGr_0_ng8DKM2iCz26wsg>
    <xme:cjUka3f_-5fw0KMhXQo7wFN5VailREv1U6DjwhtUVolW7lOfmyzw0NT3EioRi1IS1
    zL2XQbP3dTeGbbZNrzuk1pEqjDfvSJZ5kqThAzxB4OZHTuv2H1C5FM>
X-ME-Proxy-Cause: dmFkZTFiyuj8OCF1qmFv2NLwv3lS8GCX75dpJRImi8S5lru/1k3+I/7PI86ZBaSfeQBJc3
    UPQaKfPqbh33guMHMY5jHPnqVQh0RdLpbukfgXG1HUfAJ+YfZxNj1JjvL/4FmGUjkOnvEa
    X09BJiWUuuuNwkSaYa81IwOhjmzJurhfAqKDweFuzgObkyNSn7XOB+E2fMQiiMBGic2ApZ
    lFnapHQG39TgPOCpi7aF8b7aju7vTavo1VciExbgdd+hZbiXosHaU0sjKWDV901qbgACoE
    GkrCg9rV9lzzXfmBlN1WwnuvBqJYmWAATwKaRMHaaW1r2+CV5yxwbBtfzKaD/R2S9LZfUm
    +qSJOFPdNvMITrKbEr/uQHqSweUoFLU38vZy26uUtYhthY4k1jtM42w6JUnWURWLCiPkWN
    qFsAmSzDJttPLW1Q/r/B6OB8rJBDIY78VhbFgGdgSmfqHB6p+Dlq0Z5OPbF0nxdrefi1qe
    aW5n7N4glu5BMANDdQUoaI8B6GfY/O2loi5ab8k9gw30nBkopnQXc5wWOYjktaqA65bAVR
    +XHiIxuP/nRM8hPc06jARPWdoNZ+HMLR5zavJPcty9V4d2gFhlyx7Mr1HfEIaO/E8mU+sp
    bKPBa65/VFY2eFUM20/RQDa4ZszDKOuS2k2+amICHidKV/RgMrngpJ7+1GeA
X-ME-Proxy: <xmx:dDUka0pbNwHiw31NRHpAAcV7SQhG6Ep7olUOMHgy2hfk083loUP-WA>
    <xmx:dDUka28kUEJQikYKKlD5CU0yPIkVmHwKnMlbn-xxAgdktW0oLDLwbA>
    <xmx:dDUka63fJM_ykqE9i1cwNo8AFq4V8-moqrAbpPhjYEoWVzq5VxyKwg>
    <xmx:dDUka5BpadYvSEnp0JkkyzBnpKpqeLYSDbvz48C2l5wy-IVMkbJppQ>
    <xmx:djUkazDdHznd7ZzGeHgNWfswoLFgZ4ws1nRZ_k9EVYG9QjdUbyApNHNc>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 89C2EF8009C; Thu, 17 Dec 2026 14:18:10 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AlcNyVgdaXXB
Date: Thu, 17 Dec 2026 20:17:19 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-serial@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Message-Id: <cc4eedaf-626d-428b-b1c2-ed0922e3488d@app.fastmail.com>
In-Reply-To: <20261207-t2n_bringup-v1-3-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-3-16d01baa330a@bp.renesas.com>
Subject: Re: [PATCH 3/8] dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Biju,

On Mon, Dec 7, 2026, at 19:31, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Document RZ/T2N (a.k.a. r9a07g076) cpg-mssr (Clock Pulse Generator)
> binding.
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Thanks for your patch!

> index 655154534c0f..1db1d1c70229 100644
> --- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> +++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> @@ -52,6 +52,7 @@ properties:
>        - renesas,r8a779f0-cpg-mssr # R-Car S4-8
>        - renesas,r8a779g0-cpg-mssr # R-Car V4H
>        - renesas,r8a779h0-cpg-mssr # R-Car V4M
> +      - renesas,r9a07g076-cpg-mssr # RZ/T2N
>        - renesas,r9a09g077-cpg-mssr # RZ/T2H
>        - renesas,r9a09g087-cpg-mssr # RZ/N2H
> 
> @@ -75,6 +76,7 @@ properties:
>          - extal     # All
>          - extalr    # Most R-Car Gen3 and RZ/G2
>          - usb_extal # Most R-Car Gen2 and RZ/G1
> +        - sciextclk # RZ/T2N

Missing "tck"?

> 
>    '#clock-cells':
>      description: |
> @@ -108,6 +110,21 @@ required:
>    - '#power-domain-cells'
> 
>  allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: renesas,r9a07g076-cpg-mssr
> +    then:
> +      properties:
> +        reg:
> +          minItems: 2
> +        clocks:
> +          minItems: 2

3

> +        clock-names:
> +          items:
> +            - const: extal
> +            - const: sciextclk

Missing "tck".

>    - if:
>        properties:
>          compatible:

> --- /dev/null
> +++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
> @@ -0,0 +1,24 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> + *
> + * Copyright (C) 2026 Renesas Electronics Corp.
> + */
> +
> +#ifndef __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__
> +#define __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__

..._CPG_MSSR_H__ (also at the end)

> +
> +#include <dt-bindings/clock/renesas-cpg-mssr.h>
> +
> +/* R9A07G076 CPG Core Clocks */
> +#define R9A07G076_CLK_CA55C0		0
> +#define R9A07G076_CLK_CA55C1		1
> +#define R9A07G076_CLK_CA55S		2
> +#define R9A07G076_CLK_CR52_CPU0		3
> +#define R9A07G076_CLK_CR52_CPU1		4

R9A07G076_CLK_CR52_C0 and R9A07G076_CLK_CR52_C1?
Cfr. Table 7.2 ("Specifications of clock generation circuit (internal
clock)").

> +#define R9A07G076_CLK_CKIO		5
> +#define R9A07G076_CLK_PCLKAH		6
> +#define R9A07G076_CLK_PCLKAM		7
> +#define R9A07G076_CLK_PCLKAL		8
> +#define R9A07G076_CLK_PCLKH		9
> +#define R9A07G076_CLK_PCLKM		10
> +
> +#endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__ */

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
