Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908420;
	b=DKB2G7w8PvYg7uUsCsIV8jD+KjIkC+o+mTw9izMBR4QwU3PDX3Hg2JUPoOrtLimcOZ6H
	 ZV6abC1dCtRuzco85vU/U9P+UTjraMN+MOJLkHWqu4agapAJdN4B8GE5Zlk3Yxx8WnEk6
	 403uqdmxNl2ddsNR0lGSvZ1mU+rNGy0IrP+H1nrUyUMBQN4+vrA+pLysKAxTRQmGWT+/8
	 emAVA7CnH+4KPO3TBs23PFoPQ5FKzU1nzMvT338HMwb9Tk41pUhzC8CchbtY6lZa1FiPy
	 KYbWZecnL8CvoNxmt6YArkcFX0TGddiSs1xNG+CK6hEcy+3LwLqp/zUzQNdP8wNBvCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908420;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JCsFaN/cx4g4K15aC1rHrogFZMZM2aL/Lsw0LWePJmE=;
	b=tRu60IXpI59YMMXv3nWnmoCfV1UNM5iLXoznX94L8k+OrUYgu5n8JikCLhCqG5Xqru2F
	 3LvE7tkNYvFTOCC+GulQXOMs8bRB4mI1emxfu3BGd89Jo6P52nsNVTw6N5KKT01An7/WW
	 GN30HWU8gD27z5mNjHMi1eK3yIdhLtD/m3M9Kw0H/o7UL/WwIPFJ6ZG7jqPi1+C4uTHg9
	 ltjLaVcWjDgxT5I3nrWlTPGmpAyw1aXkc2XbZFGgg01o57w8aAJLew0pGaJBw7dO1Rv8r
	 n2CIXCuOd1QsQUzZa3HdXK8VfetKMOtL31dmn13q9JC/GUf+y9Tt3iOMbj3P4Gv4r2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrJ4hAEN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F52606A339;
	Tue, 22 Dec 2026 03:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrJ4hAEN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF5A31F000D9;
	Tue, 22 Dec 2026 03:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797908420;
	bh=JCsFaN/cx4g4K15aC1rHrogFZMZM2aL/Lsw0LWePJmE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PrJ4hAENT+WzLte04gSVbaCQNui2PKp9YtFEx3/VoOtXo6Sh1cXPG2j27lsopVv/R
	 B/xUFsXYmG/eNI7oCPgRcY4p1Me4upTh37zfxFJNSAsGaw5/VWP3yG3Ldp6LVeYrWo
	 w7U/PJpmdtlaot2/WeOiHTWMTNl/jnH7YNG+lHT4YGceKuPn8M8WtYJKUG4AtjqEae
	 M+bXeWP3lusWSj7DsTwR/q/sQXONEgxZ/jJJX0GnTVRKMLhiPawUbZKkFQKH5okcAK
	 zZfjnjsKUi1yT6RSI41sSsJA9qj1w51oIH/14mEboYzdKAwtz7WkFa2NHhpT8xYJRf
	 Xb7mUkI7/2J/A==
Message-ID: <sashiko-outbox-283656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] printk: use READ_ONCE()/WRITE_ONCE() for console
 loglevel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xuanqiang Luo" <xuanqiang.luo@linux.dev>, printk@lists.linux.dev, "Petr
 Mladek" <pmladek@suse.com>
Cc: "John Ogness" <john.ogness@linutronix.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Jiri
 Slaby" <jirislaby@kernel.org>, "Joel Granados" <joel.granados@kernel.org>, "Chris
 Down" <chris@chrisdown.name>, linux-serial@vger.kernel.org, "Xuanqiang Luo" <luoxuanqiang@kylinos.cn>
In-Reply-To: <20261222025117.1129131-3-xuanqiang.luo@linux.dev>
References: <20261222025117.1129131-1-xuanqiang.luo@linux.dev>
 <20261222025117.1129131-3-xuanqiang.luo@linux.dev>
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
Date: Tue, 22 Dec 2026 03:00:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] printk: missing release/acquire ordering on
  force_minimum_loglevel clear
--

commit 17c4fecdbd74708bd24a0bab6c6454bfb76497de
Author: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

printk: use READ_ONCE()/WRITE_ONCE() for console loglevel

This commit annotates lockless reads and writes of console_loglevel,
minimum_console_loglevel, and force_minimum_loglevel in
kernel/printk/printk.c with READ_ONCE() and WRITE_ONCE().

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 23e3ab1cd98f1..d69b0db05094a 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -1288,7 +1288,7 @@ static bool __read_mostly force_minimum_loglevel;
> =20
>  static void clear_force_minimum_loglevel(void)
>  {
> -	force_minimum_loglevel =3D false;
> +	WRITE_ONCE(force_minimum_loglevel, false);
>  }
> =20
>  static bool suppress_message_printing(int level)
> @@ -1299,10 +1299,10 @@ static bool suppress_message_printing(int level)
>  	if (unlikely(ignore_loglevel))
>  		return false;
> =20
> -	if (unlikely(force_minimum_loglevel))
> -		check_console_loglevel =3D minimum_console_loglevel;
> +	if (unlikely(READ_ONCE(force_minimum_loglevel)))
> +		check_console_loglevel =3D READ_ONCE(minimum_console_loglevel);
>  	else
> -		check_console_loglevel =3D console_loglevel;
> +		check_console_loglevel =3D READ_ONCE(console_loglevel);
> =20
>  	return level >=3D check_console_loglevel;
>  }

[Severity: Low]
Does force_minimum_loglevel need release/acquire ordering when cleared?

set_console_loglevel_force() and the write path of printk_sysctl_set_loglvl=
()
update console_loglevel before calling clear_force_minimum_loglevel().
Because READ_ONCE() and WRITE_ONCE() provide no CPU ordering barriers, a
weakly ordered CPU can reorder the stores or the control-dependent loads:

CPU0                           CPU1
set_console_loglevel_force(4)
  WRITE_ONCE(console_loglevel, 4)
  clear_force_minimum_loglevel()
    WRITE_ONCE(force_minimum_loglevel, false)
                               suppress_message_printing()
                                 READ_ONCE(force_minimum_loglevel) -> false
                                 READ_ONCE(console_loglevel) -> 7  <-- stale

Starting from console_loglevel =3D=3D 7 with force_minimum_loglevel =3D=3D =
true, CPU1
can observe 7 instead of 4 and print messages that should be suppressed, or
return a stale value from /proc/sys/kernel/printk in
printk_sysctl_set_loglvl().

Using smp_store_release() in clear_force_minimum_loglevel() paired with
smp_load_acquire() in suppress_message_printing() and
printk_sysctl_set_loglvl() would ensure readers seeing
force_minimum_loglevel =3D=3D false observe the updated console_loglevel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222025117.1129=
131-1-xuanqiang.luo@linux.dev?part=3D2
