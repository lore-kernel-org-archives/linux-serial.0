Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757992;
	b=Svc6UZOo5MNq5bM4XwO9tw3buTzgEN1HjXgQHuyQlN9pSffIw5GbwytHu0ko/2dKzvt6
	 q7uH9JIQ0Fqorx5nMLc3INDbiGsTDPTbuPw5Kch2r3gZHHvkF4sqSFV9uat4mQevcSFVj
	 uar9uESGN9+Jd3dR09WTmLwnepthxhmssypyjgNDJpWJxqHTrhbT6Sd6CMWp4Xoz9fnvX
	 FTtW5VY7YcRb80DcyPVMWDRvDItzbJBL6EUU/z3skdsgujSb/LpGOmgPhIntFlQzl9XQa
	 LOEbl/9nuNd23iwx8A5XMKxmY5jF4yC563TdnWf+TwCquIF2SRl/9YohByH9cqMjgbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757992;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BBj1imBU7yE1JEqYYwqMBOCiMyXN1WJZzLiK1jkqwdU=;
	b=mHtPWkK2T6ZaojBGLwje9sp2oWulMiGjpKZiOYDrMyAcgqQCCQrQ2nO0oXC+A+A3zNqv
	 Cx9k8KQ2qMX7tERjP0E/jzJDvMUxs9T4B6rCsbLlDSA6n+8b0/3qDqBXgeWF5rg0+QEtv
	 UTf7Cb+THnuYgsQYyvdMqHDCfvLycE3f1wnuXoMIMGT9cTFN25LHFhZzpvInnCoDVKVjX
	 E1oI+u/BlbAsEORuCsHE2+vs5fPA/wl7nWpsFncXWqv+/aeTZQObzKv/6olQYYXnoDVUc
	 mDFDIenHtoKbYOtR91/fYdyAL2xu0SpI674J7R+r6f0frRgkdqrVeFD4mSSbR1Za2Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k/1HY7ck";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B4F606A32F
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 19:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k/1HY7ck
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5316B1F0092B;
	Tue,  8 Dec 2026 19:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757992;
	bh=BBj1imBU7yE1JEqYYwqMBOCiMyXN1WJZzLiK1jkqwdU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k/1HY7ckb72pAAe3swmdzocaVDGrWMqiQkaheNKiRmCQ6B95GSOwb14ioOvQEbYqE
	 cIwoQDPdDRacqOE4oktS1nv/dt5fN9XOht7C3eX+T2SoNbakGSB4ZlzE0Sq9BkVXYA
	 +8s+yh+f0ocrS/AKYalIHqu3ICX1+K6wfnP6T4awfIFNsc6MYG0GHaDi99xeCqQusL
	 whSlNkz8B3MxhI5EI4LLZ0rQPFmO6iHowKjNscusn0c5D/Ez7uj50sh+bJnCyKuxsU
	 WLhjT0CafLjGdLKV3BF79L0MktP9dWfahZIoPxo+fmjLd7UaMF4e6b3Ghl4BgPWfuO
	 t9RFvlA4GvGqw==
Message-ID: <sashiko-outbox-257321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] serial: 8250_dw: enable framed transmit on standard
 ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-4-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
 <20261208-submit-serial-framed-tx-v1-v1-4-07c7754dbdee@gmail.com>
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
Date: Tue, 08 Dec 2026 19:26:31 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] serial: 8250: zombie __dma_tx_complete() after async flush
  races framed TX
- [Medium] serial: 8250_dw: firmware-only fifo-size ports excluded from
  framed transmit
- [Medium] serial: 8250: NULL dereference on up->em485 in framed RS-485
  hooks
- [Medium] serial: 8250: leaked THRI in serial8250_prepare_frame()
  breaks em485 TX
- [Medium] serial: 8250_dw: dw8250_probe() rejects NULL pdata for framed
  TX
- [Medium] serial: 8250: autoconfig() leaves framed_tx_max stale on
  TIOCSERCONFIG
- [Medium] serial: 8250: stale THRI in serial8250_prepare_frame() breaks
  em485 RTS
- [Low] serial: 8250_dw: dead tx_loadsz, capability, and bug checks in
  dw8250_probe()
- [Low] serial: 8250: stale framed_tx_max kept by
  serial8250_unregister_port()
- [Low] serial: 8250: stale framed_tx_max kept across
  serial8250_unregister_port()
--

commit 3de8b4e9bbc792dc0f527dd03a69d2b4ff7edd71
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_dw: enable framed transmit on standard ports

This commit sets p->framed_tx_max in dw8250_probe() for standard,
unquirked DesignWare APB UARTs, bounded by the FIFO depth, tx_loadsz,
and 256 bytes.

> diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/=
8250_dw.c
> index a5e893e459593..a986543928373 100644
> --- a/drivers/tty/serial/8250/8250_dw.c
> +++ b/drivers/tty/serial/8250/8250_dw.c

[ ... ]

> @@ -767,6 +770,14 @@ static int dw8250_probe(struct platform_device *pdev)
> =20
>  	if (!data->skip_autocfg)
>  		dw8250_setup_port(p);
> +	tx_loadsz =3D up->tx_loadsz ?: p->fifosize;
> +	if (data->pdata && !data->pdata->quirks &&

[Severity: Medium]
Should this check (!data->pdata || !data->pdata->quirks) instead of
requiring data->pdata to be non-NULL?

Intel LPSS PCI and ACPI UARTs are instantiated by intel_lpss_uart_cell
as platform devices named "dw-apb-uart" with no matching OF or ACPI
table entry in 8250_dw.c, so device_get_match_data() returns NULL.
Requiring data->pdata leaves framed_tx_max at 0 and disables framed
transmit on all Intel LPSS MFD ports even though they are standard
unquirked DesignWare UARTs with CPR FIFO discovery.

> +	    up->capabilities & UART_CAP_FIFO &&

[Severity: Medium]
Can ports with a firmware-only fifo-size property ever pass this
UART_CAP_FIFO check?

__uart_read_properties() populates p->fifosize from "fifo-size" without
setting up->capabilities or UPF_FIXED_TYPE, and dw8250_setup_port() only
sets UART_CAP_FIFO when DW_UART_CPR_FIFO_MODE is non-zero (overwriting
p->fifosize in that branch).  As a result, unquirked ports without CPR
leave framed_tx_max at 0 and return -EOPNOTSUPP, contradicting the
commit message; note also that without UPF_FIXED_TYPE, autoconfig()
would later overwrite port->fifosize and up->tx_loadsz.

> +	    !(up->capabilities & (UART_CAP_HFIFO | UART_CAP_MINI |
> +				  UART_CAP_RPM)) &&
> +	    !(up->bugs & UART_BUG_TXRACE) && p->fifosize && tx_loadsz)

[Severity: Low]
Are the tx_loadsz, UART_CAP_HFIFO/MINI/RPM, and UART_BUG_TXRACE checks
dead code here?

uart is zero-initialized on the stack in dw8250_probe(), and nothing in
8250_dw.c or 8250_dwlib.c sets up->tx_loadsz, up->bugs, or those
capability flags before this point.  tx_loadsz always equals
p->fifosize, and serial8250_write_frame() already checks those flags at
runtime, so this reduces to min(p->fifosize, DW_UART_FRAMED_TX_MAX).

> +		p->framed_tx_max =3D min3(p->fifosize, tx_loadsz,
> +					DW_UART_FRAMED_TX_MAX);

[Severity: Medium]
Can enabling framed_tx_max on removable dw8250 ports hit a NULL pointer
dereference on up->em485 during device removal?

Both serial8250_prepare_frame() and serial8250_finish_frame() check
!up->em485 outside port->lock, then acquire port->lock and dereference
em485->active_timer without re-checking.  Because
serial8250_unregister_port() destroys uart->em485 before
uart_remove_one_port() synchronizes on state->port.mutex, an unbind can
race with TIOCSERWRITEMSG:

CPU0                                CPU1
uart_framed_run() [port.mutex]      dw8250_remove()
  serial8250_prepare_frame()          serial8250_unregister_port()
    if (!up->em485) // non-NULL         lock(&uart->port.lock)
                                        serial8250_em485_destroy()
                                          uart->em485 =3D NULL
                                        unlock(&uart->port.lock)
    lock(&port->lock)
    em485 =3D up->em485
    em485->active_timer  <-- NULL deref
                                        uart_remove_one_port()

Re-checking !em485 after acquiring port->lock in both hooks avoids the
dereference.

[Severity: Medium]
Can a leaked UART_IER_THRI in serial8250_prepare_frame() tear down
em485 RS-485 TX before serial8250_write_frame() runs?

Because 8250_dw enables framed_tx_max on ports using em485 (including
IRQ-less polling ports), concurrent RX echo between
uart_framed_wait_empty() and uart_framed_begin() can leave bytes in the
TX FIFO while xmit_fifo is empty.  On em485 ports, __stop_tx() returns
early when UART_LSR_THRE is clear without calling
serial8250_clear_THRI(), and serial8250_prepare_frame() drops port->lock
without clearing THRI either:

CPU0 (TIOCSERWRITEMSG)              CPU1 (timer / IRQ)
uart_framed_begin()
  framed_tx_active =3D true
  __stop_tx() // !THRE -> THRI kept
uart_framed_wait_empty() // TEMT
serial8250_prepare_frame()
  rs485_start_tx() // RTS on
  unlock(&port->lock)
  delay_rts_before_send sleep
                                    serial8250_timeout() / THRE IRQ
                                      serial8250_handle_irq_locked()
                                        serial8250_tx_chars()
                                          __stop_tx_rs485()
                                            <-- drops RTS or arms timer
serial8250_finish_frame()
  WARN_ON_ONCE(em485->active_timer)

With delay_rts_after_send =3D=3D 0 this drops RTS before the frame is sent;
otherwise stop_tx_timer can fire mid-frame or cause
serial8250_finish_frame() to warn, return -EBUSY, and leave
framed_tx_active stuck true until close.  Calling
serial8250_clear_THRI() in serial8250_prepare_frame() prevents this.

[Severity: Medium]
Can a stale UART_IER_THRI armed by concurrent TCXONC or TX DMA
completion break em485 RTS handling before serial8250_write_frame()?

Between uart_framed_wait_empty() and uart_framed_begin(), TCXONC (via
uart_send_xchar()) or TX DMA completion can leave UART_IER_THRI armed
while UART_LSR_THRE is clear, causing __stop_tx() in uart_framed_begin()
to return early without clearing THRI.  Because
serial8250_prepare_frame() asserts RTS and unlocks port->lock without
calling serial8250_clear_THRI(), a pending THRE IRQ or
serial8250_timeout() in serial8250_handle_irq_locked() can invoke
__stop_tx() -> __stop_tx_rs485() directly on DMA-configured ports,
dropping RTS prematurely or letting stop_tx_timer flush the TX FIFO via
serial8250_clear_and_reinit_fifos() mid-frame.

[Severity: Medium]
Does TIOCSERCONFIG leave p->framed_tx_max stale after autoconfig()
shrinks up->tx_loadsz or clears UART_CAP_FIFO?

On dw8250 ports with a FIFO deeper than 16 bytes, uart_do_autoconfig()
releases the MMIO resource and calls serial8250_config_port() with
UART_CONFIG_TYPE even when UPF_FIXED_TYPE is set.  autoconfig() then
overwrites port->fifosize, up->capabilities, and up->tx_loadsz (down to
16 for PORT_16550A) without clamping or clearing port->framed_tx_max.
TIOCGSERMSGCAPS continues reporting the old limit, and larger frames
pass preflight and assert RS-485 RTS before failing with -EMSGSIZE in
serial8250_write_frame().

[Severity: Low]
Should serial8250_unregister_port() reset uart->port.framed_tx_max to 0
when recycling a removed dw8250 slot?

When dw8250_remove() returns the slot to serial8250_isa_devs as
PORT_UNKNOWN, neither serial8250_unregister_port() nor
serial8250_init_port() clears framed_tx_max.  Because uart_ioctl()
checks tty_io_error() without port->mutex and uart_get_framed_caps()
does not re-check it under state->port.mutex, a concurrent open() that
transiently clears TTY_IO_ERROR in tty_port_open() allows
TIOCGSERMSGCAPS to report the stale max_frame_bytes.

[Severity: Low]
Does serial8250_init_port() leave uart_framed_supported() true on a
recycled PORT_UNKNOWN slot after dw8250_remove()?

serial8250_unregister_port() re-adds the slot with serial8250_pops and
capabilities =3D=3D 0 while keeping the previous port->framed_tx_max.
A TIOCGSERMSGCAPS ioctl racing with dw8250_remove() vhangup can pass
uart_ioctl()'s unlocked tty_io_error() check, enter
uart_get_framed_caps() without re-checking tty_io_error() or
PORT_UNKNOWN, and expose the removed port's stale framed_tx_max.
Clearing port->framed_tx_max in serial8250_init_port() and re-checking
tty_io_error() under state->port.mutex closes this gap.

> =20
>  	/* If we have a valid fifosize, try hooking up DMA */
>  	if (p->fifosize) {

[Severity: High]
Can an in-flight __dma_tx_complete() after serial8250_tx_dma_flush()
corrupt an active framed transfer on DMA-enabled dw8250 ports?

Flushing output via TCFLSH calls serial8250_tx_dma_flush(), which uses
dmaengine_terminate_async() and immediately clears dma->tx_running =3D 0
without waiting for pending completion callbacks.  Because
serial8250_tx_empty() and serial8250_write_frame() only check
dma->tx_running, TIOCSERWRITEMSG can start a framed transfer while an
older __dma_tx_complete() is still waiting for port->lock:

CPU0 (flush + TIOCSERWRITEMSG)      CPU1 (DMA completion)
write() -> serial8250_tx_dma()
                                    vchan_complete()
                                      __dma_tx_complete()
                                        dma_sync_single_for_cpu()
TCFLSH -> uart_flush_buffer()
  serial8250_tx_dma_flush()
    dmaengine_terminate_async()
    dma->tx_running =3D 0
TIOCSERWRITEMSG
  uart_framed_begin()
    framed_tx_active =3D true
  serial8250_prepare_frame()
  serial8250_write_frame()
                                        lock(&p->port.lock)
                                        dma->tx_running =3D 0
                                        uart_xmit_advance()
                                        serial8250_tx_dma() // returns 0
                                        serial8250_set_THRI() <-- arms THRI
                                        unlock(&p->port.lock)

Because uart_tx_stopped() is true when framed_tx_active is set,
serial8250_tx_dma() returns 0 and __dma_tx_complete() unconditionally
re-enables THRI.  On em485 ports, the resulting THRE interrupt calls
__stop_tx_rs485(), dropping RTS or arming stop_tx_timer so
serial8250_finish_frame() hits WARN_ON_ONCE(em485->active_timer),
returns -EBUSY, and leaves framed_tx_active wedged until close.

After commit "serial: 8250: transmit complete frames with DMA", the
stale callback also clears dma->tx_running mid-transfer and calls
uart_xmit_advance() on an empty xmit_fifo, underflowing the ring buffer
and transmitting stale data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-submit-ser=
ial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com?part=3D4
