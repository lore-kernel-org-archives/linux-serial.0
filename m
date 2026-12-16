Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797442319;
	b=JnIHkCpNF8MT4GY/zFPDUIZ5UUdtkeR3XzT3u/NpYrlV20poGK6oA8vdNFVRq3ZuEj4I
	 xY0/hd/bPzk/xnHHFTTEyLM79M2fDdZCALMla9rBJRu6pNkA/PMPlyXEPoH7YzQJd0SIX
	 tO5cvrDJ/zQHvCFV1gbwoTVf2uHhfis5ZJ5F4IAS+jUyjLzpugj6JOcHN7ERdJiVMoDf2
	 v0hdgUg5NLgVdNBKkkPYZgSM3vptu66vfXpuMKmT/6Oo6ci7HOmThkDO8wOdXLSuN0jY+
	 qwK8HHFFg9DkmaK8k5YPr+jTqSODJnlwOTISPGSZa4lTiZ6Ik/1rKy2H5Z+OzGQSEDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
	b=DLsWuzdp89WnKKNStPL+zABHS6qY0Sr38Ef+2/P89OJ0/ERjuopXGk1zIbspXs6hii4A
	 uPaf7cSy0zIB0Q+R8do9PpJMCs98IC6l5TE6k5Za8vMwIrlVYJwrsusZcKaqB7twwAWJi
	 4H0++8b/zkNj+fGWCkaVVNQxM7XVKNOOR6OE40eVFycUC9sDJ4EnaiavklpW9QeCcEo8N
	 XSZxSnGBAvnUFF/rJ6FAUHKPF9fRcKDqh4UDjpiIUvKFa3vhfptcqhz6scqNSETcOLIUM
	 eNaW5HOcsRViv0I871HfYtLJcJZjShpUyRjIu75/azD7C4e0yEHIS0I9NfHclG3dwMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpenF9TF;
	arc=fail smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48B8606A31D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 17:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpenF9TF
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9a183bb5d2aso233451241.0
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 09:31:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442318; cv=none;
        d=google.com; s=arc-20260327;
        b=D5x1xDctsSn7MhW69+q15f4MncHRdyk5akCjh+/Dtue8Xl4cjYHt/+hs9bTUnILG+K
         gkWAwEHdQTcYbQzyWSAnwzcPHJIQRmofTQronknZmOzc32NKSrjbT7k77wr7Q+/rkPKI
         260jUMjn8S5spickoPIOKyyejJvqv+aUBB1ZDkeMDJZ41kn3rMiBJ0v13ouAiUebaY5T
         hx+nEhCS1HpNN9kqxKIPgXckP5bIMnP5RV+1l/FOMVtn8MN1EDFNC8MDvgMppBEKbyFM
         jZJQl4TVAQ5uv4qD6o7xZVvUaKajBjwdzIkJbdtNc4jd/cusIDx2RCkpGIZMa1WfVEno
         kOIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        fh=w4jWedmbUxyARbFMgZnzuChESXq1WW1wTp3tq1B7w1w=;
        b=iKxNnklqQQ5Qo10rvcXarg+3uZJ8loCK2lAgSK/S1vz+ywLLV1VqcCsH9wprdHYYEb
         ZYK2yEiP6/K7aAHkDIBVdYzUx53QSMJ1y7imM79Lo/Cs1aEPZBkOB5ajFtO+v0Y2R8ja
         JwJY6oJJBoOzrAdp82riG9+jnXrjmFlZgUXBfgN36hAST9GQpv86ywcN5NOf+F+0DYgp
         mPiFPkYoElZ3C15BePeB5m7C0ei5wpkdnJ1TIb4Cl+X6g2vUfNKgud33A1DEuT7gpQvT
         8zWoCzRyjMKMqfDz1gDAtCcY8aYzBocaiR/F1rKzXXZfNZnG6MjNLLem3H51Kfi1VJ7T
         3+jA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442318; x=1798047118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        b=MpenF9TFIu72YpARQQ5RSGV8lsT8q+owt/BoUmGe9zPE40yfY29kq4weGnY/GTMxm4
         jeJjMFEMbfo1Uh5VgbnS0qCANW+jdRmiw/a29bQ+LRm+WyEpvqVQjwQ/GQS4gtqDE80K
         IW17hqJrofS6ZftUb14CuWQeNttw1oTJeCn99wDd5WpIv1ZsGkr8ZawO+VyHLLVoFnTb
         E7EwuDKSx/OnwDnwz2uoGbDR6phKBkLZObLUGSoyGgDqbKm8rqyhExCikzmncGAgqRub
         c+snhjFlcvfgLW0CB+NBpQKqISTqX1gO8vKZRpGtUGoQghqv1aonDCVbG6MgQg++zVEy
         nOvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442318; x=1798047118;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        b=uXZMMFOEBU3QgmtvP5y5eL3n9NE7b1N16oLKc/Bd90XL11f0tQIvuy/CkWpZc/8v+o
         EX5/G39oHVMwbfJ0j6wGJ1DcUb/0pi8xjqevA8SdNwNlgTOAtWe2J6LigC9yjk9H6Qmi
         SiBrqu6j/OKya56LZRgWl2GkEBi7A+ArEzRAUB5ICNEjPicvqRfkg3vNRT55MFYS+bPu
         cq/p4Y5S/+xOTmoS9SOQf5yQ5seWDYUNSTNJc/m/BY4jabnhKFr8LvrNvJ6RzhITcxnd
         CGfmGGQVLzFpzEQ3h9j7FRBrC9YyLmwgBP6YG3xlp58mwWO1ifzjnQooimpDpafl2mt4
         RUDQ==
X-Forwarded-Encrypted: i=1; AL+hErHSn/M7tJNQjkonjnUXbZN599H8Pjryo5lZn19gBcZ5Uj7fjIjrHSrmMHfrPBxDP82Xn4yiSrI5MFajMGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnWy9PMEZROQMnrwRNcvDjTT8e6PfNu5IQdwn1KBd54WsQ7juY
	JbOOQ6h2PBA7Y3re+Ukv85hysK2ps+hDmYrEdcCU4gfPqSF4bqzdZ4N1dkFA1ZNTbVP+DUakjTI
	Ka9GatFIXmNNBnrC70WSGHB3I66rufNg=
X-Gm-Gg: AZFdTZfHwXGQmvFyqjv+eI78ANbRKimX//dQIDePRwP3rDLlgazehLw4q0qZ7nk2zWT
	/OwVET86ZrSlweVx8rnn32I5fZLffsCA2A3yPKA00vVOyRIT9p6r+1MGdbNZI9sG9HHxY/4e99s
	Px6NRdozOs0Y8G4PM24F5Do4PrgD8WoOAtU/It7NMobDIrwI2qOzjQZ15bu+UzSMGkjpEx3IFPv
	hKkaCXkWIZhYlv5Sw8UHUfPPtg8vDSl81FQPiuvDTZT/by4oOPZ+E1OH1bhRKbXBA6m3K4rrdO7
	lrarr9l8R4wSTZHxpMM1IdR2ZzSYaWYsJIWG6x8S6hPwyFrJCpQFEeFjUlGF8lqC6wDAK/l9ODC
	Q/qQgxNr7LW6Kh8OI0LVujOU/gZeJgO5yR3wOJ+qvD+CcNA8e7dToMVM2wVnGIq2invZK/oJ90O
	OrrlVEqQQlyNd5ltD0c5ECfg7JBjfMMTgW6hEKIaghp2yvz5TK1xw83D0PsY4I3kTHqRdMIfrRs
	GtCj6YQROPE1sXfRCFrGkE/rbfaNlcdkKI+LUBBd396Jmmtp72iUtb+OJsKbk+UkFB0OmlD8w==
X-Received: by 2002:a05:6122:6b83:10b0:5f1:9ff7:f424 with SMTP id
 71dfb90a1353d-5f1ab6aacf1mr1555634e0c.15.1797442317542; Wed, 16 Dec 2026
 09:31:57 -0800 (PST)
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
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com> <2026121630-duct-subduing-f71a@gregkh>
In-Reply-To: <2026121630-duct-subduing-f71a@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 10:31:46 -0700
X-Gm-Features: Aa3M54qr-4dQiJxILlYtCwwjsx0jhTsaIEFjwQyIDGgsAhMb5HjebEu386UXdIk
Message-ID: <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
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

On Wed, Dec 16, 2026 at 9:17=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > > Yeah, frankly I'm just ignoring these as it seems like nothing is bei=
ng
> > > tested locally and they are using us for a CI service for some reason=
.
> >
> > I have been testing with local sashiko runs as well, but it doesn't
> > seem to always match up well with the public version running on the
> > list, that could be due to different model configurations though.
>
> Perhaps, also due to not good enough testing?

There are currently a very large amount of correctness issues that
sashiko and other tools flag in this subsystem, fixing them all at the
same time is obviously not feasible.

I can easily find more bugs that need fixing, the hard part is finding
a good boundary for scoping fixes so that they are reviewable and
so that they don't trigger Sashiko for pre-existing issues that should
be addressed separately.

> > > Perhaps a LLM gone rogue?
> >
> > You asked me to combine many of the patches into a single series which
> > seems to have made the sashiko bot more prone to picking up additional
> > pre-existing issues in surrounding code. I had kept patches split up be=
fore
> > to narrow the scope of the issues sashiko picks up.
>
> Putting things in a series shouldn't have messed with sashiko, as the
> underlying issue is still there.

I looked into how Sashiko handles this. While it reviews each patch
individually, it uses the state of the tree before the entire series
as its baseline for determining whether an issue is pre-existing. So
in practice it actually does mess with sashiko in a very significant way
that's somewhat non-obvious.

Sashiko has some rules to try and prevent flagging pre-existing
issues but AFAIU when I put patches in a series Sashiko then effectively
widens the scope of the regression analysis for each individual patch to
effectively everything the entire series, even when the patches are not
particularly related. This may not seem like it should be a big difference
but in practice it is as Sashiko is so good at identifying bugs.

This widening of the scope is particularly problematic here due to there
being many pre-existing issues in this subsystem and also many existing
issues even in other subsystems(i.e DMA subsystem) that then get
flagged when the regression analysis for each patch is actually being
done against the changes in the entire series.

> The point is you are "churning" out patches faster than we can review
> them, which implies that you are not actually testing them and they are
> being created by a llm, not a person :(

Avoiding this is exactly why I was isolating patches as much as possible
and not putting many of them in a series originally. It's significantly mor=
e
difficult to avoid Sashiko related churn when unrelated bug fixes are put
into a series due to how Sashiko works. It also greatly increases the
quantity of patches on the mailing list since I'm then re-spinning an entir=
e
series even if I'm just fixing one issue in one specific patch.

I actually was the one who added support to Sashiko for b4 dependency
resolution to make it easier to keep unrelated bug fixes more narrowly
scoped while still allowing for stacking of further changes that touch code
which has pre-existing bugs on top of smaller isolated independent fixes.

I don't know why you wanted me to combine the patches here into a series
when they didn't conflict and were addressing different correctness bugs.

I had carefully designed my original fix scoping and patch splits to isolat=
e
fixes and make them easier to review, combining them all like you asked
kind of broke a lot of that.

>
> Take some time off, relax, there's no rush here.
>
> thanks,
>
> greg k-h
