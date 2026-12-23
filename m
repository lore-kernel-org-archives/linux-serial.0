Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998101;
	b=AbVubdKuo/TudNWexkOWb/JyvN6N9C5BSD6Jbj/84i3ukl5158m3mOek3Vg3FgQ/Fy2c
	 3EnEtlkSDls8XcXfY5sfjfd9aBr+rVPCN/2nnHqne13gDFI8CJQER9NHDRqbtCIIeohBo
	 vceEoMbzlVNyda0D5T8cTH4tkO6XR6+Ci8ohy1BNWlpDQo1oFaN6xjwnAbvqLp9iiYSXn
	 6g5AE8caj8BgtbMaR4HPNca3NI1PYEDgYq93xJ78ZglSfUBKR+zOn3M1OK6NxKn/BJjmT
	 eWrlBGi43Kkm2SR7ztsgYtgtK0t8kVeA7XiswTnppIOUtUFpec/UqxmbwfniPBanttg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eiFh7uBPSWfnqrr86zUFR/z7TQNPUR8pe5zRxFIqtJ8=;
	b=WGaSKsWvs1q+vHGGs81lsy0LagTOP1ljV5FQ11j9eVl1o8IzML4aOnHtQBdIDcieb60D
	 0PRt8+2ddnj/Yz/0f+uRc9KURdi61Mig1cu/lLKYLZ9L0/ui/7roBEGDfqXZ6HL+3lUU6
	 37/jKzAC6Jebx+HOeusPW4Cyqthreu4aKDNJYFV5c4w2nFx8VcMl5Rm8Gt6jgsVyfI9yC
	 HFRZKWTVGCO7775wDKau1jWEtuN+XFyubM+yHD8pUmwL5zC8Lwjpxbk+ZYdSeau8D1/GW
	 sitrQs9NqeYEP355+ka0pNmq7IPdtsfoNJCFET8e25SNaNy7lLj63e52VCIGZKuHF8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Me7wbxtw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74553606A334
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Me7wbxtw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AE251F000DA;
	Wed, 23 Dec 2026 03:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998101;
	bh=eiFh7uBPSWfnqrr86zUFR/z7TQNPUR8pe5zRxFIqtJ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Me7wbxtwqcvn+674NKBynwZG19MZ3WcjUA/OcvsRbhAIdPsQJLfHACZr9V+/x7kud
	 nD64NF5Hj2l4WmzNNmTu1p09dKxDdQSX70UfJAUver//j+frX3ozIdSUp7U/z3SveI
	 2C6RtO8z8cYEzKoNHP7G834E24h9zxorW06Z1Wa6xAZUkPGqBSK3RcBjp/aP0d/p3T
	 LYtMgIrQ5D1QDiyjNaguaOBvCzTx8JAk4hXgdhAHlVc7YH883XbpMQlo+OU5pWC/wg
	 XzntB2kjT33xsi1Zn2KcERs+BKFpQg4VsqIOgmW17GAahtZ29LNq5dNTTkDVt04pf5
	 abyqO7hI5OkQQ==
Message-ID: <sashiko-outbox-285418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 05/26] serial: 8250: release the transmit PM
 reference on shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-5-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
 <20261222-submit-serial-8250-dma-cancel-v1-v19-5-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 03:55:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: 8250: TIOCSRS485 disable returns EBUSY after
  tx_empty()
- [Medium] serial: 8250: skipped RS-485 drain when start_tx_timer active
  on shutdown
--

commit c7264430dee5b1b57af3a32299ba09ad2149bada
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: release the transmit PM reference on shutdown

This commit quiesces 8250 TX and freezes RS-485 hrtimer state on shutdown
and suspend, drains the FIFO and shift register before returning RS-485 to
receive and resetting the FIFO, and releases any remaining transmit runtime
PM reference.  It also refuses disabling software RS-485 while TX or a
turnaround timer is active, and hangs up a port before freeing its RS-485
state on removal.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 608f4250bfbbd..92df792a2f927 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> @@ -630,6 +631,12 @@ int serial8250_em485_config(struct uart_port *port, =
struct ktermios *termios,
>  	if (rs485->flags & SER_RS485_ENABLED)
>  		return serial8250_em485_init(up);
> =20
> +	/* The stop timer owns direction and the TX PM reference until idle. */
> +	if (up->em485 && (!up->em485->tx_stopped ||
> +			  hrtimer_active(&up->em485->start_tx_timer) ||
> +			  hrtimer_active(&up->em485->stop_tx_timer)))
> +		return -EBUSY;
> +
>  	serial8250_em485_destroy(up);
>  	return 0;
>  }

[Severity: Medium]
Can this -EBUSY check break userspace that waits for tcdrain() before
disabling RS-485 via TIOCSRS485?

tcdrain() (via uart_wait_until_sent()) and TIOCSERGETLSR rely on
serial8250_tx_empty(), which only checks !serial8250_tx_dma_running() and
the LSR empty bits.  It does not check em485->tx_stopped or active RS-485
turnaround timers.

When delay_rts_after_send is non-zero or UART_CAP_NOTEMT is set,
serial8250_tx_empty() returns TIOCSER_TEMT while stop_tx_timer is still
running.  A subsequent TIOCSRS485 disable then fails with -EBUSY, leaving
userspace with no standard way to wait for turnaround completion.

[ ... ]

> +/* Call after stopping TX IRQ and DMA, before disabling the FIFOs. */
> +void serial8250_em485_finish_shutdown(struct uart_8250_port *up)
> +{
> +	struct uart_8250_em485 *em485;
> +	ktime_t stop_time =3D 0, deadline;
> +	bool drain;
> +
> +	scoped_guard(uart_port_lock_irqsave, &up->port) {
> +		em485 =3D up->em485;
> +		if (!up->tx_shutdown || !em485 || em485->tx_stopped)
> +			return;
> +
> +		/*
> +		 * Keep the original stop deadline. With neither timer active
> +		 * shutdown beat the last TX interrupt. Reconfiguration cannot
> +		 * overlap TX, so a cancelled start has sent nothing.
> +		 */
> +		if (em485->active_timer =3D=3D &em485->stop_tx_timer)
> +			stop_time =3D hrtimer_get_expires(&em485->stop_tx_timer);
> +		drain =3D !em485->active_timer;
> +		em485->active_timer =3D NULL;
> +	}

[Severity: Medium]
Can skipping the drain when active_timer =3D=3D &em485->start_tx_timer trun=
cate
in-flight bytes from a prior transfer?

uart_set_rs485_config() calls port->rs485_config() without draining ongoing
TX, and serial8250_em485_config() unconditionally runs
serial8250_em485_init() when SER_RS485_ENABLED is set.

If RS-485 with delay_rts_before_send > 0 is enabled while a prior non-RS-485
transfer is still draining, serial8250_start_tx() can arm start_tx_timer
while those bytes are still in flight (the same overlap __stop_tx()
handles).

An immediate shutdown or suspend then skips serial8250_em485_drain() and
delay_rts_after_send, deasserting RTS early and clearing the TX FIFO while
the prior bytes are still transmitting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com?part=3D5
