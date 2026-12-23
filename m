Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998101;
	b=yiZblz11AuE3K1jbuMWpIc4saDpAX5Jp6AfDf+mi0JSWdoZY8QQm2sNBRssYsCzkwttc
	 yR+yqUjUTbK7SUPrQ4mmakyw/K2EOizoiCmxWcvC7MbTLy/fnBm++59PhZNb0GdqeCopL
	 9fM3SaA8+i2bk0313R2eUezaaOiUTt/IMSnRS5cMGyBBLiYzBN/h6jJkiOpU2/9H8goSo
	 lRaVkaJCaOravbaylridnrWe1cmWAX1nPbIAeJQIor00lj4hZORpjjU4HY8DkchBVBpHg
	 qCxD/pdzBBE7zKfXWo0ETBWJi13s/2I26cbm64e/OfTwFCo+rXxgsy+nw2vqHJiVyEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h/yXxTL1A/ZZLRy4BhT41/T3PZCWjSZw/qOi9kn8fF4=;
	b=oBZmjEs8Nq+uYn2fmvRLzkv55AkkNvKqjV09fhmEXOVv65DBTpTmLoaH8PzyJ49+DjI9
	 yVhycIiU2MbkzGSWGGIot75mcn+AH2W0x5htiwUdxvi2YUxV+3v3b2MXYeF7nWYqSajmV
	 AGPIAayBf6llbKviycfgwYu5sV3fxNAE89uoACcz4CUHgmRag/gBuMQFEdfE3D1KPSsZA
	 A/ks22LSY4hNys4uRIAuaKeFclDAWl+o4TQcvyjv+YMtrxuVCluQshDbGsQrOQSx3Lhk4
	 rKhoB1qI3c+SBhKbti8VRIQWFBCfqcoU3LhZC3NeXqT16xY5KcJpyQ4vK3YoJuJTVkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgF62oXb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8BC606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgF62oXb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C6781F000D9;
	Wed, 23 Dec 2026 03:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998100;
	bh=h/yXxTL1A/ZZLRy4BhT41/T3PZCWjSZw/qOi9kn8fF4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cgF62oXbjPUVL4sL5T3crLB6yxs1xn31jm8K+sxxFm6FLR1PSm++QsipNQA2sJPrl
	 VIxLuGvbrPzfpv/arMACkYsPC2W/VP8aELG50kMzA0DK5MRBI+bnCI03llPGfU65QQ
	 GFB2d902izEf0nZnXuV6Ik+ATCZ5ioheGxj5LMa9+jfXEAqQ0I5vQe0Sx9V4Ly9Hi0
	 tylwlfyyDqcM1o0ATRxSlGn8xB3wZdIdpnijbwN5kBoekBbDm7Aiw/jsTPhfsadl7b
	 fl+jfef/c0ghQuBg3ttuZ78YCmOaQsmjN9S48qQtJqGWV5MH+x6x+nr7huxFj48b9Q
	 5tIusyp7ogiOg==
Message-ID: <sashiko-outbox-285417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 12/26] serial: 8250: separate explicit receiver
 stops from temporary RX masking
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-12-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-12-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 03:55:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250: overrun backoff PM acquire suppresses -EACCES
  via RPM_TRANSPARENT
--

commit 4e3a3854c21dba81317e840d3f06bc949adde380
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: separate explicit receiver stops from temporary RX masking

This commit separates explicit receiver stops from temporary RX masking
across 8250 drivers, keeps the TX runtime PM reference held through the
RS-485 stop timer, and updates overrun backoff work to acquire runtime PM
with retry handling and drain on shutdown.

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index 38835378d525a..e7e9a585dea6b 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c
> @@ -849,9 +849,25 @@ static void serial_8250_overrun_backoff_work(struct =
work_struct *work)
>  {
>  	struct uart_8250_port *up =3D container_of(to_delayed_work(work), struc=
t uart_8250_port,
>  						 overrun_backoff);
> +	int err;
> =20
> +	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(up->port.dev, pm);
>  	guard(uart_port_lock_irqsave)(&up->port);
> +	if ((up->port.flags & UPF_DEAD) || !up->port.state || serial8250_rx_blo=
cked(up))
> +		return;
>  	up->ier |=3D UART_IER_RLSI | UART_IER_RDI;
> +	err =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> +	if (err =3D=3D -EAGAIN || err =3D=3D -EBUSY || err =3D=3D -EACCES) {
> +		/* A failed parent resume can keep returning -EBUSY. */
> +		unsigned int delay =3D up->overrun_retry_ms ?: 100;
> +
> +		up->overrun_retry_ms =3D min(delay * 2, 10000U);
> +		mod_delayed_work(system_wq, &up->overrun_backoff, msecs_to_jiffies(del=
ay));
> +		return;
> +	}
> +	up->overrun_retry_ms =3D 0;
> +	if (err)
> +		return;
>  	serial_out(up, UART_IER, up->ier);
>  }

[Severity: Medium]
Can serial_8250_overrun_backoff_work() write UART_IER to a suspended,
clock-gated UART when runtime PM is disabled?

PM_RUNTIME_ACQUIRE_AUTOSUSPEND() calls pm_runtime_get_active() with
RPM_TRANSPARENT, which suppresses -EACCES to 0 when runtime PM is disabled
on a suspended device:

drivers/base/power/runtime.c:rpm_resume() {
    ...
	} else if (dev->power.disable_depth > 0) {
		if (dev->power.runtime_status =3D=3D RPM_ACTIVE &&
		    dev->power.last_status =3D=3D RPM_ACTIVE)
			retval =3D 1;
		else if (rpmflags & RPM_TRANSPARENT)
			goto out;
		else
			retval =3D -EACCES;
	}
    ...
}

This makes the err =3D=3D -EACCES retry branch unreachable and lets executi=
on
reach serial_out(up, UART_IER, up->ier) without resuming the hardware.

On a wakeup-enabled 8250_of port with overrun-throttle-ms configured,
uart_suspend_port() returns early without calling ops->shutdown(), leaving
up->overrun_backoff queued on non-freezable system_wq while
of_serial_suspend() calls pm_runtime_put_sync() and disables the clocks.
Once dpm_suspend_late() disables runtime PM, the work item receives
err =3D=3D 0 and writes UART_IER to clock-gated hardware, risking a bus abo=
rt
or lost register write.

Later commit "serial: 8250_omap: serialize RX DMA completion and runtime
PM recovery" fences suspended 8250_omap writes, but leaves the unreachable
-EACCES path and wakeup-enabled 8250_of ports unaddressed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D12
