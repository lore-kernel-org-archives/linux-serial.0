Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532994;
	b=dpMNUrCPtL8WSwmYoDk1+ZoJ7xEbVE15BoyS+hW7tDlZ/bxgIaqgQ/JBYzrRKWQi0Dro
	 d3F0HhadOY8K9koo988Z3GjYcDVzSVuDkWSCIWjg2U6TjOQ5L7ylt5qRts/wCAbE3D0/o
	 eorLiCcM7iUiryAvR2OOLJFzQoBDyQ+59FgTP2DrIZNIz2DQV03wLIwLck9oncYWSxE2Z
	 blPEtAReqOT/G0pK3Wu6TPMWUDo1GBpogh+HpnZp9X5NHlY+WVRnmbYCje/NP2Pwpi92T
	 KJ9EGIvD763BEfnvxPD73JFFg/lxudvhEQnHny9WqBZcMdD73T8cfV+dguQXOzewMkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532994;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OCceXL6Fc3x55AltyBQ2sw7ZVgipc0yiq7V+YpeRy2w=;
	b=oWDWystAbQ6uIysWRZN8nRhNyUpFfalo6joUR5GQIA2T1SJdkrWZRYblQEr7ly6T8c0A
	 4/qPbqNxfPZelQR/nEhmq5qA1rQ2RkQGr1UxiB5NPrQ3Ky0HJny9NPbqGbMAolOjkPfBy
	 On8d34BStdteDhcBFbB9bhBk/or0SndAdksOO8IaTtsgLZOu40N68KDHIqqwUsNldhDPl
	 7r0SqTwgrjJunusiGVtyv1NlPPLw5ommd2o8omU17+5zrVDtqucJbpP31P1iNaJSTEW8t
	 MpbVLh9YWfmR4v/nr3+DeHb0O9BzQsZ4o/fRl9mLsHuwCejM3FllzKGZEAlrs0uoh2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9xacKFx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E35606A31D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9xacKFx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5C421F000DA;
	Thu, 17 Dec 2026 18:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532993;
	bh=OCceXL6Fc3x55AltyBQ2sw7ZVgipc0yiq7V+YpeRy2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h9xacKFxcp/6LazzmSdO7pOedFMxBrfBvX7S/AMBNVSlp/rhHQlP8p1R5bUZKeoh5
	 huIVjA1J/3Njtdy+v5O87IzU6Rt0ciKbTPzu8/iyD5BZID1F53evDNlIRoUQAnhzix
	 Pf0YDai8J8rIrmCBma/m68AkWT5HaQXz+D+OxcxXRXVQVKK+h8QahCEQrSNJFqdJpW
	 ZETKHO65yi8/5frfjWHYoex4vpVtT/7LbHGW/eiLgK7rwxLzrv0ezg61Hyj5YfzKsQ
	 8RS5iD4T99PlUZqYM1AjBuY1tyef11EAcLoTDfG+FjSALAr2TL1hfLAAQ7r/JyAhBk
	 ENdNvFxBuIulQ==
Message-ID: <sashiko-outbox-275943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] serial: 8250: prevent DMA callbacks from
 restarting a closing port
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261217-submit-serial-8250-fixes-v1-v3-1-a80192238cd4@gmail.com>
References: <20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com>
 <20261217-submit-serial-8250-fixes-v1-v3-1-a80192238cd4@gmail.com>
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
Date: Thu, 17 Dec 2026 18:43:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250: sleep-in-atomic in serial8250_do_shutdown() on
  MediaTek DMA
--

commit 47f0dd09ce193776a6bd12f0c5e2e4c930fed9e7
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: prevent DMA callbacks from restarting a closing port

This commit adds a shutting_down flag to struct uart_8250_dma protected by
the UART port lock and flushes active RX DMA under the port lock during
shutdown so DMA completion callbacks cannot restart a closing port.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 3bb4cbfef3f90..a07d2b87bc0cd 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c
> @@ -2433,6 +2433,10 @@ void serial8250_do_shutdown(struct uart_port *port)
>  	 * Synchronize UART_IER access against the console.
>  	 */
>  	scoped_guard(uart_port_lock_irqsave, port) {
> +		if (up->dma) {
> +			up->dma->shutting_down =3D true;
> +			serial8250_rx_dma_flush(up);
> +		}
>  		up->ier =3D 0;
>  		serial_port_out(port, UART_IER, 0);
>  	}

[Severity: Medium]
Can calling serial8250_rx_dma_flush() under uart_port_lock_irqsave sleep in
atomic context on MediaTek UARTs using mtk-uart-apdma?

mtk8250_shutdown() calls serial8250_do_shutdown().  Because
mtk8250_probe_of() leaves data->dma->rx_dma NULL, serial8250_set_defaults()
installs serial8250_rx_dma().  An interrupt reaching handle_rx_dma() with
UART_LSR_DR set while rx_running is zero then sets dma->rx_running =3D 1.

serial8250_rx_dma_flush() then calls dmaengine_pause() and
dmaengine_terminate_async() with port->lock held and IRQs disabled.

In mtk-uart-apdma.c, mtk_uart_apdma_device_pause() sleeps in
synchronize_irq(), and mtk_uart_apdma_terminate_all() sleeps in
readx_poll_timeout() and synchronize_irq(), causing a sleep-in-atomic bug
or hang on port close or suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-submit-ser=
ial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com?part=3D1
