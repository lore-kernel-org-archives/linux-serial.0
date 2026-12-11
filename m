Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956298;
	b=sT6ab0esT2Zm0JJPDO/RYwKap+jS5PMR/6bP4ggecMPRCUB9Ne/ytAF7+wLFq+/jdyae
	 qPg7tR8E5eIhGAwhZpYdsXbqznyvt21KLGOo7YbVgNM68V5HzgpLXhmIQWP6uTpfj676i
	 xe8Y6P4r933sxRVhgoNhyVIixFirCq/Ji36CxjC/yOT7JheVibzv65N75RlQLGIrXQcku
	 loINcTbLLWXh81QoDmrTiJK3+Nw5DrwIJ0k5OvLtRFeTRQJkqKuHwCla7zvujuxOFaYsg
	 Ol2watMtDq56CmVQ+Y6rIDmrYzt3lsUj5tDSJTzJAXg4OCe+iShhgBCv/TmciDOMieA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=laVMpUXGVKig2H9Kd2wE6zbv2XYIG+9tLI97/XOzTxg=;
	b=hGXLcttZuzgxqxsHRdFd9pnAkz4EeeYs+RTSXw902tPu3KFaVE23+uMxd9eRPKSwEwWy
	 qDOugJ/mcK60Qr/snKZzm1DGWNaUY+QqINwrQZezN+KDfWCR+O2vPTvRFijw8k5Jdb1pz
	 KYV1yN07mkWtc2pvcHlanP4o2IJJ+pYLPdYFr59In5afxTwJTnGVWMlar9h/7P5bc6dB9
	 JgJSandckLoFG4LhGZyFZMMAQXxim5xE0nifzII7m9oz2dZgGSZNDDBoloLDTJ8eDUxQC
	 ygJ3DodZ1DTKzEaAOB/dveiTqUWPQ3DJxILQLZNoNF3bvWgIelEJPDEFOOT1sAmKCZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8cGB0nM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46D3606A31A
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 02:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8cGB0nM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34F351F0092B;
	Fri, 11 Dec 2026 02:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796956298;
	bh=laVMpUXGVKig2H9Kd2wE6zbv2XYIG+9tLI97/XOzTxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l8cGB0nMwQQaFJoi0ldDobi4RLD2IJhAdL9+DEJZ4uyGBPZvYVmb43aydXOD2EN7c
	 WHtQocozgao+x1f4vTXx8XlKtmGCD2flOnvpBvg6KsQuHn3Y36VWjA9HQLbKlDfveX
	 FfRGj/fxc06cLAnE7Yt0uqL9Hli5b6Hb9aBupTEtEV5Zfc5qY4wfkk8W5tNRshI0f5
	 Uzy+flNbKR01U2nE1/8WoHjpjio4oTtZ8ctZR5/y95O/lDkir3W4Fj7M5I9YrWb3iF
	 ApszlAFph9AtQXVXmFnxBCR4sOfKm8tsD75uAZwnSTRJdWGL9Y1W+jbg4b55zPznID
	 4lSe4dDaEfvlw==
Message-ID: <sashiko-outbox-262382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: 8250_dw: flush stalled RX DMA with a software
 timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211015236.7976-1-jszhang@kernel.org>
References: <20261211015236.7976-1-jszhang@kernel.org>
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
Date: Fri, 11 Dec 2026 02:31:37 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] serial: 8250_dma: spinlock self-deadlock in
  serial8250_rx_dma_timeout()
- [High] serial: 8250_dma: permanent RX pause loop when tx_status skips
  DMA_PAUSED
- [High] serial: 8250_dma: unpaired pause leaks channel state in
  rx_dma_timeout()
- [Medium] serial: 8250_dma: stale rx_last_residue pushed on DMA_PAUSED
  entry
- [Medium] serial: 8250_dma: RX timer delay ignores burst duration and
  aborts early
- [Low] serial: 8250_dma: infinite paused rearm loop on invalid
  rx_last_residue
--

commit b7a86ac1bbe9fa06c53011779bae8f2ea82e655a
Author: Jisheng Zhang <jszhang@kernel.org>

serial: 8250_dw: flush stalled RX DMA with a software timer

This commit adds a software timer for DesignWare 8250 RX DMA channels with
burst-granularity residue so that bytes buffered in a stalled DMA transfer
are paused, terminated, and pushed to the TTY.

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 1da605cc86011..0da206da76033 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> @@ -180,6 +186,65 @@ void serial8250_tx_dma_flush(struct uart_8250_port *=
p)
>  	dma->tx_running =3D 0;
>  }
> =20
> +static void serial8250_rx_dma_arm_timer(struct uart_8250_port *p)
> +{
> +	u64 timeout_ns =3D 4ULL * p->port.frame_time;
> +	unsigned long delay =3D max(nsecs_to_jiffies(timeout_ns), msecs_to_jiff=
ies(20));
> +
> +	mod_timer(&p->dma->rx_timer, jiffies + delay);
> +}

[Severity: Medium]
Can this timeout fire before a single DMA burst finishes and abort an active
RX transfer?

With DMA_RESIDUE_GRANULARITY_BURST, state.residue only updates once per
burst, and dw8250_probe() sets src_maxburst to p->fifosize / 4.  At 9600
baud with a 128-byte FIFO (32-byte burst), one burst takes 33.3 ms while
delay is 20 ms, so continuous RX traffic looks stalled and breaks 4 KB DMA
batching into repeated pause/terminate cycles.

serial8250_rx_dma_timeout() also tears down the descriptor when
dma->rx_last_residue =3D=3D dma->rx_size (0 bytes transferred), which pushes
nothing and on controllers like pl330 triggers _stop() while bytes may be
in flight.  Scaling timeout_ns by src_maxburst and skipping zero-byte
flushes would avoid this.

> +
> +static void serial8250_rx_dma_timeout(struct timer_list *timer)
> +{
> +	struct uart_8250_dma *dma =3D timer_container_of(dma, timer, rx_timer);
> +	struct uart_8250_port *p =3D dma->rx_timer_port;
> +	struct dma_tx_state state;
> +	unsigned long flags;
> +	enum dma_status status;
> +
> +	uart_port_lock_irqsave(&p->port, &flags);
> +	/* A new descriptor may have rearmed the timer while we took the lock. =
*/
> +	if (!dma->rx_running || timer_pending(timer))
> +		goto unlock;
> +
> +	status =3D dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);

[Severity: High]
Can calling dmaengine_tx_status() while holding p->port.lock self-deadlock
with dw_dmac?

When a transfer finishes in hardware before dw_dma_tasklet runs,
dwc_tx_status() scans descriptors and invokes the completion callback
synchronously on the same CPU:

serial8250_rx_dma_timeout()
  uart_port_lock_irqsave(&p->port, &flags)
  dmaengine_tx_status()
    dwc_tx_status()
      dwc_scan_descriptors()
        dwc_descriptor_complete()
          dma_rx_complete()
            uart_port_lock_irqsave(&p->port, &flags)  <-- deadlock

Because dw8250_probe() enables this timer for dw_dmac channels, a bulk RX
transfer hitting this window locks up the CPU with local IRQs disabled.

> +	if (status =3D=3D DMA_IN_PROGRESS) {
> +		if (state.residue !=3D dma->rx_last_residue) {
> +			dma->rx_last_residue =3D state.residue;
> +			goto rearm;
> +		}
> +
> +		/* An empty UART FIFO cannot signal the end of this burst. */
> +		if (dmaengine_pause(dma->rxchan))
> +			goto rearm;
> +
> +		status =3D dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
> +		if (status =3D=3D DMA_IN_PROGRESS)
> +			goto rearm;

[Severity: High]
What happens if dmaengine_pause() pauses the channel in hardware, but
device_tx_status() never returns DMA_PAUSED?

Drivers paired with 8250_dw such as sun6i-dma (sun6i_dma_tx_status()) and
dw-axi-dmac (dma_chan_tx_status()) advertise cmd_pause and
DMA_RESIDUE_GRANULARITY_BURST, yet only return dma_cookie_status().

Jumping to rearm without resuming or terminating then leaves the channel
paused, permanently halting RX DMA while the 20 ms timer keeps firing
indefinitely.

> +		dma->rx_last_residue =3D state.residue;
> +	}
> +	/* A descriptor that completed during the pause has its own callback. */
> +	if (status !=3D DMA_PAUSED)
> +		goto unlock;

[Severity: High]
Does exiting via goto unlock after dmaengine_pause() succeeded leak the
channel's paused state onto the next RX transfer?

In dw_dmac, dwc_chan_pause() sets the channel-wide DW_DMA_IS_PAUSED flag,
which is only cleared by dwc_resume() or dwc_terminate_all(), not when the
next descriptor starts.  If the descriptor completes concurrently with
dmaengine_pause() so status is DMA_COMPLETE, DW_DMA_IS_PAUSED stays set.

On the next RX transfer, dwc_tx_status() reports DMA_PAUSED while DMA is
actively running, causing this handler to terminate the transfer and push
0 bytes (silently dropping the received data).  A delayed dma_rx_complete()
can also see DMA_PAUSED and push rx_buf while hardware is still writing it.

> +
> +	if (dma->rx_last_residue > dma->rx_size) {
> +		dma->rx_last_residue =3D state.residue;
> +		goto rearm;
> +	}

[Severity: Low]
Can this range check trap a paused channel in an endless 20 ms rearm loop?

On the first pass, dma->rx_last_residue already equals state.residue, so
rearming leaves the channel paused without resuming or terminating it.  On
the next tick with status =3D=3D DMA_PAUSED, dma->rx_last_residue is not
refreshed before this check, so a stale out-of-range value rearms again.

If the paused channel continues reporting state.residue > dma->rx_size, the
timer loops indefinitely with RX DMA halted.

> +
> +	/* A stop can change the hardware residue. Keep the paused snapshot. */
> +	if (dmaengine_terminate_async(dma->rxchan))
> +		goto rearm;
> +
> +	serial8250_rx_dma_push(p, dma->rx_size - dma->rx_last_residue);

[Severity: Medium]
Does serial8250_rx_dma_push() use a stale dma->rx_last_residue when the
timer enters with status already equal to DMA_PAUSED?

If dmaengine_pause() is still draining an in-flight burst on tick 1 so the
second dmaengine_tx_status() returns DMA_IN_PROGRESS and jumps to rearm,
dma->rx_last_residue keeps the pre-pause value.  When tick 2 enters with
status =3D=3D DMA_PAUSED, the if (status =3D=3D DMA_IN_PROGRESS) block is s=
kipped.

dma->rx_last_residue is never updated from state.residue, so the bytes
transferred while pausing are silently dropped.  Updating rx_last_residue
from state.residue when status =3D=3D DMA_PAUSED would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015236.7976=
-1-jszhang@kernel.org?part=3D1
