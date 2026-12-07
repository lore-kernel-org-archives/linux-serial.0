Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686809;
	b=kJA6Ng/TXNrwNgah3anXCPPeWo5mzQEf+7gmozPyNI9int9AwItWpNRcQ8wgMpKa4FVl
	 cbKNvcU+tkJUgef+Z8bzlyRcpjxUeE7213qJU88JIuMoyc5GhmXceWv7WEYWUnRORjgQx
	 ETXRgHtykW8VHlCcDYXJ7sdm0AFGIkb68/kZglB62wc241jfRfZ0PxbQz0dzTx36vFXvb
	 wltyA4oZROqp4LvuGykrq9p7S0mEyc6p1S7kBjyOfmXFHpV3hvcwYPyAHf98ZVN26c8bR
	 tP8p2HRkQiy9G8LObWTtERizijcOAxCdxXWXb1K+QitCCkg/vR9FFjg7APQl790hPBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XrqgkdHag5fA+ChcOr8iE4oVpVDyKPtzez8uMicZocU=;
	b=v+3D4q5f1G5U0ISPF4VhQUlreEx0HRDF7eq2VYEmOD8Zaotc498yqem3q7M7es62c7qp
	 087s7p/TIV8ooq6FpdGuKdrVh4jrs0RhBhoIf1KycLOhgZeDTqNhwf2RA9fooXHxrZSkI
	 5nHkrZYGrsw503wHrlVZIeqvb2ptC2CM2EAfAd0pdCpbwKPyAs+g69nrs9F9Urd0qPbn5
	 d0A/gcYbFDQQ77aR1Aq+tG/t2CxPOl4MHmAjATT4cp8znPUl1NaEiUTGRM3CqQzRscKXg
	 G+P2F6MREACI8HhGyoN2iTHt0nWBqp7QYzMLtXoanPCohlnVnBRTENk223v7o4xSuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3GAXdVd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520D5606A330;
	Mon,  7 Dec 2026 23:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3GAXdVd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 022661F0093B;
	Mon,  7 Dec 2026 23:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686809;
	bh=XrqgkdHag5fA+ChcOr8iE4oVpVDyKPtzez8uMicZocU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U3GAXdVd5eGvVLSb4b5xoCCSVCUep5H0aPtSL1JxPNWbnTRHpvTN/QiHAhrG0vhKz
	 DrPYcrJTBtHS5nc7gdpC+NV2CwJzLEKnzPM1PGA5xt9TfnM0lvhWFgMKgHC4zL61Hk
	 ntz3zt9od8PXsCRogHplbgWR9IXsSGkYeFijGu1Lz+BhFtNs7kA5+NSyocSIEzJIub
	 KG+rEl0k/ocewChjZYTaFjZaZmJwT9xKn4iZPRDWkwKQnrpAwQMJTMeoeo9x4u3Y6c
	 LO1RUQfwZlpBE969wlthFulEVZZSPWUwFgWQma3Eb4cy39D4DjkHsC6kIdNKwV59jv
	 G2e0yCmjkYdzA==
Message-ID: <sashiko-outbox-255401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 8/8] serial: 8250: retain DMA resources when
 termination fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261207-submit-serial-8250-dma-cancel-v1-v15-8-89aa2d4c614c@gmail.com>
References: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
 <20261207-submit-serial-8250-dma-cancel-v1-v15-8-89aa2d4c614c@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:40:08 +0000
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
- [Medium] serial: 8250: unbounded retry in serial8250_terminate_dma()
  wedges locks/PM
--

commit 0a0494c8eadb44aba7c14322b0b197cce74742fd
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: retain DMA resources when termination fails

This commit adds serial8250_terminate_dma() to retry
dmaengine_terminate_sync() for both RX and TX channels with exponential
backoff until both succeed, before serial8250_release_dma() releases DMA
buffers and channels.

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 7681938457346..fad00d510652a 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c
> @@ -577,6 +577,51 @@ int serial8250_request_dma(struct uart_8250_port *p)
>  }
>  EXPORT_SYMBOL_GPL(serial8250_request_dma);
> =20
> +static void serial8250_terminate_dma(struct uart_8250_port *p)
> +{
> +	struct uart_8250_dma *dma =3D p->dma;
> +	unsigned int delay_us =3D 1 * USEC_PER_MSEC;
> +	ktime_t start =3D 0, last_report =3D 0;
> +	bool first =3D true;
> +	int rx_ret =3D 0, tx_ret =3D 0;
> +
> +	/*
> +	 * Shutdown cannot return while DMA owns storage or callback state:
> +	 * serial core frees the TX FIFO afterwards, and removal frees the port.
> +	 * Retain both channels and retry outside the port lock. A permanently
> +	 * failed DMA engine therefore prevents teardown from completing.
> +	 */
> +	do {
> +		if (first || rx_ret)
> +			rx_ret =3D dmaengine_terminate_sync(dma->rxchan);
> +		if (first || tx_ret)
> +			tx_ret =3D dmaengine_terminate_sync(dma->txchan);
> +		if (rx_ret || tx_ret) {
> +			ktime_t now =3D ktime_get();
> +
> +			if (first) {
> +				start =3D now;
> +				last_report =3D now;
> +				first =3D false;
> +				dev_err(p->port.dev,
> +					"DMA termination failed: RX %d, TX %d; teardown blocked\n",
> +					rx_ret, tx_ret);
> +			} else if (ktime_ms_delta(now, last_report) >=3D 5 * MSEC_PER_SEC) {
> +				dev_err(p->port.dev,
> +					"DMA termination still failing after %lld ms: RX %d, TX %d\n",
> +					ktime_ms_delta(now, start), rx_ret, tx_ret);
> +				last_report =3D now;
> +			}
> +			fsleep(delay_us);
> +			/* Retry promptly at first, then limit sustained retry activity. */
> +			delay_us =3D min(delay_us * 2, 1 * USEC_PER_SEC);
> +		}
> +	} while (rx_ret || tx_ret);

[Severity: Medium]
As reported by Raul E Rangel on v8 [1], can this unbounded retry loop
deadlock global serial locks and system suspend when a DMA provider
returns a persistent error?

In-tree providers supporting pause and terminate can return non-retryable
errors from device_terminate_all(), such as at_xdmac_device_terminate_all()
returning a runtime PM error once dev->power.runtime_error is set.

Because serial8250_release_dma() runs under caller locks, hanging here
affects more than the failing port:

- serial8250_unregister_port() -> serial_core_unregister_port() holds the
  global serial_mutex and port_mutex across ops->shutdown(), deadlocking
  registration and removal of all unrelated 8250 and serial_core UARTs.
- uart_suspend_port() calls ops->shutdown() under port->mutex during
  dpm_suspend() (without freeing xmit_buf or the port), wedging system
  suspend or triggering a panic via dpm_watchdog_handler().
- uart_hangup() runs on system_wq under tty_lock and port->mutex, pinning
  a worker and blocking tty_flush_works() on close.

Bounding the retry loop and retaining the affected DMA buffers and
channels on permanent failure would avoid holding these locks
indefinitely.

[1] https://lore.kernel.org/r/20261029222734.3086943-2-rrangel@chromium.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-submit-ser=
ial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com?part=3D8
