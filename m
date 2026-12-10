Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940128;
	b=3xbBEF9US7KspiGb9GOBPKGtGIjsU6L9X9rIF+eDOARYj7gvl6PQk7MiPNUj3LbLTKSS
	 xNOYVzSpL+s/XOqP21F2CoXyEBXuiCFsspnToEva61I5d0SnlQwEq5R5jSf7HSbEXeKOH
	 bWl4NBtKvTJocw4xJgGDl3AaXCAsP3wEQpC3i8OGPKl4cj5QxGTA9mFJ0z/kBa7FqdLjO
	 X8S9aN8wrQk3YiKpRNo+HHYRYe08ai1yxiKZln4UmLYQBCbeITwVx6zPSWnwzSM+S+K9x
	 VzrR36qfItCNr07ob2Ft3EzJltWf2Sm67bbvCx5MwamjbsQjahx5KVLZkGMstkD+qrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vm/bsF1I83x5UrkYTj13KBozaTF9j1agYE+K9HAe0DU=;
	b=qJmxcjxfMC9nBUTo6vkovZnWD7v1nW5fp1VHxHV2rgk4iNle/aq+xVJvTyLw4Fx1esq0
	 7yKnGBMtk/ERnnmqFD2ZU7zfw3ryh2EtYVMnEjTNw25cRyyMyKb5XZvOP39wbwblw4J0W
	 8+tCX5QjOSB/LXtt2ugcTlQ+dJDrMleV6BvbwxIBMJmLVOb1AAEs12chF67Q+DwS4idjk
	 87Rd18cAmH4W/47aib+4BSdtTk76leShwyvW/j2ft3mPpMpcAOmCbe6AtG3j0S0TFWWu4
	 bZw5S7CLQFUmubgbslpbpOqVQy9GZ8tGlJ0ksHjSbmEUgqPDjG9Z5jhmCJLd3J5yimA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIIlhOqH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEBB606A31D;
	Thu, 10 Dec 2026 22:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIIlhOqH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8701F0092B;
	Thu, 10 Dec 2026 22:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796940127;
	bh=vm/bsF1I83x5UrkYTj13KBozaTF9j1agYE+K9HAe0DU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SIIlhOqHFZ+QCu6EYjFVLKhmGkqBpg4r4lAEXI8mCjseX5TzO7KXOFoWJVqaMq5pC
	 nSQGCBnpF6H9RqBBNg81yf+qI268I6wfgWhakXqAqvnLHX9aELOD8wvwEgJf5jnQWf
	 jXqsNEtBJWbeYaVcZzhBPnylWuL4EacMk+WjqDouSdUxYixi6FmBEGU815BkDJdd/E
	 llaDZh789HuWVMDvCGhMPqxXlJWTvPgFiJl8ZK8Z49vl9KB3sjChpOE05AeU1umods
	 py5UCQJkHAERmacDLUsNbScOUeClcogtvY30MpZ1jxYAlOGc0ADi74owMvi3DQsSRv
	 PjrSOhbCi+PcQ==
Message-ID: <sashiko-outbox-262137@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 7/8] serial: 8250: retire canceled RX DMA before
 reusing the receive buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261210-submit-serial-8250-dma-cancel-v1-v16-7-1c9fbfa68c5e@gmail.com>
References: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
 <20261210-submit-serial-8250-dma-cancel-v1-v16-7-1c9fbfa68c5e@gmail.com>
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
Date: Thu, 10 Dec 2026 22:02:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: 8250: unbounded RX DMA retry sleeps queued on
  system_percpu_wq
--

commit 5b868a08a3590053a12868da8a1b75f361e74b30
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: retire canceled RX DMA before reusing the receive buffer

This commit reserves the 8250 RX DMA buffer until a worker retires canceled
callbacks, and adds retry and synchronous termination loops when pausing or
stopping the RX DMA channel fails.

Link: https://lore.kernel.org/r/20261109162135.906262-1-rrangel@chromium.or=
g/

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 02225f88fa556..7681938457346 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> @@ -259,16 +436,26 @@ int serial8250_rx_dma(struct uart_8250_port *p)
>  	return 0;
>  }
> =20
> -void serial8250_rx_dma_flush(struct uart_8250_port *p)
> +int serial8250_rx_dma_flush(struct uart_8250_port *p)
>  {
>  	struct uart_8250_dma *dma =3D p->dma;
> +	int ret;
> =20
> -	if (!dma || !dma->rxchan || !dma->rx_running)
> -		return;
> +	lockdep_assert_held_once(&p->port.lock);
> =20
> -	dmaengine_pause(dma->rxchan);
> -	__dma_rx_complete(p);
> -	dmaengine_terminate_async(dma->rxchan);
> +	if (!serial8250_rx_dma_running(p))
> +		return 0;
> +	/* A late interrupt must not hand a still-active receiver to PIO. */
> +	if (dma->shutting_down)
> +		return -ESHUTDOWN;
> +	if (dma->rx_terminating)
> +		return -EIO;
> +	if (dma->rx_pause_pending)
> +		return -EAGAIN;
> +
> +	ret =3D serial8250_rx_dma_try_flush(p);
> +	schedule_work(&dma->rx_flush_work);
> +	return ret;
>  }

[Severity: Low]
Should dma->rx_flush_work be queued on system_long_wq instead of
system_percpu_wq via schedule_work()?

Both serial8250_rx_dma_flush() and dma_rx_complete() queue rx_flush_work on
system_percpu_wq, which expects short-running work.  On a pause failure,
serial8250_rx_dma_flush_work() sleeps up to a second, and persistent
dmaengine_terminate_sync() failures keep it looping until shutdown.

That pins a system_percpu_wq kworker and a per-CPU max_active slot for the
duration of the stall.  Queueing on system_long_wq or using a re-arming
delayed_work would avoid holding a system_percpu_wq worker across long or
unbounded waits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com?part=3D7
