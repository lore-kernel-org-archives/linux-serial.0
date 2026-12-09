Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837185;
	b=Xhab/o/NJIC+ovYQsO0za5CB56dpiLa8TbNbjFzfql2uhhNq4sys3MlVFB83Cx7YVbow
	 cFcHCnPgO+W0VNuo+EoloQWv2kgueEgaClhti2XY8i6Wx2txwv+iEspWy9jNYh1ENJ+wC
	 xoenXiRfrnIKsSLWvskSo9I5/Z4If97qKcLYpBc4RpfulRuORjtHMvyyP16Bteqfrm3gM
	 XO0U7S9qdVlwLcqMI8q6c5u2FdeaacgFb2ksEntNAQ8zByNu6bBLqtN6u+BHtyIeQ0SDE
	 pjtRHDmowFmw+xd8B/4/Xa8HQpII8k0cNZ/2s5zwCKbMeu7irv2fT37Hf6cOo4LfjhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LUJHhm6b+RFGMu8jkELmp7NUgxrFhjfoB4rzIuQIzT8=;
	b=MQa5lGpjgqrCblO1Q5zd6KzVn7nG1mTQ5+Ky+aRJ9NaELcd4JelXR/jjU5riIkzpav+l
	 ht0Gc1WziUTHMFqE6dj9s7ntmxa09OWosbdvvFK+h8dX+nYHRKhRViclNd41XD4wgcEUS
	 3Z+sQtlXniWa02XWuMqVUrEEq5TXsiDIxfZNmO99cIN1gT6dxqfy1oJ8beXX5UD+vGOyB
	 1FzjBQnWDbubdTlLggXucTNOz06X/sVcuXtDl258RMThks4zF/qKsg+IjNay8JAthTfMu
	 MhrFC2++1BKVqPqtNHCh2u1n/8j4zJ7P/pOqL7pZFMOQDAqAnYFUcuY1Rnx9PxkNOAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OJPbfO9j;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B78606A32F
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 17:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B78606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OJPbfO9j
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso8725825e9.3
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 09:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796837182; x=1797441982; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LUJHhm6b+RFGMu8jkELmp7NUgxrFhjfoB4rzIuQIzT8=;
        b=OJPbfO9jkNi7mJtS5/qJX6VeZ4LI9zRo2cgij7lLxBEH7CLuRJue6cM9DypXQf8RxK
         pLcqittyzsf6mmN3qgNSL9bS5FdEeLHXswQzmFfRoP5TFgjWJY2/xYesuZQECP4Bd8ed
         QFsQ01OkGDv6p0HVPWhaFwuoMzuteDCuX/MHSWItZ9pJF9e7B26Ofr3DwlESCquQJLQt
         o5uVLi6mfwnrwP/lLhGbjphgEOv8jRQkmnPLeTYQ2xTNHw/OC4r72DNaYjgnP5kqOFuO
         CBFptcPPGUEmjlz5fbaoweyztrEIp72qMCWX1/b7Lu/1GicgV03iqJroQc0A2ipBUTSU
         /1sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837182; x=1797441982;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LUJHhm6b+RFGMu8jkELmp7NUgxrFhjfoB4rzIuQIzT8=;
        b=EjV5FK8sZu902Sk2ILB6SJluLy+RLFEu7xA3lfi+czIZGNn6wKA3Zo6hbSeM/LyXKb
         NPnXHe9Eer6v37n68hXWfekxvGQADdRh3TJ8db9Ovnw6zu7hzFCJNpuwTykLT7FwQrW2
         brF76KjfPJa75tFXFKqpAF9MrdjqImg1H8mcH1S+aPsqh+wCa8XmVrO7TdLCo9fae+UH
         6qFXKXR1EoFxLqev6GvrqYpIVNm7syNHgX9W7AtYWdakei5jnQlpb2e7XNltRgc4C+Hp
         Ng0t8RTwVmY1eCZHAUODDxjyq7WJvU1msUFo2Sgt5y2FGE7E9+poNkfv16ZuNTtBNgdZ
         GWFg==
X-Forwarded-Encrypted: i=1; AL+hErFzjD3sDzyDxH7KpfGQf1R9V9pCctfxnCQR7FFNd5MVwNnZ/5OvfVo6v51/LThxxce437NUgC5A3vOes3s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xILXAaXc/WmqMEY+rHR8m+s2QIov7wA1Bf9pjz5ed5zsNvw1u
	lK/NL5uFu1ZXjFr4LLOsWX8zg67Obo+5wONGrLFF3Xl3e+QjSJM7v/IUgntZ3kLxlu8=
X-Gm-Gg: AZFdTZcmCBnlVN0WAdH4kkgzSANmBL6rZ6WQRBjKn88Q2uMCgjSKoHaFPth7KlDNwav
	CkUY8s0yTUEGQ6EHC8yJ5FHmPu57yFnPCVMaSqCejJU7H5kx8a85W0afIzPdOIJNDmqdqO3TIWW
	jp6sF0TkMmByn27eYcLHFM5NNbJI0tDxv30af7Ca6bck0gEiMO/Ws1hYBz115EbF/Id5784TdS4
	ogsqE+5uAofjLXl4kJBUNyj3ziwBoFSTaHWrKHEe/jacWlXFUd+tKF5dI6/S4BBfms9hb0cAKpS
	nh5odspzmXjOmlhQs2+uGyYkHh7boXQ6kYyaCTZGEYaYS0/4sY0kg6fhQRqwQlQNL8b2wgAKQQV
	/mwJuQi52zMG7nzAZuW4s7pcFLLWxXRdbTlbpyBk7l1Byo3F/Z2Xg56cKFbDXzX7nebYwuWYpY1
	1Xv3fWybxs9XxQ26nBps1gTwCeFsh2Gk8c3PT1vvUVRvrHdXG5AGtnrf3fKCJnLwD5oYD8y6UqZ
	4b16MN6uNsbKf8uDVdYBzrqgPARe/yUwn4qsWVx9At8cLfozzUquXbN82D21V187xbXb4Ez+CUV
	pRg4GwdGe/q3DXUymUM=
X-Received: by 2002:a05:600c:8b6c:b0:4bb:6de4:2f7c with SMTP id 5b1f17b1804b1-4bc0ed5295bmr63830265e9.20.1796837182651;
        Wed, 09 Dec 2026 09:26:22 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19fe9e3esm2590545e9.11.2026.12.09.09.26.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:26:22 -0800 (PST)
Date: Wed, 9 Dec 2026 18:26:19 +0100
From: Petr Mladek <pmladek@suse.com>
To: Eliav Farber <farbere@amazon.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	printk@lists.linux.dev, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] serial: core: Don't spin for nbcon ownership with the
 port lock held
Message-ID: <axmPO4BD95aaZC1v@pathway>
References: <20261202092712.18975-1-farbere@amazon.com>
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
In-Reply-To: <20261202092712.18975-1-farbere@amazon.com>

On Wed 2026-12-02 09:27:12, Eliav Farber wrote:
> uart_port_lock() and its variants take the port lock and then spin until
> they own the nbcon console context, which synchronizes port->lock users
> against the write_atomic() callback. During a panic on another CPU the
> only acquire still allowed is a reacquire by the context that lost
> ownership, see commit 571c1ea91a73 ("printk: nbcon: Allow reacquire
> during panic"). The wrapper's acquire is not one, so it is always
> refused and the spin never ends.
> 
> A panic on another CPU only has to land between taking the port lock and
> acquiring ownership. The CPU is then left holding the port lock, and in
> the _irq and _irqsave cases with interrupts disabled, so it stops
> answering the stop IPI from panic(). Triggering a panic from a shell on
> the serial console reproduces this: a CPU enters the wrapper while the
> tty is transmitting and never leaves it. On an 8250 console the panic
> output slows to tens of milliseconds per character and never reaches the
> reboot.
> 
> Fix this by retrying with the port lock released and interrupts
> restored. __uart_port_using_nbcon() is re-tested on each attempt because
> the console can be unregistered while the lock is dropped. A caller that
> already has interrupts disabled still spins, but no longer holds the
> port lock.
> 
> This message and change were written with the help of an AI coding
> assistant. I reviewed everything, corrected a few things, and tested
> the result on arm64 hardware with an 8250 console.
> 
> Fixes: 4126f149c48b ("serial: core: Acquire nbcon context in port->lock wrapper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eliav Farber <farbere@amazon.com>
> Reviewed-by: John Ogness <john.ogness@linutronix.de>

Makes sense:

Reviewed-by: Petr Mladek <pmladek@suse.com>

Now, the question is how to get this patch into the mainline.

I could take it via the printk tree like I did with the original
commit 4126f149c48b ("serial: core: Acquire nbcon context in
port->lock wrapper").

But it touches serial core code so that it would be nice to
get at least an ack from some serial core code maintainer.
I am going to wait few more days...

Best Regards,
Petr
