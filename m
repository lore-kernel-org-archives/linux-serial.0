Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436162;
	b=PCeJLDwFGG28epkwFlOqXUO6ut40fHz3RGrOq8s62CKoQJ+YYQ7vuTPcg0baJ7U16IeN
	 9xzDdv2lVK7Ysi7K6CT4/vHH/ELBUzVDdJ7IfnGH+rRZOCFc1EMo4GHgSFXPSvPQJJ79n
	 CHyxW/ZONqL+k4HpWTJPD4ary0/ogj/vbE9M3YBY+zWD+S0HW1J8znO/EO4sLZ4TfDp1i
	 uZGXqxSYClvgOPPeL7OeTeK6OV11bew/72Heg+ZfMGNDonjC0pALFNT+4YRyI0X8SxFRA
	 FeuFT9gucTGpSCc5kgZ+cGqsEwWu/JU3fTyvYmuBhMCC/MOUS0gcQenUDIw6NXFgX8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rTeJjCGPRG9RZNAouTVoW4fB1iOu+sbbqgTMjtjoqWY=;
	b=YjKNUA58sq+VZGfgA4smF3O0qe9npO4ZbSR9EzVa3xeAjq765SdAm0TsVJRBOjMb+QeT
	 YL8XrksYug0cUsIEHwI3/DqpgylhikrEi552O8sw0J/VChNQachtxtF/THoh4+HaKhAOU
	 jXhogw6s+LdILm30wNIump0gem5DL4g/aquGRdtkvCjz8YoBhDIJfGaKvFaB4z1Wwv/vR
	 264bPqjpIEQEZ+UV9dxw35uX5GlVk5CdZ/fQCY09bI561YbC6s3oIGPw+sep/hSl/VwDj
	 jckiD8K9ghNN8WJ+EOTq1PutnmUc8BCTKeSpwmolZr4IuNyvG+LXq/6oIiqEg5HfPjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSmnmVIF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB916606A324
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 15:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSmnmVIF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648B61F00936;
	Wed, 16 Dec 2026 15:49:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436162;
	bh=rTeJjCGPRG9RZNAouTVoW4fB1iOu+sbbqgTMjtjoqWY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TSmnmVIFz5RH5tBve+9VrQr+Z9kb3enko30Zg559sexBek8rs9t9S9WZgtLMSePev
	 DCX3O0C44FWGF9fuEsBsdfkKYwgNd3heWxX3A/udyRZZciNk97sWb6SjCVieTkkziT
	 oBUaXWlDoP6kg/MKQBCCt4nycjcAnoJs66UijZ+bp9/JpPLCKgUlB2UgyP4bao+5J1
	 jk47H7Xynsvkphy+UmeSHjUTTKpHk4qc1hcJwDz9L+Yb1jP3oEeU5T1vU7OyM8HSpF
	 IeAXrBt5NoaZw1dFgbLD54kxnNL2Xe6k63TTwiuSc0pOm8wdfc7IWEQxGkTZhPtty1
	 dBcL6TJKRKoKg==
Message-ID: <sashiko-outbox-273362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: 8250: keep driver capabilities in autoconfig
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>, linux-serial@vger.kernel.org
In-Reply-To: <20261216153555.3036905-1-angelo.compagnucci@gmail.com>
References: <20261216153555.3036905-1-angelo.compagnucci@gmail.com>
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
Date: Wed, 16 Dec 2026 15:49:21 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] serial: 8250: unlocked capabilities restore and RPM race in
  autoconfig()
- [Medium] serial: 8250: UART_CAP_DRIVER_MASK omits driver-set hardware
  capabilities
- [Medium] serial: 8250: autoconfig() drops driver_caps on early returns
  and PORT_UNKNOWN
- [Medium] serial: 8250: UPF_FIXED_TYPE ports still clobbered on
  TIOCSERCONFIG
- [Low] serial: 8250: autoconfig() leaks PORT_16550A_FSL64
  UART_CAP_NOTEMT on re-probe
--

commit 85847b22b138f5f11568327af92bd53957c81166
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

serial: 8250: keep driver capabilities in autoconfig

This commit defines UART_CAP_DRIVER_MASK for driver-configured capability
bits and preserves those bits across autoconfig() when a UART is detected.

> diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/825=
0.h
> index 6225027ed7b43..39d177ed6265f 100644
> --- a/drivers/tty/serial/8250/8250.h
> +++ b/drivers/tty/serial/8250/8250.h
> @@ -93,6 +93,10 @@ enum uart_port_type {
>  					 */
>  #define UART_CAP_NOTEMT	BIT(18)	/* UART without interrupt on TEMT availa=
ble */
> =20
> +/* Set by the driver: autoconfig() keeps them */
> +#define UART_CAP_DRIVER_MASK	(UART_CAP_RPM | UART_CAP_IRDA | \
> +				 UART_CAP_MINI | UART_CAP_NOTEMT)
> +
>  #define UART_BUG_QUOT	BIT(0)	/* UART has buggy quot LSB */

[Severity: Medium]
Does UART_CAP_DRIVER_MASK miss other driver-configured capabilities such as
UART_CAP_AFE, UART_CAP_EFR, UART_CAP_RTOIE, and UART_CAP_UUE?

dw8250_setup_port() sets UART_CAP_AFE from DW_UART_CPR_AFCE_MODE right next
to UART_CAP_IRDA, and autoconfig_16550a() does not probe UART_MCR_AFE.  When
CPR reports AFCE without FIFO mode (or on TIOCSERCONFIG for drivers like
8250_of and 8250_lpss), autoconfig() still drops UART_CAP_AFE, so
serial8250_set_afe() returns early and silently fails to enable hardware
flow control on CRTSCTS.

Under the x86 default CONFIG_SERIAL_8250_16550A_VARIANTS=3Dn,
autoconfig_16550a() also returns early as PORT_16550A and drops
UART_CAP_UUE (8250_ce4100), UART_CAP_RTOIE (8250_ingenic), and
UART_CAP_EFR (8250_ni).  Tracking driver-declared capabilities separately
from probed capabilities would avoid a static bitmask that collides with
uart_config[] flags.

[Severity: Low]
Can including UART_CAP_NOTEMT in UART_CAP_DRIVER_MASK leak that bit from
PORT_16550A_FSL64 onto an unrelated UART type on re-probe?

uart_config[PORT_16550A_FSL64].flags also sets UART_CAP_NOTEMT, and
PORT_16550A_FSL64 is both probed by autoconfig_16550a() and selectable via
TIOCSSERIAL.  Because uart_change_port() does not clear up->capabilities,
retargeting a non-UPF_FIXED_PORT device via TIOCSSERIAL and running
TIOCSERCONFIG carries the stale UART_CAP_NOTEMT onto the new UART, forcing
timer-delayed RS485 TX stop even if the new hardware supports TEMT
interrupts.

[Severity: Medium]
Does preserving UART_CAP_DRIVER_MASK in autoconfig() still leave
UPF_FIXED_TYPE ports with their driver-configured type, fifosize, tx_loadsz,
and UART_CAP_FIFO overwritten on TIOCSERCONFIG?

For example, bcm2835aux_serial_probe() sets PORT_16550, UPF_FIXED_TYPE,
fifosize =3D 8, and UART_CAP_FIFO | UART_CAP_MINI.  Running TIOCSERCONFIG
still invokes autoconfig(), overwriting fifosize and tx_loadsz to 1
(dropping UART_CAP_FIFO) or to 16 (exceeding the 8-byte hardware FIFO).
omap8250_probe() likewise sets PORT_8250, UPF_FIXED_TYPE, and tx_loadsz =3D=
 64
to avoid probing, yet TIOCSERCONFIG probes and clobbers those fields.
Honoring UPF_FIXED_TYPE on TIOCSERCONFIG and storing driver capabilities
separately for non-fixed-type ports would avoid clobbering these drivers.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 462441237a90b..308731e4df353 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> @@ -1092,6 +1093,7 @@ static void autoconfig(struct uart_8250_port *up)
>  	 */
>  	uart_port_lock_irqsave(port, &flags);
> =20
> +	driver_caps =3D up->capabilities & UART_CAP_DRIVER_MASK;
>  	up->capabilities =3D 0;
>  	up->bugs =3D 0;

[Severity: Medium]
Does zeroing up->capabilities here discard driver_caps on the IER existence
and loopback test early returns while leaving port->type active?

On TIOCSERCONFIG, uart_do_autoconfig() does not reset port->type to
PORT_UNKNOWN before calling config_port(), and immediately calls
uart_startup() afterward.  On an 8250_dw port with dsr-override (which does
not set UPF_SKIP_TEST), dw8250_modify_msr() forces UART_MSR_DSR high so the
loopback test returns early with up->capabilities =3D=3D 0.
serial8250_do_startup() then repopulates up->capabilities solely from
uart_config[port->type].flags, losing UART_CAP_NOTEMT and UART_CAP_IRDA.

Any early return or PORT_UNKNOWN result also permanently discards
driver_caps from up->capabilities, so a later TIOCSSERIAL/TIOCSERCONFIG
retry cannot recover them.

[ ... ]

> @@ -1215,6 +1217,9 @@ static void autoconfig(struct uart_8250_port *up)
>  		dev_warn(port->dev, "detected caps %08x should be %08x\n",
>  			 old_capabilities, up->capabilities);
>  	}
> +
> +	if (port->type !=3D PORT_UNKNOWN)
> +		up->capabilities |=3D driver_caps;
>  }

[Severity: Medium]
Can restoring driver_caps after releasing port->lock cause a runtime PM
usage_count underflow or leak and a data race on up->capabilities?

serial8250_rpm_get() and serial8250_rpm_put() test p->capabilities &
UART_CAP_RPM without holding port->lock.  With a concurrent TCXONC/TCOOFF
on a shared fd (n_tty_ioctl_helper() -> uart_stop(), which takes only
port->lock), clearing UART_CAP_RPM at the start of autoconfig() and ORing it
back unlocked here creates a regression:

CPU0 (TIOCSERCONFIG)            CPU1 (TCXONC/TCOOFF)
autoconfig()
  uart_port_lock_irqsave()
  up->capabilities =3D 0
  ...
  uart_port_unlock_irqrestore()
                                uart_stop()
                                  serial8250_stop_tx()
                                    serial8250_rpm_get()
                                      // UART_CAP_RPM is 0, no get
                                    __stop_tx()
  up->capabilities |=3D driver_caps
                                    serial8250_rpm_put()
                                      // UART_CAP_RPM is 1
                                      pm_runtime_put_autosuspend()
                                        <-- usage_count underflow

The opposite interleaving with lockless guard(serial8250_rpm) users such as
serial8250_em485_handle_stop_tx() (not canceled by uart_shutdown()) can see
UART_CAP_RPM set on get and cleared on put, leaking a runtime PM reference.
Concurrent nbcon console output in serial8250_console_write() (including
dev_warn() right above) also reads up->capabilities without tty_port.mutex,
racing with the unlocked write and observing UART_CAP_MINI cleared.

Probing into a local capabilities variable without clearing driver_caps in
up->capabilities and updating up->capabilities inside port->lock avoids both
the unlocked read-modify-write and the transient drop of UART_CAP_RPM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216153555.3036=
905-1-angelo.compagnucci@gmail.com?part=3D1
