Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999520;
	b=A2Rp2Q8iiiDbGaolTdJPiQ2c45J91x4dmu++fbpD/jJ7johF/Zdf3rBgRZiCKVCyCJft
	 U4H+6idm+MPhIJ69fRCQDZ7j52WOyjosOuO3n1ouIjpCI4dZJQXBQtltzTHrFLwkCG51c
	 bXvikF6dSb+kgt1YvJZEarowugIajhclEcJz91UmJ9DefeOiPVy5phD+8RUz/FiJotqEa
	 kQSQXM1tUttdunjgluZvcUKcUoxdwU+54pQqo2ad0gx8spFRocJWWekzp6qfvgbs6kno2
	 +t2Q9FonDIh6vDkRU+NBTzx+QfmSsyRGlXWur4xKpX4H1HDE5LFT46skZTs2W+zL2fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KFCejRA9cnoEOhBY/TIMVFEp5tOK/+Vc5qgyp6mEG6I=;
	b=TOJ4pPpgogCsPUmgB8jG2TjOG1tNd1S4ySXNIJr5gkMOJNECCoSmB+p+vNoWN4ADYa9f
	 jsvp94jocYJlbm5f4/XvWOkXrHU2VGhlHZ62oSiUOsrWPI//anQ8OGBkET0DBovCYikmA
	 QZlvx+JRoihVG5oqP1ZkCRptcDJQUrag9IroiMIzWPEpMCqsaA1gl6hY9NnxtPisb4fa7
	 i663dzcRz5NySDuGc41mAx4mXrCo/ftFYUzqQgP4WjAO4NO1INvlyWiriV9afo8iaI2wy
	 Wz+5V72kO0andO6blZZrTDUqg1MlPNo7CZqfSaIQkLyl8Jf+eDvfrXu/SahA8Vor5RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNnj5Yqy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEA2606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 04:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNnj5Yqy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D6311F000D9;
	Wed, 23 Dec 2026 04:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999520;
	bh=KFCejRA9cnoEOhBY/TIMVFEp5tOK/+Vc5qgyp6mEG6I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HNnj5YqyjOS2Z0cl5FNNJkNUX/0RamKVk8Zu9YUZU1zBuUlUGQMKoXMQhCCpczPC3
	 s/Eb9uvFHZn49D7NI76xBpZuWincsOckmFwvZlkuAbAejYWyUP5OVJGtubPozptrAw
	 KF2YOmCujNtO+yoF2Z4EgdxeFvKHSSEfPsdh3Tj6FQlvuH5gxADRhws+G/ebZtB2Id
	 0n96G21Eqs3ItS4T8kbsLhrxysMGagpQHVTu1+gzs5U/L1k2t+8z5DMgnWIG5k+Qa9
	 RodaUWOnHjea38BmwGptp5E/n4sEbYSx/rpZIdbrRps9TlKmgRRGepDovvb9JnpsqN
	 nEOkDMfBWTcBQ==
Message-ID: <sashiko-outbox-285469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 24/26] serial: 8250: hand off fixed resource claims
 and serialize slot ownership
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-24-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-24-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:18:39 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] serial: 8250: serial8250_reset_slot() leaves stale cur_iotype
  with NULL ops
- [Medium] serial: 8250: serial8250_resume_port() ignores -ENODEV and
  accesses dead port
- [Medium] serial: 8250: incomplete TIOCSSERIAL recheck and unlocked
  slot reads
- [Low] serial: 8250: serial8250_register_8250_port() fails -EBUSY
  instead of retry
--

commit 00dce6682b37512c215ca5a3a5a189c43a7fddd9
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: hand off fixed resource claims and serialize slot ownership

This patch adds a per-slot mutex to serialize 8250 slot replacement and
unregistration, rejects fixed-type ports whose resource claim fails in
config_port(), resets optional callbacks on slot reuse, and skips PM
transitions on unconfigured PORT_UNKNOWN slots.

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index 2aac42ae47bf0..8fd786691a092 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c

[ ... ]

> @@ -760,7 +765,7 @@ void serial8250_resume_port(struct uart_8250_port *up)
> =20
>  	up->canary =3D 0;
> =20
> -	if (up->capabilities & UART_NATSEMI) {
> +	if (port->type !=3D PORT_UNKNOWN && (up->capabilities & UART_NATSEMI)) {
>  		/* Ensure it's still in high speed mode */
>  		serial_port_out(port, UART_LCR, 0xE0);

[Severity: Medium]
Can serial8250_resume_port() access hardware on a dead or powered-off port?

This path writes UART_LCR for UART_NATSEMI before checking UPF_DEAD or taki=
ng
port->mutex, and it ignores the -ENODEV return from uart_resume_port().  If
tty_port_register_device_attr_serdev() fails in serial_core_add_one_port(),
UPF_DEAD is set while the console remains registered.

On suspend, uart_suspend_port() powers the port off; on resume,
uart_resume_port() returns -ENODEV without powering it back on, and
serial8250_resume_port() still re-enables console_msr_work_allow and calls
serial8250_modem_status() to read UART_MSR on the dead, unclocked port.

Also, direct callers such as 8250_pxa.c (which omits UPF_FIXED_PORT) and
omap8250_recover_reset() do not hold serial8250_slot_mutex or check slot
ownership, leaving suspend and resume unserialized against slot reassignmen=
t.

[ ... ]

> @@ -898,6 +915,7 @@ static void serial8250_reset_slot(struct uart_8250_po=
rt *uart)
>  	uart->rpm_suspended =3D false;
>  	uart->rpm_tx_pending =3D false;
>  	uart->port.console_pm_off =3D false;
> +	uart->port.require_config =3D false;
>  	uart->port.serial_in =3D NULL;
>  	uart->port.serial_out =3D NULL;
>  	uart->port.handle_irq =3D NULL;

[Severity: Medium]
Does serial8250_reset_slot() leave uart->cur_iotype stale while clearing
serial_in and serial_out to NULL?

During boot, serial8250_isa_init_ports() sets cur_iotype to UPIO_PORT with
port.dev =3D=3D NULL.  If a serial8250_pnp_init() probe then fails in
__serial8250_register_8250_port(), the error path sets port.iotype to
UPIO_PORT and calls serial8250_reset_slot(), leaving NULL I/O ops behind.

serial8250_register_ports() later publishes that slot without calling
serial8250_set_defaults().  When userspace configures it with UPIO_PORT via
TIOCSSERIAL or TIOCSERCONFIG, serial8250_config_port() skips
set_io_from_upio() and hits a NULL pointer dereference on the first I/O.

Resetting uart->cur_iotype to UPIO_UNKNOWN in serial8250_reset_slot() would
avoid this.

[ ... ]

> @@ -1123,12 +1137,26 @@ struct uart_8250_port *serial8250_register_8250_p=
ort(const struct uart_8250_port
>  	serial8250_console_list_unlock();
>  	if (!uart)
>  		return ERR_PTR(-ENOSPC);
> +	guard(mutex)(&serial8250_slot_mutex[uart->port.line]);
> =20
>  	/* Check if it is CIR already. We check this below again, see there why=
. */
>  	if (uart->port.type =3D=3D PORT_8250_CIR)
>  		return ERR_PTR(-ENODEV);

[Severity: Medium]
Can a concurrent TIOCSSERIAL transition to PORT_8250_CIR bypass this check =
and
let serial8250_register_8250_port() overwrite a CIR slot?

serial8250_verify_port() does not reject PORT_8250_CIR, and the check above
runs before taking uart->port.state->port.mutex without being rechecked ins=
ide
the locked block:

CPU0                              CPU1
serial8250_register_8250_port()
  if (type =3D=3D PORT_8250_CIR)
    (false)
                                  uart_set_info() [TIOCSSERIAL]
                                    lock(&state->port.mutex)
                                    uart_change_port()
                                      uport->type =3D PORT_8250_CIR
                                    unlock(&state->port.mutex)
  lock(&state->port.mutex)
  serial8250_match_port() =3D=3D true
  uart->port.flags |=3D UPF_DEAD    <-- detaches and overwrites CIR slot

Separately, serial8250_find_match_or_unused() reads iotype, iobase, mapbase,
and type without state->port.mutex while uart_change_port() mutates and rol=
ls
them back under that mutex, leaving a data race on those fields.

> -	if (!uart->port.dev) {
> +	if (uart->port.port_dev) {
> +		scoped_guard(mutex, &uart->port.state->port.mutex) {
> +			/* TIOCSSERIAL can change the address or type during selection. */
> +			if (!serial8250_match_port(&uart->port, &up->port) &&
> +			    uart->port.type !=3D PORT_UNKNOWN)
> +				return ERR_PTR(-EBUSY);

[Severity: Low]
Should this retry slot selection instead of returning -EBUSY when TIOCSSERI=
AL
claims the chosen placeholder slot?

If TIOCSSERIAL configures an unused placeholder to an unrelated address
between serial8250_find_match_or_unused() and taking state->port.mutex,
returning -EBUSY fails the device probe even when other unused slots or
dynamic slots below UART_NR are available.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D24
