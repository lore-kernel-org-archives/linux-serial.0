Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656091;
	b=e5bE+7AhJJvm+az903HyKe2MNlCKeXlFtFDwrwJ0Zge92DF5y1aacpjoEyYJuoG7Rj3G
	 KOZ6Tau5nMq+QpO9KOIiN3CScYl5h8YEJcn7Tl/9hubMKoIJCKAyAQHaxVDDZaFme5SXO
	 yig+nEn/73aiM9LcruS832iWlqUyw6CZCNuhL5u7H1utTLkSaD2w/SS0Los8YwJv06ARf
	 lxWCOvalhjsXS38kiIIISuxOq+iPamsc4IP/umuXllOdg8kyQsIZ7V04FfxiaBOFBu7+H
	 LouQApFwLzBD9WkG1KObFahU64jYK9fSZaPeeT7vDuYqqo1kEA/TI+DUY5UIREXAQqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+jL7BTzAkdbZgORP+xrlF9fcndjBBjwlvTSuKpoSBIY=;
	b=OS302aG+TNGuK72zkmDJO8JEPVlYDe5GJ/TI9JmwHlooLTzJKDsSlfTEncN1sJMzRoqD
	 zEjgGvY9PsR99RvxqDCcMNzm/mXTXJjczq71gQLab+9nYxB5BPRAODfOu914SQsgE4iTn
	 T9nycImOxbPzHLN3SCl4mOmWDvoxq9uFkfWw2glDqFi7iX9eUma7of3z7K+sgYHR44quM
	 004j+iVMJ+kWfPjQdkOip08hgCfD2ZjWcssKtJZB5weE3WwJTpjhAWvmGSWW7u2OB0VOW
	 fpZ/SSw5Q3xoBw7hl5aXUlSQvsnJkfkaUussMeTuQVsOb9phFCBg/hnzDxpD0qy6Bgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+k04MYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7847E606A332;
	Sat, 19 Dec 2026 04:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+k04MYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C856A1F000DE;
	Sat, 19 Dec 2026 04:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656091;
	bh=+jL7BTzAkdbZgORP+xrlF9fcndjBBjwlvTSuKpoSBIY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l+k04MYVYRFTyTzeUnYAVSva3MZmkdttEBVozEXfm7T4Gr2hmTvrq0aw3Zkqr4Dzc
	 YT0mrRd7Km+kXS6ZRj681rAF1HxTGTVfaHdTzW1jf3RLkFiJvHhtANHHZDB5XcnUUt
	 scIee2jE/GlXyjKWr02mZvQTTSNwIm/VmjI7hKLv+TS1iE/Vj6JzUBZ53ku7c2SMVf
	 RZs5CyTA2+5P8Ng+KD6WebHDoR6181AnFZAQaTTL13bt3yq8ZT3AT9lOAL95i/whcv
	 +i/egAwjlPTlTH/dbknUHlQSN0G/UqGl3g+O+aNIVcXttEOZT0uZ/BcSMJK7GP2AHZ
	 1zzWTt4DJg7kw==
Message-ID: <sashiko-outbox-279022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 05/15] serial: 8250: serialize live RS-485 changes
 with transmission
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-5-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
 <20261218-submit-serial-8250-dma-cancel-v1-v18-5-02f62c3f636f@gmail.com>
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
Date: Sat, 19 Dec 2026 04:54:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] serial: 8250: stale RS-485 GPIOs and state persist across
  unbind and reuse
- [Medium] serial: core: sleeping RS-485 GPIO writes race active console
  on resume/open
- [Medium] serial: 8250_omap: unclocked MMIO on RS-485 retry in
  uart_port_startup()
--

commit 139bf8b7b2c88816185f5760544ad5b5d284d760
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: serialize live RS-485 changes with transmission

This commit rejects live RS-485 configuration changes on 8250 ports while
TX, DMA, or direction timers are active, defers RS-485 GPIO updates until
after driver validation, and retries failed GPIO setup on open or resume.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index cb99e542c3d7a..1f983729d64cc 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c

[ ... ]

> @@ -781,6 +791,9 @@ static int __serial8250_register_8250_port(struct uar=
t_8250_port *uart,
>  	uart->port.rs485_config	=3D up->port.rs485_config;
>  	uart->port.rs485_supported =3D up->port.rs485_supported;
>  	uart->port.rs485	=3D up->port.rs485;
> +	uart->port.rs485_configuring =3D false;
> +	uart->port.rs485_gpio_failed =3D false;
> +	uart->port.rs485_gpio_flags =3D 0;
>  	uart->rs485_start_tx	=3D up->rs485_start_tx;
>  	uart->rs485_stop_tx	=3D up->rs485_stop_tx;
>  	uart->lsr_save_mask	=3D up->lsr_save_mask;

[Severity: Medium]
Can stale rs485_term_gpio and rs485_rx_during_tx_gpio pointers survive
slot reuse here?

When a firmware-node 8250 port with RS-485 GPIOs is unbound or fails probe
after uart_get_rs485_mode(), devres releases its GPIO descriptors, but the
pointers remain in serial8250_ports[].  If a port without a firmware node
later reuses the slot, uart_get_rs485_mode() returns 0 early without
clearing them, serial8250_apply_quirks() sets UPQ_RS485_GPIO_AFTER_CONFIG,
and uart_set_rs485_config() dereferences the released descriptors in
gpiod_cansleep() and gpiod_set_value*(), risking a use-after-free if the
GPIO controller is removed.

serial8250_unregister_port() also leaves rs485_term_gpio,
rs485_rx_during_tx_gpio, rs485_configuring, rs485_gpio_failed,
rs485_gpio_flags, and the RS-485 callbacks set when re-adding a fallback
ISA port.

[ ... ]

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index a242c01b35dfd..a2f9e27ea4ac3 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> @@ -320,6 +321,16 @@ static int uart_port_startup(struct tty_struct *tty,=
 struct uart_state *state,
>  	 */
>  	uart_change_pm(state, UART_PM_STATE_ON);
> =20
> +	/* Retry a failed initial pin setup before enabling the port. */
> +	if (uport->rs485_gpio_failed) {
> +		retval =3D uart_rs485_config(uport);
> +		if (retval) {
> +			if (!uart_console(uport))
> +				uart_change_pm(state, UART_PM_STATE_OFF);
> +			return retval;
> +		}
> +	}
> +
>  	retval =3D uart_alloc_xmit_buf(&state->port);
>  	if (retval)
>  		return retval;

[Severity: Medium]
Can this uart_rs485_config() retry perform unclocked MMIO on 8250_omap?

omap_8250_pm() drops its runtime PM reference via
pm_runtime_put_autosuspend() before returning, so the UART can
runtime-suspend while uart_rs485_config() sleeps updating an expander GPIO
in uart_set_rs485_gpios().  uart_rs485_config() then calls
omap8250_rs485_config() and serial8250_em485_stop_tx(), accessing
UART_OMAP_MDR3 and UART_MCR with clocks gated, which causes an external
abort on OMAP/K3 hardware.

[ ... ]

> @@ -2526,7 +2616,16 @@ int uart_resume_port(struct uart_driver *drv, stru=
ct uart_port *uport)
>  			if (ret =3D=3D 0) {
>  				if (tty)
>  					uart_change_line_settings(tty, state, NULL);
> -				uart_rs485_config(uport);
> +				ret =3D uart_rs485_config(uport);
> +				if (ret && (uport->quirks & UPQ_RS485_GPIO_AFTER_CONFIG)) {
> +					/* Pair the successful startup with a shutdown. */
> +					tty_port_set_initialized(port, true);
> +					uart_shutdown(tty, state);
> +					/* The console has already resumed independently. */
> +					if (!uart_console(uport))
> +						uart_change_pm(state, UART_PM_STATE_OFF);
> +					return ret;
> +				}
>  				scoped_guard(uart_port_lock_irq, uport) {
>  					if (!(uport->rs485.flags & SER_RS485_ENABLED))
>  						ops->set_mctrl(uport, uport->mctrl);

[Severity: Medium]
Can sleeping RS-485 GPIO updates in uart_rs485_config() race with an
active console here?

uart_set_rs485_config() rejects sleeping GPIO writes on consoles because
serial8250_console_write() bypasses start_tx() and rs485_configuring.
Here, uart_resume_port() calls console_resume() before uart_rs485_config()
writes the GPIOs without console synchronization:

CPU0                                 CPU1
uart_resume_port()
  console_resume(uport->cons)
  uart_rs485_config(uport)
    gpiod_set_value_cansleep(...)    serial8250_console_write()
                                       transmits on bus  <-- races GPIO

If uart_rs485_config() fails, this path shuts down the tty port but leaves
the console active and transmitting with the failed pin state, which can
corrupt RS-485 framing or termination state.  The uart_port_startup() retry
has the same race when uart_configure_port() registers the console after
an initial uart_rs485_config() failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-submit-ser=
ial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com?part=3D5
