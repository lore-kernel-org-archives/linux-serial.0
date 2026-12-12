Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055962;
	b=lX4GnZWmd1mQGawn1JTgyQMSgS9KLVwIuyoK9co8RMbBuHCHnhLRgHFguJ1DgQ5ziMn8
	 /xwrmj5rPqzJAUu4or7rrPWG50W1Qkk8N2K+cN83Pmgni5uBIhIVkNxnaQNIHPd4i3IeJ
	 RwrGTVBQg7LAzL+fWYJf+gUFm9S+NGvmRw/l9Z7OeLhBlfl0DO2tf+BgWaNjcrWVoafwb
	 6xn30LJg3OzhmRS7zknOqz48qkGN6Tgr4o1lc9rRvObCIv4uGf8WzsdrC3ayCU0ObvnPg
	 F3ZMxjekt6ApUINCTdbRRo2oClUW/9jIiHG3M/KVBV5PtMnP17w2suKHqQLRdVy0JyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CIbnXl+lF6KwzaXY2AGolah0wCoT3iCDv+WoMJFBfQg=;
	b=LWyM0eOosDbpB1lVX68yoE22p6GNZfYG+Te4YQPmR7Q5bMQb2esWVZM1qS4CaX9aMQIW
	 IzDIEfL5vdvlDTkCej1YLd2WA7M4VwzAYpTnjAoyMB/QTL3uY2ZaqmcFGo2YNRgma6IUx
	 yQ6i+S0n4lysVkhQ3LOYVC9TOB4yr+7zmV8c8w1fJA1lNc0eOQ7UpOdINli8aKAhav3Fe
	 TlH/9pMl96qMDJS/sX0aSXrtW7VmwV7dprLqT2O7a2l2inHlWbhVBNm91sA13ShIo8wLi
	 yrqVsVcqHIyrsbb5ulnJNERMzuUb9VEGOBoebmvtSbrWwv310KGxyTynBQyzBWYWWSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4l293id;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A64F606A31A
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 06:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4l293id
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DC1B1F00936;
	Sat, 12 Dec 2026 06:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797055961;
	bh=CIbnXl+lF6KwzaXY2AGolah0wCoT3iCDv+WoMJFBfQg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O4l293idVHBPl7kG6Ie1Cl0AxIYioVmhx6v6oEs9WdT+8+AEOTBpAomVBtHbXHgRz
	 v+5bYgY7wMTF2iLhZIWcyx5JMerU0hWO/MP/xh/X1YtKqb6rvz5KbIw9AtgZXiJZ/0
	 i5sxQ1lvxWCYN+3Bbb/cbfZK6z6Vyq+cGL0ePxwVAawETn//QyYD9Wz/CPMv9lszYG
	 wDOtDpiLenQ/wvXK5jqAWlrl0VR+eigLp+V/9ViHgvSuyefrQifNgGzFasfrQ2jbqt
	 igMdBNiLEvrD+L8C2wUmqM/WZcJ+vFGZAVbCEukFHpEKwJU1I8faTJcR7Kyq7GtVvE
	 mqcmZKGwb21xA==
Message-ID: <sashiko-outbox-265115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] serial: max310x: fix use-after-free on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tapio Reijonen" <tapio.reijonen@vaisala.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261212-max310x-teardown-fixes-v2-1-32c637efcc40@vaisala.com>
References: <20261212-max310x-teardown-fixes-v2-0-32c637efcc40@vaisala.com>
 <20261212-max310x-teardown-fixes-v2-1-32c637efcc40@vaisala.com>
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
Date: Sat, 12 Dec 2026 06:12:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: max310x: premature max310x_lines clear in
  max310x_remove()
--

commit b4b4b8b799781b5e8f589d52967c01674b967568
Author: Tapio Reijonen <tapio.reijonen@vaisala.com>

serial: max310x: fix use-after-free on remove

This commit switches the MAX310x IRQ registration from
devm_request_threaded_irq() to request_threaded_irq() and reorders
max310x_remove() to unregister ports, free the IRQ, and then cancel timers
and work items.

> diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
> index de8a1f05cf30e..354563a655c64 100644
> --- a/drivers/tty/serial/max310x.c
> +++ b/drivers/tty/serial/max310x.c

[ ... ]

> @@ -2093,16 +2093,24 @@ static void max310x_remove(struct device *dev)
>  	struct max310x_port *s =3D dev_get_drvdata(dev);
>  	int i;
> =20
> +	/*
> +	 * Ports must be shut down before free_irq() waits for the
> +	 * handler, and the handler must be gone before the work it
> +	 * queues is cancelled.
> +	 */
> +	for (i =3D 0; i < s->devtype->nr; i++) {
> +		if (test_and_clear_bit(s->p[i].port.line, max310x_lines))
> +			uart_remove_one_port(&max310x_uart, &s->p[i].port);
> +	}
> +
> +	free_irq(s->p[0].port.irq, s);
> +
>  	for (i =3D 0; i < s->devtype->nr; i++) {
>  		hrtimer_cancel(&s->p[i].tx_delay_tmr);
>  		cancel_work_sync(&s->p[i].rts_work);
>  		cancel_work_sync(&s->p[i].tx_work);
>  		cancel_work_sync(&s->p[i].md_work);
>  		cancel_work_sync(&s->p[i].rs_work);
> -
> -		if (test_and_clear_bit(s->p[i].port.line, max310x_lines))
> -			uart_remove_one_port(&max310x_uart, &s->p[i].port);
> -
>  		max310x_power(&s->p[i].port, 0);
>  	}

[Severity: Medium]
Can clearing max310x_lines before free_irq() and work cancellation allow a
concurrent max310x_probe() to reuse max310x_uart.state[line] while the
departing device is still using it?

serial_core_remove_one_port() clears state->uart_port while leaving the
departing port.state pointing at max310x_uart.state[line].  A concurrent
max310x_probe() can claim the freed line and bind that uart_state while
the departing IRQ handler and work items are still active.

Because rs_work is cancelled after tx_delay_tmr, rts_work, and tx_work, an
unopened RS485 port (where tx_teardown is false) can also hit a
use-after-free when max310x_rs_proc() sees data queued on the reused port:

CPU0 (remove)                     CPU1 (probe / kworker)
test_and_clear_bit(line, ...)
uart_remove_one_port()
  state->uart_port =3D NULL
  (port.state still -> state)
                                  find_first_zero_bit(max310x_lines, ...)
                                  uart_add_one_port()  // reuses state
                                  // new port queues data in xmit_fifo
free_irq(...)
hrtimer_cancel(&tx_delay_tmr)
cancel_work_sync(&rts_work)
cancel_work_sync(&tx_work)
                                  max310x_rs_proc()
                                    !kfifo_is_empty(&...xmit_fifo)
                                    max310x_start_tx()
                                      schedule_work(&tx_work)
cancel_work_sync(&rs_work)
devres frees s
                                  max310x_tx_proc()  <-- use-after-free

If the concurrent probe reaches serial_core_add_one_port() before
state->uart_port is cleared, it also fails spuriously with -EINVAL.
Keeping the max310x_lines bits set until after uart_remove_one_port(),
free_irq(), and all timer and work cancellations complete avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-max310x-te=
ardown-fixes-v2-0-32c637efcc40@vaisala.com?part=3D1
