Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894180;
	b=1cptc9SEq9MXDBAzddpXS/0ZpV1pkfM8M7zM+FFn4ghdfREjdweGsokKm+FMO5OLdT59
	 UBGOOnrP6/hVWDHLcLIZ/YMnxbLZfKnjWwPNnEL4AFQ2yEYZ1fcnfcUvCsPZ7CR5NTiwr
	 dwBpYsZXCEhiHMQaOuPHqxR6BnmrICio7Dha4gcaSqqSida+mO5a16SY8MELYzFYT45TI
	 XAO8xPZH2EJb+wpUuTqnX6pyXGM63oshJA68X8Ug3ounL0RdrHJbS069hmwIOk8l4dtgE
	 uQTHXB5L9i/b7aIYwFmbf36w5z5l1mb9q4iKGj75CVa2dTRSJl8ixLOtxKB4foqRX/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lUdyLwXx0a1SFbbKOdAFXRW2XK7ktwwvSSWi2UACbTw=;
	b=LGnahjUzL+XSB2aeV2FO974sbJEhK2W72k6N/Hk0Jyc4LCsLEZGwQlV1e1IN6pnQZTvX
	 jBW72t1EMqWTaKLlo806EgtPbcOAUbsLeUjxRYPxorshvCHKJWM8afJnPjA9sI/3Lle7Z
	 tlUiuYJf6iCRd5x9bdgen2L65vl2uGaYaf4grOaZWuz4WHMaPV0WmxWXs6lipynS6Xm16
	 BWgjUqBjO1ut0Blg9Cxr3CiG2J96Y5AVJ8S27CUEG1D1BTRR0q/xNxE33IEkpeNpigXe4
	 cwe3mZxFMCuw/EFxc7Sl+KdMOe1Y2/scMBZUJ1Ln11j5RK3eE1OttZWi1fXKar+KJNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GdkniF/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAE4606A31A
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 09:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdkniF/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35D7B1F0092B;
	Thu, 10 Dec 2026 09:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894180;
	bh=lUdyLwXx0a1SFbbKOdAFXRW2XK7ktwwvSSWi2UACbTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GdkniF/Um6u7dDXkwLvBlBTbVBJZd1FWdCpzCqtQf/CVhPJKURl82Zducb2+pqUUj
	 XjVyfEooyEqWr+0CWXVJDBVUqi3n5lXQ8k57moiX0LjeNZgJjVC1cSkbauIu2jWFvH
	 6dDnd9ZyuAIdjy+XYxGvGyxemXJZOdWiWhZwmsZy/j+uQ5h+Ly5njX6n9npWIkakNt
	 UXt3xhprJHN+cQJeRXafCy7OYKmDfGD2vwZcY0PUM+siF63HZyd3J2VWvTIQxiuWmB
	 rtno8z2KcYaU4d0Emb1zXRYlX5Be4mGSrnLoDkRzTmnzNpBRLqcVppkNGKcIvRxzEi
	 zzEE1kLLRt2aA==
Message-ID: <sashiko-outbox-260647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/11] tty: amiserial: eliminate tty_lock()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SmlyaSBTbGFieSAoU1VTRSk=?= <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <d14f74d54178ad106c673f56d51b24063753ece3.1796890694.git.jirislaby@kernel.org>
References: <cover.1796890694.git.jirislaby@kernel.org>
 <d14f74d54178ad106c673f56d51b24063753ece3.1796890694.git.jirislaby@kernel.org>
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
Date: Thu, 10 Dec 2026 09:16:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tty: amiserial: set_serial_info() mutates state before
  !port->tty -EIO check
--

commit e338acf1cafd7bdbc418bfea74266c97233308ed
Author: Jiri Slaby (SUSE) <jirislaby@kernel.org>

tty: amiserial: eliminate tty_lock()

This commit replaces tty_lock() in amiserial's get_serial_info() and
set_serial_info() with port->mutex, and takes that mutex around port
startup and teardown in rs_open(), rs_close(), and rs_hangup().

> diff --git a/drivers/tty/amiserial.c b/drivers/tty/amiserial.c
> index 6bcdf2e508cfd..18445eb29428b 100644
> --- a/drivers/tty/amiserial.c
> +++ b/drivers/tty/amiserial.c

[ ... ]

> @@ -974,14 +968,14 @@ static int set_serial_info(struct tty_struct *tty, =
struct serial_struct *ss)
>  				dev_warn_ratelimited(tty->dev, "use of SPD flags is deprecated\n");
>  			change_speed(tty, state, NULL);
>  		}
> -	} else if (!port->tty) {
> -		/* closed or hung up meanwhile? */
> -		retval =3D -EIO;
> -	} else {
> -		retval =3D rs_startup(tty, state);
> +		return 0;
>  	}
> -	tty_unlock(tty);
> -	return retval;
> +
> +	/* closed or hung up meanwhile? */
> +	if (!port->tty)
> +		return -EIO;
> +
> +	return rs_startup(tty, state);
>  }

[Severity: Medium]
Should the !port->tty check happen before set_serial_info() modifies
port and state?

By the time this check runs, set_serial_info() has already written
port->flags and state->custom_divisor (and baud_base, close_delay, and
closing_wait for CAP_SYS_ADMIN).  If TIOCSSERIAL races with rs_hangup()
or rs_close(), it returns -EIO but leaves those changes on serial_state.

Because tty_lock() is no longer held here and rs_close() unlocks
port->mutex before tty_port_close_end(), a racing set_serial_info() can
also write port->close_delay and port->flags while tty_port_close_end()
or a woken tty_port_block_til_ready() reads them without port->mutex.

Checking if (!port->tty) right after acquiring port->mutex, matching
uart_set_info() in serial_core.c, would prevent both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796890694.gi=
t.jirislaby@kernel.org?part=3D5
