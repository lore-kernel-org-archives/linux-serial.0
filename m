Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744398;
	b=VlVMoXbBpyfnOqrvveeIm/McwjWvjG4ayJUJOeEd7rvYPabh6CLma4kVU2Hpbn6awL0K
	 f5CDrFAAXKvTC2yFVDvFqm1drHENFSGw++IRAF6nsN64ix36qKlOpcsM26u8ZLl/0/Aar
	 G+a62V5Ut8YJMzHchJd0KGIOVrEXbcdJXXOq7YevhcxI3RajfYxpOGQT/5t1vQZsYabwm
	 0JBLk3pA2QCfGyq60PgJd74F+VhsaUdKoTWom1T9Mzy+PKuQ8gl5UDQ19VqKGK5QfDjzy
	 IyJva0mUccpRqgSLJSs6iMUK1qeoL4p57ncmPxHeiQPHqD1HNOiVi82RH+bUe5g3YlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UVVw0G2C7YzYlJs6Oc2lCUWP0gmN1aIjXYQ4ZM3DwVI=;
	b=Sb+bSBozYr44H9YN1Q10i5uqas3M1nyOljP2ayZYKtPcB0slFWhVrX2UZ8TWoNdvU8Gk
	 OXbSiacIAF/JkKptWsHVHz3k9H9Co8OG1IBCQjwGPbAfMGTA70a1I4sYhWtrihcW7A4QU
	 Fg3KeYuX386ufHUJuIRRfqZiHtYlE/zciRha8kefA6MUE5FPa/LlZop32ec1oX1g0UdbM
	 ez3HorFGy6crVkdutqpYM8iaNEzOu0J4YSiZfUfakFNJ49iuOZWWMJuuvUwRQ25dh/nPI
	 s90vZPE4uLD8O3xgP+yXpHopTlcf86rPYJm7onpvC55qtvZwWExsBzqoUit32szrsrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hlgnrU/J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB32606A31D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 15:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlgnrU/J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EEA21F0092B;
	Tue,  8 Dec 2026 15:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744398;
	bh=UVVw0G2C7YzYlJs6Oc2lCUWP0gmN1aIjXYQ4ZM3DwVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hlgnrU/Jgepw9fXgnJMAusyFs2ZeagBwBedsPsfRo5rgxfMoyb1cI2Yp2b6S0ATKI
	 rZKkCSJZPBaKCRn8TdYAzWMmR4MaBaoxig31CG9Fa7Ip3A/zN5x2XLQu3ezGloprlS
	 rO3G32TaXLpkZb/Gsl/GK7ImT0c8OeLHW7CPkWQPM4AzRH2beBaUfAn5c8vio5wqCz
	 6ImbSfrU8zFNQRG7Yc/o6dfbXvTr1ENfa8tnEQxx5zA86nNoJcavVysg2ul4NUK0uR
	 1417tcvGJNHzge4kQD8/peiOOwDopPDRaEKkKq00bO4N9pOJjNc5QRq+rSaiEjSQEK
	 WyirMfz1VODHA==
Message-ID: <sashiko-outbox-256925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] serial: 8250_of: set UART_CAP_NOTEMT for the RS485
 emulation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicolas Thibert" <nithibert@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261208152059.1280771-1-nithibert@gmail.com>
References: <20261208152059.1280771-1-nithibert@gmail.com>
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
Date: Tue, 08 Dec 2026 15:39:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250_of: capabilities data race in
  of_platform_serial_rs485_config()
--

commit 7b74106d84fa61d0f7b3de8915133a5a5a66722b
Author: Nicolas Thibert <nithibert@gmail.com>

serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation

This commit wraps serial8250_em485_config() in a new
of_platform_serial_rs485_config() callback that sets UART_CAP_NOTEMT in
up->capabilities so that software RS485 emulation releases the direction
line one frame time after THRE instead of waiting for a TEMT interrupt.

> diff --git a/drivers/tty/serial/8250/8250_of.c b/drivers/tty/serial/8250/=
8250_of.c
> index b41ca604083f6..cd559a4205810 100644
> --- a/drivers/tty/serial/8250/8250_of.c
> +++ b/drivers/tty/serial/8250/8250_of.c
> @@ -116,6 +116,20 @@ static int lpc32xx_handle_irq(struct uart_port *port)
>  	return 1;
>  }
> =20
> +/*
> + * A 16550 has no interrupt on TEMT: tell em485 to release the RS485
> + * direction one frame time after THRE instead of waiting for TEMT.
> + * Called with the port lock held, also before the port is published.
> + */
> +static int of_platform_serial_rs485_config(struct uart_port *port,
> +					   struct ktermios *termios,
> +					   struct serial_rs485 *rs485)
> +{
> +	up_to_u8250p(port)->capabilities |=3D UART_CAP_NOTEMT;
> +
> +	return serial8250_em485_config(port, termios, rs485);
> +}

[Severity: Medium]
Can this cause a data race on up->capabilities?

of_platform_serial_rs485_config() runs on every TIOCSRS485 ioctl on a
live port and unconditionally writes up->capabilities under port->lock.
Concurrently, serial8250_em485_handle_stop_tx() calls
serial8250_rpm_get() before taking port->lock:

CPU0                                CPU1 (<hrtimer>)
uart_set_rs485_config()
  uart_port_lock_irq(port)
  of_platform_serial_rs485_config()
                                    serial8250_em485_handle_stop_tx()
                                      serial8250_rpm_get(p)
    up->capabilities |=3D ...             p->capabilities & UART_CAP_RPM
                                          <-- data race
                                      uart_port_lock_irqsave(&p->port)

This triggers a KCSAN data-race warning whenever TIOCSRS485 races with
the RS485 stop_tx_timer hrtimer, and violates the assumption that
up->capabilities is immutable after port registration.

Setting UART_CAP_NOTEMT during port setup before the port is published
would avoid mutating up->capabilities on a live port.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208152059.1280=
771-1-nithibert@gmail.com?part=3D1
