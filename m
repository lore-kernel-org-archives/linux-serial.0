Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233762;
	b=jX4v/PvS3CBTL4J+Ih/k/wztMtZSBUak+X6KKRZamwqtFcfnuP0Eetxw9fVW0bjG4LVL
	 KAowWrZrjtBx7swaNec5HU9CDzw4WHsgHuSufnQ9At3RgGS8AMr9tMSoCY6HCR/EYwVU8
	 lesVJVKupzYejAG3j/YA+hsKEmYmvyka36MHev6qTWfTi9M+gH/WqasL8SMEnuDGPBKPe
	 KSu+hNP/kDyRTz0ROMoVDHKRWkFmoJaj+L8AIm8IHnCginfXxoD+0QI+qYm3q9oxI1AcQ
	 GGLKc13aFE0PpchZe/Iv1ZXreLgkFuQSNiy4PKvYnYzGxDVu+kb7DBCu4yP4DdwCvaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233762;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ig6tg7NoUBKalN3msD8gKRnmfnqgn86aaOypBYqXddw=;
	b=dEW2+COktnzzNTIQ0MtgVxPr2G86eBtWmwiiuhHnEhqf7vipAJYjydnMmlY0sjpVE781
	 MQzOGWLJnNS6i6gtUAbBWVnnHCLO0mogiELqEd/64D0INvTDS9JeDQKPR5H5LPvwbksGP
	 KOEj7XhbDh6BiiRh0wQPEbtc8CayOOVjjE/FvQ7jSSFjQ0n9ItTnVvoiQpCUveydUUtox
	 q7UGR40woP4TiM30cTOyMuHlDvNkF+a5GJTwhpPebn/U9li0OKz7tLG+xM9UxLp1+yA3i
	 zlwP9sFs06Rw0qHaTv8oZ0aG615x+BvrRHIwK5wEhDE4hCe0g5ccMQgaQmWfsCpg3OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfnkHeTJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43CC606A31D
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 07:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfnkHeTJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CC171F00936;
	Mon, 14 Dec 2026 07:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233762;
	bh=ig6tg7NoUBKalN3msD8gKRnmfnqgn86aaOypBYqXddw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VfnkHeTJk5IvJEZfVo2Khme3AQEtXoJ0GA3XmQ8v3QceMFlKD4uHSpOL8o5ql/AzP
	 dYmTZu5gO/+FycCOLXv61Ht2v2CtdAzdWorwZgtV01KxOywtfQWM1/GDUMo3MGWk1p
	 uNJiQrzYI6ik6ptYR1IqDz5zpBym2jmEt/5EK95oxKwyck74ua9RlluRWNLejgiNbx
	 heCu73FRNyFwmUtkxNU26oP2dAphIY9Vfcw1D7qfHsMiHjeKy4f4L7ec93BFFHjQqk
	 yfUWkUPX+QiH3+F4GAxZexsOFJWAX41xr40a7Mo2nqNYwxdN3Djzc+yga37Yk8SXVY
	 qoTTn12Z8DxIQ==
Message-ID: <sashiko-outbox-267995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] serial: max310x: look at the port once after
 enabling its interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tapio Reijonen" <tapio.reijonen@vaisala.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261214-max310x-startup-irq-status-v2-1-61b06786adb4@vaisala.com>
References: <20261214-max310x-startup-irq-status-v2-1-61b06786adb4@vaisala.com>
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
Date: Mon, 14 Dec 2026 07:36:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] serial: max310x: race between max310x_shutdown() and woken
  max310x_ist()
- [Medium] serial: max310x: irq_wake_thread() races with shared
  IRQF_ONESHOT hardirq
--

commit 695d72e2440f1f6d6e6c8282b7b574c788a96f0a
Author: Tapio Reijonen <tapio.reijonen@vaisala.com>

serial: max310x: look at the port once after enabling its interrupts

This commit records the port in a poll_ports bitmask and wakes the
threaded interrupt handler at the end of max310x_startup() so characters
received before MAX310X_IRQSTS_REG is cleared are still drained.

> diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
> index de8a1f05cf30e..cdd1655c9f35c 100644
> --- a/drivers/tty/serial/max310x.c
> +++ b/drivers/tty/serial/max310x.c

[ ... ]

> @@ -1595,11 +1597,19 @@ static int max310x_startup(struct uart_port *port)
>  	val =3D MAX310X_IRQ_RXEMPTY_BIT | MAX310X_IRQ_TXEMPTY_BIT;
>  	max310x_port_write(port, MAX310X_IRQEN_REG, val | MAX310X_IRQ_CTS_BIT);
> =20
> +	/*
> +	 * A character received since the FIFO reset has lost its interrupt
> +	 * to the status read above: have the handler look at this port once.
> +	 */
> +	set_bit(one - s->p, &s->poll_ports);
> +	irq_wake_thread(port->irq, s);

[Severity: Medium]
Can irq_wake_thread() race with a shared IRQF_ONESHOT hardirq on
desc->threads_oneshot?

max310x_probe() requests the interrupt with IRQF_ONESHOT | IRQF_SHARED.
When a sibling device fires on another CPU, handle_irq_event() drops
desc->lock before calling __handle_irq_event_percpu(), while
irq_wake_thread() takes desc->lock without waiting for
IRQD_IRQ_INPROGRESS:

CPU0 (hardirq)                    CPU1 (max310x_startup)
handle_irq_event()
  irqd_set(IRQD_IRQ_INPROGRESS)
  raw_spin_unlock(&desc->lock)
  __handle_irq_event_percpu()     irq_wake_thread()
    __irq_wake_thread(sibling)      raw_spin_lock(&desc->lock)
      desc->threads_oneshot |=3D ...  __irq_wake_thread(max310x)
                                      desc->threads_oneshot |=3D ...
                                        <-- lost update

Because __irq_wake_thread() updates desc->threads_oneshot non-atomically,
a lost bit lets irq_finalize_oneshot() unmask a level-triggered oneshot
line while the sibling handler is still running, causing spurious
interrupts or an interrupt storm until that device clears its IRQ.

[ ... ]

> @@ -1612,6 +1622,7 @@ static void max310x_shutdown(struct uart_port *port)
>  	scoped_guard(spinlock_irqsave, &port->lock)
>  		one->tx_teardown =3D true;
>  	max310x_port_write(port, MAX310X_IRQEN_REG, 0);
> +	clear_bit(one - s->p, &s->poll_ports);

[Severity: High]
Can the woken max310x_ist() thread race with max310x_shutdown() and
reschedule one->tx_work after cancel_work_sync()?

clear_bit() does not stop a thread that already ran xchg(&s->poll_ports, 0)
on multi-port chips, and on single-port chips max310x_ist() calls
max310x_port_irq(s, 0) without checking poll_ports.  Writing 0 to
MAX310X_IRQEN_REG masks interrupt output, but MAX310X_IRQSTS_REG can still
latch MAX310X_IRQ_TXEMPTY_BIT as the last character drains or when shutdown
pulses MAX310X_MODE2_FIFORST_BIT, and max310x_port_irq() schedules
one->tx_work without checking one->tx_teardown:

CPU0 (close)                      CPU1 (irq thread / kworker)
uart_port_shutdown()
  max310x_shutdown()              max310x_ist()
                                    xchg(&s->poll_ports, 0)
    MAX310X_IRQEN_REG =3D 0
    clear_bit(..., &poll_ports)
    cancel_work_sync(&tx_work)
    max310x_power(port, 0)
                                    max310x_port_irq()
                                      schedule_work(&tx_work)
  synchronize_irq()
uart_free_xmit_buf()
                                  max310x_tx_proc() -> max310x_handle_tx()
                                    max310x_batch_write()
                                      <-- use-after-free

uart_port_shutdown() calls synchronize_irq() only after max310x_shutdown()
returns (and uart_suspend_port() does not call it at all), which does not
wait for the re-queued tx_work.  max310x_handle_tx() can then read the
freed xmit_buf after uart_free_xmit_buf(), and max310x_port_irq() can
access registers after max310x_power(port, 0).

Calling synchronize_irq(port->irq) in max310x_shutdown() after disabling
interrupts and clearing poll_ports, before cancelling tx_work and powering
down, would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-max310x-st=
artup-irq-status-v2-1-61b06786adb4@vaisala.com?part=3D1
