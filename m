Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238517;
	b=zR0DAGU9hkhACCwTe5POz8CsoK9S3I2cgUKWTxUYwl1jwyqz360DdSmrTwKwFKuSsQEN
	 9NL5ku6NpyJehI/5DASG8slUiMKgLy7EyeNqGqjukT8DQN53wPApoJlJFAPTWWLKyiYvL
	 7T+qE/vJPAlJYb7GjecHW9Ejm9lWSayCFYOrUAysXzbVv9m0xtM5WniQYuNude+p9yirb
	 xhIq3gF5EMw1eRybU0haeUxGNqKWY1U+dAFy/fomP/0QaOa034DW8uNGrNPmlsEMZGBOv
	 gi+x3KkCFsAKajJsebMdc/BhG1od9AZrP4eCOgcxmQ74oNSMgpsniaHlKRffgv32B1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+tPxgkExSfiaEXEJlSa5eW38JoDDUSu/1V83mQJ5y+I=;
	b=ln4F3Md5ZAXt5zOdzJyPs1aMD9svNml6Ltm/IXxC0edU5U9mUy62fxnuI2Sf3cI0q0in
	 4YtOQ8LeTHNKiMKqj1wewTbw3+7azHrfv3kdieWn5A2vnddAM7p+oseaxw4Md8we81Y4R
	 8tURuGF1+NWG2/HAsMV17Q6ejxu9GV6vusG8gXbIK0jpUI+LZvEyUzeS2FVoIe549xCGm
	 AvXDMYR/xUlsfEoG+cTg9elUNwVRLhFPG/b9BYx2lw+kEmgS41M2tgi9GjpkGV9YoPjdH
	 CPweeBi/eaUPxI/dT/GKS4GLXxrVL8FM9KcwqraxnWyPRPAblaiNiIWnqF+YT1VNygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dm7QV4UN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EE1606A32C;
	Mon, 14 Dec 2026 08:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dm7QV4UN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BF701F01563;
	Mon, 14 Dec 2026 08:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238516;
	bh=+tPxgkExSfiaEXEJlSa5eW38JoDDUSu/1V83mQJ5y+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dm7QV4UNpBhbNyHdBJczwYBVHelQOx7Ijq0UXbUt7r8+jdUHZAD8HWdl3P3KdaPXy
	 tYUWHxwEkxWgyM/jae4akJaQMDie8uZ9KErsJKlLU/cpWotS19QWKP0qKD8cqmqUER
	 WoAwyHemDgNO9SXTJKjQO6ETHHJjdmQC+Stfx2uplzVefxkq6IuX8O9TpE1EsHWxsI
	 iO2EHbrufPcxJP2mD8Xk927Y0uOFgWHbJe7KNoO/4d+f1edJQ3O75XTOofWEKtzFxr
	 7+uXbTxqKWQF8xEfef3YwoZObkJZIUkA5V/zzg+hkMHjawGAgq+HJBIf+gormbN7fR
	 qW6moz6YG5ILw==
Message-ID: <sashiko-outbox-268164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 06/12] serial: 8250: expose RX trigger controls for
 custom callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-6-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
 <20261214-submit-h616-uart-fifo-v1-v13-6-e5ffcdff34d8@gmail.com>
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
Date: Mon, 14 Dec 2026 08:55:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: 8250: register_dev_spec_attr_grp() exposes attr for
  PORT_UNKNOWN
--

commit 76b34d981cb3b7c2398e0f302a2088ec1a7e4e45
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: expose RX trigger controls for custom callbacks

This commit registers serial8250_dev_attr_group in
register_dev_spec_attr_grp() when a port provides both get_rxtrig and
set_rxtrig callbacks, even if its port type has no static rxtrig_bytes
table.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 9aefdd2272519..d01e756cb521f 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c
> @@ -3121,7 +3121,8 @@ static void register_dev_spec_attr_grp(struct uart_=
8250_port *up)
>  {
>  	const struct serial8250_config *conf_type =3D &uart_config[up->port.typ=
e];
> =20
> -	if (conf_type->rxtrig_bytes[0])
> +	if (conf_type->rxtrig_bytes[0] ||
> +	    (up->port.get_rxtrig && up->port.set_rxtrig))
>  		up->port.attr_group =3D &serial8250_dev_attr_group;
>  }

[Severity: Low]
Can this expose rx_trig_bytes when up->port.type is PORT_UNKNOWN?

When autoconfig() fails in serial8250_config_port(),
serial8250_release_std_resource() frees the port resources and clears
port->membase under UPF_IOREMAP before register_dev_spec_attr_grp() runs.
Previously, PORT_UNKNOWN had rxtrig_bytes[0] =3D=3D 0 so no group was attac=
hed.

Because serial_core_add_one_port() still registers the tty device for
PORT_UNKNOWN, sysfs accesses to rx_trig_bytes will invoke the custom
callbacks on an unconfigured port with released resources.  Checking
up->port.type !=3D PORT_UNKNOWN would preserve the existing behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-submit-h61=
6-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com?part=3D6
