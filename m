Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.120.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766017;
	b=ttkKqf637z28IVqFS1t2PGRQfM/FoJQw8Pl6Kvkf6Xvp74Ly08DgqE/1p0DXOJPAUXnf
	 UV9x1rG8neG5D7TVc537KFROoLpT194qNB0G+wBkeh/DpW9LYtpMrJjTQUOiA7q4azIXA
	 3ATbCGdHw2/C2OBF9/MPOvZ86iVW7w+lEhKGgVafhdrrVkZDIWdL9RAITHxXS1sK333oe
	 hWgucIE17w8vMzpq/Jt8ER8Nt3akTRtXcXBJI/EJlq0gCIVKw9BG7sIsn9tV54eFrd6kM
	 nBunDs4DUGyegO6IAvl3P9hr3VMJH38qWHeUEgUk2wE3mjBIXx4qCByjiYJEKN77D0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766017;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-Id:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spam_score:X-Spam_bar;
	bh=b4tsOsdANDqhpU5PkiqZfDmCUj83hrdywPNGwGFhy6c=;
	b=gqWrbfXIi8JnWlxyR0ND5XnxMCgq7nxKqTqZSOksw/W4ejqxxMbh+A8zmZKX/nnbnwUQ
	 HDcMutKkb9J+/KiN8YS7Vm/UV/SPCfeydKh5lxPQBQbRj7Dbk9eLHV8vEyf7NRqhUZjYo
	 OZCqHoKPeDdqL0w4rWYq+z0a92LDXfV9XKKUeyost53GVQdHHLhu2XmHa/l5hfY0Rx6/4
	 1skS0VU0VjHGe1Rk+7locp5ARjqa7T9LElmqDVRgEmcSY8FkAN5rAL3e0OzPBvLY5B90R
	 aTbcrIoNWv7KkZA59vegLuMEtRKs+QDY9D/xNz3Uign2kv16/N80BG7GuFXukfr01PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hugovil.com;
	spf=pass smtp.mailfrom=hugovil.com;
	dkim=pass header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=h1DseyBu;
	arc=none smtp.remote-ip=162.243.120.170
Received: from mail.hugovil.com (mail.hugovil.com [162.243.120.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D470606A31D;
	Tue,  8 Dec 2026 21:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D470606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hugovil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hugovil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=h1DseyBu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hugovil.com
	; s=default; h=Content-Transfer-Encoding:Mime-Version:Message-Id:Subject:Cc:
	To:From:Date:subject:date:message-id:reply-to;
	bh=b4tsOsdANDqhpU5PkiqZfDmCUj83hrdywPNGwGFhy6c=; b=h1DseyBuN12DEGU+e/fDRAeZqv
	v6jG30sI1qjbvGV9l1pG0hACUcUjkL30h9vLcAxWX9qBkF1XDdFx3MtLxbTtJiRNXFUQ3VG1mN+yV
	EBrtyZcsSenSQIvn2RH2b+ubppLxa095lP8vIo1RGjEZr++qNUDDiucckl8a4NHCmECc=;
Received: from modemcable168.174-80-70.mc.videotron.ca ([70.80.174.168] helo=chambers)
	by mail.hugovil.com with esmtpa (Exim 4.98.2)
	(envelope-from <hugo@hugovil.com>)
	id 1xb2ur-000000001Ou-0pIl;
	Tue, 08 Dec 2026 16:40:05 -0500
Date: Tue, 8 Dec 2026 16:40:06 -0500
From: Hugo Villeneuve <hugo@hugovil.com>
To: Uwe =?ISO-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby
 <jirislaby@kernel.org>, Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, Kees Cook
 <kees+treewide@kernel.org>, Tapio Reijonen <tapio.reijonen@vaisala.com>,
 Biju Das <biju.das.jz@bp.renesas.com>, Geert Uytterhoeven
 <geert+renesas@glider.be>, Frank Li <Frank.Li@nxp.com>, Myeonghun Pak
 <mhun512@gmail.com>, linux-kernel@vger.kernel.org,
 linux-serial@vger.kernel.org, linux-tegra@vger.kernel.org
Subject: Re: [PATCH] serial: Drop __maybe_unused for device_id array
Message-Id: <20261208164006.fac9f1040a4834ca646b6b73@hugovil.com>
In-Reply-To: <20261208210550.4155398-2-u.kleine-koenig@baylibre.com>
References: <20261208210550.4155398-2-u.kleine-koenig@baylibre.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Spam_score: -2.0
X-Spam_bar: --

Hi Uwe,

On Tue,  8 Dec 2026 22:05:49 +0100
Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com> wrote:

> Since commit 5ab23c7923a1 ("modpost: Create modalias for builtin
> modules") MODULE_DEVICE_TABLE uses the 2nd parameter unconditionally. So
> a __maybe_unused marking of the respective arrays has no effect and can
> be dropped. Drop these markings for four serial drivers.
>=20
> Signed-off-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Reviewed-by: Hugo Villeneuve <hugo@hugovil.com>

> ---
> Hello,
>=20
> there is another driver that has such a __maybe_unused, there is a patch
> for that driver already on the list (see
> https://lore.kernel.org/linux-serial/e9ebc84efca3b347bde38e6134669259eddd=
fbbe.1795601260.git.u.kleine-koenig@baylibre.com).
>=20
> In reply to that Hugo pointed out that there are a few other drivers
> where this fix applies. I found another one, that Hugo missed, probably
> because the array has a different type (struct acpi_device_id[] instead
> of struct of_device_id[]); the situation for that is the same however.
>=20
> Best regards
> Uwe
>=20
>  drivers/tty/serial/8250/8250_tegra.c | 2 +-
>  drivers/tty/serial/clps711x.c        | 2 +-
>  drivers/tty/serial/max310x.c         | 2 +-
>  drivers/tty/serial/sh-sci.c          | 2 +-
>  4 files changed, 4 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/tty/serial/8250/8250_tegra.c b/drivers/tty/serial/82=
50/8250_tegra.c
> index 1e616b6d1a1a..6657375c19c2 100644
> --- a/drivers/tty/serial/8250/8250_tegra.c
> +++ b/drivers/tty/serial/8250/8250_tegra.c
> @@ -170,7 +170,7 @@ static const struct of_device_id tegra_uart_of_match[=
] =3D {
>  };
>  MODULE_DEVICE_TABLE(of, tegra_uart_of_match);
> =20
> -static const struct acpi_device_id tegra_uart_acpi_match[] __maybe_unuse=
d =3D {
> +static const struct acpi_device_id tegra_uart_acpi_match[] =3D {
>  	{ "NVDA0100", 0 },
>  	{ },
>  };
> diff --git a/drivers/tty/serial/clps711x.c b/drivers/tty/serial/clps711x.c
> index f0f19481ce1e..a3f3b304d736 100644
> --- a/drivers/tty/serial/clps711x.c
> +++ b/drivers/tty/serial/clps711x.c
> @@ -517,7 +517,7 @@ static void uart_clps711x_remove(struct platform_devi=
ce *pdev)
>  	uart_remove_one_port(&clps711x_uart, &s->port);
>  }
> =20
> -static const struct of_device_id __maybe_unused clps711x_uart_dt_ids[] =
=3D {
> +static const struct of_device_id clps711x_uart_dt_ids[] =3D {
>  	{ .compatible =3D "cirrus,ep7209-uart", },
>  	{ }
>  };
> diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
> index de8a1f05cf30..ef60d296f7f4 100644
> --- a/drivers/tty/serial/max310x.c
> +++ b/drivers/tty/serial/max310x.c
> @@ -2109,7 +2109,7 @@ static void max310x_remove(struct device *dev)
>  	clk_disable_unprepare(s->clk);
>  }
> =20
> -static const struct of_device_id __maybe_unused max310x_dt_ids[] =3D {
> +static const struct of_device_id max310x_dt_ids[] =3D {
>  	{ .compatible =3D "maxim,max3107",	.data =3D &max3107_devtype, },
>  	{ .compatible =3D "maxim,max3108",	.data =3D &max3108_devtype, },
>  	{ .compatible =3D "maxim,max3109",	.data =3D &max3109_devtype, },
> diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
> index abaab62971b0..352aaaa43070 100644
> --- a/drivers/tty/serial/sh-sci.c
> +++ b/drivers/tty/serial/sh-sci.c
> @@ -3648,7 +3648,7 @@ static const struct sci_of_data of_sci_sci =3D {
>  	.params =3D &sci_port_params[SCIx_SCI_REGTYPE],
>  };
> =20
> -static const struct of_device_id of_sci_match[] __maybe_unused =3D {
> +static const struct of_device_id of_sci_match[] =3D {
>  	/* SoC-specific types */
>  	{
>  		.compatible =3D "renesas,scif-r7s72100",
>=20
> base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
> --=20
> 2.56.0.rc1
>=20
>=20


--=20
Hugo Villeneuve
