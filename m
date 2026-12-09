Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785529;
	b=KiKWjLV4C3qZyoiVpXLSCG6DVXe5DqKn3tq0OQsEZT+AL6KCoc0rMgY6oM1N2LhxYZsP
	 +1b21NBuRHCy9fsOi+DNiwsPTPGv9xDDY6Opr9w/IeBKFa3kXE690Ns/vofvkVWoNjraX
	 Zc/72sv8C34wmypMeDP3sJPDXl3eJXtzUmYIJL1Kthih2r7sXjLElRtzWWlC4YSsECpZG
	 Y8/i40f2xhB4fNP/sPikagnhVmXVclpyCRv9iJnMv0AC+s5MfMXXmVcOsHkQnGiHFwDWN
	 pTl+pGPQ1Sp5nAoP5aZTWjiqKwPvxHSAIhaHAQ1Z5YXNADVAAJuVun26LVGXcm7JZ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785529;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9+6WinSeWh//iExr8f4BzrPOcdNfQq3+OL9VVNKQd/Y=;
	b=fN9qkwaJO0K1Lu8iTjMznv1Tsuv3wuLbJlkJGcOMjawNu5gGxkVEXhyM8a3C3PKo2zEA
	 G12Pv7+JBEGucxxaTkiREhkQJBbS5FlFmF1+Rx2eI2LoRXZLgOH83yw7tLL6EhIHoJfVO
	 2zWJbCpYoNJmvaAYa7vicjJjndb0gpe18CMpvpiIQWic97iWz5A/fhSCpPbFWqSurv8o2
	 7gB3qoZNRXdpBjfzRvKpHvKpf8hFqOxJoGP85oQFVZKZynb6Vng/5tKMde95e31ZwNCJY
	 F14lbTECKDkqxgFpLhJP1TTjGR9zYuR6SmXVJnbBwnd06z+RxrZO9WU22gq488ZePUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gt31JCHg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE7F606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 03:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gt31JCHg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 677051F0092B;
	Wed,  9 Dec 2026 03:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796785528;
	bh=9+6WinSeWh//iExr8f4BzrPOcdNfQq3+OL9VVNKQd/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gt31JCHglrz2BTtJ85VHulq2FxLiOlOk+1DejzW2Ac7aWomIUGcnosYqtwboeSnKA
	 /eOJnClp0Dq1dJLRnxpFrofAmdV8Wgx1E2sD+Hr5eW5xjrZdh37HgZ5CQIEDtwRIso
	 utlAI9u+rK3LfDmydYChqk3K/YQgfRBL/FZe60kc0XNc3E2zD08vBpPtMna13i1qzg
	 B2GN7h5OMohyz28yh0GAf8O06I48jYRsgmjlSheIKkGaaSTBuklcio2+1GLtWhuxTk
	 ixMjWkJU19nR5gxndYRTdsVCwxDMBghY2Sk/o424vSRUwimumE7y6svdAlSoEUj4qr
	 /6Vgh2FO4aViA==
Message-ID: <sashiko-outbox-257956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: 8250: always disable IRQ during UART_BUG_TXEN
 startup test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anubhav Gupta" <anubhav.gupta@rubrik.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261209-fix-uart-bug-txen-race-v1-1-4a900343d70a@rubrik.com>
References: <20261209-fix-uart-bug-txen-race-v1-1-4a900343d70a@rubrik.com>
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
Date: Wed, 09 Dec 2026 03:05:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: 8250: Fixes tag cites 039d4926379b instead of
  55d3b282b906
--

commit 6ee141731ef670d1c35aac0eefbcbb94254d29b3
Author: Anubhav Gupta <anubhav.gupta@rubrik.com>

> serial: 8250: always disable IRQ during UART_BUG_TXEN startup test
>
> Commit 039d4926379b ("serial: 8250: Toggle IER bits on only after irq
> has been set up") ensured port->irq is registered and enabled before
> serial8250_do_startup() runs its hardware self-tests. Commit
> 24b98e8664e1 ("serial: 8250: always disable IRQ during THRE test")
> subsequently added unconditional disable_irq(port->irq) / enable_irq()
> around serial8250_THRE_test() because the live interrupt handler races
> with the test's UART_IIR reads on SMP systems.
>
> However, the second startup self-test immediately below it --
> serial8250_iir_txen_test(), called from serial8250_initialize() --
> toggles UART_IER_THRI and reads UART_IIR in the exact same way without
> disabling port->irq:
>
>         serial_port_out(port, UART_IER, UART_IER_THRI);
>         lsr_temt =3D serial_port_in(port, UART_LSR) & UART_LSR_TEMT;
>         iir_noint =3D serial_port_in(port, UART_IIR) & UART_IIR_NO_INT;
>         serial_port_out(port, UART_IER, 0);
>
> guard(uart_port_lock_irqsave)(port) only disables interrupts on the CPU
> calling open(), while serial8250_default_handle_irq() on the IRQ-owning
> CPU reads UART_IIR before acquiring port->lock:
>
>         iir =3D serial_port_in(port, UART_IIR);
>         return serial8250_handle_irq(port, iir);
>
> When open() runs on a CPU other than the IRQ owner, enabling
> UART_IER_THRI legitimately asserts THRE and fires port->irq. If the
> IRQ-owning CPU executes its lockless serial_port_in(port, UART_IIR)
> before the startup CPU reads UART_IIR, that read clears the pending
> THRE interrupt in hardware (0xc2 -> 0xc1). The startup CPU then reads
> UART_IIR_NO_INT (0xc1) with UART_LSR_TEMT (0x60) and falsely sets
> up->bugs |=3D UART_BUG_TXEN for the remainder of the boot.
>
> While spurious UART_BUG_THRE merely arms a backup timer, spurious
> UART_BUG_TXEN is fatal on Supermicro X11DPT-B servers with an Aspeed
> AST2500 eSPI virtual UART (ttyS1, 0x2f8, IRQ 3): writing THR before
> UART_IIR is read (~1.04% of write-first bursts: 1,872 stalls across
> 300,000 Workaround-Mode bursts, 100% with internal IIR=3D0xc2 pending, vs.
> 0 / 150,000 stalls in normal read-first mode) leaves the edge-triggered
> eSPI Virtual Wire stuck HIGH, permanently silencing IRQ 3 and blocking
> PID 1 once the 4 KB console xmit buffer fills.
>
> Empirical hardware verification on Supermicro X11DPT-B / AST2500:
>   - Startup probe (different CPU, IRQ 3 enabled): 146 / 10,000 (1.46%)
>   - Startup probe (same CPU as IRQ 3):              0 / 10,000 (0.000%)
>   - Startup probe (with IRQ 3 disabled):            0 / 30,000 (0.000%)
>   - Full OS reboots (unpatched, bugs=3D0x0):          0 /  6,026 hangs
>   - Full OS reboots (bugs=3D0x2, natural + forced):  79 /    136 hangs
>   - Full OS reboots (patched, warm + cold soak):    0 / 10,118 hangs
>     and 0 / 10,118 false UART_BUG_TXEN flags (7,107 warm + 3,011 cold).
>
> Disable port->irq around the scoped_guard(uart_port_lock_irqsave, port)
> block in serial8250_initialize(), matching serial8250_THRE_test() in
> sleepable open() context.
>
> Fixes: 039d4926379b ("serial: 8250: Toggle IER bits on only after irq has=
 been set up")
> Cc: stable@vger.kernel.org
> Signed-off-by: Anubhav Gupta <anubhav.gupta@rubrik.com>

[Severity: Low]
Should the Fixes: tag cite 55d3b282b906 ("[PATCH] Serial: Mobility's 16550A
ports need a helping hand") instead of 039d4926379b ("serial: 8250: Toggle
IER bits on only after irq has been set up")?

Before the latter commit, up->ops->setup_irq() already ran before the
UART_BUG_TXEN test in serial8250_do_startup(); it only moved setup_irq()
ahead of the THRE test.  The race with the interrupt handler reading
UART_IIR before acquiring port->lock has existed since the test was added.

Because this patch carries Cc: stable@vger.kernel.org, citing the later
commit can cause stable backport tooling to skip affected pre-6.1 stable
kernels.  The opening paragraph of the commit message could also be adjusted
accordingly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-fix-uart-b=
ug-txen-race-v1-1-4a900343d70a@rubrik.com?part=3D1
