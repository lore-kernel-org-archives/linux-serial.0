Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286426;
	b=ow4m7HO3glgn75kPp8Pw7fZ9PMzpdh0txeVwGaUohID8gINPdmJEVGaZdcMxhHvSIUB6
	 DYGtQCbi3HjbnE6ld3WfguXhZPoRZ4UtSdk+dmCzEknpbRsZc/f7r7Mh6U+w+sFsTBdTL
	 fc12MJLk/dh8p33wWoaIK/LFqA/mDDfaEnzOEsperE7QuYQNiyNxc1cjo7Gghbyftj4NK
	 mUDHk1z6/8mAHnWNMjTI+NBb7fn7hYXeYyiNK9Ae34J4WGJ4PAi5BCzWkLH2aSl0QTSuG
	 PgHGevDCvmoFzHAv7nNExIr7NaFdOQK8qMFMa6gAb9M4wknJ875UF0MUHbf9RQdnzOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MfXNylIQB1QZziplSnZsdpgWnNI5bUdrXcE2gULyATY=;
	b=bLz/NVGrKhWYy8Z+9Nn4vhJymNLV3ebACKn6tsSEEqJnDRmtqZMcyqo9iaysLYIEo+XQ
	 fA5pJ31mSlDz4A0jHCE27SoKoH+E21YDzEniMPNGLjIHcPpmV7KiBNt2qGV96jHTmNIwZ
	 Atgz7N7g17fsJE/Bzouq16nuX9g5Dj/E7qzog4OPe+7EE42pQkqGz3e0NEhoRdirzftO1
	 r5rBGPMuB9Qx8UoVfDTeKdyFh+qDy7PDF+OV89AldBKEducqd/ZFbJpgyjheeUCkGN1t8
	 QXXvjr8hMqmTmxIq6z+PfDhwCIlZ+1/XnZVCfwpWD1FgAOwulDP8cTVJeeKDcfyl8kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0K82BvC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19310606A31A
	for <linux-serial@vger.kernel.org>; Sat, 26 Dec 2026 12:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0K82BvC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58C71F000D9;
	Sat, 26 Dec 2026 12:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286425;
	bh=MfXNylIQB1QZziplSnZsdpgWnNI5bUdrXcE2gULyATY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R0K82BvC9SiyfBEgSnq3FRTyiMSSlIl3f04tLffs6IFLJa0wNYdC7fjfE/1L+2zD6
	 CJBzCYdPbKdfNUyn4hsCO9x3OTDOiBuptqx9X1jCQaJ41aw8QJ9gMsJ/ltEb7c1Fyo
	 orNVskglHESmjHsbSK/ZNmKqsqHMhYXPeMCmRmmHCoEyveVL6K1VNbkCn9vooAVb+n
	 pqsB/2FKCOuOi1lcwT9+JY8L9WoRbazBY5bIdJtTqgLfDBC+oTjQtsS4CCrOIgWGxw
	 3L1X1B9sNIr5K/sJzi4PLuNRLwgAl/YdShrs8tw4qWBXWli1iESf7MdnBx4z7/pMsy
	 aJL2VZhwCaVNw==
Message-ID: <sashiko-outbox-288890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] printk/nbcon: Touch watchdogs in atomic flush
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bramuel Barack" <bramwelbarack89@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261226114655.53118-1-bramwelbarack89@gmail.com>
References: <20261220182422.29287-1-bramwelbarack89@gmail.com>
 <20261226114655.53118-1-bramwelbarack89@gmail.com>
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
Date: Sat, 26 Dec 2026 12:00:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] printk/nbcon: PowerPC NMI/panic deadlock via
  touch_nmi_watchdog()
--

commit 276e798eb755f86bad8fe18f6da4ff4d7dfbded5
Author: Bramuel Barack <bramwelbarack89@gmail.com>

printk/nbcon: Touch watchdogs in atomic flush

This commit moves the touch_nmi_watchdog() call from
pl011_console_write_atomic() into generic nbcon_emit_next_record() right
after con->write_atomic().

> diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
> index 5f8afaca88665..f294e6e24f98d 100644
> --- a/kernel/printk/nbcon.c
> +++ b/kernel/printk/nbcon.c

[ ... ]

> @@ -1064,10 +1065,12 @@ static bool nbcon_emit_next_record(struct nbcon_w=
rite_context *wctxt, bool use_a
> =20
>  	wctxt_load_execution_ctx(wctxt, &pmsg);
> =20
> -	if (use_atomic)
> +	if (use_atomic) {
>  		con->write_atomic(con, wctxt);
> -	else
> +		touch_nmi_watchdog();
> +	} else {
>  		con->write_thread(con, wctxt);
> +	}
> =20
>  	if (!wctxt->outbuf) {
>  		/*

[Severity: Medium]
Can calling touch_nmi_watchdog() unconditionally from nbcon_emit_next_recor=
d()
deadlock on PowerPC during panic or true NMI console flushes?

On PowerPC with CONFIG_PPC_WATCHDOG, arch_touch_nmi_watchdog() calls
wd_smp_clear_cpu_pending(), which acquires the global bit-spinlock
__wd_smp_lock via wd_smp_lock() when the CPU is marked stuck or
wd_smp_cpus_pending is empty.

wd_smp_lock() only calls hard_irq_disable() to mask soft-NMIs, so it is not
safe against true NMI IPIs or true NMIs.  During vpanic(),
panic_other_cpus_shutdown() stops peer CPUs with true NMI IPIs, which can
halt another CPU while it holds __wd_smp_lock:

CPU0                              CPU1
                                  wd_smp_clear_cpu_pending()
                                    wd_smp_lock()  /* holds __wd_smp_lock */
vpanic()
  panic_other_cpus_shutdown()
    smp_send_stop()  --NMI IPI-->
                                  nmi_stop_this_cpu()  /* halted */
  nbcon_atomic_flush_unsafe()
    nbcon_emit_next_record()
      touch_nmi_watchdog()
        arch_touch_nmi_watchdog()
          wd_smp_clear_cpu_pending()
            wd_smp_lock()  <-- spins forever

The panic CPU then hangs permanently before flushing the remaining log
records or rebooting via panic_timeout.

The same deadlock happens on a single CPU if a true NMI such as
system_reset_exception() interrupts __wd_smp_lock and flushes an nbcon
console.

In addition, when soft_nmi_interrupt() marks the local CPU in
wd_smp_cpus_stuck and calls nmi_panic(), the first atomic nbcon record
triggers wd_smp_clear_cpu_pending() to recursively log pr_emerg() and
show_regs()/dump_stack() before nbcon_emit_next_record() updates nbcon_seq.

Skipping touch_nmi_watchdog() in NMI and panic contexts would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226114655.5311=
8-1-bramwelbarack89@gmail.com?part=3D1
