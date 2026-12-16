Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420047;
	b=aKSpyOTnXUvvz2kjrRmNMfWXKeXu9grZK4MVwJs19ClP2nbJEhix90sEHBisdPmPeAml
	 qVIHFkiTf09h2MdUg47BKGYCKfo1DjBJSeJ7Suq9rDgY9XJEJfRdyWwmuQ6JijVJiN6rH
	 1ev+twwDdorCEck64+35MGBrkR9FkBG5uXjpM4QB4ZlvV9DBMMNei/mSI2s+k/TyUFC54
	 MckEFYQGFj+6DDcPruID0CxkMAQnuNhW8Oy+ZXLWmdwebT6T68xYRoQ/vTDxEgGZKaPgj
	 ma7dHNCwssQLDClrswc87LHUZq77+7jwgYI52b8AdYNmHhwdL/eRpeBLASaCuM/Gulg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420047;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Bz0ggsytGjAM3A2gFA7KVXOWDS1gIU0sdrl86aoKkow=;
	b=jMCHJmF45o0bMui07OAImUd14GtCo/Lwu5lKRX8egRbwprDZd+hrucBuDlUdw+SQ8XG6
	 7bKza38TWM7BBg9xok8aT68S7SMHXSVD+46WZn2d09UfFbMPIGu9M6QnA8SyL8rjiH3CW
	 bPo9r+T7zBUPLvcjugsL+GPf9onChwW1huXgLxur+w71rIcrd3DEqx8rNRvgy7CyuMjKa
	 gGWnL/CgLKkSUpvJN3Q3AXuo+L/J0Jo/G82MMPMCELBbyl2ezPWuQGZEjWw3ysQLPydP/
	 Qsv0ZWfAUXseiZsY30EompRwVhYF4giSVl37Ae2s6n3ixxg9QkIuq+nzyPgeLrW9IsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cWIGWn8E;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6Y+p01ZL;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE91E606A31F;
	Wed, 16 Dec 2026 11:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE91E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cWIGWn8E;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6Y+p01ZL
Date: Wed, 16 Dec 2026 12:20:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797420043;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Bz0ggsytGjAM3A2gFA7KVXOWDS1gIU0sdrl86aoKkow=;
	b=cWIGWn8EKqW2o90UJQ/kWeo02CzlJ5t6qmPfdt2q8Wk5z2iIGL4BtXIF4GIHDQVAu9bAio
	BPU5JA17vRslSikO4BopZjsTzN0AA5binYhFwdnQmc0WKEWtwMLnJXcJK/OtgjuhTfqQFx
	98GSkkacWuF/3iozMjkPzNve5AYXRsUX+a/303InmQ6ncWD792novOMONQ3Mqnr0inRQOX
	XpIDV34SOG46PFDEUSUibGw9cuCCR8+cuOvuNzrRiEW3vUqUPR5OopW/vtBxtUnxEdGoG8
	/dIqQ8OvFglpN1xTRfuPSRpf2+bHOBAJBR4qnzGUZfBWYkRbZ9X8rVWdFtfdjw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797420043;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Bz0ggsytGjAM3A2gFA7KVXOWDS1gIU0sdrl86aoKkow=;
	b=6Y+p01ZLxhNQN6olsNfw2gaJQgwmI6LOi318StQfBvfEOYkMiNLA8TpXELRyvMRPKe1k+T
	T6BknHwt29D4dSBg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v3 2/3] serial: pic32: Free IRQs before disabling clock
Message-ID: <20261216112041.J4hRRIbo@linutronix.de>
References: <20261216094352.137749-1-shanshanzhang711@gmail.com>
 <20261216094352.137749-3-shanshanzhang711@gmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261216094352.137749-3-shanshanzhang711@gmail.com>

On 2026-12-16 17:43:51 [+0800], ShanShanZhang wrote:
> pic32_uart_shutdown() masks and disables the UART, then disables the
> peripheral clock, and only afterwards calls free_irq().  free_irq()
> synchronizes outstanding IRQ handlers, but by that time the port clock is
> already disabled.  An already-running or newly queued RX/TX handler can
> therefore access PIC32_UART_STA or PIC32_UART_TX without an enabled
> peripheral clock.
>=20
> Move all free_irq() calls before clk_disable_unprepare().  This ensures
> that any outstanding handler has completed before the clock is turned
> off.  Keep the existing fault/TX/RX freeing order.
>=20
> Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
> Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

This sort of makes sense. Why is there local_irq_save() before
clk_prepare_enable()? There should a might_sleep() splat.
Looking through the history, there was a missing local_irq_restore()
which makes me wonder what else is hiding if someone would actually use
this driver=E2=80=A6

Sebastian
