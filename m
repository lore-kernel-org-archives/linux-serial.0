Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672510;
	b=uOEPamgQsBLyvyH+Kg6SM4UQAmwc7eZCDpi4zLkFODxMTriWTnw7HnaLYH/eSMwo8tz9
	 NmBP1J9Wtz8fDxd7vWU3M69hRIuemdFBx2+gJqRF1Cn7oJCk8HhCsU52yr7GQp8Rnw/iV
	 uq+46NSCu3yc6Q7OgiTeHMohHOkbfO/B9ClNEWTBo3CJrdU8q4k5bO8VHlBaTQLYitxxm
	 qx+hkz3j6MU5u5i/QqQizvPELMj+lc10lePtIWZEs8W6U9bOFgb17fqxLh3/Ao2RPa14u
	 XrmXTt7RCmzNdHbbOrCrj6S8QlYwMoWGi26G+sCday31pAfv9AHFVdBKehAU+FXXhSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=v5SFCn1jcG540NtDhlu8xQqyNW8kFw073yYYB59Dnxk=;
	b=0BBseD5ba40yDmm/z5eagtvt2nwevNy+5LoQrNMkLf5o6c5m8hcOYmz6D1y8pfA7muLP
	 OLz5GpjH0zCKIO+R5MKD2i8JWX1QttWgr+XTeJ4TClP5tv993IXVqhB6I8uTpMBFXLSS0
	 T6tGEC4Pqh3d2wc/emguSj9ru69cMB+DmnGdINyNCmY+UXoymMELm2BhuR+NHmhW8nzvq
	 i0w9UW9Vuz3jWpxjT5FO0O26SkoI8TaHsSlMnSAprmFrMFq7CsvQD9RJfjkUlLizzPicQ
	 CGzX5XS6Wz6olY2TlqMWqc9FadrjKg3paW5Yb5vCwrBeEaTFSkgOUSB91d5yzlkaCHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoU293PT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E236606A31C
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 19:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoU293PT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5051F00936;
	Mon,  7 Dec 2026 19:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672510;
	bh=v5SFCn1jcG540NtDhlu8xQqyNW8kFw073yYYB59Dnxk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FoU293PTlFOjwfyhHq7ogM0xRRYsykHRQ39hrBtVJPGAMGF++j3Ehk8xko59ciVXC
	 oID1DdHMgmkPn0SOEqlIDz/hJgoJnNlyD48MVizBI8SDsIr08ZI/FJ22bLQr4wRKZQ
	 ywiQ5J7c0PUlWcuXYpd/tihfhrOUFziCUkwvNhq3L7WS4eD6V4Wx8gum2RpiF05wNx
	 6x3NETVULRvy+E1AeDyMosmuvjTWHEN5oiWayjxmHPGzSwMjEQvpzRPTZyCcShjlVN
	 fLccG5SMNkzw5gw4jFiy2fYc0KDnKvKAN9FAutMcaLEFTrZf8ZCPObiBHrA7iuaZOA
	 OqUL6535nimQQ==
Message-ID: <sashiko-outbox-254918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] serial: tegra: ignore stale DMA completion
 callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Austin Schlegel" <schlegelas@outlook.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261207-serial-tegra-dma-uaf-v4-3-4fdb99d96117@outlook.com>
References: <20261207-serial-tegra-dma-uaf-v4-0-4fdb99d96117@outlook.com>
 <20261207-serial-tegra-dma-uaf-v4-3-4fdb99d96117@outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:41:49 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: tegra: stale DMA callback races with GPC DMA
  tegra_dma_sid_free()
--

commit dd0e048c878eb18f21538a301c80d5caedda7d12
Author: Austin Schlegel <schlegelas@outlook.com>

serial: tegra: ignore stale DMA completion callbacks

This commit takes the port lock before checking DMA state in
tegra_uart_tx_dma_complete(), and makes both TX and RX DMA completion
callbacks return early when the transfer is no longer active or not yet
complete.

Link: https://lore.kernel.org/all/sashiko-outbox-172211@kernel.org/

> diff --git a/drivers/tty/serial/serial-tegra.c b/drivers/tty/serial/seria=
l-tegra.c
> index 5ca58cd040480..a0b909a5ef19c 100644
> --- a/drivers/tty/serial/serial-tegra.c
> +++ b/drivers/tty/serial/serial-tegra.c
> @@ -532,16 +532,39 @@ static void tegra_uart_tx_dma_complete(void *args)
>  	struct dma_tx_state state;
>  	unsigned long flags;
>  	unsigned int count;
> +	enum dma_status status;
> +
> +	uart_port_lock_irqsave(&tup->uport, &flags);
> +
> +	/*
> +	 * dmaengine_terminate_all() does not wait for a callback that is
> +	 * already running. If tegra_uart_stop_tx() or
> +	 * tegra_uart_flush_buffer() stopped this transfer while we were
> +	 * waiting for the port lock, they have already handled it and
> +	 * cleared tx_in_progress, so there is nothing left to do.
> +	 */
> +	if (tup->tx_in_progress !=3D TEGRA_UART_TX_DMA)
> +		goto out;
> +
> +	/*
> +	 * A new transfer may have been started after this one was stopped.
> +	 * Its cookie is normally still in progress, so leave it to its own
> +	 * callback. If it has already completed, handling it here is fine:
> +	 * its own callback will then find it is no longer current.
> +	 */
> +	status =3D dmaengine_tx_status(tup->tx_dma_chan, tup->tx_cookie, &state=
);
> +	if (status !=3D DMA_COMPLETE)
> +		goto out;
> =20
> -	dmaengine_tx_status(tup->tx_dma_chan, tup->tx_cookie, &state);
>  	count =3D tup->tx_bytes_requested - state.residue;
>  	async_tx_ack(tup->tx_dma_desc);
> -	uart_port_lock_irqsave(&tup->uport, &flags);
>  	uart_xmit_advance(&tup->uport, count);
>  	tup->tx_in_progress =3D 0;
>  	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
>  		uart_write_wakeup(&tup->uport);
>  	tegra_uart_start_next_tx(tup);
> +
> +out:
>  	uart_port_unlock_irqrestore(&tup->uport, flags);
>  }

[Severity: Medium]
Can handling a newly completed transfer from a stale callback race with
tegra_dma_xfer_complete() in the GPC DMA driver and stall TX?

In drivers/dma/tegra186-gpc-dma.c, tegra_dma_isr() holds tdc->vc.lock and
calls tegra_dma_xfer_complete(), which updates the completed cookie via
vchan_cookie_complete() before calling tegra_dma_sid_free() and clearing
tdc->dma_desc.

Unlike the new transfer's own callback (which waits for tdc->vc.lock in
vchan_complete()), a stale callback is already running outside
tdc->vc.lock.  tegra_dma_tx_status() checks dma_cookie_status() locklessly
and returns DMA_COMPLETE immediately:

CPU0 (tegra_dma_isr)              CPU1 (stale tx_dma_complete)
lock(&tdc->vc.lock)
tegra_dma_xfer_complete()
  vchan_cookie_complete()
                                  uart_port_lock_irqsave()
                                  dmaengine_tx_status() -> DMA_COMPLETE
                                  tegra_uart_start_next_tx()
                                    ...
                                    tegra_dma_prep_slave_sg()
                                      tegra_dma_sid_reserve()  <-- -EINVAL
  tegra_dma_sid_free()
  tdc->dma_desc =3D NULL
unlock(&tdc->vc.lock)

tegra_dma_sid_reserve() tests the slave ID bit without tdc->vc.lock and
fails with -EINVAL, so tegra_dma_prep_slave_sg() returns NULL.  Even if
tegra_dma_sid_free() finishes first, tegra_dma_issue_pending() silently
returns if tdc->dma_desc is still non-NULL.

tegra_uart_start_next_tx() ignores the -EIO return from
tegra_uart_start_tx_dma(), leaving tx_in_progress cleared with unsent
bytes in xmit_fifo and TX stalled.  tegra_uart_rx_dma_complete() has the
same race, leaving rx_dma_active false while UART_IER_RDI stays masked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-serial-teg=
ra-dma-uaf-v4-0-4fdb99d96117@outlook.com?part=3D3
