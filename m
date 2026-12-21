Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841234;
	b=JmiZT4pGF4XN5kL6r5O0LJWD+pygBAhF4YD3uTlbISp7EN/6CoXqtGCOWCB/zO7b2lYG
	 PwroGuDApZNMUU4TdQWpzuPgC38KjNSBeUg4WWkwObg07WLopMcjvh//wTqOXeAvtX016
	 g2lJv5KPYrShuxpzuiDlnptMbh9tC2sv0UZe1+eXMbnzzagpousJFof83p63jSZJaedcg
	 Z6Hgu4IHvaPMhWKi9tnS/rbSJwC/FlQHmfYMZ5mhbnoQlOZOSx6WL+7w3iVEQuMwukPvo
	 /vLVaQWNV0euQnm0QRAbEC7QSW3no73VlkA8Y3FnDcd3SVvlvAjfpOSZsZ2A/mjsNow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841234;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S+lyXE7BkvZyzpOlevKy8tOwnBg3pvmzbVGgpKLEjqk=;
	b=Wx+0DiAiUv8lzzAn27h//AzaP+NMM23EJAlEUK7OnmQ2yBOSv+8aTqCixbK7i2cJREbo
	 19JSNNMI5C2R0qG5m+Kxwh0XeIF7xQoj//TDGMz6w76aAY9bFJINhkdSVBrDQshlRMAyN
	 FonXieO/matRueUm1AK0dFgiaiYkgnicPYYZlOo6WFqqncccSSih4pDTafqOT+4Aqk9I8
	 JtENOVYl9KLUNh2WGqSLqO5Dh2Tl/VOS/hOpRyfOqsLKG70QQIQKrEhGyh+t503nrj+Fo
	 AEcndDtN/OkIowhmimipW8UJiGqdohbBM0ZEju6CI4yhYR/BeS4HQMzhUMXuHTHykzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLtUXFSm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CE1606A336
	for <linux-serial@vger.kernel.org>; Mon, 21 Dec 2026 08:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLtUXFSm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF5C1F000D9;
	Mon, 21 Dec 2026 08:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841233;
	bh=S+lyXE7BkvZyzpOlevKy8tOwnBg3pvmzbVGgpKLEjqk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lLtUXFSmy2pCowYEqSH4wRuaKwhZhVjO5fCLqJ14JmLG6b+PC4E9/PkNXadZBAQWi
	 poOpOp+Ie6e6hL6j7a1l8aaFQDbxbbx+aMwbSf+eYzqVLlwA5w/rIkc4xEyW16SizD
	 i7M6h2Uq5NMIZ2Nfpm24+Rpk+XGsB+Hpq4N37EFpGSx5dJzTCKVgxz2oFjorCifIQv
	 +aSH8dEcYzC70J8setVVbbqx0vC/xWbcf2eJBL7TcNCNIcB+jMPppgVBeJ1MPbOQhK
	 DHJ6nhpZ85EGB1Waq30WaicAjFP4DATxmpAQdT1AZgE4ZZVivh2+dcKGr2ZOMc1E0U
	 oMyTsUYEah24g==
Message-ID: <sashiko-outbox-281199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: 8250_mtk: clear the DMA enable when the port
 runs without DMA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261221-b4-8250-mtk-dma-enable-v1-1-29fe5fa9d191@enser.io>
References: <20261221-b4-8250-mtk-dma-enable-v1-1-29fe5fa9d191@enser.io>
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
Date: Mon, 21 Dec 2026 08:20:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250_mtk: MTK_UART_DMA_EN left uncleared on
  DMA-to-PIO fallback
--

commit 0ed94611afb297850902030d58d28184e45c600d
Author: Erik Peterson <emcp@enser.io>

serial: 8250_mtk: clear the DMA enable when the port runs without DMA

This commit clears MTK_UART_DMA_EN in mtk8250_startup() when up->dma is
NULL so that a port running without DMA is not left in DMA mode by a
previous owner.

> diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250=
/8250_mtk.c
> index 3b6444f422214..91ba04bba4370 100644
> --- a/drivers/tty/serial/8250/8250_mtk.c
> +++ b/drivers/tty/serial/8250/8250_mtk.c
> @@ -191,8 +191,8 @@ static void mtk8250_dma_enable(struct uart_8250_port =
*up)
> =20
>  static int mtk8250_startup(struct uart_port *port)
>  {
> -#ifdef CONFIG_SERIAL_8250_DMA
>  	struct uart_8250_port *up =3D up_to_u8250p(port);
> +#ifdef CONFIG_SERIAL_8250_DMA
>  	struct mtk8250_data *data =3D port->private_data;
> =20
>  	/* disable DMA for console */
> @@ -204,6 +204,14 @@ static int mtk8250_startup(struct uart_port *port)
>  		kfifo_reset(&port->state->port.xmit_fifo);
>  	}
>  #endif
> +	/*
> +	 * A previous owner (bootloader, or the kernel before a kexec) may have
> +	 * left the port in DMA mode. Without DMA here the RX data and timeout
> +	 * interrupts are then never raised: received bytes only make DMA
> +	 * requests, and sit in the FIFO.
> +	 */
> +	if (!up->dma)
> +		serial_out(up, MTK_UART_DMA_EN, 0);
>  	memset(&port->icount, 0, sizeof(port->icount));
> =20
>  	return serial8250_do_startup(port);

[Severity: Medium]
Can MTK_UART_DMA_EN still be left enabled when a port falls back from DMA
to PIO?

mtk8250_probe_of() allocates data->dma from the DT dma-names property, so
up->dma is non-NULL on entry to mtk8250_startup() for a non-console port.
If serial8250_request_dma() fails in serial8250_do_startup() (for example
without CONFIG_MTK_UART_APDMA), it sets up->dma to NULL and returns 0.

mtk8250_set_termios() then skips mtk8250_dma_enable(), leaving any stale
MTK_UART_DMA_EN bits intact so RX interrupts never fire in PIO mode.
Gating the write on !up->dma also leaves stale DMA bits set during the
startup hardware probes in serial8250_do_startup().

Because DMA-enabled ports unconditionally write MTK_UART_DMA_EN in
mtk8250_dma_enable() during mtk8250_set_termios(), clearing the register
unconditionally here would cover both PIO fallback and the startup probes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-8250-mt=
k-dma-enable-v1-1-29fe5fa9d191@enser.io?part=3D1
