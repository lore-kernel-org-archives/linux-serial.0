Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267646;
	b=zOiG94RvNpIL3WUKBuumReOK3JbsXk8vnNts6gFpG/D70N5wq98K4LELMIuAm14wNaly
	 mFlBuW5moOmiVcLrCiRxFBNNNkcgMO+/reAroDkrSA1ZybAkv22m0DZgMfmTedV6JC5ed
	 p7IodsSodP9HPOkNugk4Eb0DmTLlqDgr5wPKTptAnGAZKvXZjNBhJlEhK2iu4N5vYY5ZZ
	 IGTAHsuR6Uz21LGHXGl4/58h+cmPMiZcJ7F/kwwpoKTBbuTR/dRtvzJ25vyn+I7qxwvDz
	 2Yib77GzQMfrdH8qkYVp+ZSe/sekD8wNK2ZqK0W3/pe0QWo42h0FWDF8DdY399m2xTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267646;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x0gh2C2b1uRHM0+oSG0litgmQzUFIt/eRXgfUoiJp2g=;
	b=EhW6ITXczaS2pJAiZ7GBbPUr453l3ZwCUWmZpe4qPJuFkWKECczY720dvAgQ4eEhssqY
	 VjPbgB3/CEGnS9WhZK/4beKyGcJq9z4f7+rbISItvt/hUCam9kcesN71NpHksOj8bTYgK
	 +z24WCoguyZ3DjoXTtjKucZLJs17rdroAuG41E8NaFV+576S4AkSYHhQWXlPI5ROKL94x
	 B3Cw8oBaAatsVMLY07jSSQGdUetC81n/+/IdurZmYLNVzMME8Mo0fBFMk4GQsLKqPCwr5
	 pkh0TgAtbgQj6Hyfo2kuycQmHTV6sKV/NI6bSYNqQv+uxLKIMaIeyLYE7cy+btculFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBleXH0Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5580A606A31D;
	Mon, 14 Dec 2026 17:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBleXH0Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 043EA1F01565;
	Mon, 14 Dec 2026 17:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267646;
	bh=x0gh2C2b1uRHM0+oSG0litgmQzUFIt/eRXgfUoiJp2g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PBleXH0ZRR8Eos44BmEwFtBAz/tLZ/wV+koscJ7X3divXOENJeV6Fp7R11T+0gVIf
	 fYycPqCof0YnjaWWeYTb7wsba8pV+B3BVTW6c31WrcHuVymRslhlk3RHEoMIKz/+MQ
	 iWGnuuzIiQr9nY+CLJRqSXgqUokxZqo3yX8AQ9nL0iUcbCDIgL00s7EsWdmzCoNfn9
	 gnpuBdauN7WRm4Lkjskx7EqBYSIfP/V2lqAyT3s4LHXYYw6ahqQMoLGxdej2qDEI3i
	 QBjiaaIaNu14qLDe8GQ7rxSEZ5u91aQcn5Hubg+fcQclQ7BXq8I8rhUAoOgxrFNrvj
	 ZTE1NnZPH+klw==
Message-ID: <sashiko-outbox-269098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] tty: tty_port: release ldisc before shutting down
 port on close
Reply-To: sashiko-reviews@lists.linux.dev
To: "Johan Hovold" <johan@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <20261214163841.2828495-2-johan@kernel.org>
References: <20261214163841.2828495-1-johan@kernel.org>
 <20261214163841.2828495-2-johan@kernel.org>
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
Date: Mon, 14 Dec 2026 17:00:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tty: tty_port_close_start() releases ldisc while tty->count >
  1
- [Medium] tty: nested tty_lock() with same subclass on N_GSM0710 close
--

commit 3d3440fb8b05bf2782117a98c74004347fd0a3da
Author: Johan Hovold <johan@kernel.org>

tty: tty_port: release ldisc before shutting down port on close

This commit moves tty_ldisc_release() into tty_port_close_start() so the
line discipline is torn down before the port is shut down on final close,
and replaces tty_ldisc_flush() in tty_port_close_end() with
tty_buffer_flush().

Link: https://lore.kernel.org/20261130114616.31927-1-25031212351@stu.xidian=
.edu.cn

> diff --git a/drivers/tty/tty_port.c b/drivers/tty/tty_port.c
> index 4ca4796d13097..61d5f201cacf3 100644
> --- a/drivers/tty/tty_port.c
> +++ b/drivers/tty/tty_port.c

[ ... ]

> @@ -673,8 +673,11 @@ int tty_port_close_start(struct tty_port *port,
>  		if (port->drain_delay)
>  			tty_port_drain_delay(port, tty);
>  	}
> -	/* Flush the ldisc buffering */
> -	tty_ldisc_flush(tty);
> +
> +	/* Release the ldisc */
> +	tty_ldisc_release(tty);
> +
> +	tty->closing =3D 0;
> =20
>  	/* Report to caller this is the last port reference */
>  	return 1;

[Severity: Medium]
Can tty_ldisc_release() here tear down the line discipline while another
task still holds a reference to the tty?

tty_ldisc_release() assumes a final tty close: it clears tty->ldisc and
leaves TTY_LDISC_HALTED set in tty->flags.  However, tty_port_close_start()
runs when port->count reaches 0, which can happen while tty->count > 1 if
another opener is sleeping in tty_port_block_til_ready():

CPU0 (close)                      CPU1 (blocking open)
                                  tty_reopen() (tty->count =3D 2)
                                  tty_port_block_til_ready()
                                    port->count-- (port->count =3D 1)
                                    port->blocked_open++
                                    tty_unlock(tty)
                                    sleep on port->open_wait
tty_release()
  tty_lock(tty)
  tty_port_close_start()
    --port->count =3D=3D 0
    tty_ldisc_release(tty)        <-- tty->ldisc =3D NULL, TTY_LDISC_HALTED
  tty_port_shutdown_locked()      (skipped: port->console is set)
  tty_port_close_end()
    wake_up(&port->open_wait)
  tty_unlock(tty)
                                  (carrier rises)
                                  tty_port_block_til_ready()
                                    port->count++
                                    return 0  <-- open succeeds, no ldisc

On a console port with CLOCAL cleared and carrier low,
tty_port_shutdown_locked() leaves TTY_PORT_INITIALIZED set and
tty_port_close() skips TTY_IO_ERROR.  When carrier rises, open(2)
succeeds without re-running tty_reopen().

The caller then holds a broken fd whose read(2), write(2), poll(2), and
TIOCSETD calls fail as hung up and whose RX input is dropped.

gsmtty_close() in drivers/tty/n_gsm.c hits the same mismatch because
gsm_dlci_begin_close() closes asynchronously without clearing
TTY_PORT_INITIALIZED before tty_port_close_end() wakes blocked openers.

[Severity: Medium]
Does calling tty_ldisc_release() under tty_lock() trigger a lockdep
recursive-locking warning when closing a port with N_GSM0710 attached?

Previously tty_release() dropped tty_lock(tty) before tty_release_struct()
called tty_ldisc_release().  Now tty_port_close_start() runs it while
tty->legacy_mutex is held, which nests tty_lock() on the virtual DLCI tty:

  tty_release(phy_tty)             [tty_lock(phy_tty)]
    tty_port_close_start()
      tty_ldisc_release(phy_tty)
        gsmld_close()
          gsm_cleanup_mux()
            gsm_dlci_release()
              tty_vhangup(dlci_tty)
                __tty_hangup()
                  tty_lock(dlci_tty)  <-- same lockdep subclass

Because tty_set_lock_subclass() is only called for PTY slaves, both
phy_tty and dlci_tty use TTY_LOCK_NORMAL, causing a lockdep splat on
normal close of any tty_port serial device with an open /dev/gsmttyN DLCI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214163841.2828=
495-1-johan@kernel.org?part=3D1
