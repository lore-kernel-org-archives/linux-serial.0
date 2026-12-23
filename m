Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998785;
	b=aVZkgKOzNptjtcMHhgsgCzp9m1aBfIIwsYuwaVxnyDda/FTqmEy7bbvHKnS3uGjd6P4o
	 GtIv425GVgumuAet+SeDM9vExAe5rwYCM4tjHXSj/oPHajtX/jQOsLGFVvBSFS29u9svv
	 TDArEXv6m1G2mIMPgxu9LM1wHUjSjPacRP2vDaEBo6gtA1i4BC0VJDlVf5i1vyretHTfT
	 uZQa4aWPw/7bA2N7d2KBjxVXHVjHA8UegMyRnPv3M2rxqmbbIn/e4iY1RCtnMvtSl7NBd
	 x8CuMVrDHBArZo/6FXfKZCn/DiV4/9ANXoQ4zJ0hTsUlTCu+FLHZiBETRsvpd3eioSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ixRBRUMxBCeqNt0ubTiqEnu1l35XeEpBophl6fmTFuY=;
	b=wz/BC0VGFYApgkx3a3Hl2BpWbIEouIohmmxLaNbjddmzeastgHvZo23LrG709IOapWNA
	 X9sl3X4EQoY4had6FWilGFxqAjv5W4CmHyo8gMNKLAJINiCRu0WnWBWgIW1Y9NJqWXIe0
	 o2uNwTpGOQF/iymwF4bS2Qj7L5WFft9r3SqSeB41VPs8c44Xrycr+aFARugdfW0s3x4Ld
	 VY4dR2OJGa//yGWXe5red8YoZcqB9vR4Mdmd/+UXQb6O9t7Z/4TtPSrM8fJiz+VInndaX
	 MJyyErs0F1hWlNvMiBgQswS183PewUmxw6DdRiF37wELXW1THHh0pOjbsi5PJ1ETuvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaIFruMT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B991606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 04:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaIFruMT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6AB71F000D9;
	Wed, 23 Dec 2026 04:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998784;
	bh=ixRBRUMxBCeqNt0ubTiqEnu1l35XeEpBophl6fmTFuY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IaIFruMTQ1HWdzSTsxuCY+Ty1n38AXLhk3FyhW5iuP03xTMdYJPe5FoduW8ccVxhd
	 iHc/eISZ3B1PAr/AMFYySyY8yguPI0md7aF7rIZ8VGAktfo6lz3kVJIOQb8Rr6FnDQ
	 KcTi7O1Zb7fHIrydU11v/j95Btp4Xs5rMpLiAn0M9r0Q9cXIGgjsIeLoCfPtKs1gZd
	 yhJemGy8/NsPZN5pWCTOESrpsOBfyZnTOo2TOX6aqD0BK+aRMWlpGayLRaaB0WWl72
	 oSH6MURNncg2yFgx7r/aqERLh3P4m3eMAgSar8fw67Eaj2ULsARkXnieipMZubKGNC
	 yEzaWfEoQy2aw==
Message-ID: <sashiko-outbox-285435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 16/26] serial: 8250_omap: bound automatic CTS
 transfers by free FIFO space
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-16-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-16-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:06:24 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] serial: 8250_omap: bounding CRTSCTS TX DMA causes severe
  IRQ/DMA regression
- [High] serial: 8250_omap: unimplemented UART_OMAP_TX_LVL read on
  OMAP2/OMAP3
- [Medium] serial: 8250_omap: unconditional serial_lsr_in() drops RX LSR
  error flags
- [Medium] serial: 8250_omap: retry_dma clears pending dma->tx_err PIO
  fallback
--

commit f465d864f006fb4a318119835b5c0f5770056108
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_omap: bound automatic CTS transfers by free FIFO space

This commit limits TX DMA descriptors to free TX FIFO space when
automatic CTS is enabled, returns -EAGAIN to retry on THRE without
falling back to PIO, and re-reads UART_LSR after modem-status handling.

> diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/825=
0/8250_omap.c
> index f32d60c6a0d0f..d109703ee13f8 100644
> --- a/drivers/tty/serial/8250/8250_omap.c
> +++ b/drivers/tty/serial/8250/8250_omap.c

[ ... ]

> @@ -1301,37 +1302,35 @@ static int omap_8250_tx_dma(struct uart_8250_port=
 *p)
>  		 * Let serial8250_tx_chars() finish a PIO retry, switch
>  		 * RS-485 direction or release the TX runtime PM reference.
>  		 */
> -		if (dma->tx_err || p->em485 || (p->capabilities & UART_CAP_RPM)) {
> -			ret =3D -EBUSY;
> -			goto err;
> -		}
> +		if (dma->tx_err || p->em485 || (p->capabilities & UART_CAP_RPM))
> +			goto retry_dma;
>  		serial8250_clear_THRI(p);
>  		return 0;
>  	}
> =20
> +	/*
> +	 * With automatic CTS the FIFO may stop draining at any time. Fit
> +	 * the whole transfer, including the kick, in the space available
> +	 * now so that completion can apply a request to disable CTS.
> +	 */
> +	if ((priv->habit & OMAP_DMA_TX_KICK) || (priv->efr & UART_EFR_CTS)) {
> +		unsigned int used =3D serial_in(p, UART_OMAP_TX_LVL);
> +
> +		if (used >=3D p->tx_loadsz)
> +			goto retry_dma;
> +		if (priv->efr & UART_EFR_CTS)
> +			count =3D p->tx_loadsz - used;
> +	}

[Severity: High]
Can this read an unimplemented UART_OMAP_TX_LVL register on OMAP2 and
OMAP3?

Previously UART_OMAP_TX_LVL was only read when OMAP_DMA_TX_KICK was set
(AM335x/AM437x).  Legacy OMAP2/OMAP3 UARTs (MVR scheme 0 in
omap_serial_fill_features_erratas()) do not implement TXFIFO_LVL, yet
ti,omap2-uart and ti,omap3-uart enable SDMA in-tree and set UPF_HARD_FLOW
in omap8250_probe().  Enabling CRTSCTS will read past CFPS and either
return a bogus level (stalling TX in a THRE loop or overfilling the FIFO)
or trigger an interconnect error.

Gating the UART_OMAP_TX_LVL read on MVR scheme 1 and falling back to
UART_LSR_THRE on legacy ports would avoid accessing the missing register.

>  	if (priv->habit & OMAP_DMA_TX_KICK) {
>  		unsigned char c;
> -		u8 tx_lvl;
> =20
>  		/*
> -		 * We need to put the first byte into the FIFO in order to start
> -		 * the DMA transfer. For transfers smaller than four bytes we
> -		 * don't bother doing DMA at all. It seem not matter if there
> -		 * are still bytes in the FIFO from the last transfer (in case
> -		 * we got here directly from serial8250_tx_dma_callback()). Bytes
> -		 * leaving the FIFO seem not to trigger the DMA transfer. It is
> -		 * really the byte that we put into the FIFO.
> -		 * If the FIFO is already full then we most likely got here from
> -		 * serial8250_tx_dma_callback(). And this means the DMA engine
> -		 * just completed its work. We don't have to wait the complete
> -		 * 86us at 115200,8n1 but around 60us (not to mention lower
> -		 * baudrates). So in that case we take the interrupt and try
> -		 * again with an empty FIFO.
> +		 * Writing the first byte triggers DMA. Wait for THRE if fewer than
> +		 * four bytes fit in the FIFO, or use PIO for short writes.
>  		 */
> -		tx_lvl =3D serial_in(p, UART_OMAP_TX_LVL);
> -		if (tx_lvl =3D=3D p->tx_loadsz) {
> -			ret =3D -EBUSY;
> -			goto err;
> +		if (count < 4) {
> +			goto retry_dma;
>  		}

[Severity: High]
Does bounding every automatic-CTS transfer to p->tx_loadsz - used cause a
severe DMA and IRQ regression during normal CRTSCTS traffic?

Even when CTS stays asserted and no termios restore is pending, this turns
a single 4 KiB hardware-paced DMA transfer into <=3D64-byte chunks.  When
the completion callback restarts TX against a full FIFO and returns
-EAGAIN, OMAP_UART_SCR_TX_EMPTY forces THRE to wait until the entire FIFO
drains, causing a DMA completion IRQ, a THRE IRQ, and a wire-idle gap
every 64 bytes.

In addition, because the count < 4 check is gated on OMAP_DMA_TX_KICK,
other SoCs such as AM654, OMAP4, and DRA7 can submit back-to-back 1-3 byte
DMA descriptors whenever a few bytes shift out during callback latency.
Each submission also syncs the full UART_XMIT_SIZE buffer in
serial8250_tx_dma_submit(), though even with a narrower sync range the
descriptor, IRQ, and wire-idle overhead remains.

[ ... ]

> @@ -1342,15 +1341,20 @@ static int omap_8250_tx_dma(struct uart_8250_port=
 *p)
>  			goto err;
>  		}
>  		skip_byte =3D c;
> +		count--;
>  	}
> =20
> -	ret =3D serial8250_tx_dma_submit(p, &sg, 1, UART_XMIT_SIZE);
> +	ret =3D serial8250_tx_dma_submit(p, &sg, 1, count);
>  	if (ret)
>  		goto err;
> =20
>  	dma->tx_err =3D 0;
>  	serial8250_clear_THRI(p);
>  	goto out_skip;
> +retry_dma:
> +	/* No transfer was attempted; let a fresh THRE retry DMA, not PIO. */
> +	dma->tx_err =3D 0;
> +	return -EAGAIN;

[Severity: Medium]
Can clearing dma->tx_err at retry_dma discard a pending PIO fallback from
an earlier failed DMA submission?

After serial8250_tx_dma_submit() fails on an OMAP_DMA_TX_KICK port,
out_skip writes skip_byte, leaves dma->tx_err set, and enables THRI so
omap_8250_dma_handle_irq() will run one PIO refill via
serial8250_tx_chars().  If a follow-up start_tx() arrives before THRE
while the FIFO is full or has fewer than 4 free bytes, jumping to
retry_dma zeroes dma->tx_err, causing THRE to retry DMA instead of PIO
(and the earlier dma->tx_err branch at the top of omap_8250_tx_dma() has
the same effect).

Leaving dma->tx_err untouched at retry_dma would preserve a pending PIO
retry when no transfer was attempted.

[ ... ]

> @@ -1469,6 +1473,8 @@ static int omap_8250_dma_handle_irq(struct uart_por=
t *port)
>  	}
> =20
>  	serial8250_modem_status(up);
> +	/* A CTS restart may have filled the FIFO after the earlier LSR read. */
> +	status =3D serial_lsr_in(up);
>  	/* RS-485 can leave THRI enabled until the shifter is empty. */
>  	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {

[Severity: Medium]
Does this unconditional serial_lsr_in() discard RX line-error and overrun
flags?

serial_lsr_in() reads hardware UART_LSR on every DMA interrupt even when
UART_IER_THRI is clear, clearing latched OE/PE/FE/BI bits into
up->lsr_saved_flags.  However, the earlier LSR read in
omap_8250_dma_handle_irq() uses raw serial_port_in(port, UART_LSR), so
up->lsr_saved_flags is never merged back in.

On AM654/K3 (UART_HAS_EFR2), am654_8250_handle_uart_errors() never reads
or clears up->lsr_saved_flags, so an overrun latched between the two reads
bypasses serial8250_clear_and_reinit_fifos() and UART_OMAP_RESUME and can
leave the UART stuck in an IRQ storm.  On non-AM654 DMA ports, saved error
bits are missed by the initial check in omap_8250_handle_rx_dma() and
later attributed to an unrelated character.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D16
