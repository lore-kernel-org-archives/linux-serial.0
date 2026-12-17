Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493486;
	b=JKmFR+IalPAlLQEnsTfmv8CkuxgLjDhvsJ1p3JEKQyVeXUT2sMk5HEf2ztsqquunz0IG
	 GycT+bfbzGMc3JRzz6ffx1538nT0Oiyj4KmIQL87Fi+ncQlGzWqGVBOimJQA4uFtvzpyn
	 Lvu9xyERudmBxur3RgRdZxHzz01TdQIhjbJYRvs6XAqQWY5BOZjm0f2QdshziCfO4doMV
	 ++14GNYjH02E54QOssiZOs13+DH0es7+3+1nwstSUl4d4gXw9k9hzbRuchuuk0AE52Odf
	 e37YlfOnzUrZsLpF5jjw5BZUKg3sAdTEjwOVNZdglT6iomj4LMbp1vDEB9vIu9o//Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=;
	b=hR5qBS7Lt3Ctn667FC/6i5jwyytx679cfc91g65EklzYz1JRXuOJ/4DwOiYypaMfjrT3
	 3AVROAwlvVI6JR6K3k7lWSqL8a749mUHRXmhSg3DLB8nxXHGmc+rTIcatL3+37bBFCmtY
	 FWw8f7qtjbR3ELpfLP8QwEk3gyTrzQt2IaMLvKAZmXfnhgleiMwVAAU7UqlT/vozH9gN3
	 MRTM8KYHFnchA/aOuSreFUidOnvas72GruXv+aba7vsa7TFs4r6ouXpixUxStFru6idX6
	 oHBUraGoClW/Zd1YELH/EYuJcf9LkLFEclph+tG3wR1HcOuQrk3qzDwoicd4PndZjZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NZU9nelw;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E041606A32C
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 07:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E041606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NZU9nelw
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso308512a91.2
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 23:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797493485; x=1798098285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=;
        b=NZU9nelwNT09sy/Fr5qiAIfYkMY1LDhzaH5nl1qG+s+dZr3QfSAZ7GkO0Z6j26Pix7
         0casqFVil00I3AjATNE3YYhSkHT0STXQzb9M8BJz5v45dtmjMbhEYgrcRCjV4feXlZ2H
         kSeC96o6VG8+4s2DYkUUI07uLagsPZhFHdHyE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493485; x=1798098285;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=;
        b=piT811BYA3ORid51Mv/WVfcYhdy4Dsk8Bwb//bfXZ0OWYAumwNNstAhrJOpH/FBmUt
         t4M+i+vrnSSBpbwHV4xZ8L9IJZLhPxDucEu+h43KyufTn/VD10u7qK+1twO0ENjeMYjh
         t/OECF3ASBR/QTLxyMfh74VWnSnwHIanyM4v6Lme/GVM8ALzvxw/ZyajEP+iGE7omay5
         f4ke/l1eSlAKEOUBV7hfNMvX9qcnw+Emb9ZMP2aF6N4SYQa0A087S/VW4bF0M0+nXgeg
         jeLzo2ECU3ylyBSLb3xkixApHjl36W4f1wE7TeBwDZvfvexF+6Xa3r1AZgb5UsS0GJaG
         s4Hg==
X-Forwarded-Encrypted: i=1; AL+hErG3ispMtPlILGVJt3AEU6YRwzD34wXp4314/bTetswSS/pQTfN+gRnlwU2BA3HcitjaPIbK4cplahYydYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFshZuhAdHI8i6b1WEFVXGiuCbbnFwVdOZ/DVuj7n7+9iQIH/Ch
	8o7+AzI3VKOBDa7OO/lIFZYaqDQArC71wUjRe0SDqCGYvT4sWoIhQWbbJCtSicI/3W3cxHEkEDf
	FYG8=
X-Gm-Gg: AZFdTZeI9tpA5ciAdpqLItae+NOJMb0pjurNqWhF+dd27iINV1sKrMXai46kjT4H7hd
	vHBpCk1Xbwi+CILQrQUPIzKfDwivHI6xqNnfhX8NRssn6YUFmKoQUPAyyg0/FuWCqNZ9p3Kst/D
	3JFj0pzsC644BePAsVNCCDvwpA9WZw6tBIyQsMd+5JIF+iQhcv1PlJRmbKI31ZyllWhWb6ABXv6
	yvelydvRTral1pLRHTwytlo2y1fKkJrNIa9QpP0/FRhxl4p0UXumhB8nzthiKO5AflJTPfBLOpp
	Fc6MRZxkxQ0frFMxQ4+1l+tdpipdkDcvkbm2fSp2FJ6K3nhXx1riG/G5nlRlc5Sn59S0uffw3XU
	RZUj0ucaH2foxdCPNhvGdrb7JeePSsTDKlgOu4ybcfUkfnceuUCyGyiCyrU04qkfFw8o8nZ4jnP
	/1hhk8UMl98xWKN2F6Eq3/vF5268u5VQcbiOwx/rV4PlTkDbc/lOMeoAvFWxSmVtFVyhTYZNnUC
	fzkB905mYOPaK+POn79zehcYVhq5uYwIKu94NhdRJwYxzXnB9ZcJQknEdQJ7v3nilLsmGSfcZwP
	C7DMg78cP9ByCvphAmLPUzKXO1/WMBYqy4BVl7wzocG1T4L9FbE8z2Jc3bubZYLVSq1elw/s+xO
	VYd2aRr9uvyG3STLR+ddaRvXlAvEK7Za0Gg==
X-Received: by 2002:a17:90b:270b:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3b97025ac04mr761971a91.46.1797493484862;
        Wed, 16 Dec 2026 23:44:44 -0800 (PST)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com. [74.125.82.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm14587614a91.3.2026.12.16.23.44.43
        for <linux-serial@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:44:43 -0800 (PST)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so1219184eec.1
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 23:44:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFqGMiFftgG4A74cEAcFlw/H8dNRBuxOM+VMeG9dhGamvfTUZGiq4J89w4Cpbu6i7ppcMJK7VGA7Jz5De0=@vger.kernel.org
X-Received: by 2002:a05:7301:5781:b0:38a:5166:88f5 with SMTP id
 5a478bee46e88-38a72632852mr1229517eec.28.1797493482450; Wed, 16 Dec 2026
 23:44:42 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh> <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
In-Reply-To: <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
From: Fei Shao <fshao@chromium.org>
Date: Thu, 17 Dec 2026 15:44:02 +0800
X-Gmail-Original-Message-ID: <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
X-Gm-Features: Aa3M54qSn26bqxpa9OVXhV6EhLF__TqSiQJW7LhDDdY3EJK99m3dIXllA4ODfco
Message-ID: <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jisheng Zhang <jszhang@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:32=E2=80=AFAM James Hilliard
<james.hilliard1@gmail.com> wrote:
>
> On Wed, Dec 16, 2026 at 9:17=E2=80=AFAM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > > > Yeah, frankly I'm just ignoring these as it seems like nothing is b=
eing
> > > > tested locally and they are using us for a CI service for some reas=
on.
> > >
> > > I have been testing with local sashiko runs as well, but it doesn't
> > > seem to always match up well with the public version running on the
> > > list, that could be due to different model configurations though.
> >
> > Perhaps, also due to not good enough testing?
>
> There are currently a very large amount of correctness issues that
> sashiko and other tools flag in this subsystem, fixing them all at the
> same time is obviously not feasible.
>
> I can easily find more bugs that need fixing, the hard part is finding
> a good boundary for scoping fixes so that they are reviewable and
> so that they don't trigger Sashiko for pre-existing issues that should
> be addressed separately.
>
> > > > Perhaps a LLM gone rogue?
> > >
> > > You asked me to combine many of the patches into a single series whic=
h
> > > seems to have made the sashiko bot more prone to picking up additiona=
l
> > > pre-existing issues in surrounding code. I had kept patches split up =
before
> > > to narrow the scope of the issues sashiko picks up.
> >
> > Putting things in a series shouldn't have messed with sashiko, as the
> > underlying issue is still there.
>
> I looked into how Sashiko handles this. While it reviews each patch
> individually, it uses the state of the tree before the entire series
> as its baseline for determining whether an issue is pre-existing. So
> in practice it actually does mess with sashiko in a very significant way
> that's somewhat non-obvious.
>
> Sashiko has some rules to try and prevent flagging pre-existing
> issues but AFAIU when I put patches in a series Sashiko then effectively
> widens the scope of the regression analysis for each individual patch to
> effectively everything the entire series, even when the patches are not
> particularly related. This may not seem like it should be a big differenc=
e
> but in practice it is as Sashiko is so good at identifying bugs.
>
> This widening of the scope is particularly problematic here due to there
> being many pre-existing issues in this subsystem and also many existing
> issues even in other subsystems(i.e DMA subsystem) that then get
> flagged when the regression analysis for each patch is actually being
> done against the changes in the entire series.
>
> > The point is you are "churning" out patches faster than we can review
> > them, which implies that you are not actually testing them and they are
> > being created by a llm, not a person :(
>
> Avoiding this is exactly why I was isolating patches as much as possible
> and not putting many of them in a series originally. It's significantly m=
ore
> difficult to avoid Sashiko related churn when unrelated bug fixes are put
> into a series due to how Sashiko works. It also greatly increases the
> quantity of patches on the mailing list since I'm then re-spinning an ent=
ire
> series even if I'm just fixing one issue in one specific patch.
>
> I actually was the one who added support to Sashiko for b4 dependency
> resolution to make it easier to keep unrelated bug fixes more narrowly
> scoped while still allowing for stacking of further changes that touch co=
de
> which has pre-existing bugs on top of smaller isolated independent fixes.
>
> I don't know why you wanted me to combine the patches here into a series
> when they didn't conflict and were addressing different correctness bugs.
>
> I had carefully designed my original fix scoping and patch splits to isol=
ate
> fixes and make them easier to review, combining them all like you asked
> kind of broke a lot of that.

Just my 2 cents.

I don't think it's a binary choice between "sending 10+ individual
patches" and "grouping them all into a single series". Scattered small
patches are harder to track, while larger series are harder to review.
There can be a balance, for example by grouping them into 3-4 smaller
series where the patches are more closely related, and sending one
series every few days (or even once a week) to avoid flooding people's
inboxes. That also gives some time to fully test each series on real
hardware in between, so maintainers can be more confident the changes
won't break existing devices.

Humans are not LLMs and have smaller context windows and less time.
What we can do is help maintainers review and apply patches more
efficiently. Making their lives easier also means your patches are
more likely to be accepted sooner, which is a win-win.

Regards,
Fei
