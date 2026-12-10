Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896239;
	b=GIkN3usw41YR2PB07Fj1DGO4uJco9P+1INx2Gj3pC4vQgDS4o7tVxn1ZNMkSYkZDGB4J
	 8RewfWw9wCf3ht136gbFPadSVUuBVMaPYq2G1I2HNAhQMUffyqAfLfgz8VJdNuLxby1D+
	 Q9fnAf0UoC1nfZ82k0yK5AFNLwryKKD8fhbHuJyKhLn+0cebeiA7c/XfDv4S9+NtAMLu0
	 k7Njf6+T2xgTcU0gOljQLBP1A2XGpHKLhA9CYJ1Yh6R7UdnE312jPXtL4mvG7rC2WHfwI
	 N/yoD++Rt4iXpdW+EBUJvgCRjs3XcF2CS2IX/TD0l1tNQcgditoZSGuvTiXBXxLlzOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/mte36RHp9IIooYmDwfxXkyjsqethPyz11v+e3HPL5U=;
	b=fCFhM9mMfOFYlucGOOQJjKF0S2YYM1DZB0EeNUaY6WWF1fnyB/e4veKFPyku3ZLvmGOT
	 yRuiIKE/s0cnhExe++ik1V6bsTxPvcxt6t6PtdS1S1vZpGj7/qcITIXdhG3lFLRTpz5uA
	 sXIe0MaU718AeltJFMit1qgBAY3yZm6NGkpzTooPNL037kcwx1I8GNYdZqPYJJp8J9P4M
	 BKu8Uh+hShFlZzlqMb7no2jJVbzUQ9FskdkR3bDneVgNz27SNh0TlWnxPV3U2N6iylQLP
	 wCwwF+D8v8U9pIKDQCGz3KK7KZsjyGxXgXHnW16rV4QstvHt/u0RZB2aC+248uJzpiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNGXFd2w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F90E606A31A;
	Thu, 10 Dec 2026 09:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNGXFd2w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C701F00A04;
	Thu, 10 Dec 2026 09:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896239;
	bh=/mte36RHp9IIooYmDwfxXkyjsqethPyz11v+e3HPL5U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DNGXFd2wa1RYxI5+ny5os0fBOQapYLvOdVhVJd8g0CpMXl66iBzNeCHNVa1lN+lDi
	 qPPJTemULodeH8O4S2SoyMVHfs99JoqJiUHURTKkXiJkycaJJu9OtwFvW3QtGNAO0k
	 sSm6ZUE5wmxfti5ZkwQOz6dEqY+/PGx+nidi/nu3EGSVX4tPCLqC4VP91MBQZHGOfI
	 fhqCoVn0s2PXV0LlhBNfHcgrqw5WqRaMoXAo1LL+2cADaDeQ+ixdAelGUBbe6dDfJI
	 jF7aWqYdWBf/O2z6f1BrEK2fXjJYH3ebpZE42IaQ8yDWDWqzReraNZxNo759f+JJs2
	 LmaxTWORqtEvw==
Message-ID: <sashiko-outbox-260724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 11/11] serial: 8250_dw: configure RX trigger
 thresholds for Octeon
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-11-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
 <20261210-submit-h616-uart-fifo-v1-v11-11-fe3dc3b3570c@gmail.com>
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
Date: Thu, 10 Dec 2026 09:50:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250_dw: dw8250_set_rxtrig() writes released
  PORT_UNKNOWN on Octeon
--

commit 0cd758fc10b1486732a47db5fb20c50ee2622a39
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_dw: configure RX trigger thresholds for Octeon

This commit adds dw8250_octeon_setup() to set the default 64-byte FIFO depth
for Octeon UARTs after DMA selection and call dw8250_setup_rxtrig() so
rx_trig_bytes is exposed.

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
Can dw8250_set_rxtrig() perform an out-of-bounds MMIO access on a released
Octeon port?

In dw8250_quirks(), DW_UART_QUIRK_OCTEON overwrites p->flags without
UPF_FIXED_PORT.  TIOCSSERIAL (uart_set_info() -> uart_change_port()) then l=
ets
a privileged user set uport->type to PORT_UNKNOWN with an arbitrary
uport->regshift, releasing the MMIO resource via serial8250_release_port().

Unlike do_set_rxtrig(), dw8250_set_rxtrig() does not check for PORT_UNKNOWN=
 or
UART_CAP_FIFO before calling serial_port_out(p, UART_FCR, up->fcr).

Writing to rx_trig_bytes then runs dw8250_serial_outq() on the released port
using the modified p->regshift, causing an out-of-bounds MMIO access (or
undefined shift when regshift >=3D 32) that can panic the kernel or corrupt
adjacent MMIO registers.

Preserving UPF_FIXED_PORT in dw8250_quirks() or rejecting PORT_UNKNOWN and
ports without UART_CAP_FIFO in dw8250_set_rxtrig() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-h61=
6-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com?part=3D11
