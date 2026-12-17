Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498542;
	b=BPRScRyWPXZZ8/iEtdu/WF2cogYyl1/x3x7hOiJAaztUDy9fMyu78bF7B9IItHcMz8vT
	 1d/XbwJop09K11lmSzp6CLKBDAMnGzf3reP5HFaZiREfIqZxaEcTRldQOd+zP7B72Yeji
	 TGZuxqYi1NZgYzmnzzIrejZ7XM7rcVWKYH97sPQLw8JjYdyOSrANGsUhQopZUCo1gugO/
	 AngQdiXzubJNY90Ja57+X1t+4GpzUeSMuJREtga5DAaL7zKaRtF9ek1azIDop/8k8VbHM
	 aZuGalicdNdBfBr1u/s8IVf8+GPYB+f4jRJLQMViceYdTn78i3e2q5mlYXxVwBvKKTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
	b=lIm0LypFcf5MR5Z87Nv5JQsjxq2rlYMC2dVmuTz8IQx3hr9k2SOHFOYZDMUeN7YX+EQj
	 8rLygYVPRId0FS+KKof1RH2eyaFlcFmDhQUhK+BhzR1Qb35QIxw1TvYOxGVmb97+Bp/j9
	 yQ+sOTsQi8taMt01mxWfvXZng91uxKjz8oS58wEtxqdo4Ug8vQVVV2aXCfi2GjZjlSb9Q
	 deidvfKZIz0XKW+cJV+JmHVLY+fNaPTRsYZMyujpMMj6Hsrs65iC1OJ7IL6WPUconjtsl
	 qHGP52Gt+Y/DtOT6qdXbHMZj6Fz5T2F9EKGiBGwf+fPDizM4PBeal47+63lYLCsucFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=lrfEBraY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F877606A32D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F877606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=lrfEBraY
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so330037e87.3
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 01:09:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498540; cv=none;
        d=google.com; s=arc-20260327;
        b=FwbdtX01M4kaxqK/AzQUFW90ZVXomQ1athy0LBY5HeL/Ik5FECza/g8pFBRL8pYVN4
         GFKR/8sqgLUBNzwWiTVoM3g/M0ZEFsBScxv8YuYJps/uoHiesChMWhWJD3Q1QSrdhUkd
         7Xnz7WeaXtNjY0RY8CinkVB14qXpQEdWLUK7kCZB4w8bc1B8EBfPQUV76usyspbu6IW8
         QVEeeUxCnkpKsARK3ykj8fkWvo519ZWZ+4s4DgA6pAme9yoRDiY9F9PEtBKwIMfq0DzQ
         TZp8epRkIhdKiiJGIgvd0+CTFQKfX4PLIOzCvnBLr1Vx+SRD3PD/JfoB0LSGk5QwGXcX
         yw4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
        fh=lOCmZbH8wby+29/J6lKzJSr6HIAXEsPrguzW9kq20X4=;
        b=CnltS6rn+tAqNnTEzNLlw0kHu433wCDfWD8+SQW6Z3LWelYDTiswIcp2PXYhQZeYzY
         Nuh+Cx4G7WsMu1DrwBNxF4QacsCArCAaOAqJ05TUibzxpPWgG2IqX9WV82y9pAu0x1H3
         rq13nZKHbIxznP1410EvFcHli50UB4UQ16p+Ebp+TIkrAJsUC7uBvFXVwpcsNd6gsYbI
         dn/84W2zIcYSNUemfadJVkKRkhJBebgK7Nq86poUgGktxtLKtcWMZEQHt900G1F4PuQx
         DYlkYCNUtueQgTTe4Id62FLPz785oh78wNF/1nL/bWpiGGf4xOkCet4H4Poc6u+a2Ry/
         M0vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797498540; x=1798103340; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
        b=lrfEBraYiqlhEm0Be4Lz+OfEptuIGCBOm8LxUFjg/ReVpq9Dn9bbnKpXbl6GDwlbAo
         io4uVhDXMYlY98dUoR8fh1V6b3A1B6T3Os39lJHAWknRI1bWzKwj40Eq0f7GlBclB1Ml
         j/7TNTbcM/z2MeKBbzozapE3u1PqIAbunrB5L56OA0wtYlqtWiaE4CTASTJ85FCCERbU
         +FVURMO8aeR1gC68OulzkYAKL2IbGW7C9db8vwMBA2CDS/EN7FZjtQKpFzd7riVCfYNR
         rxPwMQ9WBM1dCj3/DF/3cthRPsM/mMlEtvziNsDCFVFJ9ETThFtBKEKCITyPkq0DXg/m
         nhJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498540; x=1798103340;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
        b=RDgRHTH3PzA20DHB1Alo2hqLMAs8wZvrpErQvKCC3tqa4Kr8FfIyiWaT6AykceNmta
         iLRlDghJbZ8j6dl+xG702Q9b+O4qXjh3qH4tl5ZLHUcdxZ5DxiQjf3Pu25EUNK9IElBJ
         FIKA9ljQtnkvi0jbdCnYM4I7rVSIP5BvXj+VvsEdhejp+QKhnQWKbbjqcYSud76g06zj
         A5QL5CdliZFiRw9GsFYhPaUObcUJdox7JeF1yN6Vrveyf9J4J6E/nOw/wSfOsefz5G5r
         Sg7Rq4MiZAWAvj2az1zh7DYTH7G7HIrGhNp6F5ut8X0DOIlu8cSEoE2dP8qVEg+nASUY
         jNvA==
X-Forwarded-Encrypted: i=1; AL+hErH1pHRvcHdIZMGjx0DZku1c9txEcjnuOmKEW2EaRMhJBidNysiMPBSKdRCBUahBxqe7ckS3JKtpP9t8vWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS75kcCxPvez4N2Qja5j2aS1R+pynauCqH7ijdjAHAxJ1n9Jvs
	NYCizNycxuMJmHkzq3qfLUiMWqj1rdCGYvju9bmZDn03PrkJMaQnH0OvcC+GCBWJtsHvz+uQILn
	J9kUd/enlZEkAmPUt6iYrbHhKv4wbSR8mSWe3tYansw==
X-Gm-Gg: AZFdTZeB6v90fUpfmZXwXnF5mLOmlT4ArNnsyWjvl+cPelFTDvYSkVLNySXaNnBwJQA
	X4Y+1dHPannivHLT3VRt5ztGlYVS6yFn2wYwtQeuGTmAcXhjnEYN0k46LDdvVs36NaBao+9srQL
	eE7F70GHqgdvxxmcRayv3QFDpcLoLWSyPdI/dZfopDe/Yqhs4crDI/aUKEQHBuoS/+QsOoJylGu
	2p5NmIq8VUJT1tg+I/1TYVmiGYtmjTBsE4SQOWxfskOGMp2jGFgYflvmTO0YtRaOUDvfyVI4sGU
	9RR0p1YD7EtKd9BoSs6eKcjFLghrJujL6SVbH6NB8QNPlg4uiZt5C+diLFNZlupRNOpi0SzWGLT
	6LJ/AL3EN29E8DmNyhQ9EnQS00OSB2Y0d3m2pQDEhyx3aepf1plXiFvOhDg==
X-Received: by 2002:a05:6512:32c9:b0:5bf:d6b6:888d with SMTP id
 2adb3069b0e04-5c55aef5a36mr326131e87.18.1797498540661; Thu, 17 Dec 2026
 01:09:00 -0800 (PST)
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
 <20261216161551.1120431-2-admin@hifiphile.com> <2026121645-exterior-gents-8e58@gregkh>
In-Reply-To: <2026121645-exterior-gents-8e58@gregkh>
From: Zixun LI <admin@hifiphile.com>
Date: Thu, 17 Dec 2026 10:08:49 +0100
X-Gm-Features: Aa3M54pj6oAuckr01HSKvwUEx0hmp7KEvsOaez7EG6B1X7T9O1Ta-dNbEKCUbek
Message-ID: <CA+GyqeYW3caO32j5qRqyAsz4FvoDiFz=Hz+fTfJ3dGXhud_Eqg@mail.gmail.com>
Subject: Re: [PATCH] vt: keyboard: only set the LEDs of the keyboard being started
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 05:25:03PM +0100, Greg Kroah-Hartman wrote:
> On Wed, Dec 16, 2026 at 05:15:51PM +0100, Zixun LI wrote:
> > Fixes: 5235552273e6 ("tty/vt/keyboard: define LED triggers for VT LED states")
>
> A 10 year old issue, isn't really a regression :)

I agree.

> > + rcu_read_lock();
>
> Why this lock?
>
> > + for (i = 0; i < ARRAY_SIZE(kbd_led_triggers); i++) {
> > + trigger = &kbd_led_triggers[i];
> > +
> > + list_for_each_entry_rcu(led_cdev, &trigger->trigger.led_cdevs,
> > + trig_list) {
>
> why rcu?  For an LED?  Are you sure?

I admit VT keyboard is not my strength.

It copied how led_trigger_event() walks a trigger's LEDs, as
trig->led_cdevs is an RCU list.

Dmitry explained that setting every keyboard is the VT's design, I'll
test his patch based on K_OFF mode.

thanks,
Zixun
