Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323709;
	b=SbvxPvicFcPBi/Ye3YnVco8/tUiYC/yUekNDwV5pTnW1NMsRxWBGhqAUBylRSIwxp73S
	 yW12sC7t1KWaK4SnBTT+d2tQ7+IXUqO6rQqMyPKlypY/FlH+lpYfVKMddOkhQEPR6Gcmm
	 oOA15fXLnLbzThRKzqywZEvGSfUv89Qvo/QhcQU3G5vJF+xTbsIhIQxgWQ+AzXsI64NOz
	 tzPxyv5Qt2Sl3kuymNuZMni6PHmKm6CxNJlGYe2RBIcRJiXjTWrARmR/B/3hH+AtQRhJu
	 5kwjduTsZ+QRQRve3ShdnDYoRXlJ1r1Ku93iBRpwXS7zGt8kMaolhn5IntoyrQUO3rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323709;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J4Udb7x0Zgpy59S62aQxthQ3mtuk28hgY0KMGJDOyCU=;
	b=uH+I25VGMtF3Fd4noSoYL9rl9orYvs943oZgk3X+HczHdKL5SNgMvFFf4o48qU0mPznn
	 2CAXW0p/H2NQAkwPTT2hxGCSzZ1TQY5D4XhhcKDtqQJ5zFsfARz6WjA0/Iw16wHo4GAz3
	 i59xf2ffZhKK/OLngBzVd3f/hHT2AzOmqMvhmuvN4YWsK+NR0zsXrYdBhU8sYVjP720NM
	 dptoj7gvCZWKLvJaQR++g/WolufmUkrF/M1PVeUqoRa/r0wTsKqSam2/SkvWm+HN2Ufrh
	 WdpLtcX222SwzLNdeXlGEj48M7/l8ITEHer5NE5whNLet+i4s8YIU9scgziV4kPhAew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Kwy/YCWF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F4C606A31D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kwy/YCWF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BC121F00936;
	Tue, 15 Dec 2026 08:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323709;
	bh=J4Udb7x0Zgpy59S62aQxthQ3mtuk28hgY0KMGJDOyCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kwy/YCWFyNND0+L7i33ANM5EWVfHkVlqj+lBeBo/cPUjqBkh0Yia+u8epOLzSrFIb
	 1mMFCcolr/Qi1qAt7KnsaAU5MyuSVHzQsEVwK6bezJa1quPL26pGj+pu5kape1kAIS
	 t3erGagnIfWEva2TMkx//sOY3nCdeSG1FM7KCBNgeEQ8QkK/ga4mJ4ClXagaTTb3pY
	 zoc1T5PNjY1K41k1UoCNFKrzqJlQmJfTOClpVT78EGl5tkjENIpxmkoA/Q/MtddbLo
	 ftDUB1Q3gEsIeSYWXrM92488FSuKCPKlJA+Q4BC/92N4qOCdMw3tcTJzFAPOv+m5bM
	 ru1sLhA2WYGMQ==
Message-ID: <sashiko-outbox-270220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/16] serial: 8250: keep RS-485 direction through TX
 DMA completion and flush
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-14-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
 <20261215-submit-serial-8250-fixes-v1-v1-14-3bdc9adf25a1@gmail.com>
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
Date: Tue, 15 Dec 2026 08:35:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250_dma: bypassing UART_BUG_TXEN leaves RS-485 stuck
  in TX
--

commit 595b604cc2f04ded9db36a28d7aa8ab444589ed2
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: keep RS-485 direction through TX DMA completion and flush

This commit delays RS-485 TX stop until TX DMA finishes or is synchronized
in a workqueue after an asynchronous flush, routes DMA restarts through
start_tx(), and updates OMAP DMA and register-restore handling for software
RS-485.

> diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/825=
0.h
> index b866ecef39886..59b37f7ec6f8b 100644
> --- a/drivers/tty/serial/8250/8250.h
> +++ b/drivers/tty/serial/8250/8250.h

[ ... ]

> @@ -394,7 +399,39 @@ static inline bool serial8250_tx_dma_running(struct =
uart_8250_port *p)

[ ... ]

> +/* Called with the port locked after DMA completion or cancellation. */
> +static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
> +					     bool force_thri)
> +{

[ ... ]

> +	if (p->dma->tx_dma(p) || (force_thri && !p->dma->tx_running))
> +		serial8250_set_THRI(p);
> +}

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 48f0bc0e3a56c..b867ab1570ded 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> @@ -117,7 +114,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
>  	}
> =20
>  	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
> -		/* We have been called from __dma_tx_complete() */
> +		/* A delayed start can expire after TX is stopped or emptied. */
> +		if (p->em485)
> +			serial8250_set_THRI(p);
>  		return 0;
>  	}

[Severity: Medium]
Can calling serial8250_set_THRI() directly here and in
serial8250_tx_dma_restart() leave a UART_BUG_TXEN port stuck in RS-485
transmit mode?

On generic 8250 DMA ports where serial8250_iir_txen_test() sets
UART_BUG_TXEN, enabling UART_IER_THRI while UART_LSR_THRE is already
asserted does not raise a THRE interrupt. The workaround in __start_tx()
only runs when up->dma->tx_dma(up) returns non-zero.

When a delayed RS-485 start expires after TX is stopped or emptied,
UART_LSR_THRE is already set; serial8250_tx_dma() enables THRI and returns
0, so __start_tx() skips the workaround. The same happens in
serial8250_tx_dma_restart() after dmaengine_synchronize() lets TX drain.

Without a THRE interrupt, __stop_tx() never runs, leaving the port in
transmit mode with RTS asserted and half-duplex RX interrupts disabled until
the next transmit. Applying the UART_BUG_TXEN fallback after
serial8250_set_THRI() in both paths would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com?part=3D14
