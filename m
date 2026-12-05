Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796495893;
	b=G7dnjeMVAJLSF+aPLE86ZL2axairCbgf5ShCKnwsNBpTqoy3daAK/lXeOw2jqOy1bDHm
	 ehXiU+Ok2qYQjRO3sWZug4tTEBQ+V683gYG/0v4lLWLLaDCUilR+ambZ++q42C+8jSABo
	 GRwlqQkmhZVaRAeUYEC5BAKOJ8LHcsXP07qdzjvAFiZ/BdsyAjb20rt7BQOyITSIpSJpg
	 MNiJ1qrVZhrSH9dE1s7tk63Ylsk1X+foCF38u1xBWZuuiAjJoIHKNfmVDEIGEaH0eCYjW
	 WJnIijY2EaxlyiVDTXmZoykGsGDuCzdM0omgerwPshDnBTlYS4d27+D6ExjAg8CjgKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
	b=nrSoMeKf3Jr5tPhEarfSvIospClcxWnskJdCaqHSgy3iqMYa1/zDl1rbVD6gmMLAtyCN
	 CEaVl3y4Xb8hTivvZtfl15k7gE9Dvlsth5EMhHktK48sgVaJ/UgOTWnY+JJy6dQZe1nXu
	 +JMTZh+3gsC8LL6dUdXSEfYqq5bz45gNZDkVmzxeijn29kNOC0WLb3ls/c5JfMxNIiciz
	 GY6whuRzXa5n1+PgRJeSOhdUqDlISsIHCvlQImmEZ1pkyrXDWXERzZsObfUMdCapS7Av6
	 Im1xD+D79D8C/KLvjcj/1RvCbwdF3ymh9OJbtN/xIiyG04QBqw/iRU90xDrZne/LeCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7CH3Lwz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF81606A330
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 18:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF81606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7CH3Lwz
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55d2d380f6aso20937891cf.2
        for <linux-serial@vger.kernel.org>; Sat, 05 Dec 2026 10:38:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796495892; cv=none;
        d=google.com; s=arc-20260327;
        b=lrp0W2SjrVcTNEKFxVjbVKGPp6yF06dg6VXbb3YXJ3H/aaYufrJKoZO/wu2rlMvFqB
         RfS3Don248UZ4Kz+xxsLBlRFipvEC2uhigMq7b6z8u8XiNkGOTREGCwjaNfIHL0x1mw7
         7BxymJP0VBxKRvUC36x9grivLsWoc6PZe0edtzu3MeDhGNH/4KT52jI6jiwoYTlC66Lu
         cMtVu2N/ryA/ZdSbm5X4YJW/3hq7LgBQ1+AM7mInp7eVMU25FUcFhSkAaUrUBPA9h9Kz
         CAnBd5QX5fQ3V2dKd5Kj6wky4aUfyzkYWe4jtcXY04LJ48KH5zpZJz6LhtcMIK40h/6n
         D8+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
        fh=6FqcXRee7M69Mf2htSjGm2mQz7KRFFvnPJ1Pq4RxzEo=;
        b=rWjoezqLCoKriHkmbm8Uy2c6BsPNO/2Nkw37BjJsEp4IiPwTrPqpg9W6PMFxGQ0qOf
         E8i0skzaeu8kpj9KiAF/klEnT+R7VW8Yke+579kcQRsmSr0vmgBAfNEbSjR3wimxLdPj
         /ReAkq5Y2kr5QE/JyJir+kUTfFUHqoHYlFDGe6OvozRVXZVPtW7XwnHEzKI6+OsyTE/0
         RdhL31vE2XvwWSVph3ztvdoCRm7ZQ6DnVT3U6YZ0VaudymdM5QEpfmiaDVXxyrSfb8XK
         PYSJu9a7AE806LhwbikLyWIy0TmncdVHuvig2wW9i7gxcI+vTbTOevK05bRP5eo43LH5
         9w3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796495892; x=1797100692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
        b=s7CH3LwzUMroWuvjnOcV99c0HxujCvxjWorXjkH+MjSSRXHjjr27lfpVaa9ghm6uo7
         xdrJJQjEaEeQHUQzJ6pknsXQNwxP5g9UtwPEFepSJcPERkQNQSKOwP9F38w/EVT7bGTf
         c+9Ltc2N6zy5WkbtVbWIHCeTHk1dj6ZjdefbmLeBQYV2xulhFupv0j6G1F9srD35yIuE
         +M7a/k9fCIktk3oKqgWv2+5YmiPiK0MsvCF6niR42GYZkD4eIavQeMHCarhWzNBSRKoy
         08855I5VPJoESxRqtKqZYbHMEik5S8fSYmNvwf3QXQkh8a8cLq3qj2fQsxtY6A5rCiDH
         2QYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796495892; x=1797100692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
        b=NQ+tq+DDn3qkd9dWjmo9BbkvIbrBMiD5DQv+X9xeB8C9EAFo9ByIHMHhfwBfCTBFXh
         Fg9XUzxEw0WKA/P0kYgVOz3/0+gKfvXOKMzbhpupJYHpYOA/W0ZExDgrmTcTeA+pbPfZ
         o+zI1xGrZJ/jrj25U9XKbHnRd2JKBRNVpvbKaxkg46kXzxZCg3IkzDbIBYvfXEEjkQk3
         MgXcdY70jceUXtUqGSSxQXcctNNhJdLQEdobkFWligSWckiYnBfWDAJypGn+P8BTLHSo
         qrNSfZu4WpOvfTkEOc1k9lW9X1iaQU5g+s2sHjKTKPQcbVZsiYl/SB5qdolXbah2RzgW
         dKeQ==
X-Gm-Message-State: APuU4Z/GH+kEKf9j4Bfj6/A6Nux8T14rbz+B0uFLRKYMVa6gThauaADU
	CeTi/sl9agDVlcvDU9bvxc7nzYAZsdWPm6rHrG/eA9v2xbyNTSkfjRUFX2cv8+pOgmmecDM6nnC
	Y+EmpKQhCSfHvLfo3rbGjBfcG2LhsVFo=
X-Gm-Gg: AZFdTZda4132JIgsxeqB7aZdWm0sJHsIsNop16FfHricstNx+byoaS8w+3TOqujDfz3
	zO8WtpQFUqb4qtSEsb6oTVXQHegd+zkOTcQjFRtsn4b2MVd32+Ip4GOQFaoBdh5wqj/rORGy/Dp
	YhvrimP3dhqsYdZf81TnxlLpqqMc17A+9kmKf55I5gnor2XgDRnpp0C7HqZNsVwk7zZgISVhtTy
	hFb1ojJUK5h+oKdvBonGqmprTJMUgoEq6JwYF5tFkw+lS3HyUlQ6KtROotTWlnvNyAZj3n1ChBs
	xauUsSXk/kolDbALXqStf2FUWBMvBcjSBmt7EarXLAnew+fuKnZzJO3RVC3o9zPWU/ShvV+utF9
	taqzzXABdj/MIXO9jSNXB5LdiIDuq/buosMAB4BEF93kvmRoQ+2dQAp51gvE+oRVWfK6z+loBgo
	9hyRxncRZ5stwItSzKqoirJ5+IiTw=
X-Received: by 2002:a05:622a:4d47:b0:55d:6cfa:3e66 with SMTP id
 d75a77b69052e-55e38c64c7fmr89769201cf.28.1796495892502; Sat, 05 Dec 2026
 10:38:12 -0800 (PST)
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
 <20261205-t2n_serial_bindings-v1-2-7d98125dce02@bp.renesas.com> <sashiko-outbox-251755@kernel.org>
In-Reply-To: <sashiko-outbox-251755@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 5 Dec 2026 18:38:01 +0000
X-Gm-Features: Aa3M54qj03DFtycANcSufe6XcRXyNQ9UfG7RYtL0_GBy8MePd9RuhmZMEq4iMMQ
Message-ID: <CADT+UeC+0feNaf3ULja9wKRfd7rvtdCns1ZDDYB=Emmsn+9BDQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] serial: sh-sci: Add support for RZ/T2N RSCI
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, wsa+renesas@sang-engineering.com, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 5:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] serial: sh-sci: RZ/T2N clock claim unsupported by
>   rsci_set_termios()
> --
>
> commit 05c1400238002902941cd903784bfd2cd2a1ac11
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> serial: sh-sci: Add support for RZ/T2N RSCI
>
> This commit adds the OF match entry and earlycon declaration for the
> RZ/T2N (R9A07G076) RSCI, reusing the RZ/T2H RSCI configuration data.
>
> > diff --git a/drivers/tty/serial/rsci.c b/drivers/tty/serial/rsci.c
> > index 40db9daa4272d..fe947826f52cc 100644
> > --- a/drivers/tty/serial/rsci.c
> > +++ b/drivers/tty/serial/rsci.c
> > @@ -725,6 +725,7 @@ static int __init rsci_rzt2h_early_console_setup(st=
ruct earlycon_device *device,
> >       return scix_early_console_setup(device, &of_rsci_rzt2h_data);
> >  }
> >
> > +OF_EARLYCON_DECLARE(rsci, "renesas,r9a07g076-rsci", rsci_rzt2h_early_c=
onsole_setup);
> >  OF_EARLYCON_DECLARE(rsci, "renesas,r9a08g046-rsci", rsci_rzg3l_early_c=
onsole_setup);
> >  OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g047-rsci", rsci_rzg3e_early_c=
onsole_setup);
> >  OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g077-rsci", rsci_rzt2h_early_c=
onsole_setup);
> > diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
> > index bd58bbfa65aa7..5ae02b88699eb 100644
> > --- a/drivers/tty/serial/sh-sci.c
> > +++ b/drivers/tty/serial/sh-sci.c
> > @@ -3667,6 +3667,10 @@ static const struct of_device_id of_sci_match[] =
__maybe_unused =3D {
> >               .data =3D &of_sci_scif_rzv2h,
> >       },
> >  #ifdef CONFIG_SERIAL_RSCI
> > +     {
> > +             .compatible =3D "renesas,r9a07g076-rsci",
> > +             .data =3D &of_rsci_rzt2h_data,
> > +     },
> >       {
> >               .compatible =3D "renesas,r9a08g046-rsci",
> >               .data =3D &of_rsci_rzg3l_data,
>
> [Severity: Medium]
> Is RZ/T2N external-clock handling missing here, or is the commit message
> inaccurate?
>
> The commit message states that a separate compatible is needed because
> the RZ/T2N serial clock is fed by a CPG mux selecting between PLL1/PLL4
> and an external clock, and that the driver can determine from the clock
> frequency whether the external clock is in use.

Currently the driver does not support external clock. Plan is to add this
later when we have a board with external serial clk to test the feature.
So driver is using t2h device data for now, later will change to t2n
specific data once we have external clk support.

Cheers,
Biju
