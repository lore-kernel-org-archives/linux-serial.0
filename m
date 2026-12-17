Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534725;
	b=bLDoTyy4gDDBeD6GT0pJmoMPqs3WMAPqjw9cPUk53oDVaSVn1RV1rMw3Ekchuxzs3Pny
	 ScluDhS1NAV44Ds5c/oz/u77tB9mkXLOZVGHm2YLBK+k5A5FbCabqP0GVggg0P0HJ4Ix5
	 ypFIXGvILAq+Epb1EdiwZoSHZgsNVZm4l8AceFJZT+j2TPJJ78zb1dghlJwlYqSQRkTCD
	 fbvTmVbXEGCnxyoZdkRtcI7LkKbxuXeM6NwGB5XG/E6eSuED4tBgZ83El6iwOAl0hsM48
	 0MVYOMIimDzuY6WykEcyyy8hNtZuYS+ehhyuR975i2Nes7cg4Su1zFVPGQVIg8C2GgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+ncMl2gJvWeDbJTU9qxEuYU7VIqoFn7m3RF0MAy7fv0=;
	b=m2FYw2g5XPjYi6HyC20c6u5VpkulAczO6Ns92IA7z1zsSmnnVdto1jC5D757GrVlVxUF
	 6eJJi5R6SdwcfcYv9vcTEup8Yd7d7bWA5psyt9eLn6LU7d7dsr9VLZYkEITBjRIabnx4r
	 +N3Ko+2+rJ3HzqMpxZPqtQ1KlfQXwD9hN/FoyAjP6+OP2kcy20ZxFAarUkRO/4r0lglYk
	 KjpJr6gDldSSVmhCS3WuSpwAqDdv6XcRYBE8P2Ple6jyI4ez1mE4bwBQrdSU/giICkX00
	 s0wx9YjS5DJUHQFicLuDMjeIIKAsk3lUN4EvTh9Fw/DpWm7sV9Pf+AC2h3I+mAkTmJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaolkreM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98ED606A32E
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 19:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaolkreM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CA631F000DE;
	Thu, 17 Dec 2026 19:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534725;
	bh=+ncMl2gJvWeDbJTU9qxEuYU7VIqoFn7m3RF0MAy7fv0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gaolkreMityg6c+7ULqaMfBIIgsS2gW1/kpKyS0LMgmFzpDtMOvV8CCWaDNf4E5Gb
	 0j7rkGqyXoYME5JdpEvwZPfWMIrHVY3PA0k2cdSyxNscsEnJyICZhvqLdltctpcM8A
	 6LdHf81w2BN0yQ2vFnbPX67xigTVKGA0AvxZ9XH3pTpOBCATfhT1mm6sIuRi9pn2DA
	 9deRGJOw/36eH03sfuGHi/gpOzPf2T9kzC6nstGK0bIYXyIvr84BZQxUA6JXwt2NU8
	 CdDlAgkjqHD+ZN9pfmuchhBDGbdO3mbak0MHoRkWfgUE0xQZ327dtg28RVnggOnlus
	 RSClXdmL+jRuw==
Message-ID: <sashiko-outbox-276013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] serial: 8250: Annotate hash_mutex helpers with
 __must_hold()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-serial@vger.kernel.org
In-Reply-To: <20261217185111.3570567-3-lee@kernel.org>
References: <20261217185111.3570567-1-lee@kernel.org>
 <20261217185111.3570567-3-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 19:12:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: 8250: 8250_core.o not opted into static context analysis
--

commit 55db72ce621ac484dbe62a74bbda010ed17bcc91
Author: Lee Jones <lee@kernel.org>

serial: 8250: Annotate hash_mutex helpers with __must_hold()

This commit adds __must_hold(&hash_mutex) annotations to serial_do_unlink()
and serial_get_or_create_irq_info() in drivers/tty/serial/8250/8250_core.c.

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index ff6a28f612e16..9fc02de97b635 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c
> @@ -108,6 +108,7 @@ static irqreturn_t serial8250_interrupt(int irq, void=
 *dev_id)
>   * no more IRQs will be seen.
>   */
>  static void serial_do_unlink(struct irq_info *i, struct uart_8250_port *=
up)
> +	__must_hold(&hash_mutex)
>  {
>  	lockdep_assert_held(&hash_mutex);
> =20
> @@ -136,6 +137,7 @@ static void serial_do_unlink(struct irq_info *i, stru=
ct uart_8250_port *up)
>   * - allocate a new one, add it to the hashtable and return it.
>   */
>  static struct irq_info *serial_get_or_create_irq_info(const struct uart_=
8250_port *up)
> +	__must_hold(&hash_mutex)
>  {
>  	struct irq_info *i;

[Severity: Low]
Are these __must_hold(&hash_mutex) annotations actually checked in standard
CONFIG_WARN_CONTEXT_ANALYSIS=3Dy builds?

__must_hold() expands to nothing unless WARN_CONTEXT_ANALYSIS is defined, a=
nd
scripts/Makefile.lib only enables it for objects opted in via
CONTEXT_ANALYSIS_<obj>.o :=3D y or CONTEXT_ANALYSIS :=3D y (unless
CONFIG_WARN_CONTEXT_ANALYSIS_ALL=3Dy is set).

Neither drivers/tty/serial/8250/Makefile nor its parent Makefiles opt
8250_core.o in, so callers of serial_do_unlink() and
serial_get_or_create_irq_info() remain unchecked at compile time.

Adding CONTEXT_ANALYSIS_8250_core.o :=3D y to drivers/tty/serial/8250/Makef=
ile
(after verifying the rest of 8250_core.c compiles cleanly with context
analysis enabled) would activate static verification.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217185111.3570=
567-1-lee@kernel.org?part=3D2
