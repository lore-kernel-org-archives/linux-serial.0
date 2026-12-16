Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389684;
	b=m4QNSlBQWH4w4nnhkuz1RxRpnm5zYRFK82ax0KlxWpCrOggczjTsL8CO1+zOrmCvKev/
	 1npe4CHx591i6hqHu80CELHPDNeIMRfw2aIh6kO+HKfAmV3918qpcegXNeSfIwWsc1qZO
	 s2MVIy6VNvH5LVkuaFFbypvUar1ovWamTFALsz8/32pLniqSqr+UliyjTwEhIrW8fwtt7
	 V/Iuo6g6pTYdo8oiJhHVCBLqlRODs9tj+x6RpnsesP/lZha21PSdkiF+y56LBzmry8u/h
	 EiAA+33tWo+ChZB60D1GPM4WDBf9TUndJDA2QTgPUua+de9dPPUJcInj/7+pyYe56kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389684;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lBqsfOg71Fzzb7hnrX7OU4K0q2rjx4S/KYGsRQhamkU=;
	b=eLwJEcnXans3wKNqFxLuoKVgZ6hFuERHhzSp5ilZSNATvI7pkWQWw5M7Dos1SjN6KYwg
	 j5Qq7e7CPY97p9Tc6o8eEU2Eq8L/ISf5e01bU4OxmBJUjdFiojy5ynFxq5kNM26wRq92I
	 iByPf9abI3l2aaIy3kfkLpXQOi3H3XsiejNMyXKQ2Pm9tse6WgyLg5bTABmebX2cLMSw+
	 c1QbOPL7voU9DRX1xyamYmKuk6DhdoXkNZPvmdnS2/19EyVALqHQiIWSutpybiRJ59xco
	 vr38Oz91ILp04Nk0MdPoBsZFiWC9ZrWJlzbCILK0sVh05dZ9vlbcG5zpTA4jur6mbyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDsANLSK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03361606A33C
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDsANLSK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A291F00936;
	Wed, 16 Dec 2026 02:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389683;
	bh=lBqsfOg71Fzzb7hnrX7OU4K0q2rjx4S/KYGsRQhamkU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lDsANLSK/h05OY+KdgpGM9wmbkG7ioIraxpudareoYdprWCbYcP9BvzftFkJveyXK
	 mtZnaZ6hD1duoFBvwkE+mOr9HdkxNs20fIpC1rhGsXH3s537mK6RSY648nszD+CaYl
	 m8DA7MRQwz6kh4lt5Y6rS6SVmlMV2a3TslJ83i1J6ui/sI4BvxlQ/THYOcP88M5Q4H
	 wh/GqO9s8g8YKoK7rfDGO5xdxPqmo5b8D7vw32oDyfqMEEsiBpz/06POH71HMH+hi9
	 C2YkPxgONtLi/mjs7m46U7an6fl0q/HswvfY2leK2DbtBBaM7e3TpiyVLANGY5cODG
	 A/YPn2wUIdZLA==
Message-ID: <sashiko-outbox-271917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/16] serial: 8250: serialize live RS-485 changes
 with transmission
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-15-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <20261215-submit-serial-8250-fixes-v1-v2-15-db317bdfd2f9@gmail.com>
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
Date: Wed, 16 Dec 2026 02:54:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: TIOCSRS485 rejects sleeping RS-485 GPIOs on 8250
  console ports
--

commit 3798c9253ffdfb989be536d1b465ee0f5d7dbe91
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: serialize live RS-485 changes with transmission

This commit rejects live RS-485 configuration changes while transmission is
active on 8250 ports and defers RS-485 GPIO updates until after the driver
accepts the configuration.

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index 0b588273f9471..86dcb66e64adf 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> @@ -1518,27 +1528,63 @@ static int uart_set_rs485_config(struct tty_struc=
t *tty, struct uart_port *port,
>  	if (ret)
>  		return ret;
>  	uart_sanitize_serial_rs485(port, &rs485);
> -	uart_set_rs485_termination(port, &rs485);
> -	uart_set_rs485_rx_during_tx(port, &rs485);
> +
> +	/* A busy rejection cannot undo a GPIO transition during TX. */
> +	defer_gpios =3D port->quirks & UPQ_RS485_GPIO_AFTER_CONFIG;
> +	if (!defer_gpios)
> +		uart_set_rs485_gpios(port, &rs485);
> =20
>  	scoped_guard(uart_port_lock_irqsave, port) {
> +		if (defer_gpios && (rs485.flags & SER_RS485_ENABLED)) {
> +			u32 changed =3D port->rs485.flags ^ rs485.flags;
> +
> +			/* Disabling RS-485 leaves the pins at their old levels. */
> +			if (!(port->rs485.flags & SER_RS485_ENABLED))
> +				changed =3D SER_RS485_TERMINATE_BUS | SER_RS485_RX_DURING_TX;
> +
> +			set_term =3D port->rs485_term_gpio && (changed & SER_RS485_TERMINATE_=
BUS);
> +			set_rx =3D port->rs485_rx_during_tx_gpio &&
> +				 (changed & SER_RS485_RX_DURING_TX);
> +			gpio_sleep =3D (set_term && gpiod_cansleep(port->rs485_term_gpio)) ||
> +				     (set_rx && gpiod_cansleep(port->rs485_rx_during_tx_gpio));
> +
> +			/* Console writes bypass the start_tx() fence. */
> +			if (gpio_sleep && uart_console(port))
> +				return -EOPNOTSUPP;
> +		}

[Severity: Medium]
Can returning -EOPNOTSUPP here break existing TIOCSRS485 callers on 8250
console ports with a sleeping RS-485 GPIO?

serial8250_apply_quirks() sets UPQ_RS485_GPIO_AFTER_CONFIG on all 8250
ports with software RS-485 and an RS-485 GPIO, including consoles.  When
enabling RS-485 from a disabled state, changed includes both GPIO flags,
so TIOCSRS485 fails even if neither flag is requested.

Previously this succeeded because the GPIOs were updated outside port->lock.
uart_rs485_config() also still applies sleeping GPIOs on console ports at
boot and resume, leaving an asymmetric interface where disabling RS-485
succeeds but re-enabling the same configuration returns -EOPNOTSUPP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com?part=3D15
