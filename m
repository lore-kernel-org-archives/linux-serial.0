Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409272;
	b=vaHfDhN6YEHugeuK349IgA0VGRKsgmAkoEjVeAdc764UgvqtTDnVK3eKjY+3YYnJm9rV
	 tL5TlDBEyB/VyzvcdpO7rPfFN7pZrE3vJi4BZeEKxYRdtQMITqHw+igeNF/21bO9Dl4xu
	 q+LfNUyTov62jSCRAhuycMiKzBepl/pS4rz1jYy04NOub+UQU5JU0drZFdDtYr0kOPKBg
	 3qk2FPuTOibcC1wMacifyWELAHE0YSS+juHVv++V4kvHxzBYoX2+xtOJcr6ur0GIfptgj
	 byRLBmOYrTnmPA5RDI72lydaFWXB/H+Npfaw7SV/zXHKQJRKPBytKeYualFM32fSrpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409272;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NCZYidoX+Bwra247ZqBtTYra1cSewrEwSYGwyjfwN9M=;
	b=tRXtxPDgF0BL7FFAxLp7XRJQglTP+HUMS34uoYUIjMCjcDTEGUhTRVYErqmeFkeP17iT
	 Op7mGKTrfWionrqA8uR3d5an3hZjAEPNnUc8tJwBYP5PBT3sgONQOcmTmVSYgAHCLt5mG
	 AyYaX6YU1Od7xrTofgpwcsVKspPlJujUNDojm+K+l7rHD3g6I0j8oJ3FVmrhH/ttMEWv3
	 EJpwE60232ixWymQ+phVhaGySU26pedW7UUfSgw60EPrHG9ao8kTI24FYckDk0ADphJyy
	 jb/ZV4YQ5xP7NorlzYlIvKEzOi3OxCFMDx9NCtuVaVYKHXyfx/VgL2rjoNUfp49krkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Js2F19ud;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C60606A31F;
	Wed, 16 Dec 2026 08:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Js2F19ud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF4321F00936;
	Wed, 16 Dec 2026 08:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409271;
	bh=NCZYidoX+Bwra247ZqBtTYra1cSewrEwSYGwyjfwN9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Js2F19udQ+2MH6azgeLL5NM8u+ik2DhiqrdqEsq0w498MSVnj32hkseLEdvz+HaRU
	 jS/RDWmIf3jMUFXpcVVWIZyUmLgMZxLkGiSW15bSuuoc+l8d/gTHa+4TqYnvydf5WP
	 rYOclkhAxLy8GPq/I/kD+mD9j9ya6m8cF0NS96dX4zx9rSOk350vHEKc3b6sByHp9D
	 k4AqdVwqvnsAXp50pefv0pLMID//3N0Z8yexDtsPnl90byqeexKE6GR2fbAbXwl6gu
	 y30ujMfvmGVdXV5Y8fuETKbJLAXqkT1QHO+IfkJBhSshvWAaPexWbOCQa1PQok87C5
	 q3hs3lTvNAVEQ==
Message-ID: <sashiko-outbox-272482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 5/9] serial: core: allow drivers to reserve flushed
 transmit storage
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-5-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
 <20261215-submit-serial-8250-dma-cancel-v1-v17-5-24b663105f8d@gmail.com>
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
Date: Wed, 16 Dec 2026 08:21:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: core: spurious runtime PM wakeups in
  uart_handle_cts_change()
--

commit bb58f66f1a0b31535e714db69600dc0d3fc4cc63
Author: James Hilliard <james.hilliard1@gmail.com>

serial: core: allow drivers to reserve flushed transmit storage

This commit adds uart_xmit_block() and uart_xmit_unblock() so serial
drivers can reserve flushed transmit FIFO storage until asynchronous DMA
transfers retire, while serial core tracks port TX readiness separately
and gates writes, wakeups, and TX starts accordingly.

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index 86dcb66e64adf..b626b65a3cee0 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> @@ -168,6 +238,18 @@ static void __uart_start(struct uart_state *state)
>  	uart_port_start_tx(port);
>  }
> =20
> +static void uart_restart_tx(struct uart_state *state)
> +{
> +	struct uart_port *port =3D state->uart_port;
> +
> +	if (!port || port->flags & UPF_DEAD)
> +		return;
> +
> +	/* A pending XON/XOFF may restart TX even if the FIFO is stopped. */
> +	if (port->x_char || !uart_tx_stopped(port))
> +		uart_port_start_tx(port);
> +}
> +

[ ... ]

> @@ -3623,7 +3718,7 @@ void uart_handle_cts_change(struct uart_port *uport=
, bool active)
>  		if (uport->hw_stopped) {
>  			if (active) {
>  				uport->hw_stopped =3D false;
> -				uport->ops->start_tx(uport);
> +				uart_restart_tx(uport->state);
>  				uart_write_wakeup(uport);
>  			}
>  		} else {

[Severity: Medium]
Can this trigger spurious runtime PM resumes when CTS goes active on an
idle port?

Neither uart_handle_cts_change() nor uart_restart_tx() checks whether
x_char is set or xmit_fifo is non-empty before calling
uart_port_start_tx(), unlike uart_startup().  Previously, ops->start_tx()
let drivers such as 8250 return early on an empty FIFO without PM calls.

When CTS rises on an idle port using software-assisted CTS flow control
(such as via mctrl_gpio_irq_handle()), uart_port_start_tx() now runs
pm_runtime_get() and pm_runtime_put_autosuspend() in hardirq context
under uport->lock, waking the port or resetting its autosuspend timer.

Checking uport->x_char || !kfifo_is_empty(&uport->state->port.xmit_fifo)
before calling uart_port_start_tx() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com?part=3D5
