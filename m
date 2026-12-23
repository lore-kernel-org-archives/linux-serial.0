Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999422;
	b=4gCful/6Z/NHkBChX1lozHBsLJSCQoyexOZPHRT36Xj9Qh+5AAwTKmWMV/0F6wo1Ip/7
	 RdXiKjZNjgBZZJsXyjKnEZRr7AuSP9KVaI8JcASeUtW7ywOVB/nJuOKiR3ktYbl73Pz/u
	 0umrv3U2hA7Rw9hIB3AndknwYu+93Cr7QO3hr5qxxDpooOBgcML9qeBdkSS5wQ94VpGeB
	 Oz1tNeMg5y8lC2YQmzfDny8WaSiVFCZidjZLvzQtJdAdvKGhNWwkfiA5iUxG1kJNjmBWx
	 6UWfpcZpgt3tXty4LVmkeiaNvd3z7G9W+dUJECTj+GmG7yTJWQLcz1XLNKXW8AUIv8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1Ny3MpuEKqL6RTjm/px/FdkbkKBcLBrzAmtrcs615QM=;
	b=QBTWPETfy2xl5Y97dNk0pnXNCYSz2QlHi6up5xkeMeaGe1/+RM5XUDbeVCsd0ABQisjg
	 holtvL7YFS0s1IU7oQ+5b8nyNm/UKGRNZN6BAAXeHGz9H+IlhtTGiIFpNPKdo5JcPeRKx
	 e0e6QYuPx/mbFJp7Zm3o07fXpUTsds9ERVsxXs8T/Q5YE9P1wxeEokVHXnyQDRLDeiEi+
	 5aeXEmIBMipqTz3y+q0s+Q9zbU/WTS4nTagBUvlQVLmt40qhv2IZWrWkYygdFuhVMjikC
	 enWr70p6SDCDLTeQfogEzvzkyKZBeZDSlvjEPYh0IHRm9/KoZ0hi2+BBt2C37D4mDaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Srkoo9Qi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9B7606A334
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 04:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Srkoo9Qi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 521B31F000D9;
	Wed, 23 Dec 2026 04:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999422;
	bh=1Ny3MpuEKqL6RTjm/px/FdkbkKBcLBrzAmtrcs615QM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Srkoo9Qi3BRTSkoO2+gG2F0HtCRN/13nKteMl1qEcnnrcW29yHmRwdSYxv53H2raj
	 EM22cetfuejFVXDhanMr19edsqZ6MkldgXH37y1M1WhNI8oJO5J2shDeu7v3QWuF/9
	 ptZlNdbEbKWWOyxXgyCTLVBCgxRQbHIOWeEsAXq0QHI/wqil7egglkk7ZVgiZjvyvY
	 K7lMqC1awGt8eA/ZwcODoxomIIyV0D0saq9IgCk336tqToZ4kfjfqzPWHrhZVJexLi
	 D2E7aX6ydpdL3NyR8vZ0Qo3DYImcHQlu2x55+G8oxl1p4xe6W9o3VYCjQTkwteEZrW
	 lhULfx0O/a92Q==
Message-ID: <sashiko-outbox-285465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 17/26] serial: core: support retrying a line change
 after TX stops
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-17-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-17-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:17:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] serial: core: uart_try_reapply_termios() drops updates on
  closed console ports
- [Medium] serial: core: TOCTOU in uart_try_reapply_termios() applies
  detached tty termios
- [Low] serial: uart_try_reapply_termios() hides permanent PM errors as
  retryable
--

commit 15160b8eb1cbc451625b17c877eb20708830fe2a
Author: James Hilliard <james.hilliard1@gmail.com>

serial: core: support retrying a line change after TX stops

This commit adds uart_try_reapply_termios() so drivers that defer line
changes while TX is active can reapply the current termios under trylocked
termios and port locks, applies B0 modem-control transitions after replay
and custom divisor updates, and marks the ->set_termios() window until
software CTS state is published.

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index 324e1148d64b8..863968f070930 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> +bool uart_try_reapply_termios(struct uart_port *port)
> +{
> +	struct uart_state *state =3D port->state;
> +	struct tty_port *tport =3D &state->port;
> +
> +	scoped_guard(tty_port_tty, tport) {
> +		struct tty_struct *tty =3D scoped_tty();
> +		unsigned int cflag;
> +
> +		ACQUIRE(rwsem_write_try, settings)(&tty->termios_rwsem);
> +		if (ACQUIRE_ERR(rwsem_write_try, &settings))
> +			return false;
> +
> +		ACQUIRE(mutex_try, lock)(&tport->mutex);
> +		if (ACQUIRE_ERR(mutex_try, &lock))
> +			return false;
> +
> +		if (!tty_port_initialized(tport) || (port->flags & UPF_DEAD))
> +			return true;

[Severity: Medium]
Can uart_try_reapply_termios() program a closed tty's stale termios onto
a newly opened console session?

scoped_guard(tty_port_tty, tport) grabs a reference to tty1 without
holding tport->mutex.  On a console port, closing tty1 skips shutdown
(leaving TTY_PORT_INITIALIZED set) and detaches tport->tty without taking
tport->mutex, so another open can attach tty2 and configure new settings
before this worker acquires its locks:

CPU0                              CPU1
uart_try_reapply_termios()
  tty_port_tty_get(tport) -> tty1
                                  tty_port_close(tport, tty1)
                                    tty_port_tty_set(tport, NULL)
                                  tty_port_open(tport, tty2)
                                    tty_port_tty_set(tport, tty2)
                                  uart_set_termios(tty2)
  down_write_trylock(tty1)
  mutex_trylock(&tport->mutex)
  uart_change_line_settings(tty1) <-- clobbers tty2 hardware settings

Because the check after acquiring tport->mutex only tests
tty_port_initialized(tport) and UPF_DEAD, tty1 overwrites tty2's live
hardware line settings and DTR/RTS state.  Checking that tport->tty still
equals tty under tport->lock after acquiring tport->mutex would prevent
reapplying a detached tty.

> +
> +		cflag =3D tty->termios.c_cflag;
> +		if (!uart_change_line_settings(tty, state, NULL))
> +			return false;

[Severity: Low]
Does collapsing runtime PM failures from uart_change_line_settings() into
false cause callers to retry permanent PM errors indefinitely?

In commit "serial: 8250: drain canceled TX DMA before reusing its buffer",
serial8250_tx_dma_flush_work() reschedules tx_flush_work every 10 ms
whenever uart_try_reapply_termios() returns false, bypassing the
transient-only PM error filter (-EAGAIN, -EBUSY, -EACCES) used right below
it.  On a permanent PM failure (such as -EIO or -EINVAL from
dev->power.runtime_error), the worker spins at 100 Hz until the port is
closed or shut down.  Returning an errno instead of bool would let callers
distinguish retryable contention and transient PM errors from permanent
failures.

> +		/* Baud validation can restore B0. */
> +		uart_update_b0(tty, port, cflag);
> +	}
> +	return true;
> +}

[Severity: Medium]
Does falling through to return true when tty_port_tty_get() returns NULL
silently drop deferred updates on a closed console port?

If a console tty closes after a TIOCSSERIAL divisor change or clock rate
update was deferred during active TX DMA, tty_port_close() detaches
tport->tty while leaving TTY_PORT_INITIALIZED set, and tty_save_termios()
persists the unprogrammed settings.  When serial8250_tx_dma_flush_work()
then calls uart_try_reapply_termios(), scoped_guard(tty_port_tty, tport)
skips its body and returns true, so the caller clears
dma->termios_pending without programming the hardware.

Because TTY_PORT_INITIALIZED stays set on console ports, later opens skip
ops->activate() and re-issuing tcsetattr() with the same settings hits the
no-change early return in uart_set_termios(), leaving the UART hardware
permanently out of sync with saved termios.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D17
