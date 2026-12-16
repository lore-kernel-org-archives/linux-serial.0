Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409215;
	b=S7WroZAV/eN8aZlfcnbmnGAW2ve4hNpJ26yOdNya77L3vCFCjXTQgCIqR40jP5kxTuc7
	 RlADWxIf3GBl6hK/LnhPRXlOcekWDMHvAfz7vZIIvjwXwyWKN5CV8UEQhTZTlZMeQhwvg
	 +T793IM6TInfEoNS+YIIbu+88kKGTJcqczLLTNRPuQ2oc/0WKbpJR6jyWxnSpRw9+L1q6
	 iaK9HjC77LgYsijnXZQcLvg4qvi3ykYVZ0aCzYKDCPsQPNMXB4PKiqRf/L+jED90Un+5O
	 fhXSQys3uKKb6WafVqR/2rAgOZz9rjxxzsOKmH7qVnrpxWuLr9JUwmyeL7FnfevWVvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409215;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zCEoR6otFlOQxHfsMPsURfDB3U/gQ8Lsb+kYIHdlA5o=;
	b=WY2e6F1wmD7zPlsj26pRhxVWwoJcTGIFsAPOxhS49zXwfa0IBMXWYFOQXsnDKCNlZ/NH
	 qNCfWgO8Xao8/kGukIiPtbBhKCuKHRx7imZsjplxyuHwU+ZlR2d++YNqArE35vyr3bWwo
	 vf5Y5hArtKxsrxLbET9eUh5xcdHanO7JqZtudmZmTXnOGnF1tGk2nn6tXeWYD8kTDr5HZ
	 uPOXgHazoYcYD7o641mv4yUD7fyNe8WEh2pOV0O9c9p2J0QNi9cgVwNQlWoqHHWJkS7Pg
	 WXpIudBL4rnyc7FddDA9yXSC8y1fCI/B9+wNK9VSKrygwlXjpvey2lGMM/6QcVwJ2oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0JeQLnk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46817606A31F;
	Wed, 16 Dec 2026 08:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0JeQLnk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B24F21F00936;
	Wed, 16 Dec 2026 08:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409214;
	bh=zCEoR6otFlOQxHfsMPsURfDB3U/gQ8Lsb+kYIHdlA5o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L0JeQLnkRcVaU+4FmmIMR9cTPr/UYdx+aPqRFETs2sO04+/sEZSNYrdK7V/vm8sOs
	 FP3Ve2O5NmYUgHfQ5ZQwnVDt28/fziT4vm3polf8Hn6TsUlZDdp/24FeHh2JXNYA4z
	 yOHFOIVr3uYJn7hguo4h8q2tImPgi0qTjFxwiDwrbTQS1m2mvw2VRtb/vsPdXzo8VF
	 yI+WnHmHsvp9sKE8MNMcYk/decyerzbRgIdmnsocHRmxavmGyyarTeZyX9S6h2Ekvp
	 OWVEdeT53qd87wodmTbltCZXXIzfnF0jsS0yHOtx5b3NeU45RYJ+YWLhkBB3zmWBZO
	 KLZBSFTGFl/4w==
Message-ID: <sashiko-outbox-272480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 3/9] serial: 8250_omap: serialize RX DMA completion
 and flushing
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-3-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
 <20261215-submit-serial-8250-dma-cancel-v1-v17-3-24b663105f8d@gmail.com>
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
Date: Wed, 16 Dec 2026 08:20:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: 8250_omap: omap8250_runtime_suspend() holds port lock
  across reset
- [Medium] serial: 8250_omap: omap8250_retry_autosuspend() resets
  last_busy on retry
--

commit 47e4ddf61b3f1b1337fdb03998c20f9c7d0a48af
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_omap: serialize RX DMA completion and flushing

This commit replaces the private rx_dma_lock with the UART port lock
across RX DMA completion, submission, and flushing, and adds a delayed
work retry when runtime suspend cannot acquire the port lock.

> diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/825=
0/8250_omap.c
> index 7a1cbdb58e924..818524da0d7cb 100644
> --- a/drivers/tty/serial/8250/8250_omap.c
> +++ b/drivers/tty/serial/8250/8250_omap.c

[ ... ]

> @@ -630,6 +630,14 @@ static void omap8250_uart_qos_work(struct work_struc=
t *work)
>  	cpu_latency_qos_update_request(&priv->pm_qos_request, priv->latency);
>  }
> =20
> +static void omap8250_retry_autosuspend(struct work_struct *work)
> +{
> +	struct omap8250_priv *priv;
> +
> +	priv =3D container_of(to_delayed_work(work), struct omap8250_priv, susp=
end_retry_work);
> +	pm_runtime_autosuspend(priv->uport->port.dev);
> +}

[Severity: Medium]
Does calling pm_runtime_autosuspend() here push out power gating by an
extra autosuspend delay on positive-delay UARTs?

pm_runtime_autosuspend() calls pm_runtime_mark_last_busy() before
__pm_runtime_suspend(dev, RPM_AUTO), so when autosuspend_delay is positive
the 1-jiffy retry does not suspend the UART and instead arms another full
autosuspend_delay timer.

In addition, suspend_retry_work is never cancelled on subsequent resume or
successful suspend, so a queued retry can still fire later and reset
last_busy after contention has cleared.

Using pm_runtime_idle() here (since omap8250_dev_pm_ops has no
runtime_idle callback, it calls rpm_suspend() with RPM_AUTO without
updating last_busy), or updating last_busy inline before returning -EBUSY
when autosuspend_delay is positive, would avoid the extra wakeup and delay.

[ ... ]

> @@ -1775,13 +1773,22 @@ static int omap8250_runtime_suspend(struct device=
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
> +		/* With zero autosuspend delay, -EBUSY alone does not arm a retry. */
> +		if (pm_runtime_enabled(dev))
> +			queue_delayed_work(system_freezable_wq, &priv->suspend_retry_work, 1);
> +		return -EBUSY;
> +	}
> =20
>  	if (priv->habit & UART_ERRATA_CLOCK_DISABLE) {
> -		int ret;
> -
>  		ret =3D omap8250_soft_reset(dev);
>  		if (ret)
> -			return ret;
> +			goto out_unlock;
> =20
>  		if (up) {
>  			/* Restore to UART mode after reset (for wakeup) */
> @@ -1791,8 +1798,13 @@ static int omap8250_runtime_suspend(struct device =
*dev)
>  		}
>  	}
> =20
> -	if (up && up->dma && up->dma->rxchan)
> +	if (flush_rx)
>  		omap_8250_rx_dma_flush(up);
> +out_unlock:
> +	if (flush_rx)
> +		uart_port_unlock_irqrestore(&up->port, flags);

[Severity: Medium]
Does acquiring up->port.lock before the UART_ERRATA_CLOCK_DISABLE block
regress IRQ-off latency on DMA-enabled UARTs?

On SoCs that combine RX DMA with UART_ERRATA_CLOCK_DISABLE (such as AM335x
and OMAP4), omap8250_soft_reset() busy-waits up to 100 us with udelay(1)
and calls dev_err() on timeout, and omap_8250_mdr1_errataset() adds
another 2 us udelay() on affected revisions.

This reset previously ran with interrupts enabled and without the port
lock, so holding up->port.lock with IRQs disabled across it stalls local
hardirqs and concurrent port-lock users during autosuspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com?part=3D3
