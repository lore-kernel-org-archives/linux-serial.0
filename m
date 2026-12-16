Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439362;
	b=JX6qs3O6tVLsz0VoFlSQrmBIOUkPhnoXolrTCG3IMQiG/6q1jfhD1l5XMuQqEH2unbU3
	 pRtlZpPjPd6DwYWYhHbF0mEjAtWyyc/rhcXgQHyKcWbEAHxdO5ABY8ogFiG6qDf+cRkGK
	 +lnxpSEfw92gRjIqXdbzSaQqvp44J6Bx2JIzaCOFf7p2gmqHybcqGLURp6OVEnj2Do0N6
	 0oXa9yIzpaKYYFnmLkBFpyqahznOfApYOv7twu+3eCsNM901yDLTwpYpjRcCvysUy7Wpz
	 fw3jNa2n57C2hvLYWF6x0il4qlCPigohQ0sBa0y6iAuBM4b/sZWMaSE9CjR78hjhIDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/92oLeALSOv3KBqIWacquK9KWBgGhzCaBXzjUDfIDZc=;
	b=C1ZEW8mhUkMVm+cjtaHL58FkXajV7pAVNKOwZbMgnyxL4JAZIpC3hb+ZbQqpLAIoVyQC
	 SQoYmWmEHlRlF38R3Oyixt1ueSHQ+2fm428dMROE19pM6D5MyQFqnmuxP23liczWAAFzB
	 mQ3hq7SerYjUgviS4Dia8VG8ajSsfiEpV/Hhr7nqrw5xC+Lq14HWaYRxcbIo9wTv1Usnq
	 rUwRAz1drNBWWrumEAJGVCQ25NgNbl/H/PADsiwt+sZ7rsGK+UmwBSR9OUFSY7Pvwvop6
	 4SuW61+136t7POJbr2bVnVZV2lrvHBYk3JpYgTVGytQaeINMJxdfSl+HHtHZfhaR5UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dr+VRGcE;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C721606A320
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 16:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C721606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dr+VRGcE
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b589050416so2911554c88.0
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439361; x=1798044161; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/92oLeALSOv3KBqIWacquK9KWBgGhzCaBXzjUDfIDZc=;
        b=Dr+VRGcEuwbZJV1/yigD+zoouNmm+nhzT3S1m81tmOwv2RZxas1v9lw2mMtxNhmkdY
         tXS/K3vYAWCU1GCrfNJ/ac2fxEidOGwr8VAX+yX2DwjvBcLqnW0A5JmP/KzoIkI1ISdO
         pbHbmSx00I/LSjXdDXbsTQJGgikjKOYjVQJOVdE2OLW7nFK4Je3nnfycubPH8xVB1Wzx
         7ohqTKtkONO1kvzdwNe+36N7PB7g/fuen/jcu4/BqSk9BeiGfYuil3zI6clU84RqejQV
         uuf//6VWFnpu4ROzGHyQCB+cvkRhacF3BTt0JI3XuJewX79Vpe/U/7oTvpGA4oNCnPYE
         BLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439361; x=1798044161;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/92oLeALSOv3KBqIWacquK9KWBgGhzCaBXzjUDfIDZc=;
        b=BZqG+5E4AOQGn28aI8K8E5vGZtWMgUR5A6FIQDOCZKE24eUEwch5s7ft4YFZfdpzQx
         Fc+Tl8rlQIqbrcPnljqfIV/OsNjk7Kieb6ZqgTtOlTlPlnWhG0aVdHT84y3NmpLs/p1m
         HchiLxguRuFsaIWvcJHlx6wS0Qb1k3UHgPfPNWe/2B5Y/cxlWeEl09JcPWH/bD4gaVNe
         WDu4nGBoQv/IDkOPHGMdCnp7r58YXNhlhIs7VvAtXZ5sZeKo5Nkg2sA1+pDj7+tvlnQN
         Y+oarevKq1NNvtFN5RFZAgd7ngEiwYBzm5zlIchMQHCl7aGf+7tk0gJ2RQzecb+i2W7M
         HCqw==
X-Forwarded-Encrypted: i=1; AL+hErGnc5VOpoStEsaKU2E9ypRmVfXngIKD8SJP3rLIHl9BJ1B7CvW/kcuFHjk4xHRuEGX04eIzhsm9/DZwzpM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8eSzO12ArYkZgDj4IgHC4uMUWdZMoK1w66sMd1hxlUqTMjW+r
	RTLUizMgXEp2I/zOmnSjTGrRiw5/FZQdpq4oRZ//5YlghQz7FYihTREz
X-Gm-Gg: AZFdTZcF0Tut0y5nOGpUidoTWUqW+VWDyRS8WkeX5BvyBO/mLf6HIGgTlsgavzTzNz6
	NK07YdxFdJXx5HftvIi/gYVrgwBWhmnAaoqyFr8zV9QeawKmn/BBFrF1nVOi3CIC//LdEKsrjsC
	cUz52qJU64W7yP7nh8HCUmIsQ/l7bx2N9A4cJEOqbbuHkbpIui0hpID81kraRurXWBHUymwfatQ
	iVKNairgjsQs6pZIrTRfzopmdKnSyLjXFaezWTcgR8bwEhSFt4hfSWHzIUx4l4HjgafksvQNRXC
	Gq4JIUj0r/5ex5it9HrfJNOLu6wE+mI4v7UK1oMXQtinr3aIZlXO643NHE4hKPMzOO4dfBLjuSN
	x7yfdP+0WNGlCojCcTS2mjixtm6pPOc4A7Mj38CWrH/gmc/p4yGaFQP42/4arcWH9EtZXgNMsNd
	jzJ8qKW729OrJoeFAv90z9/V6lc1eZO1LhPcH0aVf6000w9d/R9K4gh6J5CuAyfiUKoQMUISEr+
	OA+HjvUQq/EdLC3KYtI61Pm86FnIFYXXjXNmBhryrKBAfyLEn02QMMBCywQMMpcvWtZ4yBArnTd
	1KQxvAsyXk4aXquWinwuEeNYndY81oTv4LWzorIH9ZzAM2d8czU7L5MPrH0sdtv4eHorz68RjSW
	H/lLPoQoyeuSt7w1I
X-Received: by 2002:a05:7023:e58:10b0:1b5:aa3f:5ed6 with SMTP id a92af1059eb24-1b8ed252bf0mr2585062c88.18.1797439360342;
        Wed, 16 Dec 2026 08:42:40 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4190:c5e8:3057:f27a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm11559356c88.6.2026.12.16.08.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:42:39 -0800 (PST)
Date: Wed, 16 Dec 2026 08:42:37 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Zixun LI <admin@hifiphile.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
Message-ID: <ayK-cabdeW4cXc6n@google.com>
References: <2026121639-surrender-nimbly-dc51@gregkh>
 <20261216161551.1120431-1-admin@hifiphile.com>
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
In-Reply-To: <20261216161551.1120431-1-admin@hifiphile.com>

Hi Zixun,

On Wed, Dec 16, 2026 at 05:15:50PM +0100, Zixun LI wrote:
> On Wed, Dec 16, 2026 at 08:45:16AM +0100, Greg Kroah-Hartman wrote:
> > Is this a new bug, or has this always been this way?
> 
> It has been this way since v4.2, with commit 5235552273e6
> ("tty/vt/keyboard: define LED triggers for VT LED states"). Before it,
> kbd_start() injected the VT state into the keyboard being started only.
> That commit routed it through the kbd-* LED triggers, which set the LEDs
> of every keyboard. It has been reported to distributions, for example
> Ubuntu LP #1845214 (2019), but I found no upstream report.

That is not correct. In console mode there is no per-keyboard led state,
they are all synchronized to the VT state (on switch or when explicitly
set). This was working (modulo bugs) way before the transition to using
LED subsystem and LED triggers.

> 
> > How does this work properly under x.org?  Odds are someone would have
> > seen this by now here, right?  What is different to cause this?
> 
> It doesn't work under X.org either; the test below covers both this and
> the latest kernel. The X server, like the Wayland compositors, writes a
> keyboard's LEDs only when its own lock state changes, so nothing puts
> them back. The Ubuntu reporter above saw it under both Xorg and a
> Wayland greeter.
> 
> It goes mostly unnoticed because it needs two things at once: a lock
> state in the session that differs from the VT's (NumLock is off on the
> VT by default, and most sessions leave it off), and a keyboard being
> connected or ungrabbed while it is on. Then the LED is just wrong until
> the next toggle, which looks like flaky hardware. On our production PCs
> it happens all the time: NumLock is on in the session, a remote desktop
> tool creates a uinput keyboard per connection, and the barcode scanner
> application grabs and releases the scanner.

Since Wayland or X want to manage the state of LEDs themselves they need
to manage the whole state and fully restore it when taking the control
back.

The behavior is not a bug, it is a design decision for the VT console.

Thanks.

-- 
Dmitry
