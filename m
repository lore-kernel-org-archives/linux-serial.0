Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797495877;
	b=i7LSyjB8AmSr+1qe5lC2cb6asKSY5xjYdju4q5LyDqIde0Nb5dQf0wdi3NrZbv1mmnuX
	 lzu33aeBrb7i4NAibnUtehVRjWCgNXejjNy/tZC7X6u1KzKVywlAH0OhHuVL3b0ZTX5Zd
	 hWkknQxRMhSpIglbO34mcEQU8mRO+WVrevV6E2JL0v3bXZ/eBI/9wjJaPCmymBNFbrhOj
	 b3GWdqhPg49bZ/VQJUlUTFb97iP5VyWUvqjOKprcw00FxTgDiHJGx2/LIj0lOtw/THxsM
	 fRmILfl4Eqjvg8SRykEJORWfl5zxtOWX1gr7axEYOMvzFGqM8YpuPt9z5nuPn2UQBQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
	b=l42CJkBPwQwpE6DJRkEh3G+JMC9j0Jjg/vP4Ibg1t9Oko3VDkgxHtNg0SP9iTWiKbA0R
	 FE1zzoh9ZSAmqhaZt5HIKD0O4dCT275gL6JqwWJKIGUY/+EcRxxMMI+wu5UngB2ymFEjh
	 r+dCTcaNnPIpTB4vJeyg0ArkrBw2sdjGBnFMEnM5zxBsgo+e5fnVMoukYWGc+yhJxuRRh
	 kaglx4bisNupJlQG9ZeQYHeHhFlnwDlEUfc0+9Kwyf46uMqnqFe/B8g3IujJZpq2uqp3G
	 r6mqJPTTpFnCTvY6gUWlXQagDR9QwctALQ9J7+KE8GsSCNQYkHMX7ouEgWU0SHBJ/5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xANvnS+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A048606A685
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 08:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A048606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xANvnS+b
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b02b618e6cso543871fa.2
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 00:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797495874; cv=none;
        d=google.com; s=arc-20260327;
        b=o0voBy5pylLQqGK6qXEjtrC9uLru+xlGj0dgqItgg/3t1V315tQuxmkptgvc5EvVoA
         6/Z8z58QVIN7dwMkdXyyJbkCbGdBYCUNXhVjjEWzyyG0JFE+o/R/HbGYyt30wcoSqR3J
         nrjfli3hk/jH9FpJx8ysmgC1iDw/DJT+5kUHu/GMtn1Mdf+jTTi+QDb2vN7ojzm1oXq/
         YM9DytxDyovo/boU87l2ixHLIV3v7HukxncU+nVOJKGRtCWkG5l7T0l/XpotU7qsFbAO
         p1SaYmt/lIBaa/IVKoW+Nj+JQlXF7TZdnZ1wV9tPYT/sWIohjgrGVfVkWirZUam0LIln
         UZEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        fh=2xACRJpYop3m6la/bEqyU2JC9QTfJTuFTE9Z1a8QMIE=;
        b=GYyzw3JdP6uykAZxeNMAk1v2ipWf0Rjxq5oj1bOM28e1RBa/oSJ8CkZd6aZq85kl5K
         PuZhpDpa+tUMCbpNeWhZH7px4Elj/jiEHSVDSrxTyB0BK8x+llb6sru0wGAlhyF2S1Wc
         nJa6go79ByVYCiMobD6M7biYeRukwbAM0zqcHTKuf1MPWfUNgDrYCV15ZT6Q9/+j+Ii4
         mC6IBawtm15tjdbRwy7ebHgvXrAUBdAV32nKKQwtlQlZbEyf31SdBxKCwQI48+6I7Ipr
         6qNcBS/TLioIgG95jMDli7XBsxMGduP+jUtEBjbKAPNj/hAkfgyBP5zkA9HJ1tEUeAqu
         8k4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495874; x=1798100674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        b=xANvnS+b95jqf+lz0PrriQPA7aYnomEAKcyCpKN26y7pTOWAuLAh6UYujiWmQq7wld
         waRJEF9O9Y9UgiEpAToQeS/UpcnV3sOye1RqpUBtq5UDTbdB5Ph3JunrtQHBkIavV11c
         rYPoawH3fbaTPDBnwK3TBUktZc214GrX4RumNknUh+nz/1uCXsUTyT9ShAfX0Mn5kUKo
         TyYmCnJ6do81pGebWvsjmv9bNZX/QaG1668oDbJTEG2jfA156be0i072BVaQCEerIyf5
         7Yzs8wE11se64HOqpyqRKhPbrmqikSL+KeVdaZmFJ105w3Cqbte5v3f/vh6mc8oS9x00
         FWwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495874; x=1798100674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        b=XK77EWZV5Dhud38Bl/0H6XnpZ0HgH8IBs/lfmJUrs8mstcxHfCdNm33v1PDn5TQDmI
         lyFoIxcU+ErohVJYjArsGUJLJA6nzMOzK3EHhQLa2uvpQYvgRm2zA3NZiv6L/ROmdTjZ
         IaT+60s7/7sgEFdMcTE0kcDO7qZmmDY6MDBF//OPV2njOcnKHLJdDTSIrg8S1w4uVCTv
         NQQKxXCqBOTFM2Wd1vP7+57ENRYO1SeW8NA+M/wAm++17XHNxoUwdYQDzJ9km8L9YvDj
         aqItZ5AxKp6Fo2d9WmHYPILov6SKeT64YmC/VBy9h92YioimYmHGG7fmazu+EGJRlLvp
         N5GQ==
X-Forwarded-Encrypted: i=1; AL+hErHwbERtdM37WnF/67wbevM0snA8mXOe+xswBN3Hvfm0qyLH0JRhc67Zqiw/cOfDrMJKsUFAreUlOyZ+Qg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF5nLMMGQ9EnTRgqHHStSaBBuFIkmbyrXO4Imo4SUjcvpjGIXO
	UTZQERM+YEI5cWl0rv/OHGPEmGnt2lILQiqD4L7RD9P7+lzWgdrEmtpfVGFCOk3rornmNRmnIiY
	sjx3JsFechtfXJVo2jlFBAT1wOEvo6vU=
X-Gm-Gg: AZFdTZdsMjvSt23EwiPFW9wE1aGWW/sSW/RD6xpbMpg8SwsSuXUNcUAQ+bd3eSazuep
	F3AZEMk28Peq3RIOoYrPiwj116gj0Z10yYEghtLaPR5LexN/Mm0nR0jg9WtA7u9y+UkPgnosp0O
	9bkwcCKCisqeb+XElNGUEbqXx0jaUXol+mXPuVbGrVJxCQnmW4pT101LEVJkqtfurnNNl3qArch
	kgtauUBijascfYCA0Fk8f4PQX6EItRs5YhXGveC0tYhtaxgPOrcWBXO4V0E+sMl2Bbsq7DHBJA8
	sBBN/1se72Ay+Y677AkR2AMvyzHfKwgR5e2fW60ArZZVo+fUome/yKKyURf2rTH7C0PPkrnSLQE
	qpkkTUIQzxgkd6LSuOY02k2HXKNBqt1tJcbcmHhJx1yUkxcQfmKB+WfcGAGPLP6gx9kGpEhuHV2
	arbQOkWEe9Ax0jPhBI4iJfGFAy++Ds0UAM9JnfeWNw26o+Vww4BI5/mVxS0HeEk3Log/Hv5zQV+
	Y0p5n0pq4U+3QVbJUlgEn3NCWJ/8aRFhRHIIzOQEGDQD2diUWy86IEXiP59j4n8qUWJecmSmALY
	ctX8wt3YY+asglzaQ7c=
X-Received: by 2002:a2e:bf07:0:b0:3b0:3bf2:dc4d with SMTP id
 38308e7fff4ca-3bb9ec6a0cemr1877281fa.0.1797495874336; Thu, 17 Dec 2026
 00:24:34 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216200806.1110049-1-gary@garyguo.net>
In-Reply-To: <20261216200806.1110049-1-gary@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 17 Dec 2026 09:24:22 +0100
X-Gm-Features: Aa3M54q7NKPcFDjLU3dKJywA0HhKMmROkPYQ1YvFltAI9IFi3W-fjCBGIIEenMA
Message-ID: <CANiq72kG8q6oqsS7ddx09OOAS7NRJ82a=8_g_J2jmiPXrQ_8OA@mail.gmail.com>
Subject: Re: [PATCH] rust: doc: fix incorrect rustdoc indentation
To: Gary Guo <gary@garyguo.net>
Cc: Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Markus Probst <markus.probst@posteo.de>, rust-for-linux@vger.kernel.org, 
	linux-pci@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-pwm@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:08=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> Rustdoc strips shared common indentation from code blocks. These code
> blocks have a "///```" instead of "/// ```", causing the common indentati=
on
> to be zero and thus the leading space of code block is not stripped. As a
> result, the rendered docs have a spurious leading space. Fix it by adding
> the missing space.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

By the way, I requested a Clippy lint for this a while ago, so:

  Link: https://github.com/rust-lang/rust-clippy/issues/15023

Cheers,
Miguel
