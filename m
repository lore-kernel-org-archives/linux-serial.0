Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759544;
	b=st+lTudFEmgqUWgfMCPxDihQbcGc78vJgTgt28Z09pwjiB0cdk/HIoquboZ/dX18QtcX
	 fcGTpDJhW33kqH8XK7G5GRIyd5Jj/U/RtVz2Lj+y1oN1Ut4VEWJkdWCMpZIdjqdSCt9tL
	 yhqoM1zaW+o4S3a22H6b12tJbfdCM0QgrBGNNj4YKzQp54Y0YJWm6f8GYnF0ZBaTDExao
	 ueXA3v6ujfHZ2r2ytDA+PZm8Cfl6cwNKUnWL7SSjf1Cs/VL9dOHSdRW7AkFM63g554LWm
	 SYA0pMBvsQw2ceLafWM0Rv3E/kZxjXbhHWMzqNZ3LzlO9/pt5kucMdAJt5X1JFTwDJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759544;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j2DGNDqQ7Woo+lFONo25yL70stzyZoVIHIXy3xh3Ayw=;
	b=2AMpxFdmICd6kReuCY7A1OKyY8ch74ru4cJSsjquio921mdpt74ujwKw6lqo5PCSBuuK
	 t0nplqacxCUvK3sYv+fdhxFKaAWcT7tGlT9VImA6/WEBj/BV+FDwaKu8uJGHmOxC953qs
	 XNN3gJc7/Q5mUmgCa5/ojSyFxUM7Dkwzx0DwGf/Or3lmOVbxC5avvtUo5vT84BYfNCSse
	 rmOUfuKh0VxjiewTUr0l4OsiqJy6mZ5OjMFQM1/1CxH6kMNXJpGu4nu2SIzVIZAlHuUlD
	 7wfx//NsofuOyxAB39buBF+B/QBzPTdlqFw6eP4JCL57FVp2kPSI0CUNw4IQM8KZ42A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzS4FLq+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F57606A31D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 19:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzS4FLq+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B3811F0092B;
	Tue,  8 Dec 2026 19:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759543;
	bh=j2DGNDqQ7Woo+lFONo25yL70stzyZoVIHIXy3xh3Ayw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QzS4FLq+4dS7Mz/kERfCBq+miO9o2J6E3Q1SydTVpyb+4SiHx6SPPEPCguAZQc0/2
	 Lij4HmdvIj3DmuTPipjY8OvvPvPaTgfWeTXVqmGGZtjLr80Jpr5cxPu2FQDOjWKDDx
	 ICZA9TPzkgDJn/nuzZvvgjiYZkkaQDMPNN3J1uWugTvA6xbAD4hY5hQxtuN73Mcc+t
	 FU9Pvei/l2lXDQJNrPxK5oEhuyS3eLh7EpTPhpIwyrRaJk78TI7xrRlNXqwTt6jCbQ
	 HAoE+tuRvgweg72HstR7ymzJY8yfP2U1Zo19fqhAKbYRP0hPFQ20avDZ6e2z/JkpkZ
	 7GlaPo5L6NMhA==
Message-ID: <sashiko-outbox-257362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] serial: 8250: transmit complete frames with DMA
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-5-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
 <20261208-submit-serial-framed-tx-v1-v1-5-07c7754dbdee@gmail.com>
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
Date: Tue, 08 Dec 2026 19:52:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] serial: 8250: zombie __dma_tx_complete() races with
  serial8250_tx_dma_frame()
--

commit 5daba0ac402f1c212371b601f09d57f04baed341
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: transmit complete frames with DMA

This commit adds single-descriptor TX DMA support for framed 8250
transmissions using a dedicated coherent buffer allocated in
serial8250_request_dma().

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 1da605cc86011..9b652a63943d7 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> +static void __dma_tx_frame_complete(void *param)
> +{
> +	struct uart_8250_port *p =3D param;
> +	struct uart_8250_dma *dma =3D p->dma;
> +	unsigned long flags;
> +
> +	uart_port_lock_irqsave(&p->port, &flags);
> +	dma->tx_size =3D 0;
> +	dma->tx_running =3D 0;
> +	uart_port_unlock_irqrestore(&p->port, flags);
> +}

[ ... ]

> +	memcpy(dma->framed_tx_buf, buf, len);
> +	dma->tx_size =3D len;
> +	serial8250_do_prepare_tx_dma(p);
> +
> +	/* One descriptor owns the complete frame; no callback refills it. */
> +	desc =3D dmaengine_prep_slave_single(dma->txchan, dma->framed_tx_addr,
> +					   len, DMA_MEM_TO_DEV,
> +					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
> +	if (!desc)
> +		goto err;
> +
> +	desc->callback =3D __dma_tx_frame_complete;
> +	desc->callback_param =3D p;
> +	cookie =3D dmaengine_submit(desc);
> +	if (dma_submit_error(cookie))
> +		goto err;
> +
> +	dma->tx_cookie =3D cookie;
> +	dma->tx_running =3D 1;

[Severity: High]
Can a delayed __dma_tx_complete() callback race with
serial8250_tx_dma_frame() and corrupt xmit_fifo and the active frame
transfer?

serial8250_tx_dma_flush() calls dmaengine_terminate_async() and clears
dma->tx_running under p->port.lock without waiting for an in-flight
__dma_tx_complete() that is still in dma_sync_single_for_cpu().  A
TCFLSH followed by TIOCSERWRITEMSG can interleave like this:

CPU0                              CPU1
                                  __dma_tx_complete()
                                    dma_sync_single_for_cpu(...)
uart_flush_buffer()
  lock(&p->port.lock)
  kfifo_reset(&tport->xmit_fifo)
  serial8250_tx_dma_flush()
    dma->tx_size =3D 0
    dmaengine_terminate_async()
    dma->tx_running =3D 0
  unlock(&p->port.lock)
...
lock(&p->port.lock)
serial8250_tx_dma_frame()
  dma->tx_size =3D len
  dma->tx_running =3D 1
  dma_async_issue_pending()
unlock(&p->port.lock)
                                    lock(&p->port.lock)
                                    dma->tx_running =3D 0
                                    uart_xmit_advance(p, dma->tx_size)
                                      <-- underflows empty xmit_fifo
                                    serial8250_set_THRI(p)
                                    unlock(&p->port.lock)

Because serial8250_tx_dma_frame() stores the framed length in shared
dma->tx_size, the stale __dma_tx_complete() passes it to
uart_xmit_advance() on an empty xmit_fifo.  kfifo_skip_count() wraps
kfifo_len() to ~4 GiB and lets kfifo_unused() exceed UART_XMIT_SIZE.

Clearing dma->tx_running mid-frame also lets serial8250_tx_empty()
report TIOCSER_TEMT while DMA is still reading dma->framed_tx_buf, so
another frame can overwrite the buffer in flight, and re-enabling THRI
can trigger __stop_tx() mid-frame.

__dma_tx_frame_complete() likewise clears dma->tx_size and
dma->tx_running without checking ownership, so it can clobber a newer
transfer.  Checking the active transfer cookie or generation in both
callbacks would keep a stale completion from touching a new transfer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-submit-ser=
ial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com?part=3D5
