Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219915;
	b=Rx8uLHXh8y1EaAOxEWR6rZjY0B1DLH3dibpxCJUQLooTvN+tybdWkNNyleMHrTWvgkVl
	 Wj+n3KaAnU/EPan8AytC876PyakS6dFLeQIexTXxqqRwYjWk1cDZ7Q5UQNR/1xrBoUcoO
	 uyYmVcJU+5WoJ//Hs0QAcl/13O+EBxqBb/Mcdsf9nmUAyBFDKs8BaGQLvI6xyUIwjkyKn
	 i2uxcgy4O/R6o/YpM76RZivp7sImlyS3sEiDujqrEWDTLZBQPzoLgQKxYxQrQMfEuTUVn
	 iqKkucVNw3uEVKghPbldPJF3KFXJZOKa2m1jv0Lya4weY5yzRT7HMx6kCu4tbI5qJJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219915;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CF9bBpUKogqkslgEdLIbBm8sMvCqOcQBhS0C7DwLdXw=;
	b=Hlk/ybaE1RpKknQ7z+TBw73kPCuUFrtikuAwnkW1BazsXh2xEe/yrsfECgljcj8yBsra
	 okP8xuZ2sODwb699UR4DiyuNv/7RBkrCxh7sVsgB8heIKq1lCuv3eT7LbEg8Z6VwVX0KK
	 Y2VEOyvXAFvZp7vREKT3Nc8+UrvufvoRJfvvTrF9x1DJRGUyAaJTVf6RdOha4xNVted6k
	 DiMK/yjMbC90Wln1EdVaxlhQnu/wUKBrxHbw3nSp5c6SnvG34E4yBksQcvbNs+gW9F4+5
	 FUCQ35CDopwL3KTrDS5l7I0B91OEAUvbI4hr87+OC6P7oBo/DStOGzeGnZjhRJszinA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dyjj/TUK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E209606A31D
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 03:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyjj/TUK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F23DD1F01563;
	Mon, 14 Dec 2026 03:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219915;
	bh=CF9bBpUKogqkslgEdLIbBm8sMvCqOcQBhS0C7DwLdXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dyjj/TUKDeZghJZYZDkPFqErXFZY3pRScSCoTQa2XAiTtoT38ORfm2hECi5+ZZEKg
	 oqZOjEKmubkk4YRYpGXjAw4T05zXRcJzts9rTJ0EeY3Wl4J5HWARpoM/gykfJX+YB5
	 Wwz+5sqpRj8Z6zmnoa7w0chjZUZtyXGTejX2Fl78REQVCwSo7mdgXqnv7LyX+P48ou
	 +Bq+mNjO8byrnKbuxSm9Uvaus3qSA3cGSfExeUbvgMo6BzDndZz25Ywuky6mXDa+KQ
	 Z397DuXua/o5yHIxH/0n2mw6pE58eCPzsOx0X3Pp9RKqZTvqVOULHvzWayLUOq/6lZ
	 j8JVVXidCWXrg==
Message-ID: <sashiko-outbox-267745@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] serial: 8250: limit peripheral-controlled TX DMA
 to one block
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261213-submit-serial-8250-dma-tx-length-v1-v5-2-954aa7c4fabf@gmail.com>
References: <20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com>
 <20261213-submit-serial-8250-dma-tx-length-v1-v5-2-954aa7c4fabf@gmail.com>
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
Date: Mon, 14 Dec 2026 03:45:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: 8250: serial8250_tx_dma() arms UART after
  dmaengine_submit()
- [Medium] serial: 8250: odd max_seg_size clamp demotes DW DMA TX width
  and splits 4KB
--

commit 82b7413f82b3d1c47501caa28f0eabfb97033eec
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: limit peripheral-controlled TX DMA to one block

When TX DMA uses peripheral flow control, this commit limits
serial8250_tx_dma() to a single scatterlist entry clamped to the DMA
device's maximum segment size, and moves serial8250_do_prepare_tx_dma()
after dmaengine_submit() and dma_sync_single_for_device().

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 2dc47adafec05..a0330c6e3b392 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> @@ -110,18 +112,21 @@ int serial8250_tx_dma(struct uart_8250_port *p)
>  		return 0;
>  	}
> =20
> -	sg_init_table(sgl, ARRAY_SIZE(sgl));
> +	/* A peripheral-controlled UART signals the end of one DMA block. */
> +	if (dma->txconf.device_fc) {
> +		nents =3D 1;
> +		size =3D min(size, dma_get_max_seg_size(dmaengine_get_dma_device(dma->=
txchan)));
> +	}
> =20
> -	ret =3D kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE=
(sgl),
> -					   UART_XMIT_SIZE, dma->tx_addr);
> +	sg_init_table(sgl, nents);
> +	ret =3D kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, nents,
> +					   size, dma->tx_addr);

[Severity: Medium]
Does clamping size to dma_get_max_seg_size() regress TX DMA width and split
full 4096-byte transfers on Renesas RZ/N1?

In do_dma_probe(), the DesignWare DMA driver sets max_segment_size to
dw->chan[0].block_size, which is 4095 (0xfff) on RZ/N1.  Clamping a
page-aligned 4096-byte transfer to 4095 forces mem_width in
dwc_prep_slave_sg() to 0 (1-byte AHB reads) instead of 3 (8-byte reads):

drivers/dma/dw/core.c:dwc_prep_slave_sg() {
	...
	mem_width =3D __ffs(sconfig->src_addr_width | mem | len);
	...
}

Because dw_dma_bytes2block() checks (bytes >> width) against block_size, a
page-aligned 4096-byte transfer at 8-byte width uses 512 transfers and
already fits in one DMA block without clamping.

Clamping to 4095 also leaves one trailing byte at offset 4095 before the
ring wraps.  With nents set to 1, __dma_tx_complete() then submits a
separate 1-byte DMA transfer, doubling DMA completion interrupts, full-page
cache syncs, and RZN1_UART_TDMACR re-arms on sustained TX streams.

[ ... ]

> -	serial8250_do_prepare_tx_dma(p);
> -
>  	desc =3D dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
>  				       DMA_MEM_TO_DEV,
>  				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
> @@ -139,6 +144,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
>  	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->=
tx_addr,
>  				   UART_XMIT_SIZE, DMA_TO_DEVICE);
> =20
> +	serial8250_do_prepare_tx_dma(p);
>  	dma_async_issue_pending(dma->txchan);

[Severity: Medium]
Can moving serial8250_do_prepare_tx_dma() after dmaengine_submit() let
DesignWare DMA start the transfer before RZN1_UART_TDMACR is armed?

dwc_tx_submit() immediately appends the descriptor to dwc->queue.  After
uart_flush_buffer() terminates a finished transfer before dw_dma_tasklet()
runs, RAW.XFER stays set and the tasklet can start the new descriptor
before dma_sync_single_for_device() and serial8250_do_prepare_tx_dma():

CPU0                              CPU1
                                  dw_dma_interrupt()
                                    /* RAW.XFER set, tasklet scheduled */
uart_flush_buffer()
  serial8250_tx_dma_flush()
    dwc_terminate_all()
serial8250_tx_dma()
  dmaengine_submit(desc)
    list_add_tail(..., &dwc->queue)
                                  dw_dma_tasklet()
                                    dwc_complete_all()
                                      dwc_dostart_first_queued(dwc)
                                        <-- starts before sync & arm
  dma_sync_single_for_device(...)
  serial8250_do_prepare_tx_dma(p)
    dw8250_writel_ext(..., RZN1_UART_TDMACR, 0)

Clearing and reprogramming RZN1_UART_TDMACR while the DMA channel is
already active can desynchronize the peripheral flow controller and stall
or corrupt TX, and the DMAC may read un-synced buffer data.

Calling dma_sync_single_for_device() and serial8250_do_prepare_tx_dma()
after the !desc check and before dmaengine_submit() avoids publishing an
unarmed descriptor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-submit-ser=
ial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com?part=3D2
