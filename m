Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999285;
	b=Y13SRvUss81wvoiqFhXL8zSj7eFm6lfhuYbHLwm9u6Y/pO4kEVxOSmEJfwQ1Yce93EFZ
	 owm9H3vNcdmd1TriN9hsT7NOC4wMahBEKYC6Fqny1E+wAEuhovq7OGmlsrCXP92EEQ5x8
	 Wu6XCMKOms+ibsFr7tnuD2cXBE2jhVnAbw7fmjNhI6OHrHSSD00spCc6oUbzZVwBLqj28
	 44KJmWa4B6TgQnk8TqyiofB9PcTAzJaAkP2jLPPXo1ZPMgYVUGj2G0EzNC25Arr6tVVBY
	 yOllj5i0IimCewjZc8sLaLwwUn+9LeLsfoWUIb9fRlWBNwtNooaLDijuPFvdd9o8wUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w+cebqQClFv3o2iarDcLZrVgkD+HnEC6RgpHSfmPK9Q=;
	b=LNU+RAYYqJ1owDCU7pcgK0oYUqRdrpIZLTBP8PvFdCvhCr4MsNZOCjCgIB1lzgf4g9s3
	 vNg/IEiTurkHwBcb/z6KVXyEVxDkjp8JlHjZ2nor6RKiv3HfrDtM4LIiKHhQMLu3/UoMH
	 DE0enPSE/W6kOy60raK42mEmkfj+h+Pf6ZJwtLK/VyrdNPGZOw4vpLZjb6v9rwG8vUS9n
	 LQNyfj2ejRUS0rVkhvVJfuAN8z+4luCho80CMrp+pYVm+8UxlkbM29blPIN7qLdo0sPlT
	 SNY8vVmXiL1CnhJRZxTuTvZ7Z2ziLPMZvwuQmwifV+fQM/9z8/zSIbrZJ402SJ7N/vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEXVJsng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0E3606A31A;
	Wed, 23 Dec 2026 04:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEXVJsng
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE91C1F000D9;
	Wed, 23 Dec 2026 04:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999284;
	bh=w+cebqQClFv3o2iarDcLZrVgkD+HnEC6RgpHSfmPK9Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IEXVJsngQiJXcyfyg3mj5gi6euHWM4r7KmZR+N0hCJ0y6twyEGywU6gFkeV+exPk9
	 zm8Z38KfWxBiWG5dDtSRUcrrFrVqD1MpA/QogKAgGNkPbdWaWQL4Smjxc6ozg5MbPz
	 L8SsmIqchi6WVGmrzWaX3CT4Ok3XZL7mztQsgbxqwWs7bJIo6sQ4vhO85rPd6vko+Q
	 CrnFlpMMUFw1HQRNMzHjNh2kv79edhx779lzSyI7Q7TobWxZWkO+2gf0CheObnD3T5
	 P9yRJ0v96uUPt0WlI2E2vI+NQRDs2jybaizF7wiufIEPs8kkOp4v1OrHlZzVlM6P+p
	 GFcxyMjb26VcA==
Message-ID: <sashiko-outbox-285459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 25/26] serial: 8250: propagate suspend errors across
 bus and platform drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, linux-tegra@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-25-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-25-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:14:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] parport_serial: parport_serial_pci_suspend() discards suspend
  errors
- [Medium] serial: 8250: serial8250_suspend_port() rollback uses stale
  console flag
- [Medium] serial: 8250_platform: unbounded nr_uarts loop bound causes
  OOB access
--

commit cc42e5548af13e56f49b931c95b9bdd3abae1d60
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: propagate suspend errors across bus and platform drivers

This commit returns errors from serial8250_suspend_port() and
pciserial_suspend_ports() and propagates them across 8250 bus and
platform drivers.  It also adds owned-port helpers under
serial8250_slot_mutex so multiport and bus drivers verify slot ownership
before suspending, resuming, or unregistering a port.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index 8fd786691a092..5cf90b0e67b48 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c

[ ... ]

> @@ -748,8 +759,15 @@ void serial8250_suspend_port(struct uart_8250_port *=
up)
>  	serial8250_console_list_lock();
>  	up->console_suspending =3D false;
>  	serial8250_console_list_unlock();
> -	if (ret && !console)
> -		serial8250_retry_idle_console(up);
> +	if (ret) {
> +		if (console) {
> +			up->canary =3D 0;
> +			serial8250_resume_msr_work(up);
> +		} else {
> +			serial8250_retry_idle_console(up);
> +		}
> +	}
> +	return ret;
>  }
>  EXPORT_SYMBOL(serial8250_suspend_port);

[Severity: Medium]
Can this error rollback read UART_MSR on a detached, powered-off port if
the console was unregistered concurrently?

Because console is snapshotted before uart_suspend_port(), it can be
stale by the time rollback runs:

CPU0                              CPU1
serial8250_suspend_port()
  console =3D true
  up->console_msr_work_allow =3D false
  ... (atomic console write sets
       up->msr_saved_flags)
                                  unregister_console()
                                    serial8250_console_exit()
                                      pm_runtime_put_sync()
  uart_suspend_port() -> error
  if (console)
    serial8250_resume_msr_work()
      serial8250_modem_status()
        serial_in(up, UART_MSR)   <-- unclocked MMIO read

On SoCs where runtime PM gates the UART clock, that MMIO read can cause
an external abort.  Branching on the stale console flag also skips
serial8250_retry_idle_console(up) if a console retry was queued after
detachment.

Always clearing up->canary, calling serial8250_retry_idle_console(up),
and re-checking uart_console_registered(port) before calling
serial8250_resume_msr_work(up) (as serial8250_resume_port() does) would
avoid both issues.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_pci.c b/drivers/tty/serial/8250=
/8250_pci.c
> index c34eb2dd17168..bdabdd8cbe3ad 100644
> --- a/drivers/tty/serial/8250/8250_pci.c
> +++ b/drivers/tty/serial/8250/8250_pci.c

[ ... ]

> @@ -4116,18 +4116,25 @@ void pciserial_remove_ports(struct serial_private=
 *priv)
>  }
>  EXPORT_SYMBOL_GPL(pciserial_remove_ports);
> =20
> -void pciserial_suspend_ports(struct serial_private *priv)
> +int pciserial_suspend_ports(struct serial_private *priv)
>  {
> -	int i;
> +	int i, ret;
> =20
> -	for (i =3D 0; i < priv->nr; i++)
> -		serial8250_suspend_port(priv->uport[i]);
> +	for (i =3D 0; i < priv->nr; i++) {
> +		ret =3D serial8250_suspend_owned_port(priv->uport[i], &priv->dev->dev);
> +		if (ret)
> +			goto resume;
> +	}
> =20
> -	/*
> -	 * Ensure that every init quirk is properly torn down
> -	 */
>  	if (priv->quirk->exit)
>  		priv->quirk->exit(priv->dev);
> +	return 0;
> +
> +resume:
> +	/* A failed device suspend has no matching resume callback. */
> +	while (i--)
> +		serial8250_resume_owned_port(priv->uport[i], &priv->dev->dev);
> +	return ret;
>  }
>  EXPORT_SYMBOL_GPL(pciserial_suspend_ports);

[Severity: Medium]
Does parport_serial_pci_suspend() also need to propagate the error
returned by pciserial_suspend_ports()?

drivers/parport/parport_serial.c:parport_serial_pci_suspend() {
    ...
	if (priv->serial)
		pciserial_suspend_ports(priv->serial);

	/* FIXME: What about parport? */
	return 0;
}

If a port on a parport_serial card rejects suspend,
pciserial_suspend_ports() resumes earlier ports and returns an error,
but parport_serial_pci_suspend() still returns 0.  The PCI PM core then
transitions the device to D3 while its serial ports remain active.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_platform.c b/drivers/tty/serial=
/8250/8250_platform.c
> index 323a34b7568b5..380b902a5e483 100644
> --- a/drivers/tty/serial/8250/8250_platform.c
> +++ b/drivers/tty/serial/8250/8250_platform.c
> @@ -227,23 +227,23 @@ static void serial8250_remove(struct platform_devic=
e *dev)
>  	/* Pair with smp_store_release(&nr_uarts, ...) in slot expansion. */
>  	unsigned int i, count =3D smp_load_acquire(&nr_uarts);
> =20
> -	for (i =3D 0; i < count; i++) {
> -		struct uart_8250_port *up =3D serial8250_get_port(i);
> -
> -		if (up->port.dev =3D=3D &dev->dev)
> -			serial8250_unregister_port(up);
> -	}
> +	for (i =3D 0; i < count; i++)
> +		serial8250_unregister_owned_port(serial8250_get_port(i), &dev->dev);
>  }
> =20
>  static int serial8250_suspend(struct platform_device *dev, pm_message_t =
state)
>  {
> -	int i;
> -
> -	for (i =3D 0; i < UART_NR; i++) {
> -		struct uart_8250_port *up =3D serial8250_get_port(i);
> +	/* Pair with smp_store_release(&nr_uarts, ...) in slot expansion. */
> +	unsigned int i, count =3D smp_load_acquire(&nr_uarts);
> +	int ret;
> =20
> -		if (up->port.type !=3D PORT_UNKNOWN && up->port.dev =3D=3D &dev->dev)
> -			uart_suspend_port(&serial8250_reg, &up->port);
> +	for (i =3D 0; i < count; i++) {
> +		ret =3D serial8250_suspend_owned_port(serial8250_get_port(i), &dev->de=
v);
> +		if (ret) {
> +			while (i--)
> +				serial8250_resume_owned_port(serial8250_get_port(i), &dev->dev);
> +			return ret;
> +		}
>  	}
> =20
>  	return 0;
> @@ -251,14 +251,11 @@ static int serial8250_suspend(struct platform_devic=
e *dev, pm_message_t state)
> =20
>  static int serial8250_resume(struct platform_device *dev)
>  {
> -	int i;
> -
> -	for (i =3D 0; i < UART_NR; i++) {
> -		struct uart_8250_port *up =3D serial8250_get_port(i);
> +	/* Pair with smp_store_release(&nr_uarts, ...) in slot expansion. */
> +	unsigned int i, count =3D smp_load_acquire(&nr_uarts);
> =20
> -		if (up->port.type !=3D PORT_UNKNOWN && up->port.dev =3D=3D &dev->dev)
> -			serial8250_resume_port(up);
> -	}
> +	for (i =3D 0; i < count; i++)
> +		serial8250_resume_owned_port(serial8250_get_port(i), &dev->dev);
> =20
>  	return 0;
>  }

[Severity: Medium]
Can looping up to nr_uarts access serial8250_ports[] and
serial8250_slot_mutex[] out of bounds?

nr_uarts is exposed as a writable module parameter (0644) via
module_param(nr_uarts, uint, 0644) and is only clamped to UART_NR during
__init.  If root raises nr_uarts above UART_NR via sysfs,
serial8250_get_port(i) returns an out-of-bounds pointer at i =3D=3D UART_NR
and the owned-port helpers read up->port.line and lock
serial8250_slot_mutex[up->port.line] before checking ownership, risking
memory corruption or a crash.

Lowering nr_uarts below the highest owned slot also causes
serial8250_suspend(), serial8250_resume(), and serial8250_remove() to
skip owned platform ports, leaving dangling port.dev pointers on device
removal.

Bounding these loops by UART_NR (or clamping nr_uarts via a custom
kernel_param_ops setter) would avoid both problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D25
