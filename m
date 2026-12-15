Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323605;
	b=HAVdMsdQp3M0LtsWW2ra4ddlO71C2lgM89RnuaPq1Grys8SR7b48fUDtpglgzLt/MU0V
	 8HJsEsZV2eK/pQ2ye/MRjiy5s6PXbwviupCiviqpEzGeHQ9MGIxU6oifIG1yo/iYXex0v
	 yznvNJNV6np+Y83aJMgptQnDa00nvaGFX+jpvuBeonx+gN0AdIdMge86IpJcBM2l38C0y
	 QLPkYk7ab6hG1PGvJ0iCAJJzLO/2V+Bw8fJziLFhXZOJQxd5EUzpRWbMvC3f36rF27j9l
	 SCKHhFt6gEAzTQ7tvRm7GCqvrLJBh8GorzCTnqXrW/4dQt6+cX0L/uZBhZBxU8ohaEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/jBhCQjiQTzRcQKJgd9+Q7C49ljWKTpwfuZkVryXVQ8=;
	b=hVkLsi6vnfs6iZggTwNbXpkpgEjkZf6NwI8LqpRuG/noHinwDSaclafIGPORROiYjfQ+
	 x4BbkR5r6Z6ScVF7Y68Hc8foTx0vcKJxiQN8u4vk2S3LS5LUBjD9bd0RoMt+1duFCu05A
	 eFRdtHWFWsE0Bx3PPFIip12Bpj8Hl+TgqYahtxn9niFriOR9exltoDXNwWVMH1kEexhb2
	 Yiaalxep+rzdqby/NL6S2zTslXssGGBpfgP8YP89JeFzXSRSsPnWoNi5bD7m57fH30k0q
	 0vJYHf/23zOaaSqhNHvmXZrPrYCPrGw4I41QJQJ3ZMwK+Sh2lNEIbmssSXfWtkyM1iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZVuQdAX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540C1606A31D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZVuQdAX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F265F1F00936;
	Tue, 15 Dec 2026 08:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323605;
	bh=/jBhCQjiQTzRcQKJgd9+Q7C49ljWKTpwfuZkVryXVQ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YZVuQdAX80Xaqa+ADrOz5FT7Uajq6sxl3fexBvPWSoqx+VZCFxkVL1ZNnqcyvm9ZE
	 7F6HjOixWmop104DwDXH+RYVHR73FXP6VyHEehL2wTME6sRgZ+KhalM64nTS5gUZG8
	 DK6xZf5PyGv2PDhKtj68z9JbD+p42hWaJTQrChrLmoRkyS8zCJMbnhrmMSLfMn4dlr
	 2p7l/kwuxVJbjniUfmK3F4w5qY7k4CAqqVOH2kv8Fbgdn7AwIXpMS3i8RkpEnmssgE
	 j6yKvFQxMFJxabt5+cYxPXi1LrBz940gcYEqTLhJtHrRaXhJXwf2JR6PyJ5ONnR1oj
	 +Rp0Z7b7iceXA==
Message-ID: <sashiko-outbox-270216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/16] serial: 8250: release the transmit PM reference
 on shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-16-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
 <20261215-submit-serial-8250-fixes-v1-v1-16-3bdc9adf25a1@gmail.com>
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
Date: Tue, 15 Dec 2026 08:33:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] serial: 8250: long uninterruptible sleep in
  serial8250_em485_drain()
--

commit c30e01b896f5117b8fffc1b2e17e2aef9043f749
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: release the transmit PM reference on shutdown

This commit blocks new transmit activity and cancels RS-485 timers during
8250 port shutdown so any remaining transmit runtime PM reference is
released and active RS-485 transmissions drain before resetting the FIFOs.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 7639256278875..5b1def7f72850 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> +static ktime_t serial8250_em485_drain(struct uart_8250_port *up)
> +{
> +	unsigned long timeout =3D jiffies + 2 * uart_fifo_timeout(&up->port);
> +	u64 delay;
> +
> +	/* As in uart_wait_until_sent(), bound the wait for a stuck UART. */
> +	for (;;) {
> +		scoped_guard(uart_port_lock_irqsave, &up->port) {
> +			if (serial8250_em485_stop_delay(up, &delay) ||
> +			    time_after_eq(jiffies, timeout))
> +				return ktime_add_ns(ktime_get(), delay);
> +		}
> +		usleep_range(1000, 2000);
> +	}
>  }

[Severity: High]
Can serial8250_em485_drain() sleep uninterruptibly for minutes during port
shutdown while holding tty_lock(tty) and port->mutex?

An unprivileged user with an open tty can enable software RS-485 via
TIOCSRS485, set a low baud rate with TCSETS2 (down to port->uartclk / 16 /
UART_DIV_MAX), fill the TX FIFO, and trigger shutdown via hangup or close()
with SIGKILL.  At low baud rates, 2 * uart_fifo_timeout() reaches minutes.

Unlike uart_wait_until_sent(), this loop uses TASK_UNINTERRUPTIBLE with no
signal check or upper cap.  It stalls system_wq in uart_hangup(), leaves
killed closing tasks unkillable, triggers hung-task warnings, and bypasses
uart_suspend_port()'s 30 ms drain cap during suspend.

Should the drain timeout be capped to a short upper bound?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com?part=3D16
