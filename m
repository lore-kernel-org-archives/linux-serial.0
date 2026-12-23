Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999302;
	b=q4b5wLjqtyg1bnvUpFpUdYpC8bONYhQI3SS77XNvZg2uNiG7/C/HlRyUka3rUDOQ2W7n
	 FZnxhGFY/J4mKQJGbK8femkDN7b00fp7S3ZQhaX82QQ0pkOKRFfpI/e9r5YDm8S38K8TU
	 0KoDAQSOF8RHXbl/cOik5iAdS+mCJAUPVuQHFz3OpKndBIsXnGSANmCTFYQIN6FW+FplU
	 ZJrd+77HaYzKwwW80L+YtnJIQHshWtO/TB5hx+PgPhgPAMc0bRExoGF5OaLD3HGO0F/zh
	 HzvwzXUMHzEyrAR+h0IViONED2vww7L79gWebfWG6BwecSDx9CpSLKqHUMKMqIl73zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4XJvSD+SDIQ1e0Mtc36hzVpGbgACv0c+IpxVPI1p7Kk=;
	b=K6t546D71teUJrPcKEGZwGeXnst+TF433q8FsIF8gopamA7JVQf/eaUfU5slwPxQEFZY
	 z5R3IaA/mGdTr8zS4r3t4SHGaqQQhkJ0QG8y1ByAGr7bd1Ogk1rXOhNhSruddXSh4Iy5K
	 lorLwxy6DCx1+OZXEhorQd2jt9cM+TKOLiTHvAo4hV/MWdvG/yC0oM51RczgN69AMQ9+J
	 Y+ezGzz+2En2yqCGd/QQX72Rvn+VqAXlK7RmSCsiLFb6/mupsrRcNsQIkQYpDlGQMHKK1
	 7hBPwyv1FmpWpCRgEcRO5xhiLxOQET6JAZKe5LhI7/yntSExYwMe22DnzVHPuG42YKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQ16UA8o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA85606A333
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 04:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQ16UA8o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58EAA1F000D9;
	Wed, 23 Dec 2026 04:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999302;
	bh=4XJvSD+SDIQ1e0Mtc36hzVpGbgACv0c+IpxVPI1p7Kk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bQ16UA8oNVEFh+a/ojJ1eSlzYX47tY1hRuixJuN9thdRoICKU8M5O+2SppTYD+5co
	 HI18pcm+pgZChlp9/UDd/+VAA6+vKteybxPQI5UBX7xm8ckcYjrfFLuz/HybM/ZoM3
	 j1jWy6RyS1fKVzIM6g3ahjJkbnbsDqOHYDa3qQUNWhLZNdt/DwBSACs0eDVnyT6Qa9
	 CyZ4XZnu6TB1U16OgYpZefaZZnpJByIbB/M0Q94GCbDh+xgmzRlLUICY0+cgkqI1fG
	 r7aZJ1GrjC8Pffe18TBNaP2D7ZSZixVY0LOEGopFW5kykByJ3yVgWjdnWIcf3kntFi
	 tF80RkYko2VMw==
Message-ID: <sashiko-outbox-285461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 22/26] serial: 8250: centralize RX DMA callback
 entry in 8250_base
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-22-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-22-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:15:00 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] serial: 8250_mtk: open() latches RX DMA ring before
  tcsetattr() PIO fallback
- [Medium] serial: 8250_mtk: submission-time rx_discard lags and inverts
  CREAD changes
- [Medium] serial: 8250_mtk: silent APDMA-to-PIO RX demotion on
  IGNBRK/BRKINT/PARMRK/INPCK
- [Medium] serial: 8250_mtk: mtk8250_shutdown() latches
  MTK_UART_DMA_EN_TX without clearing
--

commit 2a6ae258b56db536809d935a6d784b10a709f02c
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: centralize RX DMA callback entry in 8250_base

This commit routes generic, OMAP, and MediaTek RX DMA descriptor submission
and completion callbacks through 8250_base, and reworks MediaTek's RX ring
lifecycle, error reporting, and termios handling under the port lock.

> diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250=
/8250_mtk.c
> index 4763679be1522..83dc1db1b6027 100644
> --- a/drivers/tty/serial/8250/8250_mtk.c
> +++ b/drivers/tty/serial/8250/8250_mtk.c

[ ... ]

> @@ -125,41 +134,133 @@ static void mtk8250_dma_rx_complete(void *param)

[ ... ]

> +static int mtk8250_rx_dma(struct uart_8250_port *up)
>  {
> +	struct mtk8250_data *data =3D up->port.private_data;
>  	struct uart_8250_dma *dma =3D up->dma;
> -	struct dma_async_tx_descriptor	*desc;
> +	struct dma_async_tx_descriptor *desc;
> +	unsigned int delay;
> +	int ret;
> +
> +	lockdep_assert_held_once(&up->port.lock);
> +	if (data->rx_status !=3D DMA_RX_RUNNING || dma->shutting_down || up->rx=
_stopped)
> +		return -EBUSY;
> +	if (dma->rx_cookie > 0)
> +		goto enable;
> +	/* The workqueue clears pending before the worker takes the port lock. =
*/
> +	if (data->retry_armed)
> +		return -EBUSY;
> =20
>  	desc =3D dmaengine_prep_slave_single(dma->rxchan, dma->rx_addr,
>  					   dma->rx_size, DMA_DEV_TO_MEM,
>  					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
>  	if (!desc) {
> -		pr_err("failed to prepare rx slave single\n");
> -		return;
> +		ret =3D -EBUSY;
> +		goto retry;
>  	}
> =20
> -	dmaengine_desc_set_callback(desc, mtk8250_dma_rx_complete, NULL, up);
> -
> -	dma->rx_cookie =3D dmaengine_submit(desc);
> +	ret =3D serial8250_rx_dma_submit(dma, desc);
> +	if (ret)
> +		goto retry;
> =20
> +	data->retry_ms =3D 0;
> +	/* A termios change cannot split bytes already owned by this ring. */
> +	data->rx_discard =3D !!(up->port.ignore_status_mask & UART_LSR_DR);
>  	dma_async_issue_pending(dma->rxchan);

[Severity: Medium]
Can sampling data->rx_discard at submission time cause CREAD toggles to lag
by a full RX transfer and drop valid data after CREAD is re-enabled?

Because mtk8250_rx_dma() pre-submits an idle descriptor and skips updating
data->rx_discard when dma->rx_cookie > 0, clearing CREAD via tcsetattr()
leaves the already-armed descriptor with rx_discard false.  Unwanted bytes
received while CREAD is clear then complete that descriptor and are deliver=
ed
to the TTY, and the rearm submits the next idle descriptor with rx_discard
true.

When userspace later re-enables CREAD, mtk8250_rx_config() -> mtk8250_rx_dm=
a()
hits dma->rx_cookie > 0 and leaves rx_discard true, so mtk8250_rx_drain()
silently discards up to MTK_UART_RX_SIZE (32 KiB) of valid RX data.

[ ... ]

> +static void mtk8250_rx_config(struct uart_8250_port *up)
> +{
> +	struct uart_8250_dma *dma =3D up->dma;
> +	struct uart_port *port =3D &up->port;
> +	struct mtk8250_data *data =3D port->private_data;
> +
> +	lockdep_assert_held_once(&port->lock);
> +	if (data->rx_status =3D=3D DMA_RX_START || data->rx_status =3D=3D DMA_R=
X_SHUTDOWN)
> +		return;
> +
> +	/*
> +	 * APDMA cannot report a live prefix. Once the ring owns RBR,
> +	 * switching to PIO could deliver newer bytes before its callback.
> +	 * Select PIO for per-byte status only before the ring starts.
> +	 */
> +	if (!dma->rx_ring && ((port->ignore_status_mask & UART_LSR_DR) ||
> +	    (port->read_status_mask & (UART_LSR_BI | UART_LSR_FE | UART_LSR_PE)=
))) {
> +		data->rx_status =3D DMA_RX_PIO;
> +		cancel_delayed_work(&data->rx_retry);
> +		data->retry_armed =3D false;
> +		data->retry_ms =3D 0;
> +		return;
> +	}
> +
> +	data->rx_status =3D DMA_RX_RUNNING;
> +	mtk8250_rx_dma(up);
>  }

[Severity: Medium]
Does open() latch dma->rx_ring before userspace has a chance to select PIO
via tcsetattr()?

During open(), uart_port_startup() calls uart_change_line_settings() with t=
he
default tty_std_termios (CREAD set, and none of INPCK, PARMRK, BRKINT, or
IGNBRK set).  That invokes mtk8250_rx_config() -> mtk8250_rx_dma(), which
sets dma->rx_ring =3D true before open() returns.  A subsequent tcsetattr()
requesting per-byte error reporting then sees dma->rx_ring already true and
stays on APDMA for that open.

[Severity: Medium]
Does checking UART_LSR_BI | UART_LSR_FE | UART_LSR_PE in read_status_mask
silently demote APDMA RX to byte-by-byte PIO on reopen?

Previously, mtk8250_dma_enable() enabled APDMA RX regardless of c_iflag.
With this change, tty_save_termios() persists INPCK, BRKINT, PARMRK, or
IGNBRK across close/reopen, so on the next open serial8250_set_errors_and_i=
gnores()
populates read_status_mask while dma->rx_ring is still false.
mtk8250_rx_config() then leaves the port in DMA_RX_PIO, forcing every RX
interrupt through serial8250_rx_chars() while the 32 KiB APDMA ring sits
unused, increasing interrupt overhead and risking RX FIFO overruns on
high-speed links.

[ ... ]

> @@ -217,8 +326,13 @@ static void mtk8250_shutdown(struct uart_port *port)
>  	int irq =3D data->rx_wakeup_irq;
> =20
>  #ifdef CONFIG_SERIAL_8250_DMA
> -	if (up->dma)
> -		data->rx_status =3D DMA_RX_SHUTDOWN;
> +	if (up->dma) {
> +		scoped_guard(uart_port_lock_irqsave, port) {
> +			data->rx_status =3D DMA_RX_SHUTDOWN;
> +			serial_out(up, MTK_UART_DMA_EN, up->dma->tx_pio ? 0 : MTK_UART_DMA_EN=
_TX);
> +		}
> +		cancel_delayed_work_sync(&data->rx_retry);
> +	}
>  #endif
> =20
>  	serial8250_do_shutdown(port);

[Severity: Medium]
Can this leave MTK_UART_DMA_EN_TX latched in hardware after shutdown?

When tx_pio is false, mtk8250_shutdown() writes MTK_UART_DMA_EN_TX even if
mtk8250_dma_enable() never ran, and nothing clears MTK_UART_DMA_EN to 0 aft=
er
serial8250_do_shutdown() releases the TX DMA channel.  If a later open falls
back to PIO because serial8250_request_dma() fails in serial8250_do_startup=
(),
up->dma is cleared and mtk8250_dma_enable() is skipped, leaving TX DMA
enabled in hardware while the driver attempts PIO TX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D22
