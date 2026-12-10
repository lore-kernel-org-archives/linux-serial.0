Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940081;
	b=tw76aq/1rqVNy9oNYxfooy5NQJXvWd4ugomrqN7jvPEf8vwhhdGf0gGUYXQKsBX8uqXE
	 N5bqPTy/RQbcuL+tazhssYZ/esbY0/JzuiC8S3YVx6pENZxcE1AXMUs7E6hMQiUNUgdbo
	 08+EUIR37S6COr/Pr1gm1j1m8GVOdwH0v528ySyQt1eTM8hEy7ZNCubjF0w1E/LGXI113
	 kpRGXr4yzYdDoHZiSebnTcSb4vV6M/9nt28tzXUiBo++2mLZEIIcgpfNI4cGlXPyktu53
	 QbJ1t+i4m/JntE5gVx/Mu5q7SZi8UqehHVQn1woZv84nH+eQ2AYJ4hy7MKYgtdZQ2Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LvemWknTla2iQf3XeN++EniMRZSQu1cqj/N8pDpvJfA=;
	b=IHWJIys+wMGiX3QfjRmUxMGAeuZp/B8csNaCkIU045LSkc3/wR+XiijJ64zAbOmBbTTi
	 Hu8N455wq2kD0ypfJ1IhnuJTYQz2gKO5rgUZZ9Qd/cR0LnztwM1A7xCHgEiuwEiyQXcZM
	 5r70QaCPQM10g0ilyBna+oMosU+6KDeQYuHSjJYlzqMzPyzcgzKdV47ji3CwDdMyPWI/X
	 dWz87P9gIMcLwaVYrLMOtx5f+iNoiJPXTdtOUbCXV0/T/Lj/qtLvgYifCR3DJ5cta4ZfI
	 3vFs77ImBfqaBP6+GIc518PxuR8TdWN/Hl7uGyHapf4SzWmVEdtYcxHFF0UFmvTymcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtWHBKNr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69230606A31A;
	Thu, 10 Dec 2026 22:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtWHBKNr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C86321F00A04;
	Thu, 10 Dec 2026 22:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796940081;
	bh=LvemWknTla2iQf3XeN++EniMRZSQu1cqj/N8pDpvJfA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UtWHBKNrv3CkcjTe3F70DBYIt8Bxho9TrsqXMYKgRk1E8OslHojUQVkKu2wEj/K3T
	 ycMdImgbpfmC0ivajyXBIdRwRMlZ91iANALAnUFK9HfW1Zt7hkZE8hxqWfHkkc4Wk/
	 Xt9dRANVEWWCVdF5nuAr1902SWM9/gRVQwfu6Io+aftNcV4k+N4vEa16ePUzM9ZeQT
	 L1lj4x4lXQLaGjjexsiTEnrJU5wA1JwJnvJiRWh7TiB8hBZNqwPeJzFU3NnKxGjUo+
	 19faKL/GNov7zdeZYJOlhLs65jz1pbfZknJvQJcymwRvmrqrRd+hOHEgerAcD8szLS
	 9DLsdQGsQyVUA==
Message-ID: <sashiko-outbox-262134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 8/8] serial: 8250: retain DMA resources when
 termination fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261210-submit-serial-8250-dma-cancel-v1-v16-8-1c9fbfa68c5e@gmail.com>
References: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
 <20261210-submit-serial-8250-dma-cancel-v1-v16-8-1c9fbfa68c5e@gmail.com>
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
Date: Thu, 10 Dec 2026 22:01:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250: unbounded retry in serial8250_terminate_dma()
  hangs teardown
--

commit e46b9077b58ccbce760aa0ee33ea8c3d603dd300
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: retain DMA resources when termination fails

This commit replaces the unchecked dmaengine_terminate_sync() calls in
serial8250_release_dma() with a retry loop in serial8250_terminate_dma()
that sleeps with exponential backoff until both RX and TX channels
terminate successfully.

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 7681938457346..bad7a0a3e5c7e 100644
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
> +	 * close can free the TX FIFO and removal can release port-private data.
> +	 * Retry outside the port lock. A permanent failure can block system
> +	 * suspend or, during unregister, other serial port registrations.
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
permanently wedge teardown when dmaengine_terminate_sync() returns a
persistent error?

Providers such as at_xdmac_device_terminate_all() and
tegra_dma_terminate_all() return persistent negative errors (for example
runtime-PM -EINVAL/-EACCES or -ETIMEDOUT) from device_terminate_all(),
even when no transfer is active.

When that happens, serial8250_unregister_port() ->
serial_core_unregister_port() holds both serial_mutex and serial_core's
port_mutex indefinitely, deadlocking registration and removal for all
serial_core UART drivers.

During system suspend, blocking in uart_suspend_port() under port->mutex
triggers a kernel panic in dpm_watchdog_handler() under
CONFIG_DPM_WATCHDOG.  In uart_hangup(), it pins a system_wq worker under
tty_lock and port->mutex and blocks tty_flush_works().

Because fsleep() wakes every second, the thread's switch_count keeps
advancing in task_is_hung(), hiding the wedged teardown thread from
CONFIG_DETECT_HUNG_TASK.

[1] https://lore.kernel.org/r/20261029222734.3086943-2-rrangel@chromium.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com?part=3D8
