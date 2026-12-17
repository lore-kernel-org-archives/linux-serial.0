Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497620;
	b=ODT84Ne65Am5NFeJsHDvv5mMlt7z6wmMj22dWRAJbR68xr6yogHIECYhTJPJ/Vpe5HIm
	 8cv/zU3pxwG/m+6Ipt2yQeeAkaM8NKQX5epZdwEPTQIkFgTEhgPoeE/1SlxoWPIkniJv9
	 e0iCR+R0wDcJVXHc8YUAKBCCFq0RgMOxHlM8IBU7NerKzZLMgKHNGqLTOihivCWZvnBco
	 u0q1QpgOsYp178KqDBqCc88vkErdxrtDSXWxMHDMpbBgatR8C8rsmnTGDcBIcfXsScScU
	 LspwIevsLRh6K2Uw9GNu7fTCmN3wGruBxUgmpAk3MZueBZu2vBXxX4MPnnHcvBYNu5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bDflmCyadcFPWLUkEan3cIdmFil+ixLmcMQmo+sxX/k=;
	b=UEAUdihDLNvMThkTsoxa2U6TG2X/2EqksP8BQIHChKVTb2W4IpzVUOS3XkGH/aiGEA9+
	 2nFUGuQiBNQwTxEFoFFp1ySSd2mnoV9LM9O6O/w+WtWQnJ3cgqxSwHRmzMKvA672uRVBL
	 M+bzazKbOUYt9X7RI8rmZkONpsvFTwh9MWbthwrYuE/OHaIB3018hycBG4+BJEnTU6RPp
	 jr74ZoVzDZJ+tZjxJCWR6AM5zXti7LnWN7ofE8cP4Ha4mEeHb9KgITaocudwAwtZAXfr5
	 kXE7qNZpBSN2U/9bn0Ynjajv3pjqVJZnKGcFUXd3vz/YVvhbP58+d9KSACz5bzJFZgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INZAUkNC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF62606A680;
	Thu, 17 Dec 2026 08:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INZAUkNC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9FA41F01566;
	Thu, 17 Dec 2026 08:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497620;
	bh=bDflmCyadcFPWLUkEan3cIdmFil+ixLmcMQmo+sxX/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=INZAUkNCvYyllYCdFS1Ix6slzcd0adTKQ2MdVsmOPmTLDQFaC4lsHXj2oQ/Bl0C4E
	 8r7Kob1mpl4xOsn/mZ5TCvpRF97lEY1hMXgZoUBag1O6zBjQ8jFktrZILhfmghB/PF
	 FsSzxQxBEBVTxHZWjtE0xCyaQnqZn3OaJiae0jM2LB8+BpPKwctu/PCWBauKGKlX71
	 pBuFj3o88RHVIvyJRXKGCBSZ6FdGprLhFd+3axjNRd/AWTmi7kiCt5EC9k6NnGx4nf
	 SNhLCnfYyaNtsDoEp1FCGjxCsQXZNEmndfT7IFTirVOaiP0hnSvot3/D+jWjT0DRw6
	 GgdbGDoh9PpdQ==
Message-ID: <sashiko-outbox-274830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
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
Date: Thu, 17 Dec 2026 08:53:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] serial: 8250_dw: RX DMA data loss and stall on D1 via
  sun6i_dma_tx_status()
- [High] serial: 8250_dw: UAF and NULL deref on close/unbind via
  sun6i-dma
--

commit 660fee5f4b98aa2275ef08e7a87536af2e5d4150
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

serial: 8250_dw: add Allwinner D1 CPR value

This commit adds platform data with a fixed CPR value and a 64-byte FIFO
size for Allwinner D1, D1s, T113, and R528 UARTs, and binds it to the
allwinner,sun20i-d1-uart compatible.

Link: https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci=
@gmail.com

> diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/=
8250_dw.c
> index 38130521534fb..5795ff0cfaf9b 100644
> --- a/drivers/tty/serial/8250/8250_dw.c
> +++ b/drivers/tty/serial/8250/8250_dw.c
> @@ -894,6 +894,22 @@ static const struct dw8250_platform_data dw8250_octe=
on_3860_data =3D {
>  	.quirks =3D DW_UART_QUIRK_OCTEON,
>  };
> =20
> +/*
> + * CPR is not implemented. UART0 has a 64 byte FIFO, the other UARTs
> + * 256 bytes: use 64 for all of them.
> + */
> +static const struct dw8250_platform_data dw8250_allwinner_d1_data =3D {
> +	.usr_reg =3D DW_UART_USR,
> +	.cpr_value =3D FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
> +		     DW_UART_CPR_AFCE_MODE |
> +		     DW_UART_CPR_THRE_MODE |
> +		     DW_UART_CPR_SIR_MODE |
> +		     DW_UART_CPR_ADDITIONAL_FEATURES |
> +		     DW_UART_CPR_FIFO_STAT |
> +		     DW_UART_CPR_FIFO_MODE_FROM_SIZE(64),
> +	.quirks =3D DW_UART_QUIRK_CPR_VALUE,
> +};

[Severity: High]
Can enabling DMA here cause silent RX data loss and wedge RX DMA on
non-console ports?

With p->fifosize now non-zero, dw8250_probe() hooks up DMA on D1/T113
UARTs, which are backed by sun6i-dma.  When an RX transfer shorter than
PAGE_SIZE triggers UART_IIR_RX_TIMEOUT, serial8250_rx_dma_flush() calls
dmaengine_pause(), __dma_rx_complete(), and dmaengine_terminate_async().

sun6i_dma_pause() does not record a paused state, so
sun6i_dma_tx_status() returns DMA_IN_PROGRESS instead of DMA_PAUSED for
the paused transfer.

__dma_rx_complete() then returns early without pushing dma->rx_buf to
the TTY flip buffer or clearing dma->rx_running, and
dmaengine_terminate_async() drops the buffered bytes.  dma->rx_running
remains stuck at 1 until the port is closed and reopened.

[Severity: High]
Can closing or unbinding a DMA-enabled UART race with sun6i-dma
completion callbacks and trigger a NULL pointer dereference or
use-after-free?

sun6i_dma_probe() does not set sdc->slave.device_synchronize, and
vchan_free_chan_resources() does not call tasklet_kill().  On close or
unbind, serial8250_release_dma() calls dmaengine_terminate_sync(), which
does not wait for an in-flight vchan_complete() tasklet:

CPU0                                CPU1
                                    sun6i_dma_interrupt()
                                      vchan_cookie_complete()
serial8250_release_dma()
  dmaengine_terminate_sync(rxchan)
    /* device_synchronize is NULL */
  dma_free_coherent(..., rx_buf, ...)
  dma_release_channel(rxchan)
  dma->rxchan =3D NULL
                                    vchan_complete()
                                      dma_rx_complete()
                                        dma->rxchan  <-- NULL deref

Depending on timing, dma_rx_complete() or __dma_tx_complete() can also
use freed dma->rx_buf, unmapped dma->tx_addr, or devm-freed dw8250_data
after unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217084023.1714=
215-1-angelo.compagnucci@gmail.com?part=3D2
