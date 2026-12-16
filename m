Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440136;
	b=Smpon2d11Kn1bh5JBIOh3V0Tt07/Dcf2LYzK18YxZPr78l0nQLactoDvzUhujBRfRg8g
	 2I1OrLKT0yivUDGBerO7serEFqMtEdDI7NWE93mYb3pYl3RgoDXnXXiUsYcR9eOmlXei6
	 0K++YNIIMVdLEWbkoNCiHFaSLWY0XXkIKFe7uYlJ1LLN3ncdvNZZxcRUzsWIHBugAu4xQ
	 XTpPmXiDFCUhqCq3qHYkxAHSyIwUmiwSQPq1+UcPbbA7jfxlwTm2SXWNnWY5KNUrlbSMk
	 aVM0T3Is2vr9RrWct/fa7NMKBX41eIOUDRneL7NNdqC7pJB9SixzhjyDqrewp++3v9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BD7TE1Ey5BsECOAoR3TYTf+MYKKdFv7TTnBh6760Q0g=;
	b=0hc8a7+Twl7yv6aZ4wNWeRmu5nNgTzcbBw8Kc4/2RVRUcgxDDK+tDizuU4FtQFOOxQXE
	 EPBSqf3cgpp+sC3IEyoFX/t/Yzfoqs1VfoOQXUxRCYJYwPgvv+dlQu41osAL3M/FlStBE
	 XSiDMY+jRN3QBKBoXVswkREPsykPf01r4cuz9hUVQ1+oqcVv9yK7KwW2OZVgCN0wWfovt
	 rzIg4mzUATgwaZZlL70sgp6B21fPjOr42CNXHWuOqycP0Hb/joLAwT1AmU/MVg0XIwThY
	 vfkIPf2pGts0bRKD8hMdxxDq063gGOVD7q7QhVzst50qyV01pKg3yVzN2YLaU9wQ8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rfEu/QTE";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1569D606A327
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 16:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1569D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfEu/QTE
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2353707c88.0
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440135; x=1798044935; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BD7TE1Ey5BsECOAoR3TYTf+MYKKdFv7TTnBh6760Q0g=;
        b=rfEu/QTEDIDLbqbUDVVewZBh0Lfet4QLCyVdev9t4mMe3uOiv+S2rtwYcrESGKwxQV
         HkmnQrwRgHNND9+Om7MxwfhM7jBJ4IjruXgl1vpq67BtIf6hRopVLG9pylSDY5pYqMrU
         yIWpB3PFy4V2913yuBslL5eUdjWassoBI6MHAs4QGtb+jI1Nchw+r0SEz7MZoSRB9l02
         XAsZw5K6xzvs6R+vgioVdpIVG4ojcQaFQGW86SsgrG8k1dCOK6/bPcsQUUPakN4x91MM
         NfyDX3W/5Rf+Z9YNZNZ6hbBrFD+3XhmsuqMla70UZdR9pbGjVmy7F75U0vVTutm3paLa
         D4hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440135; x=1798044935;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BD7TE1Ey5BsECOAoR3TYTf+MYKKdFv7TTnBh6760Q0g=;
        b=PeXpX1DViIfxU9FxPenBhhP6hG/9xekCjqu2mMsjvD0Hgl1jvbJZz2Fm0jK03yqFJr
         p5m1DBh9i7rVIV3OwiJ5UoPU4nqBn0yVvhl4XAa2Q1+bWVyXXgtijb5lRohC0JGY1HGo
         uBiC2vVLlXPfbiLU4M/uXZbPZZttOO87i6tr93xp55lQuUi8Xh1ylULLCHh0jvBvHAdD
         b/AYWJkag5DmGK6LT5QZnVO3GhLtishuG0iO1TNhbRbU1jDCKsiWDm6aSdLHl1va3VqP
         OVnZnD19aWAz2Nn1Y5UOJr10XkhT2yghozQTp+sW6dK8BjttbbyANNZXk+hNWLmj4JNi
         ckCA==
X-Forwarded-Encrypted: i=1; AL+hErE9qDV6+Iy+V1Xz9Hd3ev+/iLpE8Kzv1hBJXCNDEYX0s9vJX/0sullhq0OQvk53RPgxs0PZiwZpnWCNo+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXnPvj5kUtRlSlvo1M7bjswXlVEY2yeUF/e1qvzxCegQWl+p47
	FAipt/l3UUnl/0x2GDByegyYKNWUHhlNDrMIAlF2Du2dh3ZSLGtTSQme
X-Gm-Gg: AZFdTZcvw5cUOJy6JdkaE2NM1PZrwMdpKtkpQdAAVMTBNhvmgaGrM8+M9Uyhd1sOj31
	NtXShbz7Q0+J1sAFy+0S9rKJX5RzNKKRmmsSrSI5jBb3XTlj8biYZdVyfgVrC7JsDgd2MhbmiKD
	fB2G3fUlPwBGhxPQuWbKQ8T4HkPfpD4dglcc38Wf8WboNWyXUUypFwjXaQdxa30roa28FSA5ybc
	KfJCW7mLDIvgfiK6Gr1AAHwZH1Ef5EJOMbeDk7mbR8zxlnuH/usU6WGHHQA0dTRtfoQOybGklYe
	k125hgUsPpqspN17u1g8EcXXZD9tYH5D67S4JJAEKtyiQ0aiB8QJsUN9L5AwWXE26Y32e1XuJvP
	JzZ/XQihi7fPiPHmiYoEKmIUAOuMk8JzWGNLEzYRY6UxVKgY7DTDvS/BFkSTO2plHL5flZERNbL
	7K6wjcDjrGXnmlE2F2MadO3lzcoM8fqqhUoK6vuhhIT4XL/8LTTxKIYcQ4sYpW4pCh0v/sa1haY
	efS8LPzBh2JouqN+fwrVSbLtyDGzeRopBPY09OBI4V5AidARqN1vaUTLcOe08mRkZuFRJSvha7E
	kODYS8th6fKXINHPUpQS3+kjZYgNk4q6bJPGSaJdC4sUTVQ4PVJU3XJHh+f0DZJ3V2ulA9JrVLv
	c+kz+5cDlb+OpgRT/
X-Received: by 2002:a05:7022:28b:10b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1b8ebb09c0amr2806783c88.15.1797440134900;
        Wed, 16 Dec 2026 08:55:34 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:aebb:3d9a:cefc:f825])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm12068642c88.7.2026.12.16.08.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:55:34 -0800 (PST)
Date: Wed, 16 Dec 2026 08:55:31 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Zixun LI <admin@hifiphile.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
Message-ID: <ayLBOfO01IvIcyfv@google.com>
References: <2026121639-surrender-nimbly-dc51@gregkh>
 <20261216161551.1120431-1-admin@hifiphile.com>
 <ayK-cabdeW4cXc6n@google.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayK-cabdeW4cXc6n@google.com>

On Wed, Dec 16, 2026 at 08:42:37AM -0800, Dmitry Torokhov wrote:
> Hi Zixun,
> 
> On Wed, Dec 16, 2026 at 05:15:50PM +0100, Zixun LI wrote:
> > On Wed, Dec 16, 2026 at 08:45:16AM +0100, Greg Kroah-Hartman wrote:
> > > Is this a new bug, or has this always been this way?
> > 
> > It has been this way since v4.2, with commit 5235552273e6
> > ("tty/vt/keyboard: define LED triggers for VT LED states"). Before it,
> > kbd_start() injected the VT state into the keyboard being started only.
> > That commit routed it through the kbd-* LED triggers, which set the LEDs
> > of every keyboard. It has been reported to distributions, for example
> > Ubuntu LP #1845214 (2019), but I found no upstream report.
> 
> That is not correct. In console mode there is no per-keyboard led state,
> they are all synchronized to the VT state (on switch or when explicitly
> set). This was working (modulo bugs) way before the transition to using
> LED subsystem and LED triggers.
> 
> > 
> > > How does this work properly under x.org?  Odds are someone would have
> > > seen this by now here, right?  What is different to cause this?
> > 
> > It doesn't work under X.org either; the test below covers both this and
> > the latest kernel. The X server, like the Wayland compositors, writes a
> > keyboard's LEDs only when its own lock state changes, so nothing puts
> > them back. The Ubuntu reporter above saw it under both Xorg and a
> > Wayland greeter.
> > 
> > It goes mostly unnoticed because it needs two things at once: a lock
> > state in the session that differs from the VT's (NumLock is off on the
> > VT by default, and most sessions leave it off), and a keyboard being
> > connected or ungrabbed while it is on. Then the LED is just wrong until
> > the next toggle, which looks like flaky hardware. On our production PCs
> > it happens all the time: NumLock is on in the session, a remote desktop
> > tool creates a uinput keyboard per connection, and the barcode scanner
> > application grabs and releases the scanner.
> 
> Since Wayland or X want to manage the state of LEDs themselves they need
> to manage the whole state and fully restore it when taking the control
> back.
> 
> The behavior is not a bug, it is a design decision for the VT console.

What we might need however is to suppress setting LED state when in
K_OFF mode so we do not disturb other parties.

Thanks.

-- 
Dmitry
