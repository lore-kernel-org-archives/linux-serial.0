Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.217.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796713419;
	b=NlITszHmp8D7BUx/ihvWoD8IUPeU06oWgIDcnbwIqsqT3KpsPb098cxNQGv0JgkXFwC9
	 QXaJV0TcN4UKiKSvKGHFN6zEBCZsNtFq6Aa8uxLsvebk/3d6yjsqdE4b9V+BvEjVbCxcu
	 XSM9O8CxweJCmw6pg0nsxjOVG1AKHqcbW7rQRqme/vEGq5JmfTLHiFwsdC+rH9UFUy9sp
	 yQ9hUwOW5WXWSjS+21c+WiOojadQULUCsmtpJtyEQe8CE3kAeMfmwCzPrO0d7AjiGFikI
	 ZSRyYEDizS6n2BCpFjq5hs67TqvjpJU9wQ7H9ysS7Ua8+spa/mdzz7mhvxHU66bIr+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
	b=FXwtbIuf46J/opf9iG+IjayyM1ZTA9B2xs7f8e0y5nskMnzklFwwF6hUGVLHlLjNbfjI
	 HEsWEOxFBZj7JfIYMv1oYOLTa6J1OY/bBZIt2sVV3VJ42ocBH65i3TuPQHvLBfCSUrTQb
	 tDTp8I+eRl0POdwmeGhpg+MwXFo6gQ/JGr7WCtP6tR96+LCgOF5RBnOtKZedvCMui2oNc
	 86BvSEpdJbweb4Yk4I0uA35n9f9Q0R4SWfVCEBLIBG9P1gaoNU4OUoZUM2eosrk0Z/PgH
	 vaBKKCY+HjN3HWApnfmJO10bgPi0gvzGqvOpDMnPrgkDjA8yhWvuPx4kIVkrPlR2khw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbefjB+S;
	arc=fail smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6276606A32F
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 07:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6276606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbefjB+S
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7db135ccd09so1052600137.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 23:03:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796713418; cv=none;
        d=google.com; s=arc-20260327;
        b=jnk2UJet2HebmnXVlqzwM29YrqNO3/+M5oGUfcpVKyJMr+i5XCLxeAiYc+OCKWRlXu
         CJ3tv1Z6lJoARdZawu4omfDoifJ8das8Sw3k+6h8nvvrp1xZa+BRjreFtemZrPUX4iDp
         lYt5ApVK91XR3tvU1Uj7cgQyndkuBHqIVRL774rueWoElEu4E48OBsgaH9Q1xQXoy0DW
         UgLooJkE6AfvdhhwEa5bc/VezPYRi4o9hBk300IPJsesIKHxQZJ2ExD6M77ON3uIXnMd
         Tsz+x6tg071yigyU91Q7/a+9TBpgDbI28KBT3tTvHDW6c2une34RjlB67+wGScagYHpN
         kQXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        fh=h/OFyh/6iLSsZHt9vS6IHPjkHHUFtWlBioQIwZHHVmw=;
        b=aIzr3Z6IqspqmDiMC/VbLuDiFs9TehayAapdQc/ah1R+f7ndiDm/q1BkqqtXUIwBqW
         ZckdXSYZuEJfJSoHBrj05Fk5/mtQBp4BKZMt7XjTkI5LH5PnF9Mgk/nCsxIMyqKGA00b
         gED1UhWRAjQiA3PHPiTQt5I+JSYlCIRMdlMMKPLlbASGs8FqUGmLRpoCKsesM+kWC693
         SdRUSX/hPGaDLZMSG4RXRzK0cQdULR1uqWBixr3SBek188obB49nHu8iK1sJCqzY12KY
         pAC1v/F9fs3+EVh3yXOnvrOPNejWYd0pkJYg4OMK0c48joeW3oICE3UQx5PPG4fCrPS9
         Ar+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713418; x=1797318218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=nbefjB+SbDOT1GAmfYL2m7oGMDrGdJGistV88WO1ImrTKFDxnMkt1nZKhPTIdyjZ0P
         V312djjVarGUHXCZSvRG1CALPVCCMAZ8sbJ/2p8cu+LPxI6ewKiAnW+wMUcWQ4lrPOTp
         UYFBwYVYLR1jq6A6yIyE+wZA8oxbAjd7jNC3kVQjjrtec8OZQPeyi+rUn6XVJOyLxDk+
         DMjrhIaMO2yGVDecL3zvuko993n+VEAymGzRFkwtRAR+mOVins3bMZD+Cg/tjGeZcAcg
         g0Gq4tnG118TJUMb7h4u+kmXqxv8JkYqP6FJ7KyJSgBZ4fvx3ugAqzg7IWxsMMJKI+dD
         yKgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713418; x=1797318218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=Pk2yY0EIWccehXAPQEY3tMonivDxsdf4a0vzTb8VATKRs2IHVqXJUwiRamQ5Ql2zr1
         H87KSPvbr78NtuqJGEYx+tXnud7A16TbpkE+4CVDQiSupbq96rsRaM7YUzSuhfewzpPD
         rPCj7dakU5+vVnuNQ+bq13QZup9XWURTbWVhivM63g2ygNGLZ6LdeeyqEip+9gpeomhv
         LoH7HQjLMnRDNeOcQz0chZsWuZJghj0iOm31EzZkHib03d29cn9pFUJtwabw8GbXiCCh
         /bEsedJ/oq+3nNZuj6aT3aJZ4MGABYxzvad6UH8hrmXOB9QtfB24R62XXBt8BymBIJJK
         VSXg==
X-Forwarded-Encrypted: i=1; AL+hErHs5LB1EnQ6KVGrhyIYj0cTpa/1ZSLFRInxW2fsu5dgYIvvearxwO9xmd3PLduYnPWLWyDP6z95c7WfR1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5oaeBW5hb36BqJl9k7ciMR+Ghw0v1FvSLbrLE4gWVk97nGfdF
	Z99YGCAuNWP3IlVoLOW551y+XfTZ0Qtg28j+lcuNQxzz9X3lUCfAvX4WhC/3MMmsMAqL1dt9NOI
	pKVA4ukdCpouOfKDrF6zqq0fsVkeveBA=
X-Gm-Gg: AZFdTZdJcURB9pVpT4HpNDL6tU+lKaGBlsFyM89BuZnZXiNwYPuWEfDRQTYvNJGd/il
	j9XCk9mMF7ap3JhTlo5031htpSHzsldBAlWWHnWVR6NXVwN+e5ISSyUBbFP0pxmfmuudWdzf1s8
	Xpdad+Ar1MotJBp1ni2ikTB0EhzHkmziyH8dKHspGsM7V23cv/WoKxo8kzazIjuGOqP9wqk7flp
	5x3j6mKtbyU3uXNO5xSruzYCHMd55nSk1G0zncF15kNxF9dY5gew3bv/iAZG9YVlLiltfWqwFsV
	vt1PNJ8vLNuow+6kQesTUxMHuGEg8sD7HrVlJzR1YCMPCUI3ssgykoUxdwXxPo1ULjJ3n/SoHno
	dLpk7iSV1CE082k2TAYRFp309Rli6/B4s+EG/iuyYb6c7Z+ifvOcmnZI1cQo6a06I1X1mvMDv71
	ef/S2MmeEex/2UnrQh2QH4BcJkINRWRNu6yMRc8Go/f4mPZQeVLgA95IaYx2jqeV6x3pp6UUI0z
	jI5+7q7Towrvwn+AW5KFxtoVeH0Oik=
X-Received: by 2002:a05:6102:54a4:b0:7db:385e:c68 with SMTP id
 ada2fe7eead31-7db385e1d2cmr822749137.14.1796713417681; Mon, 07 Dec 2026
 23:03:37 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh> <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
 <2026120814-veggie-reactor-9c49@gregkh>
In-Reply-To: <2026120814-veggie-reactor-9c49@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 00:03:26 -0700
X-Gm-Features: Aa3M54oUYgZuaYtmj9qcZXZtHJA4XHDmDNx8eNd_8LyK-IfozMxlaP01DjuNB3E
Message-ID: <CADvTj4ohVR6ZLnJobKhv8uCP7b18o2oPVN+RF5FveaDG=4veqg@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, David Heidelberg <david@ixit.cz>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:43=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 11:30:35PM -0700, James Hilliard wrote:
> > On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > > > Hi,
> > > >
> > > > ttys have no way of being told that a single read or write shouldn'=
t
> > > > block. IOCB_NOWAIT is never looked at, and the files don't set
> > > > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO =
to
> > > > io-wq or issues it inline once poll says the tty is ready, where it=
 can
> > > > then sleep in io_uring_enter().
> > > >
> > > > Patches 1-2 are prep. The line discipline read and write ops get th=
e
> > > > kiocb rather than the file, and the read op becomes an iov_iter bas=
ed
> > > > one, which gets rid of the 64 byte bounce loop and the cookie
> > > > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hd=
lc
> > > > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > > > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() fro=
m
> > > > failing a nowait write with -EINTR because io_uring task work is
> > > > pending, and patch 6 adds a selftest for the io_uring case.
> > > >
> > > > One behavior change to note from patch 2: with VMIN above 64, a
> > > > non-canonical read no longer returns after the first 64 bytes.
> > >
> > > So the goal here is to use io_uring for tty connections?  While that =
is
> > > cool, who actually needs this?  Are people doing lots of tty connecti=
ons
> > > that they care about the overhead of a normal read/write?
> >
> > We run systems with configurations such as 3 uarts running at 12M baud.
> >
> > Would this help with that sort of use case?
>
> Are you seeing latencies or problems running at that rate today?  That
> doesn't seem very "high speed" compared to storage i/o rates these days.

I'm not sure about latency since our use case is not particularly latency
sensitive in general, however we have seen a lot of issues with RX buffer
overruns that are non-trivial to handle due to the relatively high RX rates=
.

We're trying to move to DMA driven RX but I haven't come up with a
reliable way to do that since the DMA engine on our SoC appears to
require dynamic descriptor resizing to handle more than 1 UART at
12M baud.

This is tricky since our sunxi h616's dmaengine can stall with DMA
descriptors above size 1 if say there's only 1 byte received over uart
before a response is expected. The issue is that the dmaengine's speed
limits are tied more with descriptor count than bytes being transferred
so we need to dynamically scale the descriptor size up when the FIFO's
have a substantial backlog. I've prototyped something along these lines
but have not managed to make it fully reliable.

Not to mention it's way too easy to run into interrupt storms as well so
a hybrid irq poll strategy also seems to be needed to deal with that.

I'm not sure if this is the best way of handling this but I've essentially
tried using FIFO threshold triggered interrupts to dynamically resize
dma descriptors, this kind of works but the logic is super complicated.

I did find a ton of UART bugs in the process of trying to make this work
reliably so I've been sending in patches fixing those initially.

>
> thanks,
>
> greg k-h
