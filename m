Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389056;
	b=DlLr4nIY8Umkee6oaKSzuwPnTsFgV3ObZchHnL6/oz2ISbwb0yWs9IU2n6CwAVNQJdQU
	 u5clSJ1Ra4cF7XZuA1p9LU5VzWoq3t9h7xQvMlTVbM0lRDD89qfQrmrETnkHxGUe5nyDI
	 VwYSoitd06CDTT7y9Gmt77x3asp/z86V6YQLKtKgam4EpxVh6f89mxyTiZrTgpwz0u8Py
	 5h+rjNejp7IF6ONxVrvX3C/+ghaRst+I/Hk4OhIuoUmzVPLZVvFFMUyPVEt7RkaFte2KP
	 pwi39QaOJYuhnTqKEt29XMjSW7bKR9345Y/WzRkbuEsnSRr5HjOc5UFid/mQuUIvtAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389056;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OaRODnkELnSuJ5HlN7MSaKayU8eI5Prjfa65VuAxdOw=;
	b=IpxqEmTbEBfwochwQZ+NDpry89udfUUTz4nkLadydv+7pQuUGvXjK7ZKxO7HclnKH7sg
	 vGlqSlBWgZVZzDYBzhMfZVQvl/NcRksuvGZkZCVi/V6aBq2xS1rBd9x9+fLe6zMvv6DnU
	 Lsb3T94MV9Hxu8o+2b4DvKKIXwatYvBQqqzi96rW7YrHTij7nb5P+Vcy21GA2njTyZwzm
	 qptd0sgm9Wwv87d0fJcRo95Bb9yyHuMbBIc3wbsYy2P+w9kxxJm9HCQ72u4nz8LHsVF2A
	 Oo3Lp9lQO5nQelkRFoaOgR/8uAjsR/TcgyJfj/HqaVZ8Y/qwYmTNiR/vEI+qbQAmBqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fis3R+0x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722B3606A32F
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fis3R+0x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3F71F00936;
	Wed, 16 Dec 2026 02:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389056;
	bh=OaRODnkELnSuJ5HlN7MSaKayU8eI5Prjfa65VuAxdOw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fis3R+0xcdHQDgHc+ilOQWvxvR4vnWBju9jMWAdKAfEzhR0o9Ro78gm0l+te9rxWW
	 hXLq59tPUuXuejczOe9MvfdR33svST/GxQ5pSW+xapKZrOwu31Cm0J1DbLGY57VECT
	 bD2JDV5SDUjAC6VZPY7IcT4KWxhvGFeBQaDEoMmnF/6Q/hRF38zkAVzbHUrUrBNc+d
	 DTzggIqjrmUKiqg8virtCivExZIyeKCkyekFWkwYnCZk6JAXeyHPwaamaqnR/U0oBf
	 te9kxa04YW8BcXTWPJZguTY7dab6b/XKXL6PsIRO6owLwdtmASww8x7B4Yz+P4YFMP
	 xZg/TC4108dqw==
Message-ID: <sashiko-outbox-271906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/16] serial: 8250_dw: preserve BUSY-safe fractional
 divisor programming
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-3-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <20261215-submit-serial-8250-fixes-v1-v2-3-db317bdfd2f9@gmail.com>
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
Date: Wed, 16 Dec 2026 02:44:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] serial: 8250_dw: unconditional pause_for_dlab demotes PL330
  UARTs to PIO
- [High] serial: 8250_dw: dw8250_pause_dma() races with DMA completion
  callbacks
- [Medium] serial: 8250_dw: RX DMA pause in dw8250_idle_enter() strands
  RX bytes on BUSY
--

commit 3e753d1a371f58a95fa2da7afe03559b75ca3007
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_dw: preserve BUSY-safe fractional divisor programming

This commit installs the platform dw8250_set_divisor() callback after
dw8250_setup_port() probes DLF so fractional divisor writes keep BUSY-safe
loopback handling, and changes dw8250_idle_enter()/exit() to pause and
resume active RX and TX DMA channels around DLAB updates.

> diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/=
8250_dw.c
> index 38130521534fb..5414ba6ecb369 100644
> --- a/drivers/tty/serial/8250/8250_dw.c
> +++ b/drivers/tty/serial/8250/8250_dw.c

[ ... ]

> @@ -108,24 +109,46 @@ static inline u32 dw8250_modify_msr(struct uart_por=
t *p, unsigned int offset, u3
>  	return value;
>  }
> =20
> -static void dw8250_idle_exit(struct uart_port *p)
> +/* The port lock serializes DMA callbacks, but not accesses to RBR/THR. =
*/
> +static int dw8250_pause_dma(struct uart_8250_dma *dma)
>  {
> -	struct dw8250_data *d =3D to_dw8250_data(p->private_data);
> -	struct uart_8250_port *up =3D up_to_u8250p(p);
> +	int ret;
> =20
> -	if (d->uart_16550_compatible)
> -		return;
> +	if (!dma)
> +		return 0;
> =20
> -	if (up->capabilities & UART_CAP_FIFO)
> -		serial_port_out(p, UART_FCR, up->fcr);
> -	serial_port_out(p, UART_MCR, up->mcr);
> -	serial_port_out(p, UART_IER, up->ier);
> +	if (dma->rx_running) {
> +		ret =3D dmaengine_pause(dma->rxchan);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	if (dma->tx_running) {
> +		ret =3D dmaengine_pause(dma->txchan);
> +		if (ret) {
> +			if (dma->rx_running)
> +				dmaengine_resume(dma->rxchan);
> +			return ret;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +static void dw8250_idle_exit(struct uart_port *p)
> +{
> +	struct dw8250_data *d =3D to_dw8250_data(p->private_data);
> +	struct uart_8250_dma *dma =3D up_to_u8250p(p)->dma;
> =20
> -	/* DMA Rx is restarted by IRQ handler as needed. */
> -	if (up->dma)
> -		serial8250_tx_dma_resume(up);
> +	if (!d->uart_16550_compatible) {
> +		serial_port_out(p, UART_MCR, d->saved_mcr);
> +		d->in_idle =3D 0;
> +	}
> =20
> -	d->in_idle =3D 0;
> +	if (dma && dma->tx_running)
> +		dmaengine_resume(dma->txchan);
> +	if (dma && dma->rx_running)
> +		dmaengine_resume(dma->rxchan);
>  }

[Severity: High]
Can dw8250_pause_dma() race with DMA completion callbacks and pause a
channel that has already finished in hardware?

dma->tx_running and dma->rx_running are only cleared inside
__dma_tx_complete() and dma_rx_complete() after acquiring p->lock.  If a
transfer completes while another CPU holds p->lock during termios or LCR
updates, the channel is already idle while the flag is still set:

CPU0                              CPU1
serial8250_do_set_termios()
  uart_port_lock_irqsave(&p->lock)
                                  __dma_tx_complete()
                                    uart_port_lock_irqsave(&p->lock)
                                      /* waits; tx_running stays 1 */
  dw8250_set_divisor()
    dw8250_idle_enter()
      dw8250_pause_dma()
        dmaengine_pause(txchan)   <-- channel already completed

On dw-axi-dmac, dma_chan_pause() asserts CHSUSP in hardware, times out
waiting for DWAXIDMAC_IRQ_SUSPENDED, leaves chan->is_paused set, and
returns -EAGAIN.  Because neither axi_chan_block_xfer_start() nor
dma_chan_terminate_all() clears CHSUSP or is_paused, returning the error
without resuming wedges the channel and makes dw8250_set_divisor() skip
programming the new divisor.

Even when pause returns 0 on a completed channel, dw8250_idle_exit()
unconditionally calls dmaengine_resume() based on tx_running/rx_running.
Checking dmaengine_tx_status() for DMA_IN_PROGRESS before pausing (as in
8250_omap.c) and only resuming channels that were paused would avoid both
problems.

[ ... ]

> +	/* DLAB aliases the data registers even on 16550-compatible ports. */
> +	ret =3D dw8250_pause_dma(up->dma);
> +	if (ret || d->uart_16550_compatible)
> +		return ret;

[ ... ]

> +	/* Keep pending RX data intact if the UART is already idle. */
> +	if (serial_port_in(p, usr_reg) & DW_UART_USR_BUSY) {
> +		retries =3D 4;	/* Arbitrary limit, 2 was always enough in tests */
> +		do {
> +			serial8250_clear_fifos(up);
> +			if (!(serial_port_in(p, usr_reg) & DW_UART_USR_BUSY))
> +				break;
> +			ndelay(p->frame_time);
> +		} while (--retries);
> +
> +		if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB) &&
> +		    (serial_lsr_in(up) & UART_LSR_DR)) {
> +			serial_port_in(p, UART_RX);
> +			up->lsr_saved_flags =3D 0;
> +		}
> +		if (up->capabilities & UART_CAP_FIFO)
> +			serial_port_out(p, UART_FCR, up->fcr);
> +	}

[Severity: Medium]
Does pausing RX DMA instead of calling serial8250_rx_dma_flush() strand
already-received bytes in dma->rx_buf when DW_UART_USR_BUSY is asserted?

When a partial RX transfer is in flight, the DMA engine has already moved
bursts into dma->rx_buf while trailing bytes remain in the UART RX FIFO.
Clearing the FIFO and draining UART_RX here wipes those trailing bytes, so
after dw8250_idle_exit() resumes rxchan the FIFO is empty and neither
UART_IIR_RX_TIMEOUT nor UART_IIR_RDI can fire to flush dma->rx_buf via
handle_rx_dma().

Up to PAGE_SIZE - 1 received bytes then stay stuck in dma->rx_buf until
new RX traffic fills the remainder of the buffer, or are silently dropped
if serial8250_release_dma() terminates rxchan on port close.

[ ... ]

> @@ -803,8 +836,12 @@ static int dw8250_probe(struct platform_device *pdev)
>  	if (!data->skip_autocfg)
>  		dw8250_setup_port(p);
> =20
> +	/* Use the platform BUSY handling even when dwlib detected DLF. */
> +	p->set_divisor =3D dw8250_set_divisor;
> +
>  	/* If we have a valid fifosize, try hooking up DMA */
>  	if (p->fifosize) {
> +		data->data.dma.pause_for_dlab =3D true;
>  		data->data.dma.rxconf.src_maxburst =3D p->fifosize / 4;
>  		data->data.dma.txconf.dst_maxburst =3D p->fifosize / 4;
>  		up->dma =3D &data->data.dma;

[Severity: High]
Won't setting pause_for_dlab unconditionally regress all PL330-backed
DesignWare UARTs to PIO mode?

With pause_for_dlab set, serial8250_request_dma() returns -EINVAL unless
both channels report caps.cmd_resume (and caps.cmd_pause on TX).
drivers/dma/pl330.c implements device_pause and device_terminate_all, but
not device_resume, so serial8250_do_startup() will fail DMA setup and
clear up->dma =3D NULL on platforms such as Rockchip RK3568 and RK3588.

Falling back to PIO on high-speed links like Bluetooth HCI UARTs sharply
increases interrupt rate and risks RX FIFO overruns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com?part=3D3
