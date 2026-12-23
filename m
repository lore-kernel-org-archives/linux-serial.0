Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998128;
	b=Rn5N2inGCBudlxcD4bLvISSwkFjqaZnhQkvbEay4lJjA+CpiZ/QjX+9agid14e3pPiAo
	 6CWM8PuKFyv63CeRFjCYb5xWV5IYsszwVPiB9UC0tFM5uMUlj9qRx11XhuAhVdySRJw5M
	 VbSPWmJldvekGYE1BDwwFtUw2QM1LPFgiPVAinjxZoyApjPfulrBwhXc0RLIgmAoQJtbc
	 jhvjNgyyytkTXeMtErr2k2d4sr8asakvYOTl84MyzKDm9YWlnRPWzOGKbfBKZc5FTyklC
	 kpWSDAxPOkaakdDrvOjeIuCTJfTNP1I+TmjxyXoQp+LNENAnVtaMRuiBOTAZlwNq/6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QtGyXk96iBI+eZNBozHK+ZsaR6VShcri2l8GCqlXusg=;
	b=I0+Zor/ioc/Hdr0L3LlyDGz8WAmHfNr1DoNgkjyDn0zXveJDmpUu8FS17DTJ7c1KF2SV
	 eeIq2aQTLAPMYx/85Vwv9XvVHMNKZwYWsx3h7yIJVYWo+b2bJ2EAXLtVrS+IIYjq1KDHl
	 /t21LEp8Ffu4/0mOfOo7zkDSJBBbyK84nvtoOfzc1JtvRhU6jpB+IqkeDzX31sWP5AvzG
	 /PYbM/56g6IVADDR039cees3Tmt5uklczm/0kzk1phjjQ9tqhPNRQ46J6muTVswMoZUnA
	 njF7Plix+s4/LzF7m1w3+LLsiGGQVlrrZj79/MSfsnB1XcmPzO4DzSzLF/UFUUBvQpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9uXmXwb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3CE606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9uXmXwb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC5E71F000D9;
	Wed, 23 Dec 2026 03:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998127;
	bh=QtGyXk96iBI+eZNBozHK+ZsaR6VShcri2l8GCqlXusg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R9uXmXwbC7YtsNRjwpVhOV4hlMgltBvRReYpfxnka19Sh/j1DQAlYcV/c1ahxeqLX
	 zUYQvqSE+dxpGy2+eznX37nc6E9TnENc0QNO91/NqiT0BKlDBWo+0p3wupikFpdd0p
	 yeT2zR1mPxG6hURoV25batMhPwnG0qdVfhqzS+WXqDMyDvfl7CS/Wsx053IWljk5TP
	 Id4pTT5ITn7290bV4tloPpRHKVXQBYZgN3qtOoeO41VEsbfsCPO6aOpm1Yw2nxt2g2
	 NFMUbLnztzkt8gCuJogfU/LSKTM7KBl97y0iGNUidEMWsngLNgQ8zcL1DTQHNSyqt4
	 2mAljH5bZ5Ngw==
Message-ID: <sashiko-outbox-285419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 06/26] serial: 8250: share TX DMA submission and
 completion with OMAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-6-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-6-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 03:55:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250_omap: omap_8250_dma_handle_irq() leaves tx_err
  set after PIO
--

commit 3e3c5f5d5470008f4f0750f48ae0e624fd1ad971
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: share TX DMA submission and completion with OMAP

This commit extracts serial8250_tx_dma_submit() and shares
serial8250_tx_dma_callback() between the generic 8250 DMA code and
8250_omap.  It also syncs the TX buffer before dmaengine_submit(),
handles dma_submit_error(), and uses tx_err to defer PIO fallback to
the next THRE interrupt when OMAP writes a kick byte and DMA
submission fails.

> diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/825=
0/8250_omap.c
> index 649db95daa9cf..b88e0db5718ac 100644
> --- a/drivers/tty/serial/8250/8250_omap.c
> +++ b/drivers/tty/serial/8250/8250_omap.c

[ ... ]

> @@ -1339,7 +1302,8 @@ static int omap_8250_dma_handle_irq(struct uart_por=
t *port)
>  	serial8250_modem_status(up);
>  	/* RS-485 can leave THRI enabled until the shifter is empty. */
>  	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
> -		if (uart_tx_stopped(port) ||
> +		/* Give a failed DMA submission one full PIO refill before retry. */
> +		if (up->dma->tx_err || uart_tx_stopped(port) ||
>  		    kfifo_is_empty(&port->state->port.xmit_fifo)) {
>  			up->dma->tx_err =3D 0;
>  			serial8250_tx_chars(up);

[Severity: Medium]
Can the else branch of omap_8250_dma_handle_irq() leave up->dma->tx_err
set after running serial8250_tx_chars()?

When omap_8250_tx_dma() fails without writing a kick byte (for example
on ports without OMAP_DMA_TX_KICK, or when port->x_char is pending), it
sets dma->tx_err =3D 1 and returns an error.  The else branch then
immediately calls serial8250_tx_chars() without clearing up->dma->tx_err.

On the next THRE interrupt, up->dma->tx_err is still set, so the handler
runs serial8250_tx_chars() a second time instead of retrying DMA.  When
CONFIG_PM is disabled and that first PIO pass empties xmit_fifo,
__stop_tx() clears THRI with up->dma->tx_err stuck at 1 across idle.

Clearing up->dma->tx_err when falling back to serial8250_tx_chars() in
the else branch would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D6
