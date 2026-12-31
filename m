Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750111;
	b=IK3fExge1lVjf30d0v2XN6HjQN2DU34/4qk5YVZFMTKPWa5e4TDJIfggJNzbp4hS8CUI
	 y4fKoPH7VbS6mHkGPpr7S+FOCxwIUaGFcKOmZe7cIxjhVRI4A80R1WfBqOI7HFfiUZtL7
	 GAfX5K6j9V8daJ1QRwKmquv+Ldc0wKSqm9jmZCbprahiSsPJh6qQnm0mR82aFuhv3FSZ8
	 uy/BOwP8yokdJ5PzZoiAnH9yAtBmXch7hQvD/vQN7nCpMAM1By8qx6dpaDmyrcApPv39j
	 LPaFqEa5C6/u1JA+hJMgk7C+h2myBo+EHLhqriXJYwbhCLUzKnJCHZpbpChNWcMVReQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750111;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kKf3jblynZnGGW9dmj9DOr9yRizaTVDcDgRlCR+EX1I=;
	b=RB7v2o0QaizC534h7PZbUkH2R6dMTUKWmQ0uNGAFw50d+oaVg6H3W5bX1gQp8T0PlfMD
	 pZ5Ux74Hz2iTApWxBJJRPfMWXWeHSK1vZ3yaXaDHpdDSEDLKp7VvSH3jXJAXHrrUzl2MU
	 vWCuPBM78S1qm4YZ6nujZYxD3hGCUxNWAsZf/GAzYPBVlIFVvOBdlGExJEXUlqiQbRFAU
	 0OPiP4ODMSlPi+9K4+fU411j5mmUfa0EemEJHMqAfiNxJlrNBT3NjXrhNf2gb1glZJs7i
	 Z8uShy352AgUpZdWzfOCQ0x7ZEnpycjk9h+QPVQ8lN44lzDLpJrIHYrIhCOO6nF0E8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHqcOa04;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11550606A31F
	for <linux-serial@vger.kernel.org>; Thu, 31 Dec 2026 20:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHqcOa04
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9214B1F000C4;
	Thu, 31 Dec 2026 20:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798750110;
	bh=kKf3jblynZnGGW9dmj9DOr9yRizaTVDcDgRlCR+EX1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CHqcOa04umt7UQSBLcjiaKwpoZodo9pDfOtnN/UwrBJeuXbu/7PzIiutDwsO8Qnig
	 H7PZO27Lfj7sL+vNPD8BpN7BNovrU1Wq48TjA9aCXzh6Ea30eAQXcJePrNIMP1GSmK
	 kAGxj0ZMnDxHJmhgf/KyvcWFEZVlPmVQBIgotEc5PdiCdGWcEBiuodp6auZ1Xe+qWM
	 Gk/vBaeQ22UXAw12xYMNP6EayneTMGApFi3mGaPR+7van54YtZ4VWYoD9fSlOJYdPT
	 H9M3AL2YitmX8FYC0eR/IBvXbV1yFlsd5YJh4ITmgrV8H5Glp5heWINGHladNaEtXh
	 PKYjNNo2Z+WjQ==
Message-ID: <sashiko-outbox-294262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: n_gsm: shut down timers before releasing DLCIs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261231202956.3226757-1-0xbeac@gmail.com>
References: <20261231202956.3226757-1-0xbeac@gmail.com>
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
Date: Thu, 31 Dec 2026 20:48:30 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] tty: n_gsm: timer_setup() on live mux timers in
  gsm_activate_mux()
- [High] tty: n_gsm: UAF and NULL deref from flushing tx_work after DLCI
  release
- [High] tty: n_gsm: deadlock from shutting down t2_timer before DLCI
  release
- [Medium] tty: n_gsm: timer_shutdown_sync() breaks reused DLCI t1 after
  restart
- [Medium] tty: n_gsm: keep-alive arming dropped by late timer_setup()
  in activate
--

commit fb0ece1cfc645d9ad5f73a8500d9fa6c359e5b96
Author: Yuansheng Yang <0xbeac@gmail.com>

tty: n_gsm: shut down timers before releasing DLCIs

This commit switches gsm_cleanup_mux() to shut down the mux timers and each
DLCI's t1 timer, moves flush_work(&gsm->tx_work) after DLCI release, and
reinitializes the mux timers in gsm_activate_mux().

> diff --git a/drivers/tty/n_gsm.c b/drivers/tty/n_gsm.c
> index babd9dfb861ba..8cdb241699768 100644
> --- a/drivers/tty/n_gsm.c
> +++ b/drivers/tty/n_gsm.c
> @@ -3142,22 +3142,25 @@ static void gsm_cleanup_mux(struct gsm_mux *gsm, =
bool disc)
>  		dlci->dead =3D true;
>  	}
> =20
> -	/* Finish outstanding timers, making sure they are done */
> -	timer_delete_sync(&gsm->kick_timer);
> -	timer_delete_sync(&gsm->t2_timer);
> -	timer_delete_sync(&gsm->ka_timer);
> -
> -	/* Finish writing to ldisc */
> -	flush_work(&gsm->tx_work);
> +	/* Shut down mux timers; live DLCI timers must not re-arm them. */
> +	timer_shutdown_sync(&gsm->kick_timer);
> +	timer_shutdown_sync(&gsm->t2_timer);
> +	timer_shutdown_sync(&gsm->ka_timer);

[Severity: High]
Can shutting down gsm->t2_timer before releasing DLCIs deadlock
gsm_cleanup_mux() with a concurrent virtual tty close?

gsm_modem_update() checks dlci->gsm->dead without holding gsm->mutex or
gsm->control_lock before calling gsm_control_send().  Once
timer_shutdown_sync(&gsm->t2_timer) has run, mod_timer(&gsm->t2_timer, ...)
in gsm_control_send() is silently ignored, so gsm_control_retransmit() never
fires to time out gsm->pending_cmd:

CPU0                            CPU1
gsm_cleanup_mux()               gsmtty_close() (holds tty_lock_ref)
  gsm->dead =3D true                gsm_modem_update() (saw !dead)
  mutex_lock(&gsm->mutex)         gsm_control_send()
  timer_shutdown_sync(&t2_timer)
                                    gsm->pending_cmd =3D ctrl
                                    mod_timer(&t2_timer) (ignored)
                                    gsm_control_wait() <-- hangs
  gsm_dlci_release()
    tty_vhangup()
      tty_lock_ref(tty) <-- deadlocks

Without a remote reply, gsm_control_wait() sleeps uninterruptibly forever,
leaking ctrl and leaving gsm->pending_cmd stuck.  Because gsmtty_close()
holds tty_lock_ref(tty), gsm_cleanup_mux() then deadlocks in tty_vhangup()
while holding gsm->mutex.

> =20
>  	/* Free up any link layer users and finally the control channel */
>  	if (gsm->has_devices) {
>  		gsm_unregister_devices(gsm_tty_driver, gsm->num);
>  		gsm->has_devices =3D false;
>  	}
> -	for (i =3D NUM_DLCI - 1; i >=3D 0; i--)
> -		if (gsm->dlci[i])
> +	for (i =3D NUM_DLCI - 1; i >=3D 0; i--) {
> +		if (gsm->dlci[i]) {
> +			timer_shutdown_sync(&gsm->dlci[i]->t1);
>  			gsm_dlci_release(gsm->dlci[i]);
> +		}
> +	}

[Severity: Medium]
Does shutting down dlci->t1 here break DLCIs that survive a mux restart?

If userspace still holds an open file descriptor to a hung-up /dev/gsmttyN
during a GSMIOC_SETCONF restart, gsmtty_install()'s kref keeps the DLCI in
gsm->dlci[i] after gsm_dlci_release() drops its reference.  gsm_activate_mu=
x()
does not reinitialize surviving gsm->dlci[1..NUM_DLCI-1] timers, so later
opens or GSMIOC_SETCONF_DLCI calls reuse a DLCI whose t1 timer silently
ignores mod_timer().  That breaks SABM/PN/DISC retransmissions and leaves
gsm_dlci_config() waiting indefinitely when the peer does not reply to DISC.

> +
> +	/* Finish writing to ldisc after all DLCI timers are quiet. */
> +	flush_work(&gsm->tx_work);

[Severity: High]
Can moving flush_work(&gsm->tx_work) after gsm_dlci_release() cause a NULL
pointer dereference or use-after-free in gsmld_write_task()?

When gsm_dlci_release() drops the last reference, gsm_dlci_free() clears
gsm->dlci[addr] and frees dlci without taking gsm->tx_lock or draining
gsm->tx_data_list:

CPU0                            kworker
gsm_cleanup_mux()               gsmld_write_task()
  gsm_dlci_release(dlci)
    dlci_put(dlci)
      gsm_dlci_free()
        gsm->dlci[addr] =3D NULL
        kfree(dlci)
                                  gsm_data_kick()
                                    dlci =3D gsm->dlci[msg->addr]
                                    if (dlci->state !=3D DLCI_OPEN)
                                      <-- NULL deref / use-after-free
  flush_work(&gsm->tx_work)

gsmld_write_task() also walks gsm->dlci[i] unlocked after gsm_data_kick()
to call tty_port_tty_wakeup(&gsm->dlci[i]->port), which races with
gsm_dlci_free() in the same way.  Stopping dlci->t1 timers before
flush_work(&gsm->tx_work) and keeping gsm_dlci_release() after the flush
would avoid freeing DLCIs under a running tx_work.

[ ... ]

> @@ -3194,6 +3197,10 @@ static int gsm_activate_mux(struct gsm_mux *gsm)
>  	else
>  		gsm->receive =3D gsm1_receive;
> =20
> +	timer_setup(&gsm->kick_timer, gsm_kick_timer, 0);
> +	timer_setup(&gsm->t2_timer, gsm_control_retransmit, 0);
> +	timer_setup(&gsm->ka_timer, gsm_control_keep_alive, 0);

[Severity: High]
Can gsm_activate_mux() call timer_setup() on timers that are still armed or
running?

gsm_config() and gsm_config_ext() call gsm_activate_mux() whenever gsm->dead
is true, even if gsm_cleanup_mux() did not run.  gsm->dead can be set witho=
ut
gsm_cleanup_mux() when DLCI 0 closes in gsm_dlci_close() (which leaves
kick_timer and t2_timer untouched and only calls timer_delete() on ka_timer)
or on an incoming CMD_CLD in gsm_control_message().  In addition,
gsm_activate_mux() runs without gsm->mutex, so concurrent GSMIOC_SETCONF
ioctls can race with timer_setup().

Calling timer_setup() on a pending or running timer overwrites entry.pprev
and flags without detaching it from the timer wheel, corrupting the timer
wheel hlist and triggering debugobjects warnings or crashes on expiry.

[Severity: Medium]
Does calling timer_setup() after gsm_dlci_alloc(gsm, 0) allow an incoming
SABM on DLCI 0 to drop keep-alive arming?

gsm_activate_mux() publishes gsm->dlci[0] before reinitializing the shut-do=
wn
mux timers, while gsmld_receive_buf() is still active:

CPU0                            CPU1
gsm_activate_mux()              gsmld_receive_buf()
  gsm_dlci_alloc(gsm, 0)
                                  gsm_queue() (SABM|PF on DLCI 0)
                                    gsm_dlci_open(dlci)
                                      mod_timer(&ka_timer, ...)
                                        <-- ignored (shut down)
  timer_setup(&ka_timer, ...)

When ka_timer is still shut down, mod_timer() is silently discarded and the
subsequent timer_setup() leaves ka_timer unarmed, so keep-alive monitoring
never starts for the session.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231202956.3226=
757-1-0xbeac@gmail.com?part=3D1
