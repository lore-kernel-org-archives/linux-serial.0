Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673023;
	b=blXKorjCq2OFYh1KH9G40UoV4dj01k++FBAkJIif6B21J1Dk4PM87XI5JjGIcQ9BDI5R
	 gRcjFOOyHm8XjfvvRK98VEjTuVxWCXGlVMWFaVdbjj/xpOKJrw1U1rDtuv5ycpKhaFwtv
	 oInrbVIiqe6FSEw4AxXo21xDBX71W/xiFpnILwO7XPckoARjYs0vWevBJA/Xz19Sb5UjJ
	 Cz7oRo+NVqFpAxGVf7DqwD6CPjCFFNLYbIgFuVMADhQJWEX68XsTXA65GekT7vuEJ6yrC
	 5XLQZTA5PhRkw+V25zIfp1fluWtjjoLhZIQ4UOd7SOxVGcI+Xjbx0pTtQ8Qu5Gsxk7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=m1FcAeM5FpLT99+YhIiatO25F5QYsj/B0Q9+DYTMl3A=;
	b=cKLjUI+Ujx1l4bmZRLkFvFRi8bz6O2D1S3ytEq2PzvqLXSR979YqwYX8ilfW10d205Ep
	 lOenBaf94zlXTR/MAL7g4YQzAi+gBYlhy6+trlqZyDf2Inj4vTOGMutbjCcDeW4jnDRle
	 Coa6doK4Xo/lWeLkKY1OhC8L0Whd3B5n2bh1TvaZId8aTzjzuRVBQrR2SNClDL2UkKfkP
	 8neGbs8I9oRRWmwckKsEmbE9BPDjE0V4SxQAyS0MKDtQyjWjRzQORPoKgmu8cWbX25umn
	 Sk/HJT2RjqQ3OCCHRchZGsUXGZ5Kml8Y0PCq4pAfiT73d46flOt1Hdieg5IglzMXbeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R8Vdggn/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0FB606A31C
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 19:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8Vdggn/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CE961F0093B;
	Mon,  7 Dec 2026 19:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673023;
	bh=m1FcAeM5FpLT99+YhIiatO25F5QYsj/B0Q9+DYTMl3A=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=R8Vdggn/ZCgflGWk1SyNg2YeK/ogrgvO6nuaTlU7TeFebxlqm1OCkII/rEsqaS0VV
	 qWwK0ib3sqx9SYLocRagknd8PgVljF/kjYPWDtjwWubgPitbJhQWaQ7w4npn6mIi9i
	 dkDX2F/D61u2EZJjjjue9aWvmnCTHa7TrLZLhNkpjpifF1tn9ozrTmgHasD7+hFHdt
	 T/5gPocvz+zHZeVPTbTpEYOotKtBnMH+joVCDQKAVNIt3m4sh6brKY4lNmvGW4zZ8W
	 LpW3yMN1HVgFfGhJvN1FMg27FV6X+gOxDGChXcSrHb9LUtsS/EH5RoA9SuoRJLGtBC
	 d9rPtNn5uXCEg==
Message-ID: <sashiko-outbox-254940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/10] serial: fsl_lpuart: Clear lpuart_ports entry on
 probe error and remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-serial@vger.kernel.org
In-Reply-To: <20261207165913.619240-9-lee@kernel.org>
References: <20261207165913.619240-1-lee@kernel.org>
 <20261207165913.619240-9-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:50:22 +0000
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
- [Medium] serial: fsl_lpuart: unsynchronized lpuart_ports[] updates
  race with console
- [Medium] serial: fsl_lpuart: duplicate-line probe overwrites and
  clears active slot
--

commit bc99113caefb383ee091ecfc32d84a591721a75d
Author: Lee Jones <lee@kernel.org>

serial: fsl_lpuart: Clear lpuart_ports entry on probe error and remove

This commit clears lpuart_ports[sport->port.line] in the lpuart_probe()
error path and after uart_remove_one_port() in lpuart_remove().

> diff --git a/drivers/tty/serial/fsl_lpuart.c b/drivers/tty/serial/fsl_lpu=
art.c
> index cc02ec5073866..89c956baaee56 100644
> --- a/drivers/tty/serial/fsl_lpuart.c
> +++ b/drivers/tty/serial/fsl_lpuart.c
> @@ -2989,6 +2989,7 @@ static int lpuart_probe(struct platform_device *pde=
v)
>  failed_attach_port:
>  failed_get_rs485:
>  failed_reset:
> +	lpuart_ports[sport->port.line] =3D NULL;

[Severity: Medium]
Can a second device with a colliding serial alias ID wipe out an active
lpuart_ports[] entry here?

lpuart_probe() writes lpuart_ports[sport->port.line] =3D sport without
checking whether the slot is already occupied.  If two devices resolve to
the same alias ID (for example via serial0 and serial00 in /aliases, or a
DT overlay), uart_add_one_port() rejects the duplicate line with -EINVAL
and jumps to failed_attach_port, clearing the slot while the first port's
console stays registered.

The next printk() into lpuart_console_write() or lpuart32_console_write()
then loads NULL from lpuart_ports[co->index] and crashes in
uart_port_lock_irqsave().  Rejecting an already-occupied slot with -EBUSY
before modifying lpuart_ports[], as in 8b0b29fdcb47 ("serial: imx:
serialize imx_uart_ports[] lifetime"), would prevent clobbering the live
entry.

[ ... ]

> @@ -3001,6 +3002,7 @@ static void lpuart_remove(struct platform_device *p=
dev)
>  	struct lpuart_port *sport =3D platform_get_drvdata(pdev);
> =20
>  	uart_remove_one_port(&lpuart_reg, &sport->port);
> +	lpuart_ports[sport->port.line] =3D NULL;
> =20
>  	lpuart_disable_clks(sport);

[Severity: Medium]
Can a concurrent sibling lpuart_probe() re-register the console against
sport in the window between uart_remove_one_port() and clearing
lpuart_ports[sport->port.line]?

CPU0 (console port)            CPU1 (sibling port)
lpuart_remove()
  uart_remove_one_port()
    unregister_console()
                               lpuart_probe()
                                 uart_add_one_port()
                                   ...
                                     register_console()
                                       lpuart_console_setup()
                                         reads lpuart_ports[co->index]
  lpuart_ports[line] =3D NULL
  lpuart_disable_clks(sport)
devres frees sport
                               printk()
                                 lpuart_console_write()
                                   sport =3D lpuart_ports[co->index]
                                   uart_port_lock_irqsave(&sport->port)
                                     <-- NULL pointer dereference

Because all LPUART instances share lpuart_reg.cons and lpuart_ports[], a
sibling uart_add_one_port() calls register_console() whenever the console
is not currently registered, and lpuart_console_setup() succeeds as long
as lpuart_ports[co->index] is still non-NULL.  The same window exists on
the failed_irq_request error path in lpuart_probe().

In addition, lpuart_probe() still publishes lpuart_ports[sport->port.line]
before lpuart_global_reset() and uart_get_rs485_mode().  If a sibling
probe registers the console during that window and lpuart_probe() then
fails at failed_reset, failed_get_rs485, or failed_attach_port, the slot
is cleared without calling uart_remove_one_port(), leaving the console
registered; even if probe succeeds, serial_core_add_one_port() still sees
uport->cons =3D=3D NULL and re-initializes sport->port.lock while a console
write may hold it.

Publishing lpuart_ports[sport->port.line] immediately before
uart_add_one_port() and serializing the table updates together with
uart_add_one_port() and uart_remove_one_port() under a driver-level mutex,
as in 8b0b29fdcb47 ("serial: imx: serialize imx_uart_ports[] lifetime"),
would close these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207165913.6192=
40-1-lee@kernel.org?part=3D8
