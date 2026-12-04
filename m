Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418164;
	b=lU+H+F9j9d6v+vG9CazljrPzYphtqDIVA+W71ZIDcnnEq4h3THAwogSdejJPwyk46ZnL
	 1uPpxVZNp79/+XTWhk2GT8UGX+z2c7vFxhYTsg6LJ0XVUrCEru2itfzdmWdvkPzTXZ3xC
	 CJvF3qlN+T2I77h7GLbpBPib2XU7aFKLFXA9KyDqnhtpcapEXzf8tW8zrZr3uDiNGgDSz
	 bs4MYO5HAB9iyUQjMoo0lTV3bNHQZtC8kwuOKxyGHy5aNpRZaML2u11eHtW0Ck+z7o8BW
	 y3tQ5slNaK9L2HF6palYtVh4YzwZFb2jyy+G4tcp2MrDQCDC7LXhw1VaOVaoJwj8RtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
	b=4Q3/MO/g8syHlnrsw6tx9q4QInsuOw9GjYJDG3YgPwg6vTRbq5Y+L6E0F0DTTKhLWARV
	 AmEyjGuS6TqmR2/4BHsorxTbfjZncpGztO3qaX/TA9wJo8nHon/xl11ITGzctF9T9HZC+
	 ZcmBJ2K9h/Qj4ab9Xr1XJhq1cFwYKkJL7VrRmbnGVQubRKdz3kBi5C5RyzSHE8TApnDlY
	 RleOTa2Eh+y+SOr36+9KWmPyMK3C4Ba1ueniGO4Df/Z/JWoQCJI4WPX/zrww9fYjRYAzY
	 3hUoMZevQ/V5YdHXZ84E/KUEog3n7ihEUN1JVBiGwaO3mpDV/2i3rpuQQ/OHMqU4DMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxOFgkK+;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63F3606A32C
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 21:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63F3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxOFgkK+
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1214401f8f.0
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 13:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418162; x=1797022962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
        b=NxOFgkK+NEOBbUIwZLPxU8PzOxttAjsSJFay5B2Xt9YxOC6Sr1monwLEXn0yPhTMfC
         cl1CZGSotgszUjWj4qDk9SdGfRrY5CD/vOTFvFPgqvq2kdCehY4t+5Vuvwz9aFAfY+w7
         qPTGTOIWgkRMWGV6QtjePfJXzZtThOMAirR/T7F/c7uWy/Huv5J2yc8JT7yox6B5EXYu
         xI3AyRBFgifzelZnJFFZmkLiCJxC3LFz/fGjV4xRak0X9VZY6ws+UMibPCBx5p8qSyKH
         fiQHzoXo1DUNv3THfmJb2CdYofFCaD6VHo/VtmTPZ6UHHkU69jtdxy1+7Efi9NMPU+hK
         dgGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418162; x=1797022962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
        b=ehk7urmJ5sj4GGouwe88Miy/7Q4mY84ATn+jGScv1wfkd3SzFESEPOF0K+srqBe/Y/
         +7aZhCLhVZTDgbl+xcSDCgFugHCtEhU04HDqD77MG9GR9mp4yq/QvcdXVu+nIKZNAubY
         E5eaC7fFt7XfguDXAytC201utyzPXv1qw307yvBXCjCGVHCW/8kdE+/7P2/6NKEq4f0o
         ZJ9PZFkdShoiYMMcmrn7e4aPIHtm8RwiDP03R/0K2OrbCSQkcH3HVJytoYCMEaxSaFXp
         GBmxV3ZyO44T+WfLHKpffHbRayWiJaEObWC18IeaTjuKd6Tb5KI/uzoXub0xuAXyfQBU
         ZBjQ==
X-Forwarded-Encrypted: i=1; AL+hErFSEwG2PuIcOxg0q4YTZHnnG4LET+8xEy2oa8E07MmFqTZ4UVhEhlxtetP01B3h13JXBK1oaJIjyc54KEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiPY2ggFP0/S9nJyHi3wULpMCLTy5TrCf6MJkTiqa1weNMidCT
	p/Hoit/HBDPyhxvP7C5pobCGEwk+ytHFmKryCtkLXWZyO1tOfK+v8VDk
X-Gm-Gg: AZFdTZcSGX/9Ix0bbPEkptwtXMB899dypYMG+ELsfBNfDkzVYjdxSpDrLleD6qh9FDZ
	0iLhJeNxlw0S/E0sx4rZ7OQnUI66H/IVXqaro3h/47MYtp7wQ+DJJ7qRGZQ2hc3u31ZBMTCtr0+
	zJUsRJRrQZETwfU5ev5Rkenn8iJ075YdeM2o4yKK1vxLKF9S+r1iVoy1/9nGf42KZWalQ+NnH7V
	LpkipV2DiGwGIA6CRbT/LkTvtAGrTnVliQiXbzS2hBro3Cn7waJMaGR3oBUXMx/ujuFnWW3A/os
	ev1I4cr36ckvJzapU+j2jx8/I4av7tLz9uzBa0hiwAbkb2tM5puchafT9eLLiZzg/g8aq5ooj3E
	bJlaAssGJpt3AaovR/l3NOXrDAFMZ7E6x0HslsbfhW8EfDetrIQVYNEQijA36/FFcm97fssgGTo
	JJXdZvDWAGGmmbbtbUt8Yp6QKk43zsqO1VrzsOioAInFtrCtZWAT8H9SLZjcBXG3NesCciTIaks
	CefdwJMt1aPz6y0ywVn0ESI1W0uZGG5kIhB2V9OlvJgchMC2anDmwO2hmpAg0xeV4bFBiqg1JtM
	6JtY3/kkcD6DfvcF6Yb/L+vqQ9Rq
X-Received: by 2002:a5d:5f8a:0:b0:4a9:3fba:5eef with SMTP id ffacd0b85a97d-4d1e974df14mr6412927f8f.24.1796418161963;
        Fri, 04 Dec 2026 13:02:41 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm7225027f8f.0.2026.12.04.13.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:02:41 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Michael Zaidman <michael.zaidman@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
Date: Fri,  4 Dec 2026 23:02:31 +0200
Message-ID: <20261204210233.11284-1-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jL=ztsS+czHukvjWCPTK2Sw__=MZxy7YRt0FMbdUOW6YoA@mail.gmail.com>
References: <CAD++jL=ztsS+czHukvjWCPTK2Sw__=MZxy7YRt0FMbdUOW6YoA@mail.gmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Linus,

On Tue, Dec 01, 2026 at 10:12:25PM +0100, Linus Walleij wrote:
> > Documentation/driver-api/pin-control.rst describes no such interface.
>
> I mean literally what I say, that you should implement it,
> as opt-in, per-driver, in the pin control core. I could help, of
> course.

Thanks. I'll look into this as part of the MFD rework after this series
is merged. Your help will be very welcome then.

> > - Patch 3 adds the gpiochip without the four files. The gpiochip uses
> >   the pin functions that the chip reports at probe.
>
> Fair enough.
>
> > - The four files move to a separate patch at the end of the series,
> >   with an entry in Documentation/ABI/testing/. No other patch
> >   depends on it.
>
> I would NACK that patch, so I recommend not sending it.

Understood. v5 will not include that patch. Patch 3 adds the gpiochip
without the four files.

> You are advising the HID maintainers to merge a custom pin
> control ABI that the pin control maintainer is opposed to?

No, that was not my intention. Sorry if my wording gave that impression.

Thanks,
Michael
