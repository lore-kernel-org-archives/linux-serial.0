Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409469;
	b=sCEm7DIipAZ4Ojx+RSncyKyJVn890wSJicm4Y/95aBgn/4WC4KU8wTeCinDkUYX0tnRv
	 +68L3dq/5LnBlqbCV8KAgiyLIIaldlfDrFKRnDx62Ofck8h6LRHcfpEpPkDVGz7FCGlq6
	 9Sg+61qhS6WYqkdXAA/GdU6QO1AymXQjRPpwMfBKeztM7R7EYWlgkcINwVD+/HPat6Ct3
	 +GKcAFdpvRuIRfmGQKg4XpvT500FSH+RQpwqNkDgHps9NiGSQkQ6cI3nR+IQaOKxmBmdH
	 XdO1OQVRVWoVqHcut/uyifmitu1+M7oQKNHtUzsWpPkEUAvfXcozlgsWzVv3jFhKapg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409469;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5M1k+kH0GHz/EB/jcYlC8hDYcXKorlNbUik/nNp9BHk=;
	b=NhdEjXTg+lxU/ZRqDMr/aHmEhHPblovTuXXcjleS3eCNcCuyM+LleVTpkXKEo6GX/I7D
	 XsDYA2qQOczBS0mN4M+2xEPmUXGeDmDS012c5U4gUL4lqBdwn1Y9wbqzY1Vrfamw/O4pD
	 Nrl9vgUMnoGKgVZZr0NSYOKiLRK6AIkvE+U3dBzVWszTdG2pZjH6z1SKlas7gWzbujC6X
	 Rzg+fiEBbosLmoCRlgxVAXEpOaLW9q41MpDE6TuyXUpKPfIOCYuqKdq/CeqrcXw1sC6NC
	 mCuZnfyog8UYUW0eyiFXEQ4IS320EqNno6yIb/Q108tFbebDmlfkCfq4f51oGQlfrpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGEzKJYO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566BE606A31F;
	Wed, 16 Dec 2026 08:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGEzKJYO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7AA01F01562;
	Wed, 16 Dec 2026 08:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409469;
	bh=5M1k+kH0GHz/EB/jcYlC8hDYcXKorlNbUik/nNp9BHk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UGEzKJYOUHI8xaK9WPSReuiHU3iDh9XjEdpXQx+r+xB4qqOxvP7RT+BfMSKEPJUxY
	 qaNrscA+sj/T7sZl6tPnBNE0xXBLxLIUFR+j6EBL+2ARiOSRc8fg70z+AORxa9cqtG
	 NMcE6tHdT+o64gq0RhqNlg/lUZvPlL+Kxatbc2YSAw5OGnx8RdwBUTPT4cRemewp1O
	 /m4P3Jhdce4TUW9C9s4lfZ29g26lHEJhPRr0gHR36SkTS0PsSPLDGXDktmkqD12N9K
	 tK4ab0K2cV+6uPZGbY4IlD/ZIpD65yGfbVVYTDM6pCaHIwBHbx1NhzSj7UUhCwgcPr
	 9YOSlqjliTqLQ==
Message-ID: <sashiko-outbox-272496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 6/9] serial: 8250: drain canceled TX DMA before
 reusing its buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-6-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
 <20261215-submit-serial-8250-dma-cancel-v1-v17-6-24b663105f8d@gmail.com>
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
Date: Wed, 16 Dec 2026 08:24:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250: full-buffer DMA sync moved inside IRQ-off port
  lock
--

commit afc6a47205c1ac663da17da72616f55eda7a48b8
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: drain canceled TX DMA before reusing its buffer

This commit reserves the flushed TX FIFO through serial core and uses the
flush worker on all DMA ports to synchronize canceled TX DMA before reusing
the buffer.  It also syncs only occupied scatterlist ranges on submission
and moves the completion sync inside the port lock.

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index d031848f23ea7..18c7f53eba655 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c
> @@ -13,27 +13,48 @@
> =20
>  void serial8250_tx_dma_callback(void *param)
>  {
> -	struct uart_8250_port	*p =3D param;
> -	struct uart_8250_dma	*dma =3D p->dma;
> -
> -	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_=
addr,
> -				UART_XMIT_SIZE, DMA_TO_DEVICE);
> +	struct uart_8250_port *p =3D param;
> +	struct uart_8250_dma *dma =3D p->dma;
> =20
>  	guard(uart_port_lock_irqsave)(&p->port);
> =20
> -	if (dma->tx_terminating)
> +	if (dma->tx_terminating || !dma->tx_running)
>  		return;
> =20
> +	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_=
addr,
> +				UART_XMIT_SIZE, DMA_TO_DEVICE);

[Severity: Medium]
Does moving this full 4 KiB UART_XMIT_SIZE dma_sync_single_for_cpu() inside
uart_port_lock_irqsave() extend IRQ-disabled hold time of p->port.lock on
every TX DMA completion?

On non-coherent platforms (such as non-coherent IOMMU devices, PowerPC, or
PA-RISC), dma_sync_single_for_cpu() walks IOMMU page tables or flushes the
full 4 KiB D-cache range even for DMA_TO_DEVICE.  Holding p->port.lock with
IRQs disabled across that work delays RX interrupts and risks RX overruns.

Since serial8250_tx_dma_sync_buffer() now syncs only the occupied ranges on
submission, and uart_xmit_advance() has not yet moved xmit_fifo on the
normal !dma->tx_flushed path, could this sync only the transferred
dma->tx_size bytes with dma_sync_single_range_for_cpu()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com?part=3D6
