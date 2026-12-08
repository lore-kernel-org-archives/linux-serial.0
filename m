Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760192;
	b=X7NkjLl6vE8AzS9UweACpcxg/PqVkAqMObEiEo+GZhO4JbxrkriueGv25werobHeYG5g
	 4GaeGMnB4oxdkrERe5Ei49Vuhs1ge6UkuT+t9z0m2LZtsCzr8+s47hfNtsMZFeSedyboZ
	 wRzpmisxdZhIeip1ISPqMKhkKlUUEMpdEEL/TWU0AYaLUwqh6bLirvWrQTIUugGkPteh0
	 9/LUGXElxqL5lTtTxRke99r/t9MyBtNdWmwHYr/xISW4SplHH8EpFMFzTSFKmKjRIOcQx
	 aILjKeX/89rKkmIp9vv+j9wg1YAery0po4C+JPGsHMzbzDTD3aIAti1sST/igLD5J/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M4SbwV9zDu6c7sZGCEU8kB1KDH4nm5dqA4TaWYGGljA=;
	b=jwlpci/RvFuDgrdo0wJe1KCrohriVPK1STAD0IVwUZm7fR/iEJ6JsRSyi6aai+j+KsVN
	 8T/ovBHBkDKVZbcai7VHzFSNKEzRIdaEAQQMFU7iGLxfxvTxVnm5wvo1p4L7lhqQ4CyG5
	 oh/4d+gp77k2q/WxYI1LoWxgAtaeXCS05fzqew7CwJBBnVDwKbHaGKOLWMEL0on4Xx3Na
	 ENEXzet8PDSSq2AKIjLk3fwAPC8fu7kA/QjBFG/pIEVf4zU0CPdHTJvQg3rw0gLXfrodR
	 NDz/pIkGI0Z0q+VqX2BG3IQCrOL+mtEdVEn+orkn9CKdYfnUoCslYO+sTYe5B9Ltx3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xn84PrzJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB14E606A31D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 20:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xn84PrzJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F90F1F00936;
	Tue,  8 Dec 2026 20:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760192;
	bh=M4SbwV9zDu6c7sZGCEU8kB1KDH4nm5dqA4TaWYGGljA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xn84PrzJ86TMGMPAd4KPU9wzPF/hAg7OD1ovo19ENPUy8DDJW1TCvoqZEP07V0A8Z
	 GjI9dzWwFDpYTn/Ng1vxvllgJXRIHVAmlKevr8lGR86GxDKdjaqgofWOf4/kSJDsgi
	 t7zVvlTISMdPwuqCjH16ClQAmxiQPMmqYcEcLfwWJ5I2h7k/RBgqNX3Grxzv1RRDba
	 Z89PWXSTSWZEguKp/0GLK8VHrAbTnqgb3RnOcO3aZft5KIFjDDBelv0GiWZW6vGly4
	 qqcxfOnpi3hZXSzPAD0lWbnQXqWnnrl1cWkuMsr3u8wY5b0M5oTHr6S7SwgExyiAdn
	 zLXUUJ5jLopsw==
Message-ID: <sashiko-outbox-257378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] tty: forward io_uring commands to drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-6-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
 <20261208-submit-serial-framed-tx-v1-v1-6-07c7754dbdee@gmail.com>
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
Date: Tue, 08 Dec 2026 20:03:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tty: hung_up_tty_uring_cmd() ignores IO_URING_F_CANCEL on
  hangup
- [Low] tty: console_fops omits .uring_cmd for /dev/console and
  /dev/tty0
--

commit daf2635564b3acc2d47d2d184b76a14a78a2b9f1
Author: James Hilliard <james.hilliard1@gmail.com>

tty: forward io_uring commands to drivers

This commit adds an optional uring_cmd callback to struct tty_operations
and wires it into tty_fops and hung_up_tty_fops.

> diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
> index 43a0cd5734d4a..f6fd6737bd924 100644
> --- a/drivers/tty/tty_io.c
> +++ b/drivers/tty/tty_io.c

[ ... ]

> @@ -443,6 +446,14 @@ static long hung_up_tty_compat_ioctl(struct file *fi=
le,
>  	return cmd =3D=3D TIOCSPGRP ? -ENOTTY : -EIO;
>  }
> =20
> +#ifdef CONFIG_IO_URING
> +static int hung_up_tty_uring_cmd(struct io_uring_cmd *cmd,
> +				 unsigned int issue_flags)
> +{
> +	return -EIO;
> +}
> +#endif

[Severity: Medium]
Can hung_up_tty_uring_cmd() livelock io_uring cancellation when
IO_URING_F_CANCEL is set?

If a driver marks an in-flight command cancelable and the TTY hangs up,
__tty_hangup() switches filp->f_op to hung_up_tty_fops.  On task exit,
io_uring_try_cancel_uring_cmd() calls file->f_op->uring_cmd() with
IO_URING_F_CANCEL and ignores the -EIO return value.

Because the driver never sees the cancellation to complete the command,
IORING_URING_CMD_CANCELABLE remains set and io_uring_cancel_generic()
spins forever while pinning the file and tty_struct.

Forwarding calls with IO_URING_F_CANCEL set to tty_uring_cmd() and
returning -EIO only for new submissions would avoid this.

[ ... ]

> @@ -464,6 +490,9 @@ static const struct file_operations tty_fops =3D {
>  	.poll		=3D tty_poll,
>  	.unlocked_ioctl	=3D tty_ioctl,
>  	.compat_ioctl	=3D tty_compat_ioctl,
> +#ifdef CONFIG_IO_URING
> +	.uring_cmd	=3D tty_uring_cmd,
> +#endif
>  	.open		=3D tty_open,
>  	.release	=3D tty_release,
>  	.fasync		=3D tty_fasync,

[Severity: Low]
Should console_fops also wire .uring_cmd =3D tty_uring_cmd?

console_fops is used for /dev/console and /dev/tty0 and mirrors
tty_fops for unlocked_ioctl and compat_ioctl, so leaving .uring_cmd
unset causes io_uring_cmd() to return -EOPNOTSUPP even when the
backing console TTY driver implements tty_operations.uring_cmd.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-submit-ser=
ial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com?part=3D6
