Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663183;
	b=usI+vDuTHwWVCG0CAlOx9oRDJJZPmJWC2ZWBE/asBqq2USRnK2xH5F8vOf5zVB5Uiox9
	 bRMqkxeIUtE2dvRSivxU5E7Pr2s8NCJXiyoZk8Vd+RhA4+UMjgGj4wUDkUsjyxmwYeKzj
	 JHYnuhEqs6rQxJ8MhW9ef1qCUtMQS0ubTYasdT5AQJXQXY95T/N64OQBNq7LQoElDCc8Y
	 1O7on3GkcXhAq5k99aF24ESVZCbdgo+qfqH3Tqg6TM7qdjf95YHUcC8Qcao18DEWdTUzB
	 zW9KDFoaLDsV/EmlSc7JTJFAf+1K7nogfZ9BhNW5AScizSfz5Lxirtl6GxoiJ334+dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2/dMH0T9RETe8P5hpkNVtZocKHd/da4SlTd1tTVMxd8=;
	b=0hZCEcZE9FK6Wk0srUI1WXCCiHGwM1uvbkB2VbQeT05a5WHF0k7X+DQQE+1hnuFjWbwY
	 /vQ1linw4F4q1pJ3H4QH+pQ71tSlqfCbCRyTHvnj06M7HkwDDR8zrwDrQ42mGkj5pmstd
	 ms2sOvmBJbGmCqY87onoys1zRJ6aCnHPxL9zAHe4SK0CPpDkiOsUnROAu2xiYVT2tZwP0
	 kLUvhfRjk/1Jr9xkjMrmBZLrjGnR3Sd54OQQUE4gbd15xRg7xEWWG2EEceFUkw5/Rm+gX
	 IBzs11ukW/MEJB1/qzhu+na3noxHPaTxiUbBJ/ZtBLXmwwW7d4+aHCX/NumY8fUx9lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lf11Znok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F57606A31D
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 17:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lf11Znok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D8CC1F0093B;
	Mon,  7 Dec 2026 17:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663182;
	bh=2/dMH0T9RETe8P5hpkNVtZocKHd/da4SlTd1tTVMxd8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lf11ZnokFG3DjYtJx6ZlEujEbMjfOe7zmhm/NOS8pcivJZN+SKZJgJiuZU9cxcGoH
	 xSgxiwwkSXUPP8/3IKp0bWnM1ofvq0PbLSIf3BRP9Zkq5DPx8sX6FHSDrcJV7Iv7Py
	 MyZNARlF8p4x37jc1wPDzs22gFhNl30QRR0IZvgOSBdtLkyzrsKXhailMQlrQx1ZQh
	 OVRMWWnPy7Rc6ukvx254gZC5cotOOWwQlkWEkgL9Lk30Wo5Fxvx73wPVn+Ar3q3Onl
	 u7ArWCBqW9aGIKQ6ezXrSFJ0IYHhPah3nMcpKPNUVjBRL2rDbDTsihnu0oViViayG0
	 /DVKUr5U0WODg==
Message-ID: <sashiko-outbox-254544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] serial: rsci: Simplify rsci_transmit_chars()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-serial@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261207-g2ul_sci-v6-3-0df23f74433d@renesas.com>
References: <20261207-g2ul_sci-v6-0-0df23f74433d@renesas.com>
 <20261207-g2ul_sci-v6-3-0df23f74433d@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:06:22 +0000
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
- [Medium] serial: rsci: rsci_stop_tx() TEI restarts TX during
  uart_suspend_port()
--

commit 627b099d4ac613477bca92a81c08626023fdff72
Author: Diogo Ivo <diogo.ivo.sx@renesas.com>

serial: rsci: Simplify rsci_transmit_chars()

This commit removes the CCR0.TIE update from the !CSR_TDRE early return in
rsci_transmit_chars() and replaces the open-coded CCR0.TIE/CCR0.TEIE update
at the end of transmission with a call to rsci_stop_tx().

> diff --git a/drivers/tty/serial/rsci.c b/drivers/tty/serial/rsci.c
> index 05703bb31afde..80087be118087 100644
> --- a/drivers/tty/serial/rsci.c
> +++ b/drivers/tty/serial/rsci.c

[ ... ]

> @@ -467,12 +460,8 @@ static void rsci_transmit_chars(struct uart_port *po=
rt)
>  	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
>  		uart_write_wakeup(port);
> =20
> -	if (kfifo_is_empty(&tport->xmit_fifo) || stopped) {
> -		ctrl =3D rsci_serial_in(port, CCR0);
> -		ctrl &=3D ~CCR0_TIE;
> -		ctrl |=3D CCR0_TEIE;
> -		rsci_serial_out(port, CCR0, ctrl);
> -	}
> +	if (kfifo_is_empty(&tport->xmit_fifo) || stopped)
> +		rsci_stop_tx(port);

[Severity: Medium]
Can rsci_stop_tx() cause sci_tx_end_interrupt() to restart transmission dur=
ing
system suspend?

Since commit "serial: rsci: Enable transmit end interrupt in rsci_stop_tx()=
",
rsci_stop_tx() arms CCR0_TEIE whenever CCR0_TE is set.  uart_suspend_port()
sets uport->suspended, calls rsci_stop_tx() with bytes still queued in
tport->xmit_fifo, and sleeps waiting for tx_empty() with IRQs enabled:

uart_suspend_port()                 <hardirq>
  uport->suspended =3D 1
  lock(&uport->lock)
  rsci_stop_tx(uport)
    CCR0 &=3D ~CCR0_TIE
    CCR0 |=3D CCR0_TEIE
  unlock(&uport->lock)
  while (!tx_empty()) msleep(10)
                                    sci_tx_end_interrupt()
                                      !kfifo_is_empty(...) &&
                                      !uart_tx_stopped(port) /* true */
                                      CCR0 |=3D CCR0_TIE
                                      rsci_transmit_chars() <-- TX restarts

Because uart_tx_stopped() only checks tty->flow.stopped and port->hw_stopped
(not port->suspended), sci_tx_end_interrupt() re-enables CCR0_TIE and feeds
more bytes into TDR.  uart_suspend_port() then hits its drain timeout, and
sci_shutdown() tears down the port mid-frame.

Checking port->suspended in sci_tx_end_interrupt() before restarting TX wou=
ld
avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-g2ul_sci-v=
6-0-0df23f74433d@renesas.com?part=3D3
