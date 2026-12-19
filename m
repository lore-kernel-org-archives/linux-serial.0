Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655976;
	b=iRcFZY5GPpsIUyaY+rhmFyUIqnPSimKEZKf6LaFYVTHk9QM4AL3db2Pz+NaOtR9UEojz
	 TQcAyHweQw8ujj4LH+/BuUqd+fUjquBA2M1YTssrQqcncn5uCIuqaQIK5JLltFbQkNfw2
	 YNWVilLQozjZ8LDi+AauoaDwwRTovEMck5GIvIl/mOi4F4mqUejtlHJAHN8Toa8T5nn8H
	 2VQnYXh0bmYILQTBLdPSdi2tQNdFpvx6lqf8PkuziV6pdpI+xd+c14j+yOI7nqRkT066t
	 nw9E8CV7IhuFG3U+0Bmb7J89axx8uMdsSxyFFkp4LouZvwPWfElMllPq+XFH4Y2l3CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655976;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bTqPVBLeyIUwQ795IwuPa/rHkxcuSlgsiRico13vnzU=;
	b=Oo9LImwS5kzxf52UW+KRUbW/v4zfFMR7SkMTH4jVQig9UE53D++xFS7IbrG7qDxbpL9B
	 uk6DihabtZz/QNPcG684WkTzCECTuHWrGUeWBA5XnEGG5EAXYGMh4UpdcSo9HWPTL8ouI
	 ICMQR6fgdfroGXbSn0Kx7PF4vUrUKa6S4uXP/RnrL5rYL+8leyaLsJWuzCn17/9mH0n2A
	 9Hd5Ww5PUR0qzsWVrny5n+oBgggOEJketJtCm03A5qE4JQiEgLUChm1tcWlveYjirFiU4
	 mrsA12fXjxxTkJztb7Napll2KMd4iiSv4eiDz/5GTpUNRudATLZDUIntOfVbc+XwZtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWi8qPyb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 769E2606A32D;
	Sat, 19 Dec 2026 04:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWi8qPyb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B49E51F000D9;
	Sat, 19 Dec 2026 04:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655976;
	bh=bTqPVBLeyIUwQ795IwuPa/rHkxcuSlgsiRico13vnzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZWi8qPybK6XledQqS8vQuaYIrdeH7IphDVpuY4TNM1jMS4KkbinqJEluizohaf79A
	 UuIS4b/wtMVLw/e0B6PGjzCLtZwesxXiOjHPnB50KNQYta/ssIV18F5DOgFSeyIz4i
	 hLDoYkdY9RpO3OA5P7C7UVkfe2wLUZ+/bE0AA/0nZ5ZXb0HlHpx2Xs5tZ+6RnwUsel
	 vQ2jTJFOHG6kZf4L/FqrTSPQ31bEc7PbHKCAos/e90SIcYUCfV8eaRLDovb/yY8oJ6
	 Ij+KzZtlj7s06iD4HPKvAgv/LQf3enjpgAjF8E4pk4gLQar7FnrdEyJOsBDpWC2mMt
	 GQ4ZCv5F9iLJg==
Message-ID: <sashiko-outbox-279016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 08/15] serial: serialize asynchronous write wakeups
 with the port lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-8-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
 <20261218-submit-serial-8250-dma-cancel-v1-v18-8-02f62c3f636f@gmail.com>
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
Date: Sat, 19 Dec 2026 04:52:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: zs: irq_work stalls console TX and forces
  synchronize_rcu()
--

commit 56085dc88ab7beda56a594c1a1fd87f26836355e
Author: James Hilliard <james.hilliard1@gmail.com>

serial: serialize asynchronous write wakeups with the port lock

This commit acquires the UART port lock around asynchronous
uart_write_wakeup() and related transmit or modem-status paths across
serial drivers.  In the DECstation Z85C30 driver, it also defers TX
restart after console output via irq_work and syncs it on shutdown.

> diff --git a/drivers/tty/serial/zs.c b/drivers/tty/serial/zs.c
> index 8f92b4129a385..55e273915449f 100644
> --- a/drivers/tty/serial/zs.c
> +++ b/drivers/tty/serial/zs.c

[ ... ]

> @@ -1161,9 +1206,12 @@ static void zs_console_write(struct console *co, c=
onst char *s,
>  		zport->regs[1] |=3D TxINT_ENAB;
>  		write_zsreg(zport, R1, zport->regs[1]);
> =20
> -		/* Resume any transmission as the TxIP bit won't be set.  */
> +		/*
> +		 * TxIP won't be set. Defer the restart: console output may be
> +		 * called with the port lock held, and TX must acquire it first.
> +		 */
>  		if (!zport->tx_stopped)
> -			zs_raw_transmit_chars(zport);
> +			irq_work_queue(&zport->tx_work);
>  	}
>  	spin_unlock_irqrestore(&scc->zlock, flags);
>  }

[Severity: Medium]
Does deferring TX restart with irq_work_queue() stall console TX on
DECstation and add an unconditional synchronize_rcu() to port shutdown?

SERIAL_ZS depends on MACH_DECSTATION, where arch_irq_work_has_interrupt()
is always false (MIPS only enables it for SMP Loongson-64).  With no
irq_work interrupt, zs_tx_work() cannot run until the next timer tick,
stalling console TX resumption by up to a full tick (~7.8 ms at 128 Hz).

Because arch_irq_work_has_interrupt() is false, irq_work_sync() in
zs_shutdown() and zs_remove() also unconditionally calls synchronize_rcu()
whenever CONFIG_SERIAL_ZS_CONSOLE is enabled, even for non-console ports
or when tx_work was never queued.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-submit-ser=
ial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com?part=3D8
