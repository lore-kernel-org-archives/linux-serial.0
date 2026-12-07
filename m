Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661049;
	b=2Z6NovKjr3+A9UWa72OzaiMMVBOyj1cNH71I6EGl/ploY8MuAdXyw4I45Ii2UkCQFkUX
	 itqmvDrffPc+2UVK0KnROuEYlIbuY1adNYH6DWe8sUFf4d9o9GL5z/hDRIp7rHosmpBvU
	 nC9ENQZxBkQd1hct2FZInAFOu+6A4CSkh6f1ZYPShmjJbg/CLxNyhKFsoMT3QO0F6sPjz
	 5+aQRD2P08VMfGR5pTYqTtE94k0erOlIO8cEHM6QTJN+uEmGZfWi2WS/iW6tf0utcFaFe
	 KZjVN33fQPEDgMOjrhAl7pSnF8S10btzYKCeKrZJIf5+tvZO1rx6hblkes1/blsISkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gw6DxMmx5epnqP8Mv7EjyImbXelA+l5+CVwlWBth2+U=;
	b=qi1wEAUzO+vikrh0MWvKZitPw4vqz7t1YqcLaORmosV/lzBXQhId3jM39kQrsuF/x6BE
	 kwC/VqPtvzh7XyXlT6m8DgwpyOebnhu8FftYopkzm+vkdrkAiVZxHePw+OHqRxEKOYNdA
	 t3MLlcrPvVhDQal6GBioz/bBSjpClB91HkjZn8DT1k7gWoMjJX91EkWNgyAV1CLA9kcxP
	 IA8blRhkEYEm0HlVRVk4J/nbSHJRvyBT/58WB1FlTnJkdJjV2K5ZM6TTMGH0JQ/ZoUqtw
	 RCn4JaydhsP0BE1fCpiTyzeMnSaa+f4iUR5LDfLQCeK8fgcC9fQjcREvhIMaKCtPTNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LG/rm/GZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF48606A33E
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 16:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LG/rm/GZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90A3C1F0093B;
	Mon,  7 Dec 2026 16:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661049;
	bh=gw6DxMmx5epnqP8Mv7EjyImbXelA+l5+CVwlWBth2+U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LG/rm/GZNtr0aaxKjZGCjfpFUj9jLcn30+zAiO/gvtFhjKnJcxlrORqiu0i8pAaFH
	 pdXw9RjyeKr/eB0DC+vG/J6d6EL5dJWZB5PRdyW+14jA169guIJKwXBjQCsbFjD8Ma
	 eFZ9tUB8gJ4lyqMa3IJoLEdtE7N5qFsTWcvHcLQJnRF9Gtp42rxZKcADoKopPJW09x
	 f0fby/ORM9VRrSBKr5r4vC4zJhYaa52kY24GrkSJ9wNaUHR9aN5Y2PcYsDux87dgbI
	 D9hU3yDRyJCFQauARXrzfuj2SHktXW/Q7H19Q5LQy0ZBJnNHBmrEobOcuIW3QG/U6/
	 1SyHxujnYL5qw==
Message-ID: <sashiko-outbox-254479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/3] serial: rsci: Enable transmit end interrupt in
 rsci_stop_tx()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-serial@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261207-g2ul_sci-v6-1-0df23f74433d@renesas.com>
References: <20261207-g2ul_sci-v6-0-0df23f74433d@renesas.com>
 <20261207-g2ul_sci-v6-1-0df23f74433d@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:30:49 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: rsci: rsci_stop_tx() causes TEI to restart TX during
  suspend
- [Medium] serial: rsci: rsci_stop_tx() sets CCR0_TEIE causing
  shutdown/suspend race
--

commit de2279afd965d0dc8f0ed0950e73e38ea0ff1afb
Author: Diogo Ivo <diogo.ivo.sx@renesas.com>

serial: rsci: Enable transmit end interrupt in rsci_stop_tx()

This commit sets CCR0_TEIE in rsci_stop_tx() whenever CCR0_TE is set so that
sci_tx_end_interrupt() fires after in-flight data finishes shifting out and
clears CCR0_TE.

> diff --git a/drivers/tty/serial/rsci.c b/drivers/tty/serial/rsci.c
> index 0391111db8ae8..05703bb31afde 100644
> --- a/drivers/tty/serial/rsci.c
> +++ b/drivers/tty/serial/rsci.c
> @@ -409,6 +409,8 @@ static void rsci_stop_tx(struct uart_port *port)
> =20
>  	ctrl =3D rsci_serial_in(port, CCR0);
>  	ctrl &=3D ~CCR0_TIE;
> +	if (ctrl & CCR0_TE)
> +		ctrl |=3D CCR0_TEIE;
>  	rsci_serial_out(port, CCR0, ctrl);
>  }

[Severity: Medium]
Can setting CCR0_TEIE here cause sci_tx_end_interrupt() to restart
transmission during system suspend?

During suspend, uart_suspend_port() sets uport->suspended without setting
tty->flow.stopped or uport->hw_stopped, calls rsci_stop_tx(), releases the
port lock, and waits up to 30 ms for tx_empty().  Once in-flight data drain=
s,
TEI fires and enters sci_tx_end_interrupt(), which checks uart_tx_stopped()
but not port->suspended:

drivers/tty/serial/sh-sci.c:sci_tx_end_interrupt() {
    ...
	if (port->x_char || (!kfifo_is_empty(&tport->xmit_fifo) &&
			     !uart_tx_stopped(port))) {
		ctrl &=3D ~(s->params->param_bits->teie);
		ctrl |=3D s->params->param_bits->tie;
		s->ops->write_reg(port, regs->control, ctrl);
		s->ops->transmit_chars(port);
    ...
}

If xmit_fifo still holds queued data, sci_tx_end_interrupt() re-enables
CCR0_TIE and restarts rsci_transmit_chars().  This stalls suspend until
uart_suspend_port() logs "Unable to drain transmitter", and sci_shutdown()
then clears CCR0 mid-transmission, truncating bytes that should have stayed
paused until resume.

Checking !port->suspended in sci_tx_end_interrupt() or skipping CCR0_TEIE in
rsci_stop_tx() when port->suspended is set would avoid this regression.

[Severity: Medium]
Does enabling CCR0_TEIE in rsci_stop_tx() open an SMP race in sci_shutdown()
when CCR0_TE and CSR_TEND are both set?

sci_shutdown() calls rsci_stop_tx() right before rsci_shutdown_complete()
zeros CCR0, and releases port->lock before sci_free_irq() synchronizes
running handlers.  On close with ASYNC_CLOSING_WAIT_NONE (or during suspend=
),
the brief write of CCR0_TEIE can assert the level-high TEI interrupt on
another CPU before CCR0 is cleared:

CPU0                              CPU1
sci_shutdown()
  uart_port_lock_irqsave()
  rsci_stop_tx()
    CCR0 |=3D CCR0_TEIE
                                  <hardirq: TEI>
                                  sci_tx_end_interrupt()
                                    uart_port_lock_irqsave() (spins)
  rsci_shutdown_complete()
    CCR0 =3D 0
  uart_port_unlock_irqrestore()
                                    ctrl =3D read CCR0 (0)
                                    CCR0 =3D CCR0_TIE  <-- re-enables TIE
                                    rsci_transmit_chars()
  sci_free_irq()

Because sci_tx_end_interrupt() does not check whether CCR0_TEIE or CCR0_TE
is still set after taking port->lock, CPU1 writes CCR0_TIE back into CCR0
and pops bytes from xmit_fifo into TDR while the transmitter is disabled.
Those bytes are lost when rsci_set_termios() later resets the TX FIFO,
CCR0_TIE can remain set after shutdown, and uart_write_wakeup() runs during
shutdown.

Commit "serial: rsci: Simplify rsci_transmit_chars()" avoids also leaving
CCR0_TEIE set when xmit_fifo empties, but does not close this race.
Checking CCR0_TEIE or CCR0_TE in sci_tx_end_interrupt() after acquiring
port->lock would prevent CPU1 from restarting transmission after shutdown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-g2ul_sci-v=
6-0-0df23f74433d@renesas.com?part=3D1
