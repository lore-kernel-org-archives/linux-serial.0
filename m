Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939845;
	b=p9HYjZvr1/XBWaPmbtMcwKdelAYAu/TecnZZgUWnMZz66f7HIeEowofbfvmcgm0lgGiJ
	 6FHvwiGvFqoWB1evA5GCbvANcTPHTg0Axa54kvksXfStT5CIB58SJJYd4jPNy+drQG1tN
	 PfXGpP1NoCygEXaQG+ENDjZTfdJABOLxO7pwd4c7r+z/xVE+h13iG99D+2tRI4XeM8SsO
	 DBfZ7V3+PM5S5RkYPLgCau1dBCQqbmlmT1SFPkP4jPnHVpHNP0MPa5S3pLnLP0jNKBerw
	 IGo2v3u9IsQCw44/Chl4AqtCURbqOQMEiMu0El45SLRXr1DgS6aFi1Fa0qgucXU2rlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cCyGb4RLb1mO97TsXCzMNDgCyVwuKSw+Y258pKeMnVg=;
	b=Ty/XkIaGmFiBC2AqzEKR4woVW33+oygYqGNFaGulQk5/Dsi0GmOvj2ATE3bH4Bx28FYV
	 y89U4TfjiYoL34gKwMSPo77sm/kVtForYDMB0dq68uassBOGckjbnXj6c8lJrEsozB55j
	 cXXxtqZhAWvBvdx02/OJgkKSxv6xpuEbS+pSqdHVzIKXIFJoRAbp6HzRV3+Jg9HBZSwFz
	 XjtuJ/yxal1BQGTM6QmnBz97DsfpTHRAuZTuP1DztQhEyphChNglrAkVtr7k1EHELG+52
	 VUgTKSEvnlU1RJnySRuckleMJ7r5C0fKyLw1zAZD5SE0DOYIrkLOwc1ygY/lhWazQOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUlnpaFX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FE2606A31A;
	Thu, 10 Dec 2026 21:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUlnpaFX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4839C1F0092B;
	Thu, 10 Dec 2026 21:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939844;
	bh=cCyGb4RLb1mO97TsXCzMNDgCyVwuKSw+Y258pKeMnVg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HUlnpaFXpk6XZ4GVCZdC9w88VSSyCTuaTuLwoyneb8gha6FsO0QeeHWbOeRKycrcD
	 rAd5WPs1wQb9aJmiEJE010Zs7iyG6F/pUIsEAs1b+iRHZA+REuHQaVvCNlZdnL+WUt
	 IEdKCfxlOME0dSdTeZb+xc7k340LkMn1EdzEYPS8i8CjIRnrWxJtHFAQ201ImfkZhW
	 I6y5MHnE1nwdiZeGzGIleGvy6+bzZiuO7Zo3WnGBHJAK08zppZwSQz9KHyq9I3/0ei
	 n/7/7k+740p8v4dnbZEWPc3lWq57DQGazSlD3n2wAdkAHl7Dy+KvV7885RS1Yw1YjL
	 ZRXBrG/YHlHzw==
Message-ID: <sashiko-outbox-262130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 2/8] serial: serialize asynchronous write wakeups
 with the port lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261210-submit-serial-8250-dma-cancel-v1-v16-2-1c9fbfa68c5e@gmail.com>
References: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
 <20261210-submit-serial-8250-dma-cancel-v1-v16-2-1c9fbfa68c5e@gmail.com>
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
Date: Thu, 10 Dec 2026 21:57:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: atmel: ATMEL_TX_SYNC_BATCH caps non-coherent TX
  DMA/PDC to 512 bytes
--

commit 4466d9e92340a7ba7841a85bcce735cb9e28d5d7
Author: James Hilliard <james.hilliard1@gmail.com>

serial: serialize asynchronous write wakeups with the port lock

This commit acquires the UART port lock around asynchronous
uart_write_wakeup(), modem-status, and transmit paths across multiple serial
drivers, and caps non-coherent TX DMA/PDC spans in the Atmel driver.

> diff --git a/drivers/tty/serial/atmel_serial.c b/drivers/tty/serial/atmel=
_serial.c
> index 9c40ccee0c82e..a5ce9d2092d8f 100644
> --- a/drivers/tty/serial/atmel_serial.c
> +++ b/drivers/tty/serial/atmel_serial.c
> @@ -37,6 +37,9 @@
>  #include <asm/ioctls.h>
> =20
>  #define PDC_BUFFER_SIZE		512
> +#define ATMEL_TX_SYNC_BATCH	512
> +/* Maximum number of PIO RX characters processed with interrupts off. */
> +#define ATMEL_PIO_RX_BATCH	32
>  /* Revisit: We should calculate this based on the actual port settings */
>  #define PDC_RX_TIMEOUT		(3 * 10)		/* 3 bytes */

[ ... ]

> @@ -915,6 +919,18 @@ static void atmel_release_tx_dma(struct uart_port *p=
ort)
>  	atmel_port->cookie_tx =3D -EINVAL;
>  }
> =20
> +static unsigned int atmel_tx_dma_span(struct uart_port *port, dma_addr_t=
 addr,
> +				      unsigned int *tail)
> +{
> +	unsigned int limit =3D UART_XMIT_SIZE;
> +
> +	/* Bound cache maintenance under the port lock, not coherent transfers.=
 */
> +	if (dma_need_sync(port->dev, addr))
> +		limit =3D ATMEL_TX_SYNC_BATCH;
> +
> +	return kfifo_out_linear(&port->state->port.xmit_fifo, tail, limit);
> +}

[Severity: Medium]
Does capping atmel_tx_dma_span() at ATMEL_TX_SYNC_BATCH regress bulk TX
performance on Atmel/Microchip SoCs?

Atmel/Microchip USART devices are not marked dma-coherent, so
dma_need_sync() always returns true.  Both atmel_tx_dma() and atmel_tx_pdc()
now split a 4096-byte transmit buffer into up to 8 transfers instead of 1.

Each 512-byte DMAengine chunk pays a submit/complete cycle under
uart_port_lock_irqsave, including atmel_complete_tx_dma() ->
dmaengine_terminate_all() (which runs runtime PM and busy-waits for channel
disable) and a tasklet_tx reschedule; PDC TX similarly multiplies IRQs 8x.

Since dma_sync_single_range_for_device() already avoids cleaning unused byt=
es
on short writes, keeping UART_XMIT_SIZE would avoid fragmenting 4 KB bursts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com?part=3D2
