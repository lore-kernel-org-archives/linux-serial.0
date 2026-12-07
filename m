Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663427;
	b=wMq+fGMMIod52vWr/rRKh3xUxKDfGeQmdKxmll+3zw0DJiCR2BUatXoBASs7l+7eGKf8
	 Y2dv+uBO4DdftkfDMx6nZQsTj/0ST9XrQ2pINY3209wOGWnNtGXGdMzAlMc9AFWCGkLHa
	 DcEcipNAx0wrYyig48l7U+YM1p5SRWJ33sKgfdNYi8lHO7Ia30im62AI4I9x09tkLX3F8
	 1dH+2l+0QLEQ2EujnuwWAeZIK71Ayqmi3Heuxo1iMkXZQevdlxioLMfJNX/QNdeO16cey
	 zOH5GsgFE8UPvuyjpNgQEO8VHgyVo3gmTzfprVPkTmzZl+mgEfDIFdSilWeyhmkzmHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663427;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=w6wRfDtAko9omNkVj2aNozP7DRNbJCiMeklchAsvn2k=;
	b=4TfKbsxt+IheDHRBaGVp/zuWeXCbyyPiYugjN06jrcrkm+QKwIYgWiBPSWe1avvBlTEi
	 2GQ5tIjC36JFQedrIKBTJd7RiAG0I7z0QGX3qo4Ks5d8KE8K+nWeZtC3C4wWmS7hgqZ55
	 ax7VmPZ8x9QQtr1+z1yf3Qt299TpVALwd7MD8liPtLJsRaSIsmbhHVf0I4AV1/ZSoPWot
	 kRw/zf2i7xUGgbeIQ/ugPW4ObUB4sticuuhAqHRQw81cHCZdZ8BHgXwlI5LsalbRPQNYa
	 ZPwrGR9zGhU853kWRYnS1I8NvoT31QZ/9CXndy/RD8/5+eNh8au62x6Njgniq2MS78Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuGswPUn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469E2606A321
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 17:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuGswPUn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 141DC1F0093B;
	Mon,  7 Dec 2026 17:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663427;
	bh=w6wRfDtAko9omNkVj2aNozP7DRNbJCiMeklchAsvn2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SuGswPUnOjDJ/+nNSEOhDojqiLivn0N5f4ESAdOvh3D+o4U+H3ySuOvFb41Mgoj7K
	 QHQwuYyVzmVyRL/yBX+nXdOWbvN6SPUmnd3E9SLbT3vIN2Glhww1ipyeFYx6GF7r3h
	 LGsrkhzO0v0Ygc2IHw+AJE57WEfCY/lboRCFYsTNXNMl2+ml54ivwHD2n0CLcDXghS
	 kaT9BjHKULWTbyuQjqT2gAQ4JfrwzDUpj4zUXrNNnnvxzBHYpbRFhBY0d/ikquLrLb
	 ka0K+d6SktnXTULRVGWN76EboD6FORWZ32R1drml+KUo1Ajyjr116jq+ER/xeHYn2w
	 T8BE1GxQdwVtw==
Message-ID: <sashiko-outbox-254553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] serial: 8250_of: set UART_CAP_NOTEMT for the RS485
 emulation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicolas Thibert" <nithibert@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261207155924.1192573-1-nithibert@gmail.com>
References: <20261207155924.1192573-1-nithibert@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:10:26 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: 8250_of: post-registration capabilities write races
  with live port
- [Medium] serial: 8250_of: TIOCSERCONFIG wipes UART_CAP_NOTEMT set only
  in probe
--

commit 91b9c4a56a52cd31bf32768500c7169d2d98737a
Author: Nicolas Thibert <nithibert@gmail.com>

serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation

This commit sets UART_CAP_NOTEMT on the registered uart_8250_port in
of_platform_serial_probe() so that em485 releases the RS485 direction line
without waiting for a TEMT interrupt, while preserving default port-type
capabilities.

> diff --git a/drivers/tty/serial/8250/8250_of.c b/drivers/tty/serial/8250/=
8250_of.c
> index b41ca604083f6..bc7c19f92db84 100644
> --- a/drivers/tty/serial/8250/8250_of.c
> +++ b/drivers/tty/serial/8250/8250_of.c
> @@ -298,6 +298,9 @@ static int of_platform_serial_probe(struct platform_d=
evice *ofdev)
>  		goto err_dispose;
>  	}
> =20
> +	/* Set after registration, so that the port type defaults are kept */
> +	info->uport->capabilities |=3D UART_CAP_NOTEMT;

[Severity: Medium]
Can updating info->uport->capabilities after serial8250_register_8250_port()
miss early transmissions and race with the now-live port?

serial8250_register_8250_port() calls uart_add_one_port(), which registers
any console, exposes the TTY, and synchronously probes DT serdev children
via of_serdev_register_devices() -> serdev_device_add().  If a serdev
driver transmits during probe, __stop_tx() leaves the RS485 line asserted.

The unlocked read-modify-write also creates a data race with concurrent
readers (such as serial8250_console_write()) and writers.  On PORT_8250,
PORT_16450, and PORT_16550 (whose uart_config[].flags is 0), an early open
can overwrite UART_CAP_NOTEMT back to 0:

CPU0                                  CPU1
of_platform_serial_probe()
  serial8250_register_8250_port()
                                      serial8250_do_startup()
                                        if (!up->capabilities) // 0
  uport->capabilities |=3D
    UART_CAP_NOTEMT;
                                        up->capabilities =3D 0;
                                          <-- clears UART_CAP_NOTEMT

A concurrent TIOCSERCONFIG in autoconfig() can similarly zero capabilities
between the read and write, causing the unlocked update to drop
UART_CAP_FIFO.  Finalizing capabilities before uart_add_one_port() publishes
the port would avoid both the early-use window and the race.

[Severity: Medium]
Does ioctl(TIOCSERCONFIG) wipe UART_CAP_NOTEMT once it is set only in
probe?

uart_do_autoconfig() does not check UPF_FIXED_PORT or UPF_FIXED_TYPE; it
calls serial8250_config_port(uport, UART_CONFIG_TYPE) -> autoconfig(),
which overwrites up->capabilities with uart_config[port->type].flags,
clearing UART_CAP_NOTEMT on all 8250_of types except PORT_16550A_FSL64.

Subsequent RS485 transmissions then leave the direction line asserted
until the driver is rebound or the system reboots.  Guarding
TIOCSERCONFIG with UPF_FIXED_TYPE, or preserving driver capabilities
across autoconfig(), would keep UART_CAP_NOTEMT intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207155924.1192=
573-1-nithibert@gmail.com?part=3D1
