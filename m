Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941690;
	b=gnyB6MZG8bnpkwTSFRE+HRQDMWC3fgUTng1o/Hf/Hlj9FwpS3ov5uIICkpSpqQ3Goy7/
	 61OMbfQvLmXCDhuHKYsCbufQ1M2AKsOMXK3/LMzVkcuLnTSNEzseGzNCqNwh92gBHh5EX
	 q74RCUy4H94rIIhOdPu4rHz1/U+bjhsz1LWLAq+ob1SfVvVsM1PuOobDo1YAq51suknk8
	 edU7Y1klKORTfxl1npnGvnVr+IeTcE0NYd59msMhXstbTivo9XXWMc3Sphb0VDvupZuS3
	 KUEt0OdoSghjxKjsr3kwh4xuaK0lvO3yr1cI2CSbK5YMGmRXYx7QuOMqvWRhStKbsWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941690;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nye940XyVhASkvblf76gS7lMq12YJSpxuPghkvvjUgI=;
	b=kEOMENThCg+yQDHQF0Cv4+KO9Iy+0QGviAUMzAeIpHkbHYXB+UmKDOjoEp0ClF/jZrvZ
	 10fa/WFZQGIVX1jQsH357YukQa047ncDt4+cvLJWgqb/1QhIKg6lR/DgmujhcQZmcRWO+
	 KI63XjQv3fpa1Luw1L6Kdqkzo17omaUHC0iJVK3ljKczG0G3zqBnZxJklIThdCc73LFQT
	 0HfJ2cANFlDhWw3xVD6A+JbLYiZEGSmMhOfHbsFjdg0xOhcKVDy3WAbA7gvKon+i0WdYu
	 D83IDq3aHLDp+tmnIQJd6TMHyqgUIR/aipumrbS3gPsivNSuxiiDpzuZ3syLW2HO/WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1DkTogF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DEE606A333
	for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 12:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1DkTogF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D74BE1F000D9;
	Tue, 22 Dec 2026 12:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797941690;
	bh=Nye940XyVhASkvblf76gS7lMq12YJSpxuPghkvvjUgI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i1DkTogFzC8+CyhgTkuKbPwLzFSgTQPDTT6t2UmN3iAA+zfOsxmNqelY7UophrHcb
	 6EYpfbq15VvL9bZ7d69+/KX3QSXCLyhZ36J3NbG9dt/zsj9OW9RBzhWg5K39MJX7Fr
	 u1yQEG3hhjW1YWm8uAeV1gazU3kGN2WR/TIlNL5/I5ut+vXo69AYJysWmmkFsnTIHm
	 Lyx+gEAL1uv1yZGNLQVq9q9lM0uX1/DSm56WNUlSmGBWOQeBodM1MSdcc8U5hG2XaB
	 DLPMHgnNKN43BAcEj0j6JlNcLragZlGwQG3eb2cbTgUPHblEWzD5QCIF2B6x3RfS14
	 8rU1ASa/5BPAA==
Message-ID: <sashiko-outbox-284248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: n_gsm: serialize ioctl configuration paths with
 gsm->mutex
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222115908.2620-1-luob87709@gmail.com>
References: <20261222115908.2620-1-luob87709@gmail.com>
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
Date: Tue, 22 Dec 2026 12:14:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] tty: n_gsm: holding gsm->mutex across wait stalls global
  tty_mutex
- [Medium] tty: n_gsm: NULL dlci deref in gsm_data_kick() during
  __gsm_cleanup_mux()
- [Low] tty: n_gsm: inaccurate Fixes trailers and commit message
  attribution
--

commit 2e95f122107bc49b5f75ae4e4f12be0b26dce773
Author: Bin Luo <luob87709@gmail.com>

> tty: n_gsm: serialize ioctl configuration paths with gsm->mutex
>
> Commit 3c4f8333b582 ("tty: n_gsm: fix the UAF caused by race condition
> in gsm_cleanup_mux") established gsm->mutex to serialize DLCI lifecycle
> operations in gsm_cleanup_mux() and gsmtty_install().  However, the line
> discipline ioctl paths in gsmld_ioctl() were left unsynchronized:
>
> - GSMIOC_GETCONF_DLCI and GSMIOC_SETCONF_DLCI look up or allocate
>   gsm->dlci[addr] and access it in gsm_dlci_copy_config_values() and
>   gsm_dlci_config() without holding gsm->mutex.  Concurrent mux cleanup
>   via GSMIOC_SETCONF or GSMIOC_SETCONF_EXT (GSM_FL_RESTART) can release
>   and free the DLCI while gsm_dlci_config() is sleeping in
>   wait_event_interruptible() or updating DLCI fields, leading to a
>   slab-use-after-free.  Concurrent lookups on an unallocated channel can
>   also race in gsm_dlci_alloc() and leak a DLCI object.
>
> - gsm_config() and gsm_config_ext() only lock gsm->mutex inside
>   gsm_cleanup_mux(), leaving mux field updates, gsm_activate_mux(), and
>   gsm_dlci_begin_open(gsm->dlci[0]) unprotected against concurrent
>   reconfiguration or cleanup.
>
> - When gsm_cleanup_mux() releases a non-zero DLCI that still has an open
>   virtual tty reference, gsm->dlci[i] remained populated until the last
>   reference was dropped later in gsm_dlci_free() without gsm->mutex,
>   allowing subsequent lookups or cleanups to observe a dying DLCI.
>
> Factor gsm_cleanup_mux() into __gsm_cleanup_mux() (requiring gsm->mutex),
> serialize gsm_config(), gsm_config_ext(), and the configuration ioctls in
> gsmld_ioctl() with gsm->mutex (never held across copy_from_user() or
> copy_to_user()), and detach non-zero gsm->dlci[i] slots under gsm->mutex
> before releasing them.
>
> Fixes: 4ca589661d96 ("tty: n_gsm: add ioctl for DLC specific parameter co=
nfiguration")
> Fixes: a031c77dfce4 ("tty: n_gsm: add restart flag to DLC specific ioctl =
config")
> Fixes: e112ec4202b1 ("tty: n_gsm: add restart flag to extended ioctl conf=
ig")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

[Severity: Low]
Are the commit attribution and Fixes tags accurate?

Commit 3c4f8333b582 ("tty: n_gsm: fix the UAF caused by race condition in
gsm_cleanup_mux") only moved dlci =3D gsm->dlci[0] under an existing lock.
gsm->mutex and its locking in gsm_cleanup_mux() and gsmtty_install() were
introduced by commit dfabf7ffa305 ("n_gsm: race between ld close and gsmtty
open").

In addition, GSMIOC_GETCONF_DLCI and GSMIOC_SETCONF_DLCI in gsmld_ioctl()
were added by commit afe3154ba87e ("tty: n_gsm: add ioctl for DLC config via
ldisc handle"), whereas 4ca589661d96 ("tty: n_gsm: add ioctl for DLC specif=
ic
parameter configuration") only added them to gsmtty_ioctl() and a031c77dfce4
("tty: n_gsm: add restart flag to DLC specific ioctl config") only added the
GSM_FL_RESTART check in gsm_dlci_config().  Should this add:

  Fixes: afe3154ba87e ("tty: n_gsm: add ioctl for DLC config via ldisc hand=
le")

and drop Fixes: a031c77dfce4 ("tty: n_gsm: add restart flag to DLC specific
ioctl config")?

> diff --git a/drivers/tty/n_gsm.c b/drivers/tty/n_gsm.c
> index babd9dfb861ba..be4d1dc02930a 100644
> --- a/drivers/tty/n_gsm.c
> +++ b/drivers/tty/n_gsm.c

[ ... ]

> @@ -3155,10 +3159,14 @@ static void gsm_cleanup_mux(struct gsm_mux *gsm, =
bool disc)
>  		gsm_unregister_devices(gsm_tty_driver, gsm->num);
>  		gsm->has_devices =3D false;
>  	}
> -	for (i =3D NUM_DLCI - 1; i >=3D 0; i--)
> -		if (gsm->dlci[i])
> -			gsm_dlci_release(gsm->dlci[i]);
> -	mutex_unlock(&gsm->mutex);
> +	for (i =3D NUM_DLCI - 1; i >=3D 0; i--) {
> +		if (gsm->dlci[i]) {
> +			dlci =3D gsm->dlci[i];
> +			if (i > 0)
> +				gsm->dlci[i] =3D NULL;
> +			gsm_dlci_release(dlci);
> +		}
> +	}
>  	/* Now wipe the queues */
>  	tty_ldisc_flush(gsm->tty);

[Severity: Medium]
Can clearing gsm->dlci[i] before gsm_dlci_release() and queue cleanup cause
a NULL pointer dereference in gsm_data_kick()?

CPU0                              CPU1
__gsm_cleanup_mux()
                                  gsmld_write_trigger()
                                    if (!gsm->dlci[0]->dead)
  dlci->dead =3D true
  flush_work(&gsm->tx_work)
  gsm->dlci[i] =3D NULL
  gsm_dlci_release(dlci)
    ... (sleeps) ...
                                    schedule_work(&gsm->tx_work)
                                  gsmld_write_task()
                                    gsm_data_kick()
                                      dlci =3D gsm->dlci[msg->addr]
                                      dlci->state  <-- NULL deref
  /* tx_data_list wiped here */

gsm_dlci_release() does not clear gsm->tx_data_list, and
gsmld_write_trigger() checks gsm->dlci[0]->dead without locking.  If a call=
er
passes that check before dlci->dead is set and queues gsm->tx_work after
flush_work() completes, gsm_data_kick() loads the NULL slot and dereferences
dlci->state without a NULL check.  Before this patch, an open virtual tty h=
eld
a reference on the DLCI, keeping gsm->dlci[i] non-NULL until after
tx_data_list was wiped.

[ ... ]

> @@ -3874,13 +3896,16 @@ static int gsmld_ioctl(struct tty_struct *tty, un=
signed int cmd,
>  		if (dc.channel =3D=3D 0 || dc.channel >=3D NUM_DLCI)
>  			return -EINVAL;
>  		addr =3D array_index_nospec(dc.channel, NUM_DLCI);
> -		dlci =3D gsm->dlci[addr];
> -		if (!dlci) {
> -			dlci =3D gsm_dlci_alloc(gsm, addr);
> -			if (!dlci)
> -				return -ENOMEM;
> +		scoped_guard(mutex, &gsm->mutex) {
> +			dlci =3D gsm->dlci[addr];
> +			if (!dlci) {
> +				dlci =3D gsm_dlci_alloc(gsm, addr);
> +				if (!dlci)
> +					return -ENOMEM;
> +			}
> +			ret =3D gsm_dlci_config(dlci, &dc, 0);
>  		}
> -		return gsm_dlci_config(dlci, &dc, 0);
> +		return ret;
>  	default:
>  		return n_tty_ioctl_helper(tty, cmd, arg);
>  	}

[Severity: High]
Can holding gsm->mutex across gsm_dlci_config() stall the global tty_mutex?

When need_restart is true, gsm_dlci_config() sends DISC and sleeps in
wait_event_interruptible() waiting for the peer response or up to
(gsm->n2 + 1) * gsm->t1 * 10ms of retries, where t1 has no upper bound in
gsm_config().  While gsm->mutex is held during this wait, any concurrent op=
en
of a /dev/gsmttyN device enters tty_open_by_driver(), acquires the global
tty_mutex, and calls tty_init_dev() -> gsmtty_install(), which blocks
uninterruptibly on gsm->mutex.  This stalls TTY opens, closes, and PTY
allocations system-wide, and deadlocks if the peer daemon needs tty_mutex to
respond.

Holding gsm->mutex here also blocks other mux ioctls and serializes
concurrent DLCI reconfigurations across channels.  Similarly, gsm_config()
and gsm_config_ext() now hold gsm->mutex across tty_ldisc_flush() and all 61
tty_register_device() calls in gsm_activate_mux().

Pinning the DLCI with dlci_get() under gsm->mutex and dropping the mutex
before calling gsm_dlci_config() would avoid holding gsm->mutex across the
wait.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222115908.2620=
-1-luob87709@gmail.com?part=3D1
