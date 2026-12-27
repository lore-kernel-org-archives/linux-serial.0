Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798377082;
	b=atuXthF/ChT4DEmGA0mjCYOy8z/CGN9oXCQTCuUrz5zbYnwMzg6Ylxw+ExdHCOS82q//
	 IKwuaZbEzph3bb6nVyeYwbpcHgxx7HAZ88AVlv4JIec9zunptscnWrUlvFaDEZ/nAd7bH
	 ON4P/Pyr8lZRdzV4Q8LfvUUKKiMAbcatsmt7QwDFENW7vnH1fKRoWgJphnW9FUgcRVnX0
	 IKoMMHhadST6PE1aKOF5ohQGgHHdtfD86k4Di2fGtdXCRTwe2YQvDX5PdjIOerTgMBX1E
	 Ke6QFQrvpYIE4sVVx4gssNwyLqIQYgW+HvmEHvklgA2i0c3kCaSlPBtGDH8rxjOHRzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=12jJFXIR7dJxhUrHasrSyTXHEjgw639hZfLQOZoqENQ=;
	b=xStJstkgmsUYoLw/wgVwq+V09O5jp04K2gMK8cGeuW7KuPw0RI3eaSu/1O7g2c0XH1Eq
	 xZQnDt1fJrSy9I7flOodrTdoqEFy5gGLEBo5TQEmCnN+C4vMjTS/Ub12YYt00CuoG5WaK
	 W/uHKaFPVezMDHfDEBODFBy9V6UCGK7k1cZcKzBh6fft7kcklveRPuIXq48pQHxXTL78g
	 bfRp2koOI3czXDGj3qErD1tD8XIdzspeon0Xfkf9qSVykwvhhRL94tHzZKQay5ujs+qE4
	 mqUMvgqXU8H9OpGsWwqrp4iROGmCS5MuLhT+rlODefSoDqGMHr0yxTNkj6WbS0afdRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/lqq8QT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F90606A320
	for <linux-serial@vger.kernel.org>; Sun, 27 Dec 2026 13:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F90606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/lqq8QT
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92683777baeso1808206d6.2
        for <linux-serial@vger.kernel.org>; Sun, 27 Dec 2026 05:11:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798377081; cv=none;
        d=google.com; s=arc-20260327;
        b=L4ifTy5TxBjvcYUjsg6Gas3CPye1BYdEhD+XZ4m84K7XAllVwg9w9gRIa3V8cOoab4
         swxT2P/OOY+11D2L4Kr0fH1bfKlY2WyBGFCUWm/B4gN46BET2XW1nbUFIz7x5FDMlgy0
         we0ChXuCU1IUvgJ/TIa7b2fWHYswOSSy3khGtPGFSc4hRqvK+eKU4Tpu6MMkO08au3hM
         21+t871X494UUPMhcNhPhhKfSX+bQazqflKQuDfFo0LyoHWwk70pfRfBQBn0CbMjk1+z
         JDZf61tJabXr1qLGBiEo5ndWOaB3A6em8EpcVGUgkWBYjyJkS9UFRXW0CPO/ra8IlAQ6
         CshA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=12jJFXIR7dJxhUrHasrSyTXHEjgw639hZfLQOZoqENQ=;
        fh=/QP+n2O4Hyc4wPS4zFFRlhIZQ4uvqm/l12+HjjpmfsY=;
        b=oidFwKHcy44kaigVlA8jNyAlx0jpjIF9dFDkyGcnIG8wQlpqJIO7sqXvB5P6H4renr
         tYsmkOCUTMw7qCmsgxNSt6fbVrVnBT2KT/leu32V1LsW6C0lCf3jqQK0S2IR5szty3dj
         bATloS237yaOa0wT1DyqMOxxwG9LHK9fsuTrBnJUoqJtd5JbzrW03n4CmnoDlEF3yGBf
         I8p7csES+xRVTNnJeT2O/MASvxPknqHejWpPiTc5DiZ4tfgKGLshizN4hPxA5ycZg/q2
         8pD38ASHIzizIiNoXwkj3rL+glY0onwQyyaX9iPoua7Ckrm583yjCnGriMPX4mrzVN3Y
         Om2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377081; x=1798981881; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12jJFXIR7dJxhUrHasrSyTXHEjgw639hZfLQOZoqENQ=;
        b=D/lqq8QTHUv15cIM7SEWFQyHdB6VXCFxuOOnscapAtBCeTm7PcnOspgKeSJivOeZBr
         2bunWF+LClNwa+bkYTkTxIDjEdHHj6hp+/Ir7cnfT251/BCg2sDZfxkPnIoY8jTxsFfc
         +98iHgUkSU6RsKc6YlIXCyMHP/teO2qrvxZpYAFUWYUnntqKq68R9BDxT7rPnISrdC9e
         HDOPo9YFkjQLd3jLZxGqFPqAAzMef6avW3XKaxoYg5rk7XCRHS5VwbEg0VoVtuHa/10V
         iXHHXiI9HK/r4BWjiVwys3IOmxwzsShIUHmkBEjFWo8FXzlUAwsf/UbBmRzW9mJn9Fyk
         JNBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377081; x=1798981881;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=12jJFXIR7dJxhUrHasrSyTXHEjgw639hZfLQOZoqENQ=;
        b=lBaA0yP73zhBgF5Dd6cK+5+ivJoF7nycNfEPS8PllPnUPAPZmydXIW2h1kyfFcbneS
         cUkelqyeDTxLxoopaxPTi5Jpndp0hHPpYJleBa8Vrq3TJ1zVdGcEHlEUguDWFlXgENZs
         di8rSqOcmBi3DG9fxRjl7mwfPWyr9SC51pPQAesOOeEP4FJlzwMx90qQX4Ww89LmpsF1
         SjDE3wWBxHdPi2S5XmTgviUy+/5O0bv9TCbWlo99iAxzgReVxFUv0CVIGzAUII0w/Uru
         TzTksd6B0hWEO3TumvbEEzoPXDvlRmlEfnasqRWRjGm5tWjXAWWtAZxUgU1QxvMJaBdy
         dmfg==
X-Gm-Message-State: AB4q+uFeO2G3KxJZ+xzTZYYr6/myBelDe2+eGVNcYWXU8EHGXea0ejBb
	mwEFFWzpyP0cYrOPrOLnMYx/6yxKWujFUMfqpKf9xaeg3VkEscdzDfrScOyA9igcz6Oz8lRuRbZ
	GKHRSPbmnq6YPfbTew8AdLV0a4yIJpCSMZ+Sg11w=
X-Gm-Gg: AZFdTZd2NdpwWH4Q8Xhnj6WRGzcwWc/uoHoc3n402MTNwsymmcx28zw/P6ViEC3KYJ1
	XzOqlSd2aN8q2BCi3n9/ZsVGMRsaldOr9caf1Yj+OXhUQGx9MlUK2vbomLL2eShtdBwOWJXTSNg
	I5p2tuzm/O2ZyqVd7Vi4elchQrK+RHDDG3BvnDVoglbGP1bxy82QwGvzFMXq4wipMyUsqR6P6o8
	iX5pXov60VYCdNkI/8MxmdW8pJLlTWPVmcN8jvLjulxhAGozjGviRK2tYQwCNhyucsasPYjb/tE
	iOMzYl1iIs0XeXFSL95HwONdKnO7h1EM5kayk8p5PtBeUx9Ypjv7Uwowtqas+keSUk0cR8KCB9q
	JkH0ICjnVzdxcKtvmGJKXACg43dNvwLCrZ4iHQqOq2Q+CO3BxHrkIwZnHJWZ5it8j9Q21Kd49U+
	TtsrfQKAHJCIZ/CHQ0oKGbH1jXPIZHGDKRj93WQIrHBb0Kt3KTihrUkiO1iqFq
X-Received: by 2002:a05:6214:3215:b0:924:6951:1013 with SMTP id
 6a1803df08f44-9249fc8309bmr302642116d6.26.1798377080795; Sun, 27 Dec 2026
 05:11:20 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227123318.615-1-hacenbm144@gmail.com> <sashiko-outbox-289579@kernel.org>
In-Reply-To: <sashiko-outbox-289579@kernel.org>
From: hacen BM <hacenbm144@gmail.com>
Date: Sun, 27 Dec 2026 13:11:09 +0000
X-Gm-Features: Aa3M54q2tsp-NaGn5eRzVpi5AZruJTiZPNIW-yh-r5o2pojj3RURR7E-7JuVc64
Message-ID: <CACxOQYTS8sSxBqx9MaQpEsMGoDapH9e5FSVYUrW550o+KLBWFg@mail.gmail.com>
Subject: Re: [PATCH] tty: serial: samsung: Allow baud rates up to 4 Mbaud
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 27 Dec 2026, sashiko-bot@kernel.org wrote:
> Can raising this global limit to 4 Mbaud trigger a division by zero and
> an unsigned underflow in s3c24xx_serial_getclk()?

Yes, I agree. I ran the function with a 24 MHz clock: without divslot,
3 Mbaud still works and 4 Mbaud divides by zero. With divslot the
underflow is already there today for clocks below 48 MHz.

I will send a v2 with a first patch that skips clocks which are too slow
for the requested rate, and the new limit after it.

Please do not apply this version.

The check and this reply were prepared with the help of an AI assistant
(Claude).

Mohammed
