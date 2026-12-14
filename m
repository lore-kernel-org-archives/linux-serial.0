Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267592;
	b=hZihILyLczoqq6u1SzIzG6P+oDqXHI1ZMXz/d2otXEpJDKP28qS4HASgqhBWnnSzG03v
	 1xXSpEpzT9AdwvRWp3I3yRkAW3q90Ozoc3mJmLfLmvIfrSb+DVOXUwXSGfDL6xB9JZ7Pe
	 7la5zBS4EJK1vMg/FPLjl1BWhrI6RSiIIpYRuDbXaCYxEMpTB4ZhKjYFDpmEmg1P1bym5
	 H6snDQQ4VTgecOTjxQiYhQeTVEvmvD3jXwk3FFtkgYJfeFD4VjC6+OIR+VLYshrVoTF6Y
	 8YUqBHzXYAn7PUSoIgr45cSLM6b6n0aSZHGp91i9gkPArlY34IhW7pT9W9R35WPIo5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267592;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fI9v295sZ5wHD5jE1lnNDQ4TVAfYsi1w0uIP3jUFddA=;
	b=mNfajuJhtt0yrQeAP4BisPm8Lbyk5JVf+QiqkWyqztE1v2doyJupUwqVot0v27h07dF3
	 DWfRk+0Z69X1WHkJesimPLtQHo9kjMJtXOJL+PXrsifvD6kykDMOzQB5pco/Eepzjl2Ad
	 jiYYqyCofDzx35JXVMigvZpOZDzvnHnG47yDqpjWoyDbsBfsFcPsMdYBb8hpejxjkMlJQ
	 3QXd1LrJOqUlUPe/Zp8WgJFHgX4YqicJDRmcpPiupgFXkutJMhu171THYr9RUqu8MhBX0
	 DgsaAHbf/ouocdBpeGKQX4UbJoAqzdA19dopYGPLGyOw1Dzbd9gS1KgI6FIJgNV1xlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OqeQbECZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88293606A31D;
	Mon, 14 Dec 2026 16:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OqeQbECZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A33641F00936;
	Mon, 14 Dec 2026 16:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797267592;
	bh=fI9v295sZ5wHD5jE1lnNDQ4TVAfYsi1w0uIP3jUFddA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OqeQbECZLvlCCgZr4uwTGqNsBaHken1Y9j/Rql+Xehco5EQML29WMyJ76kxPZ50hx
	 CRjrhPLJPM/ZG2nlOeAw6LQmvxf/EAxjXBy4DZImepVLxckgGw5F9beGH5oREp2drV
	 n2Sh7E+MFpwsiNpsbIeqerR+S4V25YdqUpUTR+W4=
Date: Mon, 14 Dec 2026 17:50:40 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: anubhav.gupta@rubrik.com
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	Peng Zhang <zhangpeng.00@bytedance.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2] serial: 8250: always disable IRQ during UART_BUG_TXEN
 startup test
Message-ID: <2026121419-emphasis-abreast-807b@gregkh>
References: <20261211-fix-uart-bug-txen-race-v2-1-eec0cfa10ef6@rubrik.com>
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
In-Reply-To: <20261211-fix-uart-bug-txen-race-v2-1-eec0cfa10ef6@rubrik.com>

On Fri, Dec 11, 2026 at 04:50:30AM +0000, Anubhav Gupta via B4 Relay wrote:
> From: Anubhav Gupta <anubhav.gupta@rubrik.com>
> 
> Commit 55d3b282b906 ("[PATCH] Serial: Mobility's 16550A ports need a
> helping hand") added the UART_BUG_TXEN startup self-test at a point
> where port->irq is already registered and enabled. Commit 24b98e8664e1
> ("serial: 8250: always disable IRQ during THRE test") later added
> unconditional disable_irq(port->irq) / enable_irq() around
> serial8250_THRE_test() because the live interrupt handler races with
> the test's UART_IIR reads on SMP systems.
> 
> However, the second startup self-test immediately below it --
> serial8250_iir_txen_test(), called from serial8250_initialize() --
> toggles UART_IER_THRI and reads UART_IIR in the exact same way without
> disabling port->irq:
> 
> 	serial_port_out(port, UART_IER, UART_IER_THRI);
> 	lsr_temt = serial_port_in(port, UART_LSR) & UART_LSR_TEMT;
> 	iir_noint = serial_port_in(port, UART_IIR) & UART_IIR_NO_INT;
> 	serial_port_out(port, UART_IER, 0);
> 
> guard(uart_port_lock_irqsave)(port) only disables interrupts on the CPU
> calling open(), while serial8250_default_handle_irq() on the IRQ-owning
> CPU reads UART_IIR before acquiring port->lock:
> 
> 	iir = serial_port_in(port, UART_IIR);
> 	ret = serial8250_handle_irq(port, iir);
> 
> When open() runs on a CPU other than the IRQ owner, enabling
> UART_IER_THRI legitimately asserts THRE and fires port->irq. If the
> IRQ-owning CPU executes its lockless serial_port_in(port, UART_IIR)
> before the startup CPU reads UART_IIR, that read clears the pending
> THRE interrupt in hardware (0xc2 -> 0xc1). The startup CPU then reads
> UART_IIR_NO_INT (0xc1) with UART_LSR_TEMT (0x60) and falsely sets
> up->bugs |= UART_BUG_TXEN while the port remains open (for /dev/console,
> the remainder of the boot).
> 
> While spurious UART_BUG_THRE merely arms a backup timer, spurious
> UART_BUG_TXEN is fatal on Supermicro X11DPT-B servers with an Aspeed
> AST2500 eSPI virtual UART (ttyS1, 0x2f8, IRQ 3): writing THR before
> UART_IIR is read (1,039 / 100,000 [1.04%] guaranteed write-first bursts;
> 1,872 / 300,000 across all UART_BUG_TXEN test arms, 100% with internal
> IIR=0xc2 pending, vs. 0 / 150,000 in normal read-first mode) leaves the
> edge-triggered eSPI Virtual Wire stuck HIGH, permanently silencing IRQ 3
> and blocking PID 1 once the 4 KB console xmit buffer fills.
> 
> Empirical hardware verification on Supermicro X11DPT-B / AST2500:
>   - Startup probe (different CPU, IRQ 3 enabled): 146 / 10,000 (1.46%)
>   - Startup probe (same CPU as IRQ 3):              0 / 10,000 (0.000%)
>   - Startup probe (with IRQ 3 disabled):            0 / 30,000 (0.000%)
>   - Full OS reboots (unpatched, normal mode):       0 /  6,026 hangs
>   - Full OS reboots (UART_BUG_TXEN, nat + forced): 79 /    136 hangs
>   - Full OS reboots (patched, warm + cold soak):    0 / 10,118 hangs
>     and 0 / 10,118 false UART_BUG_TXEN flags (7,107 warm + 3,011 cold).
> 
> Guard the scoped_guard(uart_port_lock_irqsave, port) block in
> serial8250_initialize() with disable_irq(port->irq) / enable_irq() when
> port->irq is non-zero (since serial8250_initialize() also runs for
> polled ports with port->irq == 0), matching serial8250_THRE_test() in
> sleepable open() context.

This wall of text is unreadable.

Please delete it all and write it from scratch in your own words.

thanks,

greg k-h
