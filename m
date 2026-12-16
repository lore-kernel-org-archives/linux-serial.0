Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409500;
	b=GUEEXCG/4PiSCwKxfRXeRTkVaGYkG/Nbpa5bJlMt8gMnwsXt7kR01vrXVaF/Ep14/RTJ
	 5hNJuRv6L8kdEOE63PiYnWeLT3QWG+ZKtO8zjt7rQWlPpdDk0u4r78/Xh9Mnhi+zZZrlJ
	 lbEDpzY0dgtlJ9M3X9uoh9FE+erL8tMqK4s/nOggz06ckWYJ7JGRzoqsl9abr0fHj6nAi
	 7qeRkTu4fuvSyT/GdsCndvJfwRppdwdtCb54ArF2fo4vqrPATNHlZTcNqp6FLJCrgNV9L
	 hrqKfLhQckgF1b6kozAFehrMcEihHD4o9W1qyaKbZ9AZfIb6Oh6XOX81YHlPt+FlyVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PitsOeTBT8a8nbGT99HK6KljpTQicubf6rahNPGGG0s=;
	b=oZD7c70qpeB1PB5Xz+R0vU/1uv8D+X7nt7AWrgpjZK2q2mqTnZMRbtAuyMP3CGkPZ4y/
	 57v/nbfWK9kEGekyFkAa6zXY2ctSktHoQysjJZiSfHEtqbZmd9uUDSMDNrT/eewZXSYyQ
	 iPl0EfNQ0U4tlkzMNT7nd6ApOIhFarmXjNaBKOMOeM2nnMq8TpLKr8iaJdb04rV7iZJ1H
	 VD/d4ksL9r9HwwaBanLYTwzbbdf5QSID8VRKFBQhS+WizO01KXfRnMp5YwDgpUTrk11xX
	 rgBMqFt9ixxgq+V9+/SpEwuWhfBPgOmvIUlvOapR9ShJ+hzDJbh0auNolzc8ZaCeVjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEGWZbwl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FD5606A31F;
	Wed, 16 Dec 2026 08:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEGWZbwl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 072811F00936;
	Wed, 16 Dec 2026 08:24:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409500;
	bh=PitsOeTBT8a8nbGT99HK6KljpTQicubf6rahNPGGG0s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DEGWZbwldsW8K3uqlzeGmTJLDKGwyH9MKm9KaFkJEsTt4UyfFmAj0DbKDNSZLoRga
	 yxvW3Ky6z8MYi4IUUsGBkDvi7vIH5j8RKwRI/AjtjovkKHR5wcc11S2L7jAImaSNt1
	 DdIKNglgVw56X8UnkN8wGBbQ0dzigEal38Dffb3r1f6oA47FaPur8J6KPDa3bgH28H
	 V7KfWen5FsJjyCTYOT/nc5M1rDlg8E7AQib7T626lPx286w4fVB3aU6xP2ybBfcxQw
	 e4OuoVj4JVvWs6bxCf/+/CV757s1yoHf5qKyTuguk+II3GrXhHfDA2HIYicY9VEjgB
	 aztv/o8x50/Nw==
Message-ID: <sashiko-outbox-272498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 2/9] serial: serialize asynchronous write wakeups
 with the port lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-2-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
 <20261215-submit-serial-8250-dma-cancel-v1-v17-2-24b663105f8d@gmail.com>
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
Date: Wed, 16 Dec 2026 08:24:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: atmel: atmel_tasklet_tx_func() masks hard IRQs across
  DMA setup
- [Medium] serial: jsm: cls_parse_isr() unconditionally locks port and
  reads MSR under lock
--

commit 0c533038426c0eade7aaafd7394e738c59c24477
Author: James Hilliard <james.hilliard1@gmail.com>

serial: serialize asynchronous write wakeups with the port lock

This commit acquires the UART port lock around asynchronous
uart_write_wakeup() calls, modem status notifications, and transmit helpers
across several serial drivers, while keeping sleeping and long-running work
outside the lock where needed.

> diff --git a/drivers/tty/serial/atmel_serial.c b/drivers/tty/serial/atmel=
_serial.c
> index 3888e59cfda91..b671d2b99de1e 100644
> --- a/drivers/tty/serial/atmel_serial.c
> +++ b/drivers/tty/serial/atmel_serial.c

[ ... ]

> @@ -1712,10 +1727,9 @@ static void atmel_tasklet_tx_func(struct tasklet_s=
truct *t)
>  							  tasklet_tx);
>  	struct uart_port *port =3D &atmel_port->uart;
> =20
> -	/* The interrupt handler does not take the lock */
> -	uart_port_lock(port);
> +	guard(uart_port_lock_irqsave)(port);
> +
>  	atmel_port->schedule_tx(port);
> -	uart_port_unlock(port);
>  }

[Severity: Medium]
Does holding uart_port_lock_irqsave() across atmel_port->schedule_tx() mask
hard interrupts for too long on DMA and PDC transmit paths?

Unlike atmel_tasklet_rx_func(), which drops the outer lock to keep RX DMA
and cache maintenance interruptible, atmel_tasklet_tx_func() now runs
atmel_tx_dma() and atmel_tx_pdc() with local hard interrupts disabled.  On
bulk transmits, that covers dmaengine_prep_slave_sg() (slab and dma_pool
allocations in at_hdmac or channel-lock acquisition in at_xdmac),
dma_sync_single_range_for_device() over up to UART_XMIT_SIZE bytes, and DMA
submission.

On single-core AT91/SAMA5 SoCs this regresses worst-case hard-IRQ latency on
every bulk TX transfer and risks RX FIFO overruns on other active UARTs.

[ ... ]

> diff --git a/drivers/tty/serial/jsm/jsm_cls.c b/drivers/tty/serial/jsm/js=
m_cls.c
> index 6e40792f92cff..e8e90181504bb 100644
> --- a/drivers/tty/serial/jsm/jsm_cls.c
> +++ b/drivers/tty/serial/jsm/jsm_cls.c
> @@ -571,7 +571,8 @@ static inline void cls_parse_isr(struct jsm_board *br=
d, uint port)
>  			spin_lock_irqsave(&ch->ch_lock, flags);
>  			ch->ch_flags |=3D (CH_TX_FIFO_EMPTY | CH_TX_FIFO_LWM);
>  			spin_unlock_irqrestore(&ch->ch_lock, flags);
> -			cls_copy_data_from_queue_to_uart(ch);
> +			scoped_guard(uart_port_lock, &ch->uart_port)
> +				cls_copy_data_from_queue_to_uart(ch);
>  		}
> =20
>  		/*
> @@ -581,7 +582,8 @@ static inline void cls_parse_isr(struct jsm_board *br=
d, uint port)
>  		 */
> =20
>  		/* Parse any modem signal changes */
> -		cls_parse_modem(ch, readb(&ch->ch_cls_uart->msr));
> +		scoped_guard(uart_port_lock, &ch->uart_port)
> +			cls_parse_modem(ch, readb(&ch->ch_cls_uart->msr));
>  	}
>  }

[Severity: Medium]
Can cls_parse_isr() read ch->ch_cls_uart->msr outside ch->uart_port.lock
and skip taking the lock when no modem status signals changed?

Right now every RX and TX interrupt iteration acquires ch->uart_port.lock
and performs the PCI MMIO readb(&ch->ch_cls_uart->msr) under it, and TX
interrupts acquire and release ch->uart_port.lock twice per loop iteration.
Because cls_intr() holds board-wide brd->bd_intr_lock across all ports on
the card, the extra port-lock contention and MMIO latency under the lock
stall servicing of other ports on the same board.

Reading MSR first and only taking ch->uart_port.lock when modem status bits
changed, as done in sb1250-duart.c and atmel_serial.c, would avoid both
costs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com?part=3D2
