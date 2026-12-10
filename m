Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893237;
	b=go5uZLBzq4bp5glxGNwsxLn0xjeFd9Nt6AcjtWDdmLdH4hgEKBgbR/c/2evb/rgKtpfp
	 AezCDwfAqjI+aiIfNRlvuK/+rdsT1Eo+fj/VHUIbOk60Gc63gj5WefcC5HkqqS3tVCPVW
	 QFOnM+/LVwIj0dUcvl1HluDi15X9V1JNq4dfZYf85RlMFlwzndcdqRo/zTAhJTYc8SBPs
	 M/rV/7uB8czC3IjDj3xAX4s5KQ5/+xg/yKfUExHleN0jrgwDK13y6cfpagwksiGtrZtVw
	 T01bPHlynx8fBuq3W+Mct9+avHqbNXSf/n0OZ+osw9FTcwsrRA7ZkdAJOczkuyBjvnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893237;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rObVnvve+xRbqQ2/AXZTtq5vKcQZtVo+R2Zy5HAK6SY=;
	b=yQWj08uAUYlMDKxyUNV0DCkGW+gmCoiLIrZDDLcsGnCdDrBUMxAuGhVTfPleNBKdteW0
	 Xcz93EOOSBeNswmb3Wxhc32wedQnOvC47mPbrWOKkWw97tlDf5x4zxsDPEZFUytZCwRSt
	 0/8ZH7p1rHixEZ390uyR+c82If1tJyCdXmgZDf7s5hgPXh5UT8O457Xy2LI6i040WehqG
	 u5YoDHoQW0t/61+joogLxgIPe0Ya2v6W+il6/INDFhWfWTaBkR2zBNPHBDmAqz37k8MdX
	 RGYwv/IkI5oCc20WCceqtwmc5/HgcsuGoy27ZT8EDq0lz21grwinHbP34oyScsAcLFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CUbmNj8N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72ED4606A323;
	Thu, 10 Dec 2026 09:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CUbmNj8N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 734FC1F0092B;
	Thu, 10 Dec 2026 09:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796893237;
	bh=rObVnvve+xRbqQ2/AXZTtq5vKcQZtVo+R2Zy5HAK6SY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CUbmNj8NjWiLr7hwRRwLJaANRfluFopyXvqlkZDQ9xZPNA+uo/Lia25n81IIw1eFa
	 NUvC9ZPOBz68zbAlrQi+ZGrIznE79vxE9jfJyhX88h6xEg5BH7sKrEbzsUQv5SS1TQ
	 r7ExeFsfAb/Y972eweztVDd4FvhhDhRz8/S+ATEo=
Date: Thu, 10 Dec 2026 10:00:34 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Petr Mladek <pmladek@suse.com>
Cc: Eliav Farber <farbere@amazon.com>, Jiri Slaby <jirislaby@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	printk@lists.linux.dev, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] serial: core: Don't spin for nbcon ownership with the
 port lock held
Message-ID: <2026121011-darkish-squeezing-b233@gregkh>
References: <20261202092712.18975-1-farbere@amazon.com>
 <axmPO4BD95aaZC1v@pathway>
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
In-Reply-To: <axmPO4BD95aaZC1v@pathway>

On Wed, Dec 09, 2026 at 06:26:19PM +0100, Petr Mladek wrote:
> On Wed 2026-12-02 09:27:12, Eliav Farber wrote:
> > uart_port_lock() and its variants take the port lock and then spin until
> > they own the nbcon console context, which synchronizes port->lock users
> > against the write_atomic() callback. During a panic on another CPU the
> > only acquire still allowed is a reacquire by the context that lost
> > ownership, see commit 571c1ea91a73 ("printk: nbcon: Allow reacquire
> > during panic"). The wrapper's acquire is not one, so it is always
> > refused and the spin never ends.
> > 
> > A panic on another CPU only has to land between taking the port lock and
> > acquiring ownership. The CPU is then left holding the port lock, and in
> > the _irq and _irqsave cases with interrupts disabled, so it stops
> > answering the stop IPI from panic(). Triggering a panic from a shell on
> > the serial console reproduces this: a CPU enters the wrapper while the
> > tty is transmitting and never leaves it. On an 8250 console the panic
> > output slows to tens of milliseconds per character and never reaches the
> > reboot.
> > 
> > Fix this by retrying with the port lock released and interrupts
> > restored. __uart_port_using_nbcon() is re-tested on each attempt because
> > the console can be unregistered while the lock is dropped. A caller that
> > already has interrupts disabled still spins, but no longer holds the
> > port lock.
> > 
> > This message and change were written with the help of an AI coding
> > assistant. I reviewed everything, corrected a few things, and tested
> > the result on arm64 hardware with an 8250 console.
> > 
> > Fixes: 4126f149c48b ("serial: core: Acquire nbcon context in port->lock wrapper")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Eliav Farber <farbere@amazon.com>
> > Reviewed-by: John Ogness <john.ogness@linutronix.de>
> 
> Makes sense:
> 
> Reviewed-by: Petr Mladek <pmladek@suse.com>
> 
> Now, the question is how to get this patch into the mainline.
> 
> I could take it via the printk tree like I did with the original
> commit 4126f149c48b ("serial: core: Acquire nbcon context in
> port->lock wrapper").
> 
> But it touches serial core code so that it would be nice to
> get at least an ack from some serial core code maintainer.
> I am going to wait few more days...

Odd, I missed it, sorry.

Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
