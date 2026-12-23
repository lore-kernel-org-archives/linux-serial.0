Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998201;
	b=qyc6P/x96PWKgxHxCs19N4FFGH4EhLx8SWbZBQDoz0s/gDWmDZJlMwTG1rYrukug1e3g
	 EKwL0xUKlGPlNBCfK2WgFfAV0Hu3hL4OG+CyiZcfi+6FXwIvCJwX2h6g7wZCZPvqTg7NG
	 6pDe1SYiJL7+7opPWKyf7n3GFt/J7A5PMsWu7J5CpZ2FkGKgCOl5IQb/jOq3PPOG+SmxR
	 tvnHQHawdhYmyRkKsKzrcLjjY/cIWICQNr3w9Tkoc8LlvG7uLo4+bWRBhtD18d4vg0whM
	 ddxw2MqbSLkKixgJ4X5Yf9F7Ao2oyH3kDMSvF6UAZAHxhOOXdBG7BQci4YFZVAGJWxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=piyM1RNtF1kstQxyPrL/N2Jabzz4vmvQZzje/2NUg3k=;
	b=XVqXFRPYkxrhTI66Gd8O7hS9aTMitmn/XZGyKyySJ2F870AB7LI3YbmO+PgNEGeckXzb
	 aZKqWI18WCNJwUuzDJ0eLUsCB32xmLeiDjHOy/riyAYLWoPYoCC3UO00aNrBhrGagvq2e
	 hp4T6xjaBNHuDuLhHRus70/5WzPlvXoV4wMX4hkmuorjMXpkVvVqtrlas3W1f4iPF8lAW
	 +lN/aIvvy3u11X2NJX87E0P/GA1ezAlGFy39Fp0eQufFuz/BP/+xtuMelPBfIJ4s795uD
	 AnN+uileEOhnhtwykRdscSBud7108OUoVlnekalGOUf6yuh4iAjr4qTcuBAn8sKXxmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FKKn5z/V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF0E606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKKn5z/V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 326741F000DA;
	Wed, 23 Dec 2026 03:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998201;
	bh=piyM1RNtF1kstQxyPrL/N2Jabzz4vmvQZzje/2NUg3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FKKn5z/VQ3vEqMI7UgWk5sOPUu8bkq+sTnPZedtVu62LetJ2Tw0+24T4B61Haewo3
	 4xLhUkhvfBjl0nrKGDuQasCtBYhee6q9Zj/UySqAvABX3pZRAbQ8agftXi+XhGtcpd
	 l84i9QGSnEvkcno7NvCkEKDPr9bI7BDowIVSPq70nzAdDsUK7urOkSkE2JnyDhHhOo
	 HG+q9JFhmLi8EvUSvCOHLP9XhHmsDc8We1vCtHzDYaiq++tZW19MWjTXnbMFx/Ceib
	 hy5I5v1W/UfxoyTeuB4dSGiLT0k28NBrAzodkals/r0xDeD9ovK/tJIPBCFJeZ3Aln
	 jhn8SCykxaFAg==
Message-ID: <sashiko-outbox-285425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 03/26] serial: 8250_of: defer clock rate updates and
 refresh on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-3-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-3-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 03:56:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: 8250_of: unchecked zero rate in of_serial_clk_work()
  and resume
- [Medium] serial: 8250_of: clk_work is not disabled across suspend and
  resume
--

commit 20ebcadfc0d49e94be0321dcffe89be6c1b734ba
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_of: defer clock rate updates and refresh on resume

This commit moves POST_RATE_CHANGE handling from the clock notifier callback
to a work item on system_freezable_wq to avoid an ABBA deadlock with the tty
port mutex, and refreshes uartclk during resume.

> diff --git a/drivers/tty/serial/8250/8250_of.c b/drivers/tty/serial/8250/=
8250_of.c
> index 9d92668d77720..bcf42e391ef08 100644
> --- a/drivers/tty/serial/8250/8250_of.c
> +++ b/drivers/tty/serial/8250/8250_of.c

[ ... ]

> @@ -68,14 +70,21 @@ static inline struct of_serial_info *clk_nb_to_info(s=
truct notifier_block *nb)
>  	return container_of(nb, struct of_serial_info, clk_notifier);
>  }
>
> +static void of_serial_clk_work(struct work_struct *work)
> +{
> +	struct of_serial_info *info =3D container_of(work, struct of_serial_inf=
o, clk_work);
> +
> +	serial8250_update_uartclk(&info->uport->port, clk_get_rate(info->clk));
> +}

[Severity: Medium]
Can clk_get_rate(info->clk) return 0 here and in of_serial_resume()?

clk_get_rate() returns 0 on error or while a clock is orphaned.
serial8250_update_uartclk() does not reject a zero rate, so it overwrites
port->uartclk with 0 and calls serial8250_do_set_termios() (and
serial8250_resume_port() does the same on resume).

With port->uartclk set to 0, uart_get_baud_rate() encodes B0 into
tty->termios, permanently losing the configured baud rate even if the clock
recovers, and programs divisor 0 (or underflows to 0xfffffffe in
npcm_get_divisor()), breaking serial communication.  Skipping
serial8250_update_uartclk() when clk_get_rate() returns 0 would avoid
corrupting port->uartclk and tty->termios.

[ ... ]

> @@ -378,6 +390,10 @@ static int of_serial_resume(struct device *dev)
>  		clk_prepare_enable(info->clk);
>  	}
>
> +	/* Notifier work is frozen and a wakeup port may still be live. */
> +	if (info->clk)
> +		serial8250_update_uartclk(port, clk_get_rate(info->clk));
> +
>  	serial8250_resume_port(port8250);
>
>  	return 0;

[Severity: Medium]
Can of_serial_clk_work() still run during of_serial_suspend() and
of_serial_resume()?

system_freezable_wq is only frozen by freeze_kernel_threads(), not
freeze_processes(), so PM paths such as SNAPSHOT_ATOMIC_RESTORE
(hibernation_restore()) invoke device suspend and resume callbacks with
system_freezable_wq still active.

CPU0                                kworker
of_serial_suspend()
  serial8250_suspend_port()
    /* wakeup: port stays init */
  pm_runtime_put_sync()
  clk_disable_unprepare(clk)
  clk_disable_unprepare(bus_clk)
                                    of_serial_clk_work()
                                      serial8250_update_uartclk()
                                        serial8250_do_set_termios()
                                          <-- MMIO with clocks gated

On a wakeup-enabled port, uart_suspend_port() returns early without clearing
tty_port_initialized(), while of_serial_suspend() still disables runtime PM
and clocks.  An unfrozen of_serial_clk_work() then writes UART registers in
serial8250_do_set_termios() while clocks are gated, which can cause a bus
abort or hang on clock-gated SoCs.

In of_serial_resume(), clk_get_rate(info->clk) is also read before
serial8250_update_uartclk() takes tport->mutex, so an unfrozen
of_serial_clk_work() updating to a newer rate can be overwritten with a
stale rate until the next clock change.

Disabling info->clk_work in of_serial_suspend() with disable_work_sync() and
re-enabling it in of_serial_resume() with enable_work() would prevent both
races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D3
