Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656033;
	b=SGZRBTPvhGYsG48uv77pmJSgStaksr5YeBD2pevc+ggxYYoBN9qJvte0FlH5xQGlaDiZ
	 m4Yw2JUhohwI/nXeRBuPml/1DhI+Ukx0j5FQZ2PEcO6li+uaf45cz7qtfewjEn9rO3fP0
	 yacZrX8WNozgnlRRJz9LK/z0gelLtcb84osxsNW/wRYouian4XPAh6YXsJQZOef/QZBhe
	 jAUaShIRZIze9OacY8zGORSzPSmm4qT21BnbFSajC4KOHejvNa+FYpTqPyeMy9SJaJprU
	 8ESbbBrL10GPLy2ue2bRqq55R+aoMoS7sGe73BZ+/1jcN3mn7DOMB3kKypvCxhnt3rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Y5bKkZNedMBQUtl3wwWPPLXtS1PmUacjl036syAxtw=;
	b=EHLol/bfZJjUoVsY9fNzYMXYGk8rfg1/Z2sirnAfrmSnH7uEE9UMEQuj2vpUZZ1rz1LU
	 i4wnJQXGt3xMSaVtenygaUDAZPKd9kGkOmAlgtkLlWGybnHbtc+B3Y2IkKwcBEldeUrMz
	 n+JZjP6G33gjyiJRUR3WfJ1QN8aZ17IGQkFRO6a95noPDB5HnT7k5FwxZEUPpvXKuqFij
	 iNNgyHWtzkpI49OJZ64J2zY3aPSAyLLJmZrAfsO4sNPSDF/y8NLU2RYX7n+PKP+EdbV98
	 HHcHWsRBCwkAy7fHgYMq4MxFsBv/Q0tIN87imyDfh4ErXcm37V0rz21RMtsVgeSEYuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRRRqMF+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE88E606A32D;
	Sat, 19 Dec 2026 04:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRRRqMF+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BF951F000D9;
	Sat, 19 Dec 2026 04:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656033;
	bh=9Y5bKkZNedMBQUtl3wwWPPLXtS1PmUacjl036syAxtw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dRRRqMF+KUNXsOZ5G5EYcVDeG5qFF26T+t8Htla8z3Itmd1j1TWRXqoMkOwD3MaEM
	 0Jngxf/1mOsKopGTeUQ+IL7DXIA3BAcTastv49TZ6yIKSegPuok91X8XoKxDOsmXHR
	 D4+z70LEHxtnoywLmyA4S8Fu9shd/TlsImZE4n2/ZrQJkDmB/aqYze/E6uKSSNNcur
	 WH1ayP0EY1Ec2RAi5z3JsJpJEn8llEwLKvLPz4p4Fi2A9+ITBEZFCdiqdWwmK1BgOv
	 B7gM4vTFdX4EQe8OLu3zCS33ltcpuEmwZ6Ps2+vDOB++AFKiBJNttUKfjU4qYAzgrs
	 lHB28+jBgf2Vg==
Message-ID: <sashiko-outbox-279020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 02/15] serial: 8250_mtk: keep the APDMA receive ring
 private
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-2-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
 <20261218-submit-serial-8250-dma-cancel-v1-v18-2-02f62c3f636f@gmail.com>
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
Date: Sat, 19 Dec 2026 04:53:53 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] serial: 8250_mtk: hardirq storm and tasklet starvation when
  APDMA ring stops
- [Medium] serial: 8250_mtk: APDMA RX remains active and delivers data
  after stop_rx()
- [Medium] serial: 8250_mtk: mtk8250_needs_pio() needlessly disables RX
  DMA for IGNPAR
- [Medium] serial: 8250_mtk: mtk8250_rx_mode() switches to PIO without
  quiescing APDMA
--

commit 4b1f7ebd6e031f2e752912b6fb8fa0351aca4371
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_mtk: keep the APDMA receive ring private

This commit keeps the MediaTek APDMA receive ring private to 8250_mtk by
adding a use_rx_pio() hook to prevent generic 8250 RX DMA from taking over
the channel, handling PIO fallback and mode switching, realigning the TX
FIFO at startup, and tracking explicit stop_rx() requests.

> diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250=
/8250_mtk.c
> index 3b6444f422214..3913fb11959e7 100644
> --- a/drivers/tty/serial/8250/8250_mtk.c
> +++ b/drivers/tty/serial/8250/8250_mtk.c

[ ... ]

> @@ -91,122 +97,308 @@ enum {

[ ... ]

> +static void mtk8250_dma_rx_complete(void *param)
> +{
> +	struct uart_8250_port *up =3D param;
> +	struct uart_8250_dma *dma =3D up->dma;
> +	struct mtk8250_data *data =3D up->port.private_data;
> +
> +	guard(uart_port_lock_check_sysrq_irqsave)(&up->port);
> =20
> -	uart_port_unlock_irqrestore(&up->port, flags);
> +	if (data->rx_status =3D=3D DMA_RX_SHUTDOWN)
> +		return;
> +	if (data->rx_status =3D=3D DMA_RX_RUNNING)
> +		mtk8250_rx_status(up);
> +	mtk8250_rx_drain(up);
> +	dma->rx_cookie =3D 0;
> +	if (data->rx_status =3D=3D DMA_RX_RUNNING)
> +		mtk8250_rx_dma(up);
>  }

[Severity: Medium]
Can mtk8250_dma_rx_complete() still deliver RX data and breaks after
serial8250_stop_rx() has been called?

serial8250_stop_rx() sets up->rx_stopped and masks UART_IER, but leaves
MTK_UART_DMA_EN_RX enabled, so APDMA continues pulling bytes from the FIFO.
During uart_suspend_port(), ops->stop_rx() runs before a TX-empty poll that
can sleep up to 30ms prior to mtk8250_shutdown() setting DMA_RX_SHUTDOWN.

Because mtk8250_dma_rx_complete() only checks DMA_RX_SHUTDOWN, it still
runs mtk8250_rx_status() and mtk8250_rx_drain() during that window,
pushing bytes and break/SAK events after reception was stopped.  Checking
up->rx_stopped here (and clearing MTK_UART_DMA_EN_RX on stop_rx) would
prevent delivery once RX is stopped.

[ ... ]

> +static bool mtk8250_use_rx_pio(struct uart_8250_port *up)
>  {
> -	struct uart_8250_dma *dma =3D up->dma;
>  	struct mtk8250_data *data =3D up->port.private_data;
> -	int lcr =3D serial_in(up, UART_LCR);
> =20
> -	if (data->rx_status !=3D DMA_RX_START)
> +	/* A failed rearm does not switch the UART to PIO. */
> +	lockdep_assert_held_once(&up->port.lock);
> +	if (up->rx_stopped)
> +		return false;
> +	if (data->rx_status =3D=3D DMA_RX_RUNNING)
> +		mtk8250_rx_status(up);
> +
> +	return data->rx_status =3D=3D DMA_RX_START || data->rx_status =3D=3D DM=
A_RX_PIO;
> +}

[Severity: High]
Can returning false here while UART_IER_RDI remains unmasked cause an
infinite hardirq storm that starves the APDMA completion tasklet?

On every normal APDMA completion, mtk_uart_apdma_rx_handler() clears
VFF_EN in hardirq and defers mtk8250_dma_rx_complete() (which rearms
APDMA) to TASKLET_SOFTIRQ via vchan_cookie_complete().  While VFF_EN is
clear, incoming bytes stay in the UART FIFO and assert the level-triggered
UART RX interrupt:

<hardirq: APDMA>
  mtk_uart_apdma_rx_handler()
    mtk_uart_apdma_write(c, VFF_EN, VFF_EN_CLR_B)
    vchan_cookie_complete()
      tasklet_schedule(&vc->task)  /* deferred to softirq */
<hardirq: UART>
  serial8250_handle_irq_locked()
    handle_rx_dma() -> mtk8250_use_rx_pio()  /* returns false */
    return IRQ_HANDLED  <-- RDI still asserted, loops forever

Because mtk8250_rx_dma() only masks UART_IER_RDI on the retry failure path
and mtk8250_use_rx_pio() neither reads UART_RX nor masks UART_IER_RDI in
DMA_RX_RUNNING, the UART hardirq re-enters continuously and starves
vchan_complete() on the same CPU, locking up the CPU.

> +static bool mtk8250_needs_pio(struct uart_port *port, const struct kterm=
ios *termios)
> +{
> +	return uart_console(port) || !(termios->c_cflag & CREAD) ||
> +	       (termios->c_iflag & (IGNBRK | BRKINT | PARMRK | INPCK | IGNPAR));
> +}

[Severity: Medium]
Does checking IGNPAR here needlessly disable APDMA RX offload when IGNPAR
has no per-byte effect?

In serial8250_set_errors_and_ignores(), UART_LSR_PE and UART_LSR_FE are
only added to port->read_status_mask when INPCK is set, and UART_LSR_OE is
only added to port->ignore_status_mask when both IGNBRK and IGNPAR are set.
Because serial8250_read_char() masks lsr with port->read_status_mask before
uart_insert_char(), IGNPAR alone is a no-op even in PIO mode, while every
combination where IGNPAR matters is already matched by INPCK or IGNBRK.

As a result, any workload configuring c_iflag =3D IGNPAR silently falls back
from 32 KiB APDMA RX rings to per-FIFO-trigger PIO interrupts, raising RX
IRQ rates dramatically and risking overruns at high baud rates.

> +static void mtk8250_rx_mode(struct uart_8250_port *up, bool pio)
> +{
> +	struct mtk8250_data *data =3D up->port.private_data;
> +
> +	lockdep_assert_held_once(&up->port.lock);
> +	if (!up->dma || !up->dma->rxchan || data->rx_status =3D=3D DMA_RX_SHUTD=
OWN)
>  		return;
> =20
> +	if (pio) {
> +		if (data->rx_status =3D=3D DMA_RX_RUNNING) {
> +			/*
> +			 * Gate requests before sampling the ring. Bytes can
> +			 * precede the DMA IRQ and must precede any RBR reads.
> +			 */
> +			serial_out(up, MTK_UART_DMA_EN, MTK_UART_DMA_EN_TX);
> +			serial_in(up, MTK_UART_DMA_EN);
> +			mtk8250_rx_status(up);
> +			if (up->dma->rx_cookie)
> +				mtk8250_rx_drain(up);
> +		}
> +		data->rx_status =3D DMA_RX_PIO;
> +		mtk8250_restore_rx_irq(up);
> +	} else if (data->rx_status =3D=3D DMA_RX_PIO) {
> +		data->rx_status =3D DMA_RX_START;
> +		mtk8250_rx_dma(up);
> +	}
> +}

[Severity: Medium]
Can switching to DMA_RX_PIO without flushing or stopping APDMA deliver
in-flight RX bytes out of order?

Reading back MTK_UART_DMA_EN only orders the write on the UART side so no
new DMA requests are issued; it does not flush or quiesce the separate
mtk-uart-apdma controller.  Bytes already accepted from the UART FIFO may
still be in flight in the APDMA write pipeline and not yet counted in
VFF_VALID_SIZE when mtk8250_rx_drain() runs.

Once up->port.lock is dropped, PIO can read newer bytes from UART_RX and
push them to the tty layer before the in-flight APDMA beat completes.
When the APDMA completion callback then runs mtk8250_rx_drain() in
DMA_RX_PIO mode, those older bytes are inserted after the newer PIO bytes
(or silently discarded if the termios change cleared CREAD).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-submit-ser=
ial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com?part=3D2
