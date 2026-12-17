Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498291;
	b=eYcPa02OaN9MVMBbdzsSkAufGvPweANLBBFU3SI9iR7mLi/1ksUDs6mrcsmQLRpiyz0L
	 G17tPGTGngRABc3XNiik8ncqms0E5pitr87ZhJKg6w0Fc74YsJUV7hq07aq8wdCVxDBaY
	 q7sIPMxYiOYJnh1ef2B1Iaw+pMH9AOjfSKlyX8qgwCO9jhhci9wJLYMyqFaa2JwxakI51
	 A5eJD7d9sswtemEAq4GeiuQUdsC5bsHWuRkWFg7NdJT1T4ecz2Uyp3F8AZk5tU274NCto
	 rbRITUOOWRWTubkR8qjjhYYqyj12ABFw0HD3wNJ7DNoYj+jvcW2/e5FMuJ0kiesdaVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
	b=F5Kty6SziHAIskn3Ye6AkssO4beDoMEi2KvBA/UpkDAjemypTdpm0yjipN62i2PODWmK
	 ggGuU9DCO4e2v3pc/jWW0ocu0olUJWioLUBtKCEb4qm4CmOmgxHTpW9OQJghLmbmlw3s+
	 GCTVZS5vBGbID93R7sn9/IeU4w+bswidZGUy5uXUK4T5IhaCrvfKQ5ZqcgOxiGB7BjCGO
	 e26zm0MZPlgrFrAiVVSD/80YdEDCc742tcbii2Rd/iz+YU1GousPPtulWHziF6KsAnZLw
	 DwSrzb5ZP57kI+1QRjbFz65mFEIvUPm4A2xJituYr8qI2GCRyKHbM/+anX/fC0jpu5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=dG66ejel;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35EE606A31D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C35EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=dG66ejel
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b03abeb440so3984711fa.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 01:04:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498289; cv=none;
        d=google.com; s=arc-20260327;
        b=EX/eRVIXGOyWBzBFM58BEvI8tAUC4WGWr+oyLCuT/E4nkhOeJjqf3lpg/F6JkfQ0/q
         Fs8ADkreFnCN4wZlB7oEUVFfnci3q707FjBDCXWEfl/ujHsPKAQIno3NMA7MPPVsKXmb
         J2eoP8tTdr2q02LpEYMLY/7EBK2pApddaIj5kIBuoXxnQkHjEwJpKfaamgJ3Xu7tuB6k
         HnJjW+72OMrMGR1BiBIM52iRWA9BUF/Yw/z6xymsAaHon6+epdfhxohF2+8/0rXFDSQv
         CyHlFCPQBARYfW0B6uTk+EVj27Ty8gkNYb9NSmLIhYH6TPqYdvvts+AK8cZPD8B8I7aC
         mZTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
        fh=RmzFQkE7DG61rqZswZG87tVIrTpPZDD9oule0lWBdrI=;
        b=mDWI4uUvDFVaqX6qAjsn7HE3hRzJETfxtuFP+F8kbgjQLuY7rUy7eZNOzwWbhgTGok
         LM1lZplz6jCB+DtKLeMah3nQOEpGLVy+zGX24Pzu3vL0zBajQlyHVcg9Sga1hCaeaZu5
         2um7sv67AHcBQ8bX7leCOzgSf5P9RP1VVGCjoaXhvrbQ9+R3OEJ+NqXs40iR3zlT6D1x
         orv+joHOzsCWMJcb4o4aPdJTLeOMEW8Z+B+QXOwplOo1tzDlDfs36fxRrRlg7aeDCdBM
         fE7ZpLz7xgYEXuqa5Y0IH1/oR7gT/98coaaVQ3fW+Xugg5dBeHO0H8dIkMZY+PTY9P1r
         z8Yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797498289; x=1798103089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
        b=dG66ejelMLcvBnwNGtbSzm865Ss/qO3gFHfcZNx4sPaeh+o39z0Wl3NsmUlkuv7vIK
         o4TsbZn4dZ37HAuFRTQNpdivEMtBUVjNOsEqmYtRHxSLawkofjBnr0ahQiiFYJDqw5OS
         9JC9zdi+/zLoihGAxSpN0hTwFllXTsxKoDuLL/EGEVQkwoufzU996QaVuRGt6MT3jn6D
         gInL372x6UhUzqpMd8URUV8S2S3N3Vij0jFT9ZbiuBRVNcYW3Vc2+Z5de60sZqMEmKzj
         tA+rHlJYwPgXG+I8P+WxrSH4Hv6hzXzApLyFifT8SXNsg+8a7N7aX1HdJYRp9qPAJU0k
         Iq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498289; x=1798103089;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
        b=0D1yrlChYbqvhTLX4VVL78LrP5ucdGEkWSpMYnmetqjJdWefs5NCtMJ7uVcV8osJZ6
         g0Byj8vQVzP5RWhXu0bsFxZGEQ9h2Bvp6PQ4AWAykoRGggh56swfzBn+5FNEvf1zlwme
         HKTdZCcIwhBLRwEdavVHNuFyR/LbJfU4P7gzY3Cx90+XttIWyQB8nNPHapV2pntkGbiV
         T3T4BvlUZyCpLofY8os8to7q3z4ArTybjNoybtNSbHPa4TDqlhJBjnlmjk+QnbtzRUf6
         ekM2C5vOlctEhDmQSNXUfJEAQaEfJijiUVtOF/MB6HRITq4N0R16fmZVGY81Wxk3dUjY
         OmOQ==
X-Forwarded-Encrypted: i=1; AL+hErH+GaT1cAI0vPFcAxkZHNAUI+LJuVlcaFU6npnjD0T9N5++bJSakLppqkmNyloPIfsyWiTev7N/IkBbnDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhj50VlDVtMR1LA6Kee7C+H7okNA1S6/oN4ZwhWE4esHeHN3I9
	jusYhRA9Dh6BMm7y73oZ5hzwA/5sj0fNT2fhWp5GtBfMew5LFbq2z09Q+oscPy+F31mnva2B9sl
	CI+dOwhHrnJ6yqzuyNlZNKoTHv4rnjFv5Vr/wwi6qOw==
X-Gm-Gg: AZFdTZd8YAhKLpl4y5yEf9N59RvG2k9mDY9cnc/ZeC5OoBi1leaCrlFAFsDLyiSCioA
	Nw0w3D30mOydcDt6JOqxwuCgIQQ207ygK/rgiqldclgqO0QYiAuvfqSJvVb4g3uicpoM849Jx0X
	cJzb1IzTb+Veo2xzIcKGGXv1BS/liWydNAIouw3bGLGE0jsJ89ln44NZIvSJzT6HYj45W5KsmFV
	+3+e3R7HAUsFwz8GmtDHvXvsoVfqaQKJHWI42U9ws5i7qWsAJqLK7mRs8Q7xnL82NwNtoGeTBRh
	1r4w+K0eZ4EQi0bLp85/sSw+V56qnu0seoslW5OhONu/cY48hoSYNVCas5vYrSzjpXeLHtB1hL3
	bd6isXPjuRFnhh4gr8NNDz47lhMlYTEqXXq8wFxrhgQ3GxcUDM2icGqdceQ==
X-Received: by 2002:a05:651c:a1b2:b0:3b0:1d19:699a with SMTP id
 38308e7fff4ca-3bba60de88cmr2879241fa.21.1797498287191; Thu, 17 Dec 2026
 01:04:47 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121639-surrender-nimbly-dc51@gregkh> <20261216161551.1120431-1-admin@hifiphile.com>
 <ayK-cabdeW4cXc6n@google.com> <ayLBOfO01IvIcyfv@google.com> <2af4ce31dc8fabe50d7ce1c6c363a14a@gmail.com>
In-Reply-To: <2af4ce31dc8fabe50d7ce1c6c363a14a@gmail.com>
From: Zixun LI <admin@hifiphile.com>
Date: Thu, 17 Dec 2026 10:04:36 +0100
X-Gm-Features: Aa3M54q-5v19pTsuKE1O9u9XqJigjZEEzQuC5C9EWJrNGY5QBWGbNzd3i6MPWYE
Message-ID: <CA+GyqeY7GaS-teamGNV=9BGW3OSfKN3atMgrNQ47-6F994yGCQ@mail.gmail.com>
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:05=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> On Wed, Dec 16, 2026 at 08:55:31AM -0800, Dmitry Torokhov wrote:
> > What we might need however is to suppress setting LED state when in
> > K_OFF mode so we do not disturb other parties.
>
> I put together a patch below following this approach instead of scoping
> kbd_start() to a single device.
>

Thank you, I'm also prototyping a patch based on your K_OFF recommendation,
at a glance it looks like yours. I'll test your patch and report back.

Zixun
