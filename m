Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129423;
	b=QF1FyhfHwctdDP5fWiXd+8QPbdI8fSRzvznUe17K6Wz//b/N8tkNiNrC9eRcbriTDs4W
	 v4K5cO9vC8MkGDWduEcLuRH2JpOFfsYdiqswUzLhVmKV+pFOPcR+kuoCaNVIuf4DezYVZ
	 dXJ/C9OXebAiPqPikRVgS4ATFK6OUYHuk/UJXmNUClqptXhAHKGKISAZfz+udTdnUOgW1
	 uLWwL44oWneTUSPNNaskVUwLIMhg9/jPLZVQlISVBEppSYuGzvBtmq3eKnqit5O3C4t/d
	 lrlDhGC9PwuUH2wHcm06CrtiIjAG+CKRvBJSHLaWMtCTCyGX9fvzdMwRZ6+g3Ky0g9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6fbYiGCYHtRm+Gc5Qoqy/vZg7FiPwN+79Vkz2OPttYw=;
	b=ifTnFLl4cxCe1L50UsDlIeSPctAOW135QOmcFIIK8qHsd9FdDtwx3ksSXz4Pgs0/NNd5
	 y6YSgTzxJXk1d1ee3SKqxDplrPcBlrGp2crpVfByCIsE7IwoppRfS0r2FFsyVSg7F+kcF
	 BS6OZiycyeeArdcNt+24pDgwOrlgmezVPM6+FytT1qUOrDD4Ni5TRS9+XdrgtETn/Hs0Q
	 E3nR4nEsAE4OZwWHddVHc5ATxiwZslqe2Hpxy71++wRsuTF/FS1RDO9qBMyZCCye2vThU
	 FPUDgdJWKQ/zDhz8l43tItVvbLGfcx4wDZuzxiMppfAY8uavBbayjEmZUEzP4u7lKpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E//06VJ2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4DD606A31D;
	Sun, 13 Dec 2026 02:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E//06VJ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DE521F00936;
	Sun, 13 Dec 2026 02:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129422;
	bh=6fbYiGCYHtRm+Gc5Qoqy/vZg7FiPwN+79Vkz2OPttYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E//06VJ2saICfjiUUn4mnKX+/WZ+Ghr4DqHJJQdU/7gjZFJShICnZLPL84bYyHs8d
	 8qhkfLrQkEPUQXvRnKWptGNq4nJlcL+Poyx35Nx6Ogqji8uamjRwtAmPmmxkeArgGA
	 Fkf92kbb3VlnZBsQdhmyVMDwf08g2H7hVOWf7CDiJwnDDQVPzRhcHHxGkE8ZMx5I9y
	 oTJiodTr5pXxVocVfqIQDHWi7RbujdJ2ZmyUMUjzqflM29A73OeQoUwUqPeq5O+oIH
	 l4vhCppZMCh3IJBeImdtBuOJaRWJ47ocvnzkgDkBeOuvHpEqpIg91QviT6xszTauqs
	 evTGH87YCJJJA==
Message-ID: <sashiko-outbox-266232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: 8250: Pin runtime PM across RS485 stop delay
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-serial@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261213022423.117892-1-shanshanzhang711@gmail.com>
References: <20261213022423.117892-1-shanshanzhang711@gmail.com>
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
Date: Sun, 13 Dec 2026 02:37:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250: runtime PM ref leak when start_tx_rs485()
  cancels stop_tx_timer
--

commit 580295a66495dbf68c300036767abcedf0365f33
Author: ShanShanZhang <shanshanzhang711@gmail.com>

serial: 8250: Pin runtime PM across RS485 stop delay

This commit takes a noresume runtime PM reference when arming the RS485
stop-delay hrtimer and tracks it with a new rpm_held flag.  The stop-timer
callback and serial8250_em485_destroy() release it asynchronously so the
hrtimer callback no longer calls pm_runtime_get_sync() in hard IRQ context.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 462441237a90b..a927524391e2c 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> @@ -1362,6 +1387,18 @@ static void __stop_tx_rs485(struct uart_8250_port =
*p, u64 stop_delay)
>  	 * AND flush RX FIFO if required.
>  	 */
>  	if (stop_delay > 0) {
> +		/*
> +		 * The hardware is active here: serial8250_start_tx() has the
> +		 * TX runtime PM reference, or serial8250_stop_tx() has a
> +		 * synchronous reference.  serial8250_rpm_put_tx() may drop the
> +		 * TX reference before the stop delay expires, so keep another
> +		 * reference until the timer has deasserted RTS.
> +		 */
> +		if ((p->capabilities & UART_CAP_RPM) && !em485->rpm_held) {
> +			pm_runtime_get_noresume(p->port.dev);
> +			em485->rpm_held =3D true;
> +		}
> +
>  		em485->active_timer =3D &em485->stop_tx_timer;
>  		hrtimer_start(&em485->stop_tx_timer, ns_to_ktime(stop_delay), HRTIMER_=
MODE_REL);
>  	} else {

[Severity: Medium]
Can this leak the runtime PM reference when start_tx_rs485() cancels
stop_tx_timer?

When new TX begins before stop_tx_timer expires, start_tx_rs485() calls
hrtimer_try_to_cancel(&em485->stop_tx_timer) and clears em485->active_timer
without clearing em485->rpm_held or calling pm_runtime_put_autosuspend().
If hrtimer_try_to_cancel() returns 1, serial8250_em485_handle_stop_tx()
never runs and rpm_held remains set with no timer armed.

If userspace then sets delay_rts_after_send to 0 via TIOCSRS485,
serial8250_em485_init() reuses p->em485 and the next stop enters the else
branch here without releasing em485->rpm_held, keeping the UART pinned out
of runtime autosuspend until RS485 is disabled or the port is unregistered.

Clearing rpm_held and dropping the reference when hrtimer_try_to_cancel()
returns 1 in start_tx_rs485() (not -1, since the callback is already
running) and in the stop_delay =3D=3D 0 branch of __stop_tx_rs485() would a=
void
the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213022423.1178=
92-1-shanshanzhang711@gmail.com?part=3D1
