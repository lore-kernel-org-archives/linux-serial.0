Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998160;
	b=Dft8Sn+Hve8mDFfjK4kpQ38+kolZp2503GycWnJ258eUmTMmlVNG11RAcF2aMCAOyopX
	 Lezca/45UDPvcNao5QSNVZ9kWQO5jHrxpjSvMAz7SgvlxvK/BE0pNuHbaMev99wZSSDje
	 YIRfa1liTJlMCACW2SBXnfKQHY/ZkO8eS6Q3h/KtZni4Mn9916nKHbkUrasOruRN3AQzo
	 kQ6hTc1z6YhPXdIU50XkN9S2cRMW0N0GZ2ClBQKYRpQ/vYAfH+aocO/zw9qz87JvziIV4
	 7tQcBf6/no48+WtHCl2KqZasvPWeNCw8g0PKcJ7dyggvZFJaK3FdBWQl/Eys4CQjd4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998160;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8XqjqPW0uyOHvtJ99u1wQdtmG34hufgXot/D7KRgF9g=;
	b=B4ikykZ4PqbQEx5AYEY/5vhlX6zfPcK2xyB+VQt7Ga5Q7AOcnN0v6mr+kWF47e19NIqX
	 jc9muKLVPvDdlc1bepUw615tARLF1C37sIIxRD9Yq+hoj/PxsSz/2ppKoTFHB3Rve2I1y
	 LFEiRYgWxQJHsklFo36CEyz2IwYaMHtBpavBFUd90HG00Ne9wDY7CbCb05haWR47mjyrQ
	 maL2+WSAtuSDOXOEpnWftwK0iJCJSvWE+Wi5gLubLkPK9OQBEOmKQNzYOKfwFLSEQFdoU
	 /Z+0m1PNFRO9Rj4eZG29T6IzsaYzJHS6rPEhV3KiZI+N/clagvofCjEYV5+zc1cxkRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlAwbhFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D06606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlAwbhFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86F821F000D9;
	Wed, 23 Dec 2026 03:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998159;
	bh=8XqjqPW0uyOHvtJ99u1wQdtmG34hufgXot/D7KRgF9g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DlAwbhFjAq0FBb4FfNMdYa+5zwxGSOUch7zSpmCXJ+MsoCDMnLWPAMWxmEwLouYG1
	 IA3qyKh5FlSpy213Xv99fC79/1Bn7YDWnXlvnisOt7S7eOEh+c1z2CUO/AE+MIjuAt
	 jwh80Hg1l996sYRRwxUCHS0MpfJVimgVWYcMIV14HO/UkHOz+wTL6f8AW0ef+v2dJG
	 6ewfQb37MPK4KJUPdiJQOe4tum3qwHayDIlZ4YVLXjBzZLPY8UCpktLdmjbGK7mVI8
	 o1nLIbb/6+QuD6ekrs3q45C2K7bZY9AEfXinGGRDf1G/Z5cg8X4/PDgG/VjbYE1BLb
	 F0OiYjKferngw==
Message-ID: <sashiko-outbox-285423@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 11/26] serial: core: propagate carrier read errors
 and drop TIOCMIWAIT PM ref
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-11-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-11-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 03:55:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: core: unlocked plain read of port->flags in
  uart_mctrl_get_dev()
--

commit 74ddbda40d6ae0ee67e78a67cf5e6d9962d7c931
Author: James Hilliard <james.hilliard1@gmail.com>

serial: core: propagate carrier read errors and drop TIOCMIWAIT PM ref

This commit adds the UPF_RPM_MCTRL flag so serial core resumes runtime PM
before taking port->lock for modem status, line settings, and RS-485
configuration, while dropping the PM reference before TIOCMIWAIT sleeps.
It also adds tty_port_operations.carrier_status to propagate carrier read
errors to blocking opens and switches tty_port_block_til_ready() to
wait_woken().

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index b0a6c31321036..8f5ee692f9954 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c
> @@ -206,8 +206,28 @@ static void uart_port_dtr_rts(struct uart_port *upor=
t, bool active)
>  		uart_clear_mctrl(uport, TIOCM_DTR | TIOCM_RTS);
>  }
> =20
> +/* Some runtime resume callbacks take port.lock themselves. */
> +static struct device *uart_mctrl_get_dev(struct uart_port *port)
> +{
> +	int ret;
> +
> +	if (!(port->flags & UPF_RPM_MCTRL))
> +		return NULL;
> +	ret =3D pm_runtime_resume_and_get(port->dev);
> +	return ret < 0 ? ERR_PTR(ret) : port->dev;
> +}

[Severity: Low]
Can this plain load of port->flags race with concurrent TIOCSSERIAL updates?

On a blocking open, tty_port_block_til_ready() calls uart_carrier_status()
-> uart_read_mctrl() -> uart_mctrl_get_dev() while holding only
tty_lock(tty) and a port reference.  Meanwhile, another fd on the same tty
can run ioctl(TIOCSSERIAL) -> uart_set_info(), which updates uport->flags
under tty->termios_rwsem and port->mutex without tty_lock(tty):

CPU0                              CPU1
tty_port_block_til_ready()        ioctl(TIOCSSERIAL)
  /* holds tty_lock(tty) */         ...
  uart_carrier_status()               uart_set_info()
    uart_read_mctrl()                   /* holds termios_rwsem, port->mutex=
 */
      uart_mctrl_get_dev()
        port->flags                     uport->flags =3D ...  <-- data race

Because upf_t is 64-bit and neither side uses READ_ONCE()/WRITE_ONCE(), this
is a KCSAN data race even though UPF_RPM_MCTRL is immutable after probe and
uart_set_info() only modifies bits in UPF_CHANGE_MASK.  Using
READ_ONCE(port->flags) here (paired with WRITE_ONCE() on the uart_set_info()
stores) would avoid the unmarked race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D11
