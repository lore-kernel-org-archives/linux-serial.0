Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014286;
	b=1D8UArbX4NESbTr0jndK6jR/G0/Hux+RvXpGm3bnIh+ca9Al+Fd+p3t4oAq3q95DCD4D
	 4uiZ7nYao8gSfYxzuvlLKEPRnmXd7AW34JoSbOHBVf99g8xl/P7cbb2vMYIhj+i1PbMu2
	 HppZN1vBC0ha3VRyaBLq+y8kLFBS3av7Rm/8fQCiQVLnPhYS7ed8IlMdpf7UQ5fnLtTB5
	 cY0YajsyHFVfNBtMwfUm3JspCyM3bCljZTd1HLW2O7QTWL4b5U6fraghQzW6HY7e98TEY
	 mp/BwkkhBEWAxaueRJ78XzGkROi9Tqy2yUrcyfolng+EeXPMWqtcN5dV2uOI1HYeatw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pgjw3HOSdAGAgeW5FYrU+0Yn8SWr+awdRnRWBodpVP4=;
	b=NMffyvVpqYXxbRhHShfSrySpnTPn+2KoC46vBV5Gndq8zPFuaJYOlAJRr19gN0BYkVxd
	 QLqd1ey6do/hIAkCbSvNn4gb2cQxwHa/T9+zlFbfcdqyEbeNXsGsKUrCRIk1ccJNmiqwR
	 aqh3wxZr6fOqJ5g0nUDAWlmgedwf+SOw4cwozTnJZqfkQw0yoeWzyBx7tpYTBfDS4LprT
	 30OS1RMe6WeoSNZ6plG15HYYFG9lNoWpAIqGnVLZL9bvhEQfQ6d9FQNVJP5KLzpVlS6B0
	 FCfNJ8as2TCV2NMKCbS1ENedv1BNgF+xalfRyR8t/SCMFmKnarMCTLvrBCBw72GIOZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCl+2oOP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D52606A33C;
	Fri, 11 Dec 2026 18:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCl+2oOP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D26C1F01562;
	Fri, 11 Dec 2026 18:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014286;
	bh=pgjw3HOSdAGAgeW5FYrU+0Yn8SWr+awdRnRWBodpVP4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZCl+2oOPfg/MprIyhzBiHEvAqoX3VrfMgPXmiGOhErR+7sJYTkruicfcRHMyJ50II
	 ioJQfeS87GswAdPJHOP5Ohd5KF1BjTWHkFIbh7VGV5M/lnj+1QQCx7hv/zSeElxVeX
	 1nrEzLfxVAAdF4RCxncRMVP+NTbjNzkcAOqQD+bNP69qdg0tLTpH6QFsUphGQ8CprU
	 czpzHRv3zGMfzhD/bp1Y/0f6chuKzmyMuV2eVklKyMIbwb3SdnBUtRmaVHActCCYcn
	 Y73czhX17li/CGQi6fJe5QholjYaaL0HitLOMABAW5/qWBZJpD3lO792lYKP+By0FQ
	 0N8iZz++epiGA==
Message-ID: <sashiko-outbox-264299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 11/11] serial: 8250_dw: configure RX trigger
 thresholds for Octeon
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-11-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
 <20261211-submit-h616-uart-fifo-v1-v12-11-baf5da5c300f@gmail.com>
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
Date: Fri, 11 Dec 2026 18:38:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250_dw: dw8250_get_rxtrig() lacks port mutex and
  PORT_UNKNOWN check
--

commit 7f7c88404645b0352a72640e7a7d0f5e9c6ef42f
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_dw: configure RX trigger thresholds for Octeon

This commit adds dw8250_octeon_setup() to supply the 64-byte default
FIFO depth and initialize the common RX trigger table on Octeon UARTs.

> diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/=
8250_dw.c
> index cbaf712afab87..ed1471da648a9 100644
> --- a/drivers/tty/serial/8250/8250_dw.c
> +++ b/drivers/tty/serial/8250/8250_dw.c
> @@ -663,6 +663,21 @@ static int dw8250_setup(struct uart_port *p)
>  	return dw8250_setup_dma(p);
>  }
> =20
> +static int dw8250_octeon_setup(struct uart_port *p)
> +{
> +	struct dw8250_data *data =3D to_dw8250_data(p->private_data);
> +	int ret;
> +
> +	/* Preserve DMA selection before supplying the fixed FIFO depth */
> +	ret =3D dw8250_setup_dma(p);
> +	if (ret)
> +		return ret;
> +
> +	p->fifosize =3D p->fifosize ?: data->pdata->fifo_size;
> +
> +	return dw8250_setup_rxtrig(p);
> +}

[Severity: Medium]
Can installing dw8250_get_rxtrig() on Octeon race with port
reconfiguration on up->fcr and return stale thresholds for PORT_UNKNOWN
ports?

Unlike dw8250_set_rxtrig() in drivers/tty/serial/8250/8250_dwlib.c,
dw8250_get_rxtrig() only takes p->lock and neither acquires
p->state->port.mutex nor checks p->type =3D=3D PORT_UNKNOWN.

Because dw8250_quirks() clears UPF_FIXED_PORT on Octeon, TIOCSSERIAL
can transition p->type to PORT_UNKNOWN while rx_trig_bytes stays
exposed.  Reads then return a stale or zero-indexed threshold instead
of -EOPNOTSUPP.

In addition, TIOCSERCONFIG updates up->fcr under port->mutex without
holding p->lock, racing with concurrent rx_trig_bytes reads:

CPU0                                CPU1
uart_do_autoconfig()                rx_trig_bytes_show()
  mutex_lock(&port->mutex)            dw8250_get_rxtrig()
  serial8250_config_port()              uart_port_lock_irqsave(p)
    up->fcr =3D ...;                      ... =3D up->fcr;  <-- data race

Acquiring guard(mutex)(&p->state->port.mutex) and returning -EOPNOTSUPP
when p->type =3D=3D PORT_UNKNOWN before taking p->lock in
dw8250_get_rxtrig() would match dw8250_set_rxtrig() and fix both
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-submit-h61=
6-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com?part=3D11
