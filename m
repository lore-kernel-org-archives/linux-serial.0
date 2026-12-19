Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655965;
	b=lRllmVEQ+l7p/JwezCWqAjTWwC9MArILz7dr+s0p4yKVmAfk8feQGOIqMsr2iK26nBo0
	 scITZ9d5X6UuZ8ARIQLFN1iVXMG3P9L/63Wa9t2NzpS0yPHpcE4zg26wITTB7nfv51Fok
	 8ZFwgkwmG8lJ6pOyj8oqrDocYfBBq38euPffRI730j56DSTGhnG7jKcAM2bcMkhnkgTpn
	 H6ER4N+bE2Fj9QFmowmquCno50wpqNbuaDW5NLMcTkFdGo0/9lFvzT03jkdTE/U0sW6VE
	 qkdbtZbYG7QYCGakgo0hYsulVfhRELRPjFj2BhTm6sXHP2QutFCPIi2Vucp+UT36u0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=30kipEMLzca2H1cl1RJwe97kLeakUhZ7MHvos0aX87s=;
	b=bWuwoqBQCy4pHw3kUq+3uiMmxcX2omTGX24KV3xXcEeIYQ1HeDcuwxa3GxrtIcO+dTXv
	 W2UU4LQ523MXGPAOmA4pdk4ZaUirF7HNpkKQSAh9lBeOyRY9M5OEQMZmPJqi4NLYCo2y4
	 /vpRIwHp5UYjWsU/Y7Q2pcV683uGBfwklPXOfDGXNdyRYwa/g9NoyFcFhZsEDL6cBLlJt
	 EIQuuIrsnxWQdz/b45MseBHUDM0rIhRzp4Jcw/BlJy0vmWDVla1OOwxCM/WHIgwrNMesV
	 NLC0N+d2jDZQciVfeKpcBr0GynLOyLswBHCsbLoQFQgMEeOuVvJHpp3EwHAWmieYmpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQihWl6S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96441606A32D;
	Sat, 19 Dec 2026 04:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQihWl6S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5E751F000D9;
	Sat, 19 Dec 2026 04:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655965;
	bh=30kipEMLzca2H1cl1RJwe97kLeakUhZ7MHvos0aX87s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FQihWl6SKppyKNa05qv6v89Jy4nl0UVKAOpHKK1J2gIc8OcLDi8AwlDehEYXJUZaL
	 Tfm62jqTE91B/0uu5DpFiowerlYznoZccdjqZ92hgkCFN7uTrnVHUDiXoPxnMUNwMc
	 qxl7QciEHzdreW8LmwinWotK1Rr8tjqcXQQ6ceSwAfrE3LIfwmzXLMxWjjs1fixxmF
	 WvJwYyDtKt3PiIRVQ2/jSHGjSaRTrNOGVKDbOW3o3XByk0xqktNm1IL8FJ7lIm7q1m
	 /PudhnXCjLorIo48mB4SHhx6vdDyz4LBsqQG6sqN3LBOeF+c/VszrecdKw80wIR5Nt
	 s3tTf8Zne65PQ==
Message-ID: <sashiko-outbox-279014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 04/15] serial: 8250: keep RS-485 direction through
 TX DMA completion and flush
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-4-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
 <20261218-submit-serial-8250-dma-cancel-v1-v18-4-02f62c3f636f@gmail.com>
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
Date: Sat, 19 Dec 2026 04:52:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250_dw: dw8250_restore_pending() drops RS-485 RTS on
  busy UART
--

commit 3c0363a8aead326bfc83c46dff8b67f8b6b23fbe
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: keep RS-485 direction through TX DMA completion and flush

This commit synchronizes cancelled TX DMA transfers before changing RS-485
direction or restarting transmission, and adds a finish_tx_dma() hook to
replay deferred register updates on OMAP and DesignWare UARTs.

> diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/=
8250_dw.c
> index 0723f224aae63..d795a8f0bebe0 100644
> --- a/drivers/tty/serial/8250/8250_dw.c
> +++ b/drivers/tty/serial/8250/8250_dw.c

[ ... ]

> @@ -227,6 +233,18 @@ static void dw8250_set_divisor(struct uart_port *p, =
unsigned int baud,
>  	dw8250_idle_exit(p);
>  }
> =20
> +static void dw8250_restore_pending(struct uart_8250_port *up)
> +{
> +	struct uart_port *p =3D &up->port;
> +	struct dw8250_data *d =3D to_dw8250_data(p->private_data);
> +
> +	if (d->lcr_pending) {
> +		serial_port_out(p, UART_LCR, up->lcr);
> +		if (!((serial_port_in(p, UART_LCR) ^ up->lcr) & ~UART_LCR_SPAR))
> +			d->lcr_pending =3D false;
> +	}
> +}

[Severity: Medium]
Can dw8250_restore_pending() drop RS-485 RTS while the port is still
transmitting?

serial8250_tx_dma_restart() calls finish_tx_dma() with em485->tx_stopped
still false.  If DW_UART_USR_BUSY is set when UART_LCR is written,
dw8250_check_lcr() runs dw8250_idle_enter() and dw8250_idle_exit(),
overwriting UART_MCR from up->mcr:

drivers/tty/serial/8250/8250_dw.c:dw8250_idle_exit() {
	...
	serial_port_out(p, UART_MCR, up->mcr);
	...
}

Because serial8250_em485_start_tx() sets UART_MCR_RTS without updating
up->mcr, this clears RTS in hardware.  start_tx_rs485() then sees
em485->tx_stopped is false and skips rs485_start_tx(), so the next RS-485
transfer runs with the transceiver disabled.

Saving and restoring the live UART_MCR value across dw8250_idle_enter()
and dw8250_idle_exit() would preserve the active RS-485 RTS state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-submit-ser=
ial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com?part=3D4
