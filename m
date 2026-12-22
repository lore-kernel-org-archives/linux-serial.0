Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908606;
	b=pjpCHR1GXTOm7cTivc8ciIZ+Hyzh4Ppz7a02EIAoM9vFUKZxPCjR0ZU+Ee08QfOxhNu9
	 kSW7mXZCKwy9J8l0KwOpg1odKtVzAz9uLsPq6uU/vEKzhVDLdx3uhP0Yxdw2yJWERhyAW
	 h0N3Q59p7VSsy8wMtiYipOxAriuFSrDMbmTpKVnw6b3SHG9IZca8ycFQtiRnvvKZ71q54
	 T03T4OmaRKzyxhczhx0xf359IsKKj88twEMILgDl9ulQnRAleWD/C95T3L/CTXnVuip+x
	 f/1km2Mn00H7oPs4taioH4s2l6KfmHta9Y0INQ/OXyAAcrNyiJYnf/sWki0v3NFC4mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p/qr3zauQZAQ2zREDK3jHeIy/Sy8y1ui583DDW2wR4g=;
	b=GYETkbeyzix/RuFbUqWeyJUU93pI0CGAgLzjYS1F8tUeQAgOGmT7AGv1OruwfeiumY/W
	 2ltaanmfrScx0h0ikcvaqbnzKVH0zy5oJRXvHrPceicdvmgHRYky1NOmfOw9QdM1wdrSX
	 7msJl7mvUVNRjftRtT8uKUlAwbCuZbmZnr/yteRwOQ6JleXH3GMgU7H/OUxUo+JvSOnKN
	 pcCzfoD9yIleKDMMduX37llO4jGCcvH1A+lyBrGLH1vvXEe7bkRSDQsTcvq5W8ubpOVwI
	 MyCEgKj+JkKkJcXYXVYdaGpOIdNMUF58wakB3yiNrfvOnmHxmv8L/W5bKRjX2LBKI0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUhUFGnd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27851606A31A;
	Tue, 22 Dec 2026 03:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUhUFGnd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F9351F000D9;
	Tue, 22 Dec 2026 03:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797908605;
	bh=p/qr3zauQZAQ2zREDK3jHeIy/Sy8y1ui583DDW2wR4g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iUhUFGndTyZOFmYAUTE9ZO9XeXQBK9occFQ4EvVBJcoktFusEA7d1ZJP0fHRWa7HW
	 JPASERbvjW2QtpT6FEi9UTdI2DmRpJooaIbnu5y4gCEiAJJ1tTZMgfZWx0tydFDPny
	 bfZReZz347pbTVHBDVmUAYNe9GrNbZp0LTG3jrqQvHcxQrklVzoEgJji2kXvpL7QC6
	 9f5hiFGaZlFLc51dR0KXqggVRDBCrcXO5qLp1+yLfwm409xiKx5mvGcINNXdHbdEA0
	 k26TGh56lt7Pnxp77Ikbi377VtuBGybWIqIBxjLQ9UK3sdrzkwODGWEnIwiYPTEPga
	 uvvHcBvoNG9oQ==
Message-ID: <sashiko-outbox-283659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] printk: replace saved_console_loglevel with
 force_minimum_loglevel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xuanqiang Luo" <xuanqiang.luo@linux.dev>, printk@lists.linux.dev, "Petr
 Mladek" <pmladek@suse.com>
Cc: "John Ogness" <john.ogness@linutronix.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Jiri
 Slaby" <jirislaby@kernel.org>, "Joel Granados" <joel.granados@kernel.org>, "Chris
 Down" <chris@chrisdown.name>, linux-serial@vger.kernel.org, "Xuanqiang Luo" <luoxuanqiang@kylinos.cn>
In-Reply-To: <20261222025117.1129131-2-xuanqiang.luo@linux.dev>
References: <20261222025117.1129131-1-xuanqiang.luo@linux.dev>
 <20261222025117.1129131-2-xuanqiang.luo@linux.dev>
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
Date: Tue, 22 Dec 2026 03:03:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] printk: force_minimum_loglevel breaks direct console_loglevel
  overrides
- [Low] printk: missing acquire/release ordering for
  force_minimum_loglevel
--

commit b44ed61ca3d942083cbaa1ce5ba15b564976b244
Author: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

printk: replace saved_console_loglevel with force_minimum_loglevel

This commit replaces saved_console_loglevel with a force_minimum_loglevel
flag so SYSLOG_ACTION_CONSOLE_OFF/ON no longer overwrites console_loglevel
updates made via /proc/sys/kernel/printk, console_verbose(), or SysRq.

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 5dbcf8a9909bb..23e3ab1cd98f1 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -1284,9 +1284,27 @@ module_param(ignore_loglevel, bool, S_IRUGO | S_IW=
USR);
>  MODULE_PARM_DESC(ignore_loglevel,
>  		 "ignore loglevel setting (prints all kernel messages to the console)"=
);
> =20
> +static bool __read_mostly force_minimum_loglevel;
> +
> +static void clear_force_minimum_loglevel(void)
> +{
> +	force_minimum_loglevel =3D false;
> +}
> +
>  static bool suppress_message_printing(int level)
>  {
> -	return (level >=3D console_loglevel && !ignore_loglevel);
> +	int check_console_loglevel;
> +
> +	/* ignore_loglevel has historically the highest priority */
> +	if (unlikely(ignore_loglevel))
> +		return false;
> +
> +	if (unlikely(force_minimum_loglevel))
> +		check_console_loglevel =3D minimum_console_loglevel;
> +	else
> +		check_console_loglevel =3D console_loglevel;
> +
> +	return level >=3D check_console_loglevel;
>  }

[Severity: Medium]
Does unconditionally substituting minimum_console_loglevel when
force_minimum_loglevel is set break kernel callers that temporarily override
console_loglevel directly?

In kernel/debug/kdb/kdb_io.c, vkdb_printf() writes kdb_buffer to consoles
via kdb_msg_write() and then temporarily sets console_loglevel to
CONSOLE_LOGLEVEL_SILENT before calling printk() so the message is logged
without being printed a second time.  While SYSLOG_ACTION_CONSOLE_OFF is
active (with default minimum_console_loglevel of 1),
suppress_message_printing() ignores CONSOLE_LOGLEVEL_SILENT, so KERN_EMERG
messages such as kdb_show_stack() calling show_stack() with KERN_EMERG are
printed to consoles twice.

Similarly, uv_nmi_dump_state() in arch/x86/platform/uv/uv_nmi.c temporarily
raises console_loglevel to uv_nmi_loglevel to dump CPU state, which is now
silently suppressed on consoles while force_minimum_loglevel is true.
Because set_console_loglevel_force() permanently clears
force_minimum_loglevel, save/override/restore callers cannot switch to it
without canceling SYSLOG_ACTION_CONSOLE_OFF.

[ ... ]

> @@ -2769,10 +2818,24 @@ MODULE_PARM_DESC(console_suspend, "suspend consol=
e during suspend"
> =20
>  static bool printk_console_no_auto_verbose;
> =20
> +/**
> + * set_console_loglevel_force - update console_loglevel and clear overri=
des
> + * @level: new console_loglevel value
> + *
> + * Update console_loglevel and clear any temporary loglevel override
> + * (such as SYSLOG_ACTION_CONSOLE_OFF) so @level takes effect immediatel=
y.
> + * Note that ignore_loglevel still takes precedence.
> + */
> +void set_console_loglevel_force(int level)
> +{
> +	console_loglevel =3D level;
> +	clear_force_minimum_loglevel();
> +}

[Severity: Low]
Does clearing force_minimum_loglevel without release/acquire ordering allow
suppress_message_printing() to read a stale console_loglevel on
weakly-ordered architectures?

CPU0                                    CPU1
set_console_loglevel_force(2)
  console_loglevel =3D 2
  force_minimum_loglevel =3D false
                                        suppress_message_printing(level)
                                          reads force_minimum_loglevel (fal=
se)
                                          reads console_loglevel (stale 7)
                                            <-- emits level 2..6 messages

Both set_console_loglevel_force() and printk_sysctl_set_loglvl() write
console_loglevel before clearing force_minimum_loglevel.  Even with the
READ_ONCE()/WRITE_ONCE() conversions in commit "printk: use
READ_ONCE()/WRITE_ONCE() for console loglevel", CPU store/load reordering
can expose force_minimum_loglevel =3D=3D false alongside the pre-update
console_loglevel and misfilter a concurrent message.  Pairing
smp_store_release() in clear_force_minimum_loglevel() with
smp_load_acquire() in suppress_message_printing() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222025117.1129=
131-1-xuanqiang.luo@linux.dev?part=3D1
