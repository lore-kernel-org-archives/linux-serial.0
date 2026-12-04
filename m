Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380595;
	b=RcMIpB4XEFGz1YiPDweBYfVNQCnVoxqKFOmiLR/w1+dkOxcGrOM1CQQ/c0UFOlaki4SU
	 Wvg8D/1Wh7LvlIWBoqo1q6GI2GGlljLxM7arKZ5ykeWjty792M/+UmkoYnYN6WKrgZu4g
	 1KUP4o91o7E6vKlC89hotsAuyJDQbWuZ5Br0pRjEQYsBl5id3xTa7ZQ0SlOaVG/VYtwyq
	 CBKdv8ejMhHflM/mPAP6j2oW7adofF1tY4LGDosbN1JKnBszGgZKSLbh7GELg+P98v4jI
	 TG/vij/G2NrIJdK1k9u1Fn7Hy6WlZvDPfI4PpGkPAov60LkSKUrGFdT7ST6tc8kzH8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jml3rhZNjKoN20nPHL9p0jogOmQonrRxw/IRuvWC+Ek=;
	b=SCSHWryvVklrkKF/A3CQy24CMioQSM+/FVGiOedGwbG+zO8m65Z0CDHN5I2ASQS7hgpj
	 GhwGgbku0nPgkSx2d3J0HeNq9GorzadGiQe/ntNHmC38vcRRPqH0s+37NXPTYbOgDYAaX
	 ZLDCtvjMqLMr4QDVWc5a1ta4smys7b2ymj5xDwbY3tS5FBDyWFuiAV2eacvP1InQ/jp33
	 pElg1El6eMKPFOiCRNgQclYCvHdvK4M8HyN9/nYz4OBrUzFOwCcHJj9d1pF28WPDQyosb
	 QFiarVM8JT0IwSre3l4tSrHq67RTlt4CrDN3vk+DxJYVuAS6z36VwJQE0O9ScTiTmYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kvFNZGJo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5F5606A339
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5F5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kvFNZGJo
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9213fddb596so10417256d6.2
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:36:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796380594; cv=none;
        d=google.com; s=arc-20260327;
        b=I92RdaK6obYIxUtwQ6Rppaqz+zVgQwiIgTzz9jonOmtEsPsWyU79Fy0otvLyVaMJmU
         hz2tuJcGy0COl91ZQoXoea4jjVkCWEuLQw6oH30nxUlTCpnKmvCuqR83HffxjMA0xwpX
         l//RncJ7Tsq0ykfN5eoh3k6ydz6nwcW8peqDM3Fp0vZ7230HisIFcKn8F4MdQNQEchDL
         i7KYQfNgC2wZ/QSVlsF+/5HV3YXqzl3SBPYEiUvyboFvFcRhkjjbEzWnN/I5KYwPz2sI
         xfdaCy+qBZOqIAK0TaHEb5PrdktUCieKdAelln7GXHQiOPRGyr1MBVlxSuaAcMcy9poT
         o6Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jml3rhZNjKoN20nPHL9p0jogOmQonrRxw/IRuvWC+Ek=;
        fh=VLRULiGIy8TVVTb6NY/jX8pKujgpshq4VKO+ma2Uo8k=;
        b=cL7ERMl3uhl3RSXXHPRViyZU0gutflS12eLR1KtksBTvi1Zud23B8ZgcCNywZwLY74
         1M63y9n0FPr6/tyJgkBglIFdbihbvFxXoZLJMkSNx7ScMzfzUxnrFa9E8jnp84v9JN3W
         VZWEO01p4UqVS6yBin/mnjHo5ZzlUkDEZ8uQwqM/doikgsNcrltSKLdSBJwik4ErLwff
         LPi0P8OPkc6iMlzYmSnpYve7tAquRCO7NZLfRBIn3i8t64DNzfPzgM8x+L037+44QeKs
         dTH0dg91dV71hma1tomjprhrxDZhcMhmV0iNDeb1kS4hdtIphVljOZkXnHyJ4Vx5NiPb
         dEFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796380594; x=1796985394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jml3rhZNjKoN20nPHL9p0jogOmQonrRxw/IRuvWC+Ek=;
        b=kvFNZGJod9cQAgBKJurEltjc8LEVpB4v9JhGbhwY7zig/33P/5BhclMWy+586xH+FL
         nLlp6PIn0tk8iompGPpiNG01UMH/f5+q6CdoUpWpyDxw0uMgQkw478nwbMZ/n5nYY2no
         IoTj3P0Q5ur/vyqBo0SKW30vM51TaPFz5DCXAfojuDAtNWChUlC1FApjxgbYJeLYNs60
         Qfs6RtGfkDw4REwRd38Cnwzj7anM966tFvvZTbCERfugYuPHcSlsqXlKuL/ouHz0AKdE
         f7hn16fU5B3t1BMlsDFl/Q89qHlI8qBz5e3K9yqJQYz6/7ZItXtsrKaYdP5uOTbtduc7
         +xuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380594; x=1796985394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jml3rhZNjKoN20nPHL9p0jogOmQonrRxw/IRuvWC+Ek=;
        b=16rZxcZZed9YPmcwldhnyggKTUi0oHNPRfG6mmIQFmkbMx7KhsdcJLprGmYpYFfVkW
         46Ua34gkHl0ETcGcBe0Kj0GFyHY+/pTdUNVofMs65rP98ias8M+TfoncQt4kfZ+vnOH0
         yY6uZu5AB7e/ee/B1JpSfgx4VG1VDYDuHSp6gNwOOU1kxt6kw8X5JWh5MBQtyh7U1WL2
         h+ybXWA8D9d8xsR/KjH2wVJmyUEBQPxv9xjpEv4slxsrnDrE74ZzcUtzUu3/lUZhDSl/
         Qf0VnT9nyigBSni1UCU3AvUo6rMO6LOPmHYV1cLiCYE0VgaNix8d02dPcLiQlSYAmoOK
         kXKw==
X-Forwarded-Encrypted: i=1; AL+hErGCpu5S7ZUYzjSlv1NF0Q/lv1cI3MadNT+PS/7TczJZLR6iBKezrBlooHikxxcig1pZwvEaKdD/38lLOrs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MHfPWwGAvLmVe2UBfKIfxXIVTwq0Ko6unbEW7si7KKO292SyK
	FL/NKG2EdKjN/+q02wD9a6H5/K1lG8kf2NhS0enpjNLCyjWd5AGD1OygX3A5lSTg9QfMucUTVtt
	ugWwsfGrrYLuh/uVogNiclSJGkuNcSypvvmiQdAdo
X-Gm-Gg: AZFdTZfV1TEFjcKHFcEapRe88ohweLAAKcwV4Pm4vqrLgE5sgMoiv3zpjDir6xxZRbl
	kBzgyHxb7xKe/VnIwa85w0K3lKsWSCywWzY52gjkzZ0XrAU/ffWYSYhP6B4kpUfCXi+wj+8Xrtz
	G02oCtGmvG4FjGq0F7FcFnVoDpRFRu/R+C7co4+Bj5Kw39WnuqLlvOxrw+sxn7NiepB41b3S1Wj
	MWyVpzlf268R0tcDWE/hw7nlGR7oMf1C3uKTXb8iHkTO4EN+Ywa201L7o7KRJbqQy+FcbUnPJfK
	9JgE3/RBuxfH4p9xUIQYg67po/WWs56xWedMnAYmm71dI2URKIeXCsib7V89eevf6ZrQdxTFHwR
	uoQsdtXkwmAKcJ9UAjuZaiMswUGG2K40tyJMTRHg4K6kKH4oqTyQb1mBFIrS2hG9zhRQP7KUHyN
	+T2VqST7GU22hU0+QpXOMA818=
X-Received: by 2002:a05:6214:27cb:b0:91f:355d:d7f4 with SMTP id
 6a1803df08f44-921e2449505mr22142806d6.18.1796380593728; Fri, 04 Dec 2026
 02:36:33 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202180854.4154340-1-zhangjiayi1014@gmail.com> <2026120429-sharper-approval-9326@gregkh>
In-Reply-To: <2026120429-sharper-approval-9326@gregkh>
From: Pimyn Girgis <pimyn@google.com>
Date: Fri, 4 Dec 2026 11:36:22 +0100
X-Gm-Features: Aa3M54p5bzwT3CiIiN4jbYo5y9_qCEmtVd7xPBocNo0xH4e6ObuINzXRSEhI8n8
Message-ID: <CAJWNTGyQtA2JbMKwwrzY3aJx_WUUveiASbr5xFQT-Xeq9Xhs5Q@mail.gmail.com>
Subject: Re: [PATCH] tty: n_tty: hold termios_rwsem in n_tty_lookahead_flow_ctrl()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiayi Zhang <zhangjiayi1014@gmail.com>, Jiri Slaby <jirislaby@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, linux-serial@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+0479f67e520e4910d370@syzkaller.appspotmail.com, 
	syzbot+2430ce6b487fe0119d03@syzkaller.appspotmail.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 10:02=E2=80=AFAM 'Greg Kroah-Hartman' via
syzkaller-bugs <syzkaller-bugs@googlegroups.com> wrote:
> What changed to cause this to be needed now?  And why the "private"
> syzbot reports?

Hi Greg,

Regarding your question about the "private" syzbot reports:

They are actually public. All bugs that reached the
syzkaller-upstream-moderation mailing list are visible on the
dashboard (via the Closes: links); they just haven't been forwarded to
the kernel subsystem lists yet.

For KCSAN data-race reports specifically, most races turn out to be
benign, so syzbot runs AI triage to classify them:
- Non-benign KCSAN reports are automatically forwarded to the kernel
subsystem lists.
- Benign ones stay on syzkaller-upstream-moderation indefinitely until
someone manually forwards them upstream with #syz upstream.

Best,
Pimyn


--
=E2=B2=A0=E2=B2=9F=E2=B2=93=E2=B2=99=E2=B2=8F=E2=B2=9B =E2=B2=84=E2=B2=89=
=E2=B2=B1=E2=B2=A3=E2=B2=85=E2=B2=93=E2=B2=9F=E2=B2=A5 - Pimyn Girgis
Software Engineer
Kernel Dynamic Analysis
pimyn@google.com
