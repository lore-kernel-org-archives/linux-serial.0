Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680328;
	b=qaQPssCxEtygmFjKPGhg8GbeqgIxE0F6w5jSzLHZW8aN6uqt0ljEPLQpe8x6zrpCYcBk
	 3JPpKog8+1N3Rgi250rOL6SfYFAX6N4vM7l/rdPb00075N0dlhYKVnY635LqCRxycnv4X
	 wwm2GFpRj6sxAdnzmQEo4AVo28ghYYy5YL3KpDIKvJJG7ewC2v2ZMVdXdhTdaFzMM7v4N
	 ZYZJocTkFMc9IPthiiaHIKPCvBNESpkF4d69tkn2+U2otpmxpCIpxYC3faFIUqbcelM87
	 sXBg/bA6XDeWzi5l8Lt/UwJIxcsPsBcrzpOZoZMK67Lwpj6o2RrgeTFSjMZbGAXjROQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9SLMwCq1TBm8RXwU45t+mKCdPwwZo0BoPLscj2tVD8U=;
	b=rtHXaUDAAsjDDhQU1/6r3FsBvC2FZTzXUvU1B68crqukcPMNxJbWeLrsRL9Whucrvd5G
	 OyvHUd06wigZENhKsUA27B7qBZITIrhTdpqapVCzmMq7dV3LK5UOrGQcs8cmslrHDKVXT
	 45eolTrjy9nEj8WeBguEaoUgrXGCUa6kzbapkN2UFGECUORUuXqi+GNOzpS9ob9NWI5P+
	 SFJPFgB8kZf+IltWIf5WYxU/83npphABxh2Fja7Q+37gMVHTE6UDvJhpVLnwjdb8sMcoE
	 Gg7SLQ9z/+QljTMPHK3mz2EneFtVd64Pe+jlh2PlAu3PVQoy3fKQit1EItzdHwDz4gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pkr7NjU6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4A8606A31C;
	Mon,  7 Dec 2026 21:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pkr7NjU6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9A441F0093B;
	Mon,  7 Dec 2026 21:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680327;
	bh=9SLMwCq1TBm8RXwU45t+mKCdPwwZo0BoPLscj2tVD8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pkr7NjU62aMZUzOceiQvUOrCV5LgH1iI252rw2H5QTI+2ZDzjE1crtcmd7NOg6Nxk
	 JzrDaogBz6hbF0OnMH0NLe+81au5lMb9W85Jfp+rq2UlEU/BRMhD5sWUnWWdml5EBc
	 UDoaEpGstl3k+y5s4lkHTfbAJzRuqtRQpvDykTVjiUzlomEGHd3jTuqwMzGwj5dlcq
	 Umnf/JkLW7yiX9h7Oxtuk2T3Bu4ItvMd1TL1uzMEgFXMVB5uG2PG/Ext7r1xKKxpcZ
	 k034RpAeyxE/PfUf7G+lx/KG6twJdx/nDBNpT6ogSvGDWajrARHZDHGw0xlG5CDk2a
	 rjSwb06f5bTnw==
Message-ID: <sashiko-outbox-255211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 3/8] serial: 8250_omap: serialize RX DMA completion
 and flushing
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261207-submit-serial-8250-dma-cancel-v1-v15-3-89aa2d4c614c@gmail.com>
References: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
 <20261207-submit-serial-8250-dma-cancel-v1-v15-3-89aa2d4c614c@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:52:07 +0000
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
- [Medium] serial: 8250_omap: runtime suspend -EBUSY fails to retry when
  delay is 0
--

commit 0ef5c97d03c91312cedee4016cad2d6827779926
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_omap: serialize RX DMA completion and flushing

This commit removes priv->rx_dma_lock and uses the UART port lock to
serialize RX DMA submission, completion, and flushing.  In
omap8250_runtime_suspend(), it uses uart_port_trylock_irqsave() and
returns -EBUSY if the port lock is contended.

> diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/825=
0/8250_omap.c
> index f89eaf9962e5a..cb4b95bf71132 100644
> --- a/drivers/tty/serial/8250/8250_omap.c
> +++ b/drivers/tty/serial/8250/8250_omap.c

[ ... ]

> @@ -1795,13 +1784,20 @@ static int omap8250_runtime_suspend(struct device=
 *dev)
>  {
>  	struct omap8250_priv *priv =3D dev_get_drvdata(dev);
>  	struct uart_8250_port *up =3D priv->uport;
> +	bool flush_rx =3D up && up->dma && up->dma->rxchan;
> +	unsigned long flags;
> +	int ret =3D 0;
> +
> +	/* A port-lock holder may be waiting for this PM transition. */
> +	if (flush_rx && !uart_port_trylock_irqsave(&up->port, &flags)) {
> +		pm_runtime_mark_last_busy(dev);
> +		return -EBUSY;
> +	}

[Severity: Medium]
Does returning -EBUSY here leave the UART stuck active when
dev->power.autosuspend_delay is 0?

omap8250_probe() enables autosuspend and leaves autosuspend_delay at 0
whenever the UART has an available DT child node (such as a serdev
device).  When autosuspend_delay is 0, pm_runtime_autosuspend_expiration()
returns 0 because last_busy is not greater than ktime_get_mono_fast_ns().

Because pm_runtime_autosuspend_expiration() returns 0, rpm_suspend()
cancels pending requests instead of retrying autosuspend.  If a port-lock
holder without its own runtime PM cycle (such as __dma_rx_complete())
causes the trylock to fail, nothing re-triggers runtime suspend.

The UART then stays in RPM_ACTIVE with usage_count =3D=3D 0 until an
unrelated PM transition, keeping UART clocks active and leaving
priv->pm_qos_request at priv->calc_latency instead of
PM_QOS_CPU_LATENCY_DEFAULT_VALUE (blocking deep CPU idle states).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-submit-ser=
ial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com?part=3D3
