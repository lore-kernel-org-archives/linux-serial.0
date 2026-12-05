Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796495684;
	b=hgfFqw5q1fLFImwlY7OJTZS5leKspEU4n/RoKJIEZCemdNlmcRNCLKBYGGv7BENO3xME
	 OnaWqQnCTAL5zxFwt+bRt5nKL32rfhQ8zyTyDgsLoGPerTsDcCOhKetwb4f4nmJIJYNAM
	 KBthAgUkZwHapU1EWZmUT+r3WRbMoF1Bpe/YZHvpWllorix4IcOc35eBOsD6nOR0D+hI1
	 Oj8K602s83nFEYBb6k4azFg7mdjw+dvFstO8B9ugCVvX6PfJc7LAG0Ou6GS9NY1+shXyC
	 6kEVmYVIt7HMZdUlB7/FzTJ+zTJFktSq5+ya5KMofhzaG+84HNam4TRsLOHjS3T0Gjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
	b=Nmyund/MKXPWii1diFCBu4E3rJCeXSTtJ1ppkcZsTrjjlqBimtgmOemyzr4QMIikK9zq
	 r/OuZSAP0jn2xFRDcL1mkCqp8JlfzA8+norLwjKQ4xTW/85ksN9dB2GSjRHHtFRhC5HA4
	 EeUvzVc7AnKEZvj7ZmoHoRvSjtiOHmmUt48asvVmuCf3cIoZcqZ1+/+hc8UzNjdad7Xb6
	 lvGZ/1p2Wnd0qJM+fWCBcTgc4AgB8/Afbs3Mpqve1eSmTe0UES1irCEQvp19R5hMJRLnd
	 msBA5U9cZSB8IEovD2I4H6Rt9fFy2mLz1EFYUvvPTbsBvdGi96rQgmjQq+46OZkIC4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VI2/xRDZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC98606A32F
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 18:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC98606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VI2/xRDZ
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55d2d380f6aso20919491cf.2
        for <linux-serial@vger.kernel.org>; Sat, 05 Dec 2026 10:34:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796495683; cv=none;
        d=google.com; s=arc-20260327;
        b=gd7T5ZbbYYXbCIKTuINdamHJKzYLb9Baer18TDhTWWtBrit6OqAbQwtHBx2mh7zzue
         ff8ZmYCK83AVjpOcN0lqZgS6iR0ZTRi1tRCm0ns1HacY/W+O3UWIiTqZxb5jeItMsw4y
         4ugyo3gFbpiorWHY0Qj/qoQwO8SJPphANgrsem8izT273fydvqD9fimaWyPNceu36uqG
         0DdeJmxoUWozQgzZ8zeZicXzZta/JK/Qx/KuYSrZnMQEynHLBhSDKFr8bC4s3+lpstRA
         DM2MNTAvvl3CNbWopgGywLYER+ZW4KOZIqWM0nh7ubx0isGaaeeuL770E6qRyZJ3Cjqm
         EbRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
        fh=6FqcXRee7M69Mf2htSjGm2mQz7KRFFvnPJ1Pq4RxzEo=;
        b=dbXlYuw/GxM1lY+HG2lNV+VHS05VLJ7Dp9fXVoZc11I0mwy9WVvyoJWsgHrIj4Y7je
         iTlUGPNcJ645f6nu7ck99e+Ou7gPCsrZrp+33z13/xIYVFeoFhnRBQaixYyX9g6xAx4+
         R4q94BABmy1FDY+3DmBdkOPcdC3l9MvHjjiZWx5N9x8WCO8Xw7Kdas5UexFAy36J/4Op
         ZFWdBtJ3LIkpx0jyQtRm2HkjxDYicJOrET5ba9F4holoOP2eP932a2ZEaHy+u3kykxg5
         NKcuVpxhVRAv3nxDWJP8TLZPXbckTm0ZE6LMnOj6xF00XhRTcg2WLMsmO1CTFXN7Rvas
         hVMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796495683; x=1797100483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
        b=VI2/xRDZq4VW89prEmH4BPAwwsk6TMNO9xD5U6hA7e1J+47D6F2rjptk3GVnGhT5Ax
         4uUf9mFuyIMoQ86+tRdIiJibFHnTOf3jbGtBjx5fcX5LB/r5QTl86e2/ca2G8l/2UUDT
         j/QM1zcM/KpFmSOiAwkVKQiQPL+l9XAjauUSuhAbnmH6DI1Gmvu5yFEFXUEKjhx2MU4k
         9zAbx1+HX2P2aXVjbil6XhQNL5OoVuy6oXSqXDea1WUYErrdsPk1m2l9vfXa294W6H4k
         I3sDjxaDRIDCwaTW3TQX5ugNCn8Qf7tjRa7+sOX85LlRHe3QAZ5Rl/UAoNWb88EfzZs0
         nvcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796495683; x=1797100483;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
        b=2wSmXaRAlgcpB9DnmVke2miG5uF+tm7297J/xEOoBzEdBWXfzOdBc1KGZYFAOjjksO
         Nqn0MbnNdy2q4ahccs8EDzXfugi2YZKr4jjhBE2qd3pzcFT4z5U0IZCIWqzMA1nvE3WD
         lQYKKxIvh5p4uznfb7P732RvgJcUoIJfFglKEt9YjVWrlJiVJouxTpbB3gauNV8Q4srN
         VnKlaI37/ZBF1f9iOlb2z6WiG/lQHaS3NNZRxHm/FfttanPz1/7PocJJFXIrYsyWdi1e
         mGcCBek7zvSu9jTemf4R+48DkkTUP9SNT7IGxW0cJOWdFgh2mFpBThIm/ohdspjfT8YE
         kSmw==
X-Gm-Message-State: APuU4Z8db+MEKj9dr8E0e7zNhCjvAVUmbqAVyQcYamJ8bi+vTDTSiLa+
	cpRXWilUe4QGFX9+Zduw6imG/p2gtP3+vQZuz08sCf63A2mNLkfukeS5ZnGRKlPDXiSp9/mk/uZ
	lp42bIs9widBT2RuzWAgd6Q3QKBcMIBM=
X-Gm-Gg: AZFdTZc3J6tFJEszBySrkEpZIm0tlKv7d9E4uv6gj2UEJWPEVoAYX4X3H01MoVPd+hk
	SNmBrHjXNk9mQnXQDCx8pz4hwxgvZsV5tA2pqFJ3TQlYhhNxqd8naTliqaNucnc0gFM5Ryj0GNt
	t3gEJe/N9rYdWn0pIYLhsd6Z1jNWK4jcZ5o2dfnxpl6B5uhICkizG+DbbUXuXAt786wJF2w/5hV
	1yzOqvE4QztkC6YPdp/4DDPvlp9e1Tim90E6Jf4eo9jfYsn3HvX/KobUBKhxH9nhZBwwdnCf8WR
	du1xzya6jS/g62T4rL80Tw9OFIi7Aa9F4lEfac3W7etfyZH1oGcyFkk1FKCpBN5w/9lNbbkN1g1
	pZ4XHBWkopiX0uQ/freOuScm0GufMGq0YpF8k6GFsABUw2CrKTW4AHQK1Yt2CiwdmBI9So5RLTp
	ywodm2mh1UKjXc0piiUOnapX8ampI=
X-Received: by 2002:a05:622a:1f09:b0:55d:1944:a2a8 with SMTP id
 d75a77b69052e-55e38d78f9bmr77303131cf.50.1796495683159; Sat, 05 Dec 2026
 10:34:43 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com> <sashiko-outbox-251754@kernel.org>
In-Reply-To: <sashiko-outbox-251754@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 5 Dec 2026 18:34:31 +0000
X-Gm-Features: Aa3M54qjep_P83JbsqRHWt0NXQl-zvNNE5dmcs7qLrMTiWaRRN_uCEYzvl4gtzs
Message-ID: <CADT+UeCphkpndxSFsvLbOFxqJEfj5sK-u=ttLaaM2+gPD2d-jw@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N support
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, wsa+renesas@sang-engineering.com, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 5:10=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: serial: RZ/T2N compatible rationale contradicts
>   RZ/T2H schema
> --
>
> commit 6726688cff01b759b63a07dc6671eeb693fb433f
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> dt-bindings: serial: renesas,rsci: Document RZ/T2N support
>
> This commit adds the renesas,r9a07g076-rsci compatible string for the
> Renesas RZ/T2N SoC to the RSCI serial binding and applies the existing
> RZ/T2H property constraints to it.
>
> > diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml=
 b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > index 85ebb3056066f..4fc9a7b0a9e89 100644
> > --- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > +++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > @@ -14,6 +14,7 @@ properties:
> >    compatible:
> >      oneOf:
> >        - enum:
> > +          - renesas,r9a07g076-rsci # RZ/T2N
> >            - renesas,r9a08g046-rsci # RZ/G3L
> >            - renesas,r9a09g047-rsci # RZ/G3E
> >            - renesas,r9a09g077-rsci # RZ/T2H
> > @@ -102,7 +103,9 @@ allOf:
> >        properties:
> >          compatible:
> >            contains:
> > -            const: renesas,r9a09g077-rsci
> > +            enum:
> > +              - renesas,r9a07g076-rsci
> > +              - renesas,r9a09g077-rsci
> >      then:
> >        properties:
> >          interrupts:
>
> [Severity: Medium]
> Should renesas,r9a07g076-rsci declare renesas,r9a09g077-rsci as a fallbac=
k
> compatible like renesas,r9a09g087-rsci (RZ/N2H), or are RZ/T2N's clock
> differences missing from the schema?
>
> The commit message justifies a standalone compatible by claiming SCK on
> RZ/T2N is fed by a CPG mux rather than a fixed bus clock as on RZ/T2H.
> In fact, RZ/T2H already defines operation, bus, and optional external sck=
,
> with r9a09g077-cpg.c driving sci0fck from CLK_SCI0ASYNC and bus from PCLK=
M.
>
> Meanwhile, this allOf block applies the exact same interrupts, clocks,
> clock-names, and resets constraints to RZ/T2N as to RZ/T2H.  The follow-u=
p
> commit "serial: sh-sci: Add support for RZ/T2N RSCI" also binds
> renesas,r9a07g076-rsci directly to of_rsci_rzt2h_data with no clock chang=
es.
>
> Because Devicetree bindings define a permanent ABI, omitting a fallback
> breaks compatibility with existing RZ/T2H drivers if only the upstream CP=
G
> mux differs.  If RZ/T2N instead has distinct RSCI clock inputs or IP
> differences, the schema should constrain them and the changelog explain w=
hy.


RZ/T2H hardware manual does not mention about External clk connected to CPG=
.

From the clk frequency driver needs to distinguish External serial clk
for RZ/T2N
and program the  serial register. Currently the driver does not support ext=
ernal
clock as we don't have a board with external serial clk to validate
the  feature.
Binding describes hardware.

Cheers,
Biju

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-t2n_seri=
al_bindings-v1-0-7d98125dce02@bp.renesas.com?part=3D1
