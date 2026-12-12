Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055589;
	b=VneGWrAPBuwn1pWkeoLAlzXhyT+L3Nk3kdTRs6vrWl/kZaX2u+r4WztM7Jlcpy5Qfwkh
	 fbSGxw1U3Z3l2lH5coPC4HKb6Ol5n3t8+yHAeKs9nfYHlLLPjKLxgPaYGxFxEhD3RhnTY
	 I7XDhpeWshSh2MbTKxOuMsUVA61Cxa/eUpzi51QgWmgwadQpslGvjryfa1gIa3LcevAKd
	 CrM55Cq59FyX9FhiyuyiNdBZAenrqoPaS533EK7s2P6xBJXAkYhdS60o0W9PMIExSyQc0
	 ziH5w1vim6IRh+JYHRDGNe6n3WvLtqO4d0WR2snvuVRCa1LBh3h7Qryiea3llZBlAUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LMR/dHOXAtFYgwSmFwF9ALPaYi0vV0DwDdzRPt9AMio=;
	b=xnRAtitMOFFFDCVhuIpgoPVWsZD9cfs7ph3RY3P//fdMG73IdOobBb8EWdQuzUaYG0Ol
	 aHx5NgAhAP42lxo9AUJeNYfzBGSjtu46bVq3d9PEeFRtO59lItDoppIVuGgbM8tp7K43O
	 8UvuS/JXp1mzm27v79X1wbjzJJTy3X50By2L7EdlIS9kU37Fbqkp6CGIKQs4xnCd1ICVZ
	 bjK3SNFsfkUyK0jgOIii5xI6IwZxcV9PTNG9b7vPNshZa26e/uQ2ADhVOdWe5anle/GtJ
	 UOVvfbyDk1clS5/OC75nLaS0UpPdhUc0MOOsF4Yo4U7tMoJWGZh+hn+IVeqDPJnPNgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B06pH9Ah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F132606A31A
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 06:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B06pH9Ah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEDB91F00936;
	Sat, 12 Dec 2026 06:06:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797055589;
	bh=LMR/dHOXAtFYgwSmFwF9ALPaYi0vV0DwDdzRPt9AMio=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B06pH9Ahnyda973XH9Fph1C4S1XZkUi4+wnh/D057DY7tYjxI6fu8/so6JqUozMa9
	 r5t94Q8lkfgwOoDplC0wkVeUg1mfzHh619gkcNuCbs/RzekNBWasXnp47eB/0SMGFR
	 0KYXl5yNGOXA0I8gLdVZcAekNg/deZ1rE6Z2Gbt6tVvSFP9X/j9k784qbPwAGoKo5n
	 QtNuVATLkEjVMuqUM6RTcJYeM+h8LW9zn6YdVXvOvJ/rQmZSMzdT8jJ+EQfmaIH/U0
	 BHEu37S4diggs34cS16jUy9su5czXQ4kEUziC0b8M2gUyQM/TfVLNwXfZ5aMkOf5y5
	 W1SNzU/Z0SUaw==
Message-ID: <sashiko-outbox-265112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] serial: max310x: unwind only the registered
 ports when probe fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tapio Reijonen" <tapio.reijonen@vaisala.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261212-max310x-teardown-fixes-v2-2-32c637efcc40@vaisala.com>
References: <20261212-max310x-teardown-fixes-v2-0-32c637efcc40@vaisala.com>
 <20261212-max310x-teardown-fixes-v2-2-32c637efcc40@vaisala.com>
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
Date: Sat, 12 Dec 2026 06:06:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: max310x: premature line bit clear in
  max310x_port_unregister()
- [Medium] serial: max310x: inverted cancellation order in
  max310x_port_cancel_work()
--

commit f776ced5ec83b42f373064ddce8dc49ce52972f4
Author: Tapio Reijonen <tapio.reijonen@vaisala.com>

serial: max310x: unwind only the registered ports when probe fails

This commit updates max310x_probe() to unwind only the ports that were
registered when probing fails, cancelling their queued work, and moves
port unregistration and work cancellation into helpers shared with
max310x_remove().

> diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
> index 354563a655c64..71696a049be12 100644
> --- a/drivers/tty/serial/max310x.c
> +++ b/drivers/tty/serial/max310x.c
> @@ -1856,6 +1856,21 @@ static const struct serial_rs485 max310x_rs485_sup=
ported =3D {
>  	.delay_rts_after_send =3D 1,
>  };
> =20
> +static void max310x_port_unregister(struct max310x_one *one)
> +{
> +	if (test_and_clear_bit(one->port.line, max310x_lines))
> +		uart_remove_one_port(&max310x_uart, &one->port);
> +}

[Severity: Medium]
Can clearing the bit in max310x_lines before uart_remove_one_port(),
free_irq(), and max310x_port_cancel_work() complete race with a second
chip probing concurrently?

CPU0 (chip A remove)              CPU1 (chip B probe)
max310x_port_unregister()
  test_and_clear_bit(line, ...)
                                  find_first_zero_bit(...) -> line
                                  uart_add_one_port()
                                    serial_core_add_one_port()
                                      if (state->uart_port)
                                        return -EINVAL  <-- spurious fail
  uart_remove_one_port()
    state->uart_port =3D NULL

Even if chip B calls uart_add_one_port() after state->uart_port is
cleared, chip A's port.state still points to the same uart_state slot
until teardown finishes.  Before free_irq() and max310x_port_cancel_work()
return, chip A's max310x_port_irq() or tx_work/rs_work can access chip B's
flip buffer or xmit_fifo, corrupting serial data across devices or
re-arming chip A's work or timer after cancellation.

Since both callers only tear down registered ports, clearing the bit in
max310x_lines after uart_remove_one_port(), free_irq(), and
max310x_port_cancel_work() have completed would avoid this race.

> +
> +static void max310x_port_cancel_work(struct max310x_one *one)
> +{
> +	hrtimer_cancel(&one->tx_delay_tmr);
> +	cancel_work_sync(&one->rts_work);
> +	cancel_work_sync(&one->tx_work);
> +	cancel_work_sync(&one->md_work);
> +	cancel_work_sync(&one->rs_work);
> +}

[Severity: Medium]
Can an in-flight rs_work re-arm tx_delay_tmr, rts_work, or tx_work after
max310x_port_cancel_work() has already cancelled them, leading to a
use-after-free?

When a port with RS485 enabled at boot was never opened (such as on the
max310x_probe() out_uart path), uart_remove_one_port() -> uart_shutdown()
skips max310x_shutdown(), leaving tx_teardown and cancel_tx_delay_tmr
false.

CPU0 (probe fail / remove)        kworker (rs_work)
max310x_port_cancel_work()
  hrtimer_cancel(&tx_delay_tmr)
  cancel_work_sync(&rts_work)
  cancel_work_sync(&tx_work)
                                  max310x_rs_proc()
                                    max310x_set_rts_ctl_params()
                                      max310x_adopt_hw_tx()
                                      max310x_delayed_stop_tx()
                                        hrtimer_start(&tx_delay_tmr)
  cancel_work_sync(&rs_work)
devres frees struct max310x_port
                                  max310x_tmr_tx()  <-- use-after-free

max310x_rs_proc() can also call max310x_start_tx() to re-schedule
rts_work or tx_work, and cancelling tx_delay_tmr before rts_work and
tx_work with cancel_tx_delay_tmr false lets max310x_rts_work_proc() or
max310x_delayed_stop_tx() re-arm tx_delay_tmr as well.

Setting one->tx_teardown and one->cancel_tx_delay_tmr under port.lock
first and cancelling rs_work before tx_work, tx_delay_tmr, and rts_work
(as in max310x_shutdown()) would prevent anything from being re-armed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-max310x-te=
ardown-fixes-v2-0-32c637efcc40@vaisala.com?part=3D2
