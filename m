Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389704;
	b=CShLz8cSdxaHbXE3xdBhfk9GM8AkZhyEiGKxYaVBM1wbBuEs2NL9f9/D+pWY7Z776K+H
	 6bz+FGg/XSFxByDJl6WXr806qqfSsMCOgjusDch0HJnUBnE8SYLXMEBuaZ0jjQgpyhkQ0
	 TC2a0eczleUSCXqURl2Iscd8t6lFtq8KtSs7EpdCte/1vTqhmxhdJ9Cg0SACtm0r/kCUr
	 z6MRLXwmpK87egDa4qc3vPcn6frdq51HIzez65OzB5JDa6qONDlRzeYb2AippHJwkcnJS
	 LWch/v/iUUPVtOVj57Lwq1oocnjr9YmFR7RXbLIrd/A9QNvFTOF4QZkIm+wn95cxJWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9vYeZN8fvMO8uNTxu2yGrBAcMxBQGInwTqLe8JoC8Hw=;
	b=WUHqSgqCygS4O3IDeA14R95YJUAT6YUztaqCs4IBruLw9OhsY4f4Hky67ihLLcNhQhGq
	 qrXrDLlFTjfDYRpypQvxgpNG1wh1dRyCReyiJm65EIzk4j0XOVAZlt6eR0whSY69b2xzf
	 fBiVG2DtSLDbxs/ADuYqilL4sbqsIECWs6+sClwmFj7qwOlt7Em3zfQGJQdIa+NmWtFbM
	 +BH04ulkCyFbe/lEAomGziRKL/PhcwXHEUgF7HqGp884SJsu0IY+jkXV1pgLltk+oLpll
	 TC2ISt43SDwttBIzdztnGVPIMpaojqus+jKHNdIIHJhBOexNTI1e1D1r5lrduaUQDAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcxtikqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55309606A681
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcxtikqT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FD691F00936;
	Wed, 16 Dec 2026 02:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389704;
	bh=9vYeZN8fvMO8uNTxu2yGrBAcMxBQGInwTqLe8JoC8Hw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LcxtikqTYEDANQNR4MXnsXE0QK3FyIF8PrKSzr5tt2VTYeYjDzaRy5fuK3g8KJfFG
	 E9j2795gSi4ePIzjwyLruvDwTP+Lsj3gAoz0iCUbyelPYa4L4239/znSAYbZHMWPbO
	 Y5zrKhx9oogTXa12CBSfE9SoWfxK/8dBjMTpCGfMqc45t2/j13sVMUEVNhsMJFshpm
	 QEVEhH23ejqvkZ1gEMf4nJVo8MdhT9WNFWJCEij9NEcZP3mZrMAzapgB0I7uesYiq1
	 c8M0oAiU8rFg7awhB3u2CwpV/uf702sfOV4npyfsKlHi1uGKer8YlDOfphiBOgP4vB
	 l7KZZgqOT55tw==
Message-ID: <sashiko-outbox-271918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/16] serial: 8250: prevent DMA callbacks from
 restarting a closing port
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-11-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <20261215-submit-serial-8250-fixes-v1-v2-11-db317bdfd2f9@gmail.com>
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
Date: Wed, 16 Dec 2026 02:55:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250: stale RX delivery on shutdown termination or
  flush error
--

commit e584e86e37c8998831fdea755fc058f7c990a8ac
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: prevent DMA callbacks from restarting a closing port

This commit adds a shutting_down flag to struct uart_8250_dma, sets it
under the port lock during shutdown, and checks it in the DMA completion
and submission paths to stop callbacks from restarting a closing port.

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 05f07f42140d8..ad0cab1ddc362 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> @@ -55,6 +59,11 @@ static void __dma_rx_complete(struct uart_8250_port *p)
>  	if (dma_status =3D=3D DMA_IN_PROGRESS)
>  		return;
> =20
> +	/* Only an explicit flush can consume a paused transfer at shutdown. */
> +	if (dma->shutting_down && dma_status !=3D DMA_COMPLETE &&
> +	    !(flush && dma_status =3D=3D DMA_PAUSED))
> +		return;
> +
>  	count =3D dma->rx_size - state.residue;
> =20
>  	copied =3D tty_insert_flip_string(tty_port, dma->rx_buf, count);

[Severity: Medium]
Can this push up to dma->rx_size stale bytes from dma->rx_buf into the
TTY flip buffer during shutdown?

Unlike omap_8250_shutdown(), serial8250_do_shutdown() leaves RX DMA
active and dma->rx_running set across serial8250_release_dma(). On DMA
providers whose device_terminate_all() marks aborted cookies complete
(such as dw_dma and pl330), a delayed dma_rx_complete() can race:

CPU0                            CPU1
serial8250_do_shutdown()
  dma->shutting_down =3D true
  serial8250_release_dma()
    dmaengine_terminate_sync()
      dwc_terminate_all()
        dma_cookie_complete()
                                dma_rx_complete()
                                  lock(&port->lock)
                                  __dma_rx_complete(p, false)
                                    dmaengine_tx_status() -> DMA_COMPLETE
                                    tty_insert_flip_string(..., rx_size)
                                      <-- pushes stale rx_buf data
    dma->rx_running =3D 0

Because the terminated cookie reports DMA_COMPLETE with zero residue, the
new guard passes and pushes the entire dma->rx_buf into the TTY flip
buffer, corrupting userspace RX data across suspend and resume.

Also, if serial8250_rx_dma_flush() runs after dma->shutting_down is set
and dmaengine_tx_status() returns DMA_ERROR, the early return skips
clearing dma->rx_running before dmaengine_terminate_async() terminates
the channel, leaving the same stale-completion window open.

Flushing RX DMA and clearing dma->rx_running under port->lock in
serial8250_do_shutdown(), and clearing dma->rx_running before returning
on error during an explicit flush, would close both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com?part=3D11
