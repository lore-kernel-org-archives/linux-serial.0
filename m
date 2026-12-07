Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679001;
	b=UzElJtLpQ+JU4NxgW1vnPS2jbmZu1HW8z1gkv9ad9HWbI7p1Iathb3mRw/pb5MdH8zV/
	 sCYgSsMvOZ2GBMnCSrl0dc6r4T/ibbcP5Jz8QcZy9fWQOVmN0UTuwgcKRFCc8xbUjHVQW
	 LGgAWfBw8ToD0OTLrepEyoKv86ZRsU/LdJoj5XHVeLE0Rsk+KAdL2OtPfdvJD+xj0Y256
	 szxF/taVNFeK+WTFju+fk8yinbz0hc2uWLIqnlF2jA1q1Bz7yUOdnO8rxHMMgPq9xs7Iv
	 4JqHJg7NmFL52NAX4pqivhZLfGWWB8oHCXVbJ+G7KBdlejZJPgIZMg3d6f51I+ie/Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679001;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=q4vWY4aYl/7es1J592lKut+sv+SMgYIbryG2cFGmkL4=;
	b=EFBe7gWcURgeNhfxwH/12zK3Aw8Mf7Xev9tAe7d1df5AwEy6R566HAAwRhDmxeEOlgT8
	 0uWMMCtTGg85tDAeUmYV7Ct97Xd/1p1+HRqFsD71lhlT17nFRXepnQKRgx4If35c6zomi
	 I+fVWiUYt7KmyICbN0eZjjYGW8r1nQ1rNfPzFlWncXO1AE2PHj2ke6CrJvyr2vCo4VTtH
	 bgaqta3rNb1zFIhvc8JnPIH9oIk341o4y1//cxJa/Ld4tHKu7ksKbXhrAZcoAFLFZJsTB
	 jrtkNfoK7QmtU7539X0d4VPDbIVINNPyBw5/44TQsex4DiiqYo+bQq5Pzrr66BfvJKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRIIbA6p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0711606A31D;
	Mon,  7 Dec 2026 21:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRIIbA6p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1402C1F00A10;
	Mon,  7 Dec 2026 21:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679001;
	bh=q4vWY4aYl/7es1J592lKut+sv+SMgYIbryG2cFGmkL4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oRIIbA6pbbeEZkMhMxCaNdEQJ9zYwFdiToLm3LcgIQlGUBQgORvBC2HrbGtOgAgIt
	 YW9LlD/U1b9Tnc7edS0JUyXtkCFjD2XZzokr6ULwgXvxZJBVky1zJdTQ7SnuQtKh9w
	 3c8YQ/dugIkrVqC64LbYN6gJTNvNJMqbLrjBWW45shXzl81AoTTpcqb9VMx0LVrlX6
	 pUp9F6Js3T5rTsDgci40bFkhlH7I0toyLo4wT9vpm2QMOVo/N2RoV1cC/VGRGvB3BU
	 75OCTDHwn2oAYxefMdWkCjVzLXfGsWjau15zPHiVdU9axT7BU+rQsocVijTJEDiSpu
	 uFXmX6cNQ55kQ==
Message-ID: <sashiko-outbox-255166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 2/8] serial: serialize asynchronous write wakeups
 with the port lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261207-submit-serial-8250-dma-cancel-v1-v15-2-89aa2d4c614c@gmail.com>
References: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
 <20261207-submit-serial-8250-dma-cancel-v1-v15-2-89aa2d4c614c@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:30:00 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] serial: atmel: per-byte IRQ-saving port lock in
  atmel_rx_from_ring()
- [Medium] serial: atmel: ATMEL_TX_DMA_BATCH cap amplifies TX DMA/PDC
  overhead up to 8x
- [Low] serial: atmel: undocumented 1-byte PIO TX cap in
  atmel_tx_chars()
--

commit 9e2865ed8f1b26e83c0d7066027b655e5310a6cd
Author: James Hilliard <james.hilliard1@gmail.com>

serial: serialize asynchronous write wakeups with the port lock

This commit acquires the UART port lock around asynchronous write wakeups,
modem status notifications, and transmit helpers across several serial
drivers.  In the Atmel serial driver, it also reworks RX and TX tasklet
locking, caps DMA and PDC TX submissions to 512 bytes, and switches PIO TX
to uart_port_tx_limited().

> diff --git a/drivers/tty/serial/atmel_serial.c b/drivers/tty/serial/atmel=
_serial.c
> index 9c40ccee0c82e..83c41782356a4 100644
> --- a/drivers/tty/serial/atmel_serial.c
> +++ b/drivers/tty/serial/atmel_serial.c
> @@ -37,6 +37,8 @@
>  #include <asm/ioctls.h>
> =20
>  #define PDC_BUFFER_SIZE		512
> +/* Limit the streaming-mapping range cleaned under the TX port lock. */
> +#define ATMEL_TX_DMA_BATCH	512
>  /* Revisit: We should calculate this based on the actual port settings */
>  #define PDC_RX_TIMEOUT		(3 * 10)		/* 3 bytes */

[Severity: Medium]
Does capping kfifo_out_linear() in atmel_tx_dma() and atmel_tx_pdc() to
ATMEL_TX_DMA_BATCH (512 bytes) instead of UART_XMIT_SIZE (4096 bytes)
regress bulk TX performance by multiplying DMA and PDC overhead up to 8x?

On DMA TX, every 512-byte chunk now incurs a full dmaengine submission, a
completion IRQ and tasklet, atmel_complete_tx_dma() calling
dmaengine_terminate_all() (which busy-waits on channel disable in
at_xdmac_device_terminate_all() and atc_terminate_all(), plus runtime PM
transitions on at_xdmac), and a tasklet_tx reschedule.  On PDC TX, each
chunk similarly adds an extra completion IRQ and tasklet_tx round-trip.

Switching to dma_sync_single_range_for_device() already avoids cleaning
unused bytes on short writes without fragmenting 4 KB transfers.

[ ... ]

> @@ -836,9 +838,9 @@ static void atmel_tx_chars(struct uart_port *port)
>  	bool pending;
>  	u8 ch;
> =20
> -	pending =3D uart_port_tx(port, ch,
> +	pending =3D uart_port_tx_limited(port, ch, max(atmel_port->fifo_size, 1=
U),
>  		atmel_uart_readl(port, ATMEL_US_CSR) & ATMEL_US_TXRDY,
> -		atmel_uart_write_char(port, ch));
> +		atmel_uart_write_char(port, ch), ({}));

[Severity: Low]
Does max(atmel_port->fifo_size, 1U) cap PIO TX to a single byte per tasklet
run on non-FIFO Atmel UARTs?

atmel_serial_probe_fifos() leaves atmel_port->fifo_size at 0 when the
atmel,fifo-size DT property is absent.  When starting from idle on a
non-FIFO port, writing the first byte to THR transfers immediately into the
shift register and leaves ATMEL_US_TXRDY set, so uart_port_tx() could write
a second byte right away; exiting after one byte forces an extra TXRDY
interrupt and tasklet_tx schedule.

The commit message also does not mention or explain this change to PIO TX
in atmel_tx_chars().

[ ... ]

> @@ -1513,6 +1517,8 @@ static void atmel_rx_from_ring(struct uart_port *po=
rt)
>  	while (ring->head !=3D ring->tail) {
>  		struct atmel_uart_char c;
> =20
> +		guard(uart_port_lock_check_sysrq_irqsave)(port);
> +
>  		/* Make sure c is loaded after head. */
>  		smp_rmb();

[Severity: Medium]
Can acquiring uart_port_lock_check_sysrq_irqsave on every iteration of the
ring drain loop regress PIO RX performance?

Previously atmel_tasklet_rx_func() took the port lock once per RX burst,
whereas every received PIO character now runs an IRQ-saving spinlock/unlock
and SysRq check (up to 1024 times per tasklet run), increasing softirq CPU
overhead and risking RX ring overruns at high baud rates.

Processing characters in bounded batches per lock acquisition and breaking
early only when uart_prepare_sysrq_char() captures a SysRq character would
keep IRQ-off latency bounded without per-byte locking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-submit-ser=
ial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com?part=3D2
