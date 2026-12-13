Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146222;
	b=WhbAeZvNjFh6dgWflDTjILpAaTVhel6/XyPWYw32kT7UG4CXVXksjUIrNjZlFlNNDYBw
	 QpEY/eX9CFC6x/EfYusohrpmNMHp7edXvGK1PkyeYBnS4/lXeyHAmFVw9XDClrUCxx0tc
	 gQ0e/CEx1wE7y+BzHA5PeyErxheMpF999MrEwTobSF8BNncmx4odS0P8Cl/yRfrAeRrPn
	 BV6LNPDYKE6wH6DMbCt0KxS5Z8xom+GOcGzXAX5CjTEZCYgWKzTm/JoJluAK4ef3B2Jst
	 5OYFObniZv1T99NKeJNispDCtJqxqUsoDwk+rJuXM37iyK+9IeFQlEQG2SJlZdVQnDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vCnFfMGCNKDyHPlKmUndg/+N2NEmn65EKCWgB/3uU5g=;
	b=f7/jFKunsyKOu584WeRgnfLBSnoIt9LlzxS2OkH562t7Q/2+A0ho0kEcA1z1R8P1AVFR
	 sRMqeII6pfAvg7nhHPLQqeZ9nORtdB4wojijQkh5B9HdFaDCK0B3Auvybrm42eDTAx6A6
	 EL5KyghL07xkuF/fElJGCbieAQs3pRSPuCUoow/XHr79Yg2scYg3LsPfYr45fsZ54+7Gc
	 iCadizBT94hucF39V5rX/e+Pby9simwPpOxRiJMTAkkMBnkD7968OVCF/d2dD51/OG9Xl
	 7TQjGBrOsFIdqF8h+z82LE3ZI+o0quFPeniLrwRlM9ZVJBzJ5l9vjZaRZXLfYFvt1EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JzFb/MqM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB4F606A31D;
	Sun, 13 Dec 2026 07:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzFb/MqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82FA51F01562;
	Sun, 13 Dec 2026 07:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797146221;
	bh=vCnFfMGCNKDyHPlKmUndg/+N2NEmn65EKCWgB/3uU5g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JzFb/MqMYxsePRQ98/St127o7qEoLdZwnmIQ6HCdKShupqd1ZqNGvaUFF3Bgy3OQV
	 TAyh5pAb0xJakrZsi7M2UJjJCiFt/RN7lCMLBuj5dUD4UyJ1Qv2cBLZ9cPo2AXugs1
	 oVdY7mmJCsq19R4TnUe7ZnztYeq8ItuSx8qLKI4R6eWFL7CYxYSQIQhuLVuppkpIR6
	 /nRgzJKTUMvZcKjmFi2YbyLAPnZwbIkBOxi5FUdjlyXFJEsJSR1jqZB8cVCyvAs2Tp
	 gDarimEybyLFYAuN8zKLCSTG4QM4EuN1Ru8BfYuSxCAvUjxMnamIGXV7qWRl2gh0No
	 kl5FLKnJjQMMQ==
Message-ID: <sashiko-outbox-266387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: pic32: Allow RX and TX IRQ handlers to be
 threaded
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>, linux-serial@vger.kernel.org
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261213070643.144455-1-shanshanzhang711@gmail.com>
References: <20261213070643.144455-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 07:17:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] serial: pic32: missing IRQCHIP_EOI_THREADED causes spurious
  RX/TX re-triggers
- [High] serial: pic32: AB-BA deadlock in pic32_uart_stop_rx() with
  threaded irq_rx
- [Medium] serial: pic32: clk_disable_unprepare() precedes free_irq() in
  shutdown
--

commit d359423842147db9ed308def69c50f9d83f56716
Author: ShanShanZhang <shanshanzhang711@gmail.com>

serial: pic32: Allow RX and TX IRQ handlers to be threaded

This commit drops IRQF_NO_THREAD from the PIC32 UART RX and TX
request_irq() calls in pic32_uart_startup() so that both handlers can be
force-threaded under PREEMPT_RT or threadirqs.

> diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_u=
art.c
> index a645b646bf8d6..069c5046815d3 100644
> --- a/drivers/tty/serial/pic32_uart.c
> +++ b/drivers/tty/serial/pic32_uart.c
> @@ -511,7 +511,7 @@ static int pic32_uart_startup(struct uart_port *port)
>  	}
>  	irq_set_status_flags(sport->irq_rx, IRQ_NOAUTOEN);
>  	ret =3D request_irq(sport->irq_rx, pic32_uart_rx_interrupt,
> -			  IRQF_NO_THREAD, sport->irq_rx_name, port);
> +			  0, sport->irq_rx_name, port);
>  	if (ret) {
>  		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
>  			__func__, sport->irq_rx, ret,

[Severity: High]
Can allowing sport->irq_rx to be threaded cause an ABBA deadlock with
pic32_uart_stop_rx()?

tty close                         irq_rx thread
----                              ----
lock(&port->lock)
                                  threads_active =3D 1
disable_irq(sport->irq_rx)
  wait_event(!threads_active)
                                  lock(&port->lock)

 *** DEADLOCK ***

tty close: uart_tty_port_shutdown() -> pic32_uart_stop_rx() -> disable_irq()
irq_rx thread: pic32_uart_rx_interrupt() -> pic32_uart_do_rx()

uart_tty_port_shutdown() calls pic32_uart_stop_rx() while holding
uart_port_lock_irq(), and pic32_uart_stop_rx() calls disable_irq(), which
waits in __synchronize_irq() for active IRQ threads to exit.

On PREEMPT_RT this permanently wedges both the closing task and the RX
IRQ thread; on non-RT kernels with threadirqs it also sleeps in atomic
context with port->lock held and interrupts disabled.

Using disable_irq_nosync(sport->irq_rx) in pic32_uart_stop_rx(), matching
pic32_uart_irqtxen(), avoids waiting for the thread under port->lock.

> @@ -529,7 +529,7 @@ static int pic32_uart_startup(struct uart_port *port)
>  	}
>  	irq_set_status_flags(sport->irq_tx, IRQ_NOAUTOEN);
>  	ret =3D request_irq(sport->irq_tx, pic32_uart_tx_interrupt,
> -			  IRQF_NO_THREAD, sport->irq_tx_name, port);
> +			  0, sport->irq_tx_name, port);
>  	if (ret) {
>  		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
>  			__func__, sport->irq_tx, ret,

[Severity: High]
Does evic-level in drivers/irqchip/irq-pic32-evic.c support one-shot
threaded interrupts without IRQCHIP_EOI_THREADED?

PIC32 UART interrupts are configured as IRQ_TYPE_LEVEL_HIGH (persistent)
and routed through evic-level, which uses handle_fasteoi_irq with irq_eoi
writing IFSCLR but omits IRQCHIP_EOI_THREADED from chip.flags.

When irq_rx and irq_tx are force-threaded, cond_unmask_eoi_irq() runs
irq_eoi in hardirq before the threaded handler drains PIC32_UART_RX or
fills PIC32_UART_TX, leaving IFS latched.  After the thread finishes,
unmask_threaded_irq() skips irq_eoi and unmasks IEC while IFS is still set.

Every RX receive burst and TX FIFO fill therefore triggers a spurious
second hardirq and IRQ thread wakeup, doubling interrupt overhead and
calling tty_flip_buffer_push() on RX even when zero bytes were read.

Setting IRQCHIP_EOI_THREADED on evic-level is needed before
force-threading these persistent interrupts.

[Severity: Medium]
Can a queued TX or RX IRQ thread now access UART registers after
pic32_uart_shutdown() disables sport->clk?

tty close                         irq_tx thread
pic32_uart_shutdown()
  pic32_uart_dsbl_and_mask()
  clk_disable_unprepare(sport->clk)
  free_irq(sport->irq_tx, port)
    __synchronize_irq()
                                  pic32_uart_tx_interrupt()
                                    pic32_uart_do_tx()
                                      pic32_uart_readl(...)  <-- gated clk

Because pic32_uart_irqtxen() uses disable_irq_nosync() and
uart_tty_port_shutdown() does not stop TX before calling ops->shutdown(),
an already-woken TX thread can still be pending when pic32_uart_shutdown()
runs.

Calling clk_disable_unprepare(sport->clk) before free_irq() lets that
thread read and write PIC32_UART_STA and PIC32_UART_TX on a disabled UART
without a clock reference.

Moving all free_irq() calls in pic32_uart_shutdown() before
clk_disable_unprepare(sport->clk) avoids this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213070643.1444=
55-1-shanshanzhang711@gmail.com?part=3D1
