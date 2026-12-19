Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708946;
	b=d27/tw6qmrTMNXCGgMeZwHb1VjVGS67xE71gC/mCvapd4ZciMHYeU8SopAu3SvR3jzoS
	 kKfeSPiLdayBHDzyaB+LM6hqpkY47kQ5vqIu0D7pQXBpFnC99exuFNzig9o2JchKfsT6z
	 L/3cMnCd/tOg5Mrshnc3IiY6NaiseswLi2Cc0t4DW8KmP22EaWHFKNBctdAc2+Pu15Zs5
	 KbNP6V2/JQ6nSnLIxgn0JWfDV17ae10M2jjBUFra2T3enjYjJZ/tMg+wJi4OWwVZj/BcY
	 a9Hp5LtWYl6qsKFOi03Oto9ti6OUT+xiAx7FFeg+80aRkc59N+gldl/Oqevy6oFK8nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708946;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qSpiXwcmc51wqQ1wUKYWvvO3yho1k0C++UBGX9Yzx90=;
	b=NqXAazc+VKYBySarefsTjTPfqOo6vGS3+bWyQfgrjsKIYJtpKOfFfCdUhMPgxgRaqy8n
	 MLJiH+NixF3LHDhv3IJWCoRRk9Z6HveUAvUQnVBDQBVhxtAXzkb3jslSrBV79WhltI9Fz
	 N+1vkH3PigqAHVs3VWUNjgJnx/SVTj+sQlh4WG4YXsr///QoA+R50cKSbbwSdeeUBTIyy
	 B+MWM60oXF+OsTkOpSEyXuae0NRSRyNyu/F1NEObZqJxoOKFw9UrToUj23DFLJJ/3UIil
	 BqyJzB9IzgqRY+7BS54LgRg2DAUuQGLZT1xMSATeO//wFdEL5srXqj1+xXRmsynpTqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhpVOsje;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0A1606A32F
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 19:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhpVOsje
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FE071F000DA;
	Sat, 19 Dec 2026 19:35:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797708946;
	bh=qSpiXwcmc51wqQ1wUKYWvvO3yho1k0C++UBGX9Yzx90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AhpVOsjey8Siqk2mKCHDPsZVp/EQdphFqLHzbHxK7fyiuTgS/LqdGGhT0ddbIp/rn
	 cCIWbWxPMS3ln+x9e3eFxcTZHqVJVq+/8sybWlkxl45D/AWnIBkSEZB6aJtoYbmDL1
	 w2gCh+U1gKvxzCsvSYC2olrdwVfZzpWDzKobTjZhHB3KOk6VIIdFSoczcXn4ckXet+
	 gMJOzDCS7D+cNFFk0V8pQmGXS+dv3AANrOZgGGC+mUnJ7tEur+Gxg4cBQyp3xeNqR+
	 9C+/zpZd8vLEJVvW3ykU5pHXjL70DxAePZ4XULxYrj5xmjcOKGZ6sdVRJJ03A1Em0X
	 0yvvLRnc4MZvQ==
Message-ID: <sashiko-outbox-279795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 1/2] serial: 8250: do not enable auto flow
 control when RTS/CTS are GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SW1yZSBWw6FyYWRp?= <varadi@v-m.hu>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261219192433.98708-2-varadi@v-m.hu>
References: <20261219192433.98708-1-varadi@v-m.hu>
 <20261219192433.98708-2-varadi@v-m.hu>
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
Date: Sat, 19 Dec 2026 19:35:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] serial: 8250: dw8250_do_set_termios() unconditionally sets
  UPSTAT_AUTOCTS
--

commit 4b8a323b24e526fcbd28b59d4c0c04f20b242cc3
Author: Imre V=C3=A1radi <varadi@v-m.hu>

serial: 8250: do not enable auto flow control when RTS/CTS are GPIOs

This commit skips setting UART_MCR_AFE in serial8250_set_afe() when RTS or
CTS is backed by a GPIO, so flow control falls back to the serial core
software path.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 5647ea54d5855..b12aac3d1fedb 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c
> @@ -2717,7 +2717,15 @@ static void serial8250_set_afe(struct uart_port *p=
ort, struct ktermios *termios)
>  		return;
> =20
>  	up->mcr &=3D ~UART_MCR_AFE;
> -	if (termios->c_cflag & CRTSCTS)
> +	/*
> +	 * MCR-based auto flow control acts on the native RTS/CTS pins. Leave
> +	 * it off if RTS or CTS is a GPIO: the native pin may be unused or
> +	 * muxed elsewhere, and an inactive native CTS would stop the
> +	 * transmitter. The serial core then handles flow control in software.
> +	 */
> +	if ((termios->c_cflag & CRTSCTS) &&
> +	    !mctrl_gpio_to_gpiod(up->gpios, UART_GPIO_RTS) &&
> +	    !mctrl_gpio_to_gpiod(up->gpios, UART_GPIO_CTS))
>  		up->mcr |=3D UART_MCR_AFE;
>  }

[Severity: High]
Does this leave UPSTAT_AUTOCTS set on DesignWare 8250 ports even when
UART_MCR_AFE is not enabled?

dw8250_do_set_termios() sets UPSTAT_AUTOCTS unconditionally on CRTSCTS
before calling serial8250_do_set_termios():

drivers/tty/serial/8250/8250_dwlib.c:dw8250_do_set_termios() {
	p->status &=3D ~UPSTAT_AUTOCTS;
	if (termios->c_cflag & CRTSCTS)
		p->status |=3D UPSTAT_AUTOCTS;

	serial8250_do_set_termios(p, termios, old);
    ...
}

On a DesignWare 8250 port with UART_CAP_AFE and rts-gpios or cts-gpios
(e.g. rk3399-puma-haikou.dts), UART_MCR_AFE stays clear while UPSTAT_AUTOCTS
stays set.  Because uart_softcts_mode() returns false when UPSTAT_AUTOCTS is
set, CTS flow control ends up disabled in both hardware and software.

In addition, serial8250_handle_irq_locked() checks UPSTAT_AUTOCTS to skip
draining the RX FIFO when RX interrupts are disabled, assuming hardware
auto flow control is active.

Setting UPSTAT_AUTOCTS in dw8250_do_set_termios() only after
serial8250_do_set_termios() returns and only when UART_MCR_AFE is set in
up->mcr (as brcmstb_set_termios() does) would keep the two in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219192433.9870=
8-1-varadi@v-m.hu?part=3D1
