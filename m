Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998790;
	b=OcK29fEhxrlI2B8f+mk0v6ZuNLHmQb5vaNcolPLN23nXAnTBbb2NPBDJHKEF2pAerCRB
	 uWosfjvPR38PbdKJqTRF9tpN1SQe1pFKNSte7pn+RsQfX6rbb5Y2AJk6+1chNOBF96AJS
	 qAQqHyXRb4IJkewsCNFHlQhcO01tR/Owqidoqvgelt4c0c6+eyiy4yw9RowoBUQrbjAn/
	 9Wv+BotzM9gFL1qG0/n2i8DLTbIAeHdcRXkqdQtpGii6CXk8N9GcsiHLA9WEW/6S5n0iI
	 U6LP3VEZhY1ApZTuISzPaz8mnN4tzbDic9ZZvcBdsgwEMoJxM7jvV0d0Fpz/STgAfPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=98r/D0UjoQvFSt7lxftzInljvwNCd2gD/3RNI5RlDVE=;
	b=3PeJejcQgMQUZD6eutS6zIYHgZhqc8X5qB/6CdiUwAqlHtYgGOZvpTCLjZfZJ7i7wPIR
	 uiIO85JM8/1ACSI01OUHxnUUJNEPa4NQGmHE1nnn9hP5A3Ko0hZPwr4Boftg12b/NEHIN
	 f7MnWIfRoGXpbOSiL+ItIsWRRec27PWsLhQRkU112p470oYwUSlDjBibBDR8JFwADT2HU
	 iyYaRhlTjvcQCDxgKCGBlnm0u5ZiwVF+nmH2mSi6Nh0TE/i5LxcDMjZbWnKeqKUjtYMTM
	 qfbCiDsHuHj7w755YkiycYg9IN9aZoCNRePBHNFTHxScnQCT2Wzs6ZUMsMTZeUhKCOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Wh55x/0G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56CD606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 04:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wh55x/0G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6559C1F000D9;
	Wed, 23 Dec 2026 04:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998790;
	bh=98r/D0UjoQvFSt7lxftzInljvwNCd2gD/3RNI5RlDVE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wh55x/0G+R9xCnWtWJ9ULZ5U8NUv93346U7uhl5UaCVNWoO7MEkGA2QSBb/qbkpC8
	 6ioc0XSw58M8t2rjDI3UTwi+EKaklMgZuXk4JsljQmgGXQ3lEbnjD923wE7O6r4dfV
	 iB8akVagIuKqCYyA+rH9TWzCoV4gX9M7mye5MM6Z1awulDXgXgyWgMttx04jrJ9z8U
	 9ypxdSnB9DRsYPNQuCnjP/aD6e5SPLYCcONLjmcp8G1g8z1IPKYwCJk9ujZzve8G6I
	 f7bIV4tUM7EgfyWnPBZ5qRpPUQiuh6j6rQ2WJSYMo/9b7GmQRnY2W2Ttwuaach2IJs
	 yaL73RcRcKs9Q==
Message-ID: <sashiko-outbox-285436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 15/26] serial: core: restart pending output when the
 port becomes ready
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-15-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-15-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:06:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] serial: tx_pm_ready stays set during RPM_SUSPENDING in
  uart_port_start_tx()
- [Medium] serial: uart_handle_cts_change() runs runtime PM in hardirq
  unconditionally
- [Medium] serial: uart_restart_tx() triggers spurious RPM wakeups on
  idle CTS edges
--

commit b4c3eaf3063bf05fd30f58e1e87571129b22289c
Author: James Hilliard <james.hilliard1@gmail.com>

serial: core: restart pending output when the port becomes ready

This commit tracks TX readiness and deferred runtime PM restarts under
the port lock across startup, shutdown, CTS changes, and power
management transitions, and adds an optional tx_restart_needed()
callback for drivers with empty core FIFOs.

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index 8f5ee692f9954..324e1148d64b8 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> @@ -156,9 +183,15 @@ static void uart_port_start_tx(struct uart_port *por=
t)
>  	 * enabled, serial_port_runtime_resume() calls start_tx() again
>  	 * after enabling the device.
>  	 */
> -	if (!pm_runtime_enabled(port->dev) || pm_runtime_active(&port_dev->dev))
> +	if (!pm_runtime_enabled(port->dev) || pm_runtime_active(&port_dev->dev)=
 ||
> +	    port_dev->tx_pm_ready) {
> +		if (port_dev->tx_restart)
> +			port_dev->tx_restart =3D false;
>  		port->ops->start_tx(port);
> -	pm_runtime_mark_last_busy(&port_dev->dev);
> +	} else {
> +		/* Flow control can stop bytes already owned by the driver. */
> +		port_dev->tx_restart =3D true;
> +	}
>  	pm_runtime_put_autosuspend(&port_dev->dev);
>  }

[Severity: Medium]
Can testing port_dev->tx_pm_ready unconditionally here allow start_tx()
to run during RPM_SUSPENDING and bypass the runtime suspend veto?

serial_port_runtime_resume() leaves tx_pm_ready set while the port is
active, and serial_port_runtime_suspend() only clears it after taking
port->lock.  If uart_port_start_tx() runs in the window after
rpm_suspend() sets RPM_SUSPENDING, pm_runtime_get() sets deferred_resume
and returns 0, while tx_pm_ready is still true:

CPU0                              CPU1
rpm_suspend(port_dev)
  status =3D RPM_SUSPENDING
  unlock(&dev->power.lock)
                                  uart_port_start_tx() [port->lock held]
                                    pm_runtime_get() -> 0
                                    tx_pm_ready is true
                                    tx_restart =3D false
                                    ops->start_tx() (drains xmit_fifo)
  serial_port_runtime_suspend()
    lock(&port->lock)
    __serial_port_busy() -> 0
    tx_pm_ready =3D false
    return 0                      <-- suspend not vetoed with -EBUSY
  status =3D RPM_SUSPENDED
  dec(ctrl_dev->child_count)

Because port_dev transitions to RPM_SUSPENDED and drops ctrl_dev's
child_count while hardware TX is active, a multi-port controller with a
suspending sibling port can gate clocks or power mid-TX.  Restricting
this check to (err =3D=3D -EINPROGRESS && port_dev->tx_pm_ready) confines it
to RPM_RESUMING and lets RPM_SUSPENDING defer via tx_restart.

> @@ -172,6 +205,23 @@ static void __uart_start(struct uart_state *state)
>  	uart_port_start_tx(port);
>  }
> =20
> +static void uart_restart_tx(struct uart_state *state, bool cts)
> +{
> +	struct uart_port *port =3D state->uart_port;
> +
> +	if (!port || port->flags & UPF_DEAD || !uart_xmit_can_start(port))
> +		return;
> +
> +	if (!port->x_char && uart_tx_stopped(port))
> +		return;
> +
> +	/* A driver may have dequeued the whole FIFO before CTS dropped. */
> +	if (!port->x_char && kfifo_is_empty(&state->port.xmit_fifo) &&
> +	    (!cts || (port->ops->tx_restart_needed && !port->ops->tx_restart_ne=
eded(port))))
> +		return;
> +	uart_port_start_tx(port);
> +}

[Severity: Medium]
Does defaulting a NULL tx_restart_needed callback to true cause spurious
runtime PM wakeups on idle CTS edges for most serial drivers?

Only 8250, amba-pl010, and pxa define tx_restart_needed, leaving roughly
24 drivers that call uart_handle_cts_change() (directly or via
mctrl_gpio), including runtime-PM-enabled stm32-usart, sh-sci, and
omap-serial, with a NULL callback.  On an idle runtime-suspended port
such as stm32-usart, a CTS rising edge now sets tx_restart, resumes
port_dev, ctrl_dev, and the parent UART controller only for
stm32_usart_start_tx() to return immediately on the empty FIFO, and
holds the controller awake for the 500 ms autosuspend delay.

[ ... ]

> @@ -3867,7 +3975,7 @@ void uart_handle_cts_change(struct uart_port *uport=
, bool active)
>  		if (uport->hw_stopped) {
>  			if (active) {
>  				uport->hw_stopped =3D false;
> -				uport->ops->start_tx(uport);
> +				uart_restart_tx(uport->state, true);
>  				uart_write_wakeup(uport);
>  			}
>  		} else {

[Severity: Medium]
Does routing uart_handle_cts_change() through uart_port_start_tx() add
unconditional runtime PM overhead in hardirq context even when the
physical UART does not use runtime PM?

serial_port_probe() enables runtime PM with autosuspend on every
serial_port_device regardless of port->dev, and uart_port_start_tx()
calls pm_runtime_get() and pm_runtime_put_autosuspend() before checking
!pm_runtime_enabled(port->dev).  Every active CTS rising edge in hardirq
under uport->lock now acquires dev->power.lock twice, updates usage
counts and timestamps, and runs autosuspend timer bookkeeping even on
UARTs with runtime PM disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D15
