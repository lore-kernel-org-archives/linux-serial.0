Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008310;
	b=P3AcqdwloEl+gWtqKWi5i1q9MWHx2IUcJNLg5nJbugI1i4v/huWSoprsYOmv+GmnFuHy
	 1NA5sYufmEG+EUIE2NqNWDxagliW9XaoeJDSWH+6IWxNrLDRzyKg4vSONdKt0iaHduV5V
	 ISkhVx8/fw0O7h0x5g9JrFdEw9CxF8z/y+ePwJDMpWj9fTQMbjpzh3pvFeX1BRiGMGU11
	 lWnBqfaWDh3+1uLVAKv14aN2ziMRTTXEyRMWnzw5ffcag4NYN/o3JTALbuN8WJ1+4rOy9
	 5vxh2R+3VDgAVewTh7ZpKtdHUxEzRwzEtF5LTUwMe/DigsYDbfUo32EBcYhwEWVXL7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VwHUlIm1VmGZZfK6CKMcWGQxLqkgfgaAILKxrWo+Ydw=;
	b=F76xmpBv1A3DSh+1QQiy9tImoi8kZyOvx8nNL4gtuDc9QB8evoaBLQhxIvp2jU+P1W50
	 b8XhhrrC8z2nsvR6ZDOOROdYJSaNmDb73yOdjmvrZEgFvxKnzta0PQx8T6LMk1vTjuEDW
	 XEeTfrgEvjnnC0SIxFQtJnstJx4P6Y7PWoESyYDhcPHbStg8knDcnRHTszRjbWcgBZQPL
	 Qhaa9pMy4xH5OLSyp2XsMvbRv+gH02ZCCcSYaTcwCGoFtEojcbTH1fHp/Qydf5eVlg4+t
	 6TnnK4VexC8aKuVp5wqwx9wgtf0U/exO1FKyWPGpRUAfzTIA/xkDAovpLy+maLLaI0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ves/Q9O0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5F7606A680;
	Wed, 23 Dec 2026 06:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ves/Q9O0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB7221F000DA;
	Wed, 23 Dec 2026 06:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798008310;
	bh=VwHUlIm1VmGZZfK6CKMcWGQxLqkgfgaAILKxrWo+Ydw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ves/Q9O0QmyQAxi0ShJocTTV7+Yv3iGoolpWp4SSRoV07+/pof3UNbfcprTx7yGQ7
	 1Cd2FgfymltBSRJJwtv/xwA9DExjl1DVTV8pMYajL01YHbhGZe7Bl+lbSamU7pLddF
	 OxbPBXNEIcsYYTAvpy/o+Fm441xrETz7owVcRakbXbkLOUyxVAg33cIOJ6rqVs1cYM
	 ZOwEAkPsRwv9M0brDtb3xVrTOPIvot5Nn5xfA6uFKbtGawrvVa9mlc73In3f2K5G0S
	 e6xCrMWMTuwKUb1NXA+iKy+iY6whB6wl3fWsa87FVXtGZQpSS93FLZB7/VKgURRF+O
	 fDQCgdkdk3UPA==
Message-ID: <sashiko-outbox-285661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] i2c: sc18im704: add GPIO support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Johannes Schneider" <johannes.schneider@leica-geosystems.com>
Cc: devicetree@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223063303.990787-5-johannes.schneider@leica-geosystems.com>
References: <20261223063303.990787-1-johannes.schneider@leica-geosystems.com>
 <20261223063303.990787-5-johannes.schneider@leica-geosystems.com>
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
Date: Wed, 23 Dec 2026 06:45:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i2c: sc18im704: GPIO shadow registers desync on
  sc18im704_send() error
- [Low] i2c: sc18im704: I2C status heuristic skips drain in
  sc18im704_gpio_init()
--

commit f0147a1b41e15b23747dd8b751014f2615e503a6
Author: Johannes Schneider <johannes.schneider@leica-geosystems.com>

i2c: sc18im704: add GPIO support

This commit registers a gpio_chip for the SC18IM704's eight GPIOs,
shadowing PortConf and IOState registers and serialising I2C and GPIO UART
accesses with a mutex.

> diff --git a/drivers/i2c/busses/i2c-sc18im704.c b/drivers/i2c/busses/i2c-=
sc18im704.c
> index f877a310d5da1..0b5fc7ed1a1e1 100644
> --- a/drivers/i2c/busses/i2c-sc18im704.c
> +++ b/drivers/i2c/busses/i2c-sc18im704.c

[ ... ]

> @@ -309,6 +333,187 @@ static const struct i2c_adapter_quirks sc18im704_qu=
irks =3D {

[ ... ]

> +static int sc18im704_gpio_write_port(struct sc18im704 *priv, u8 out)
> +{
> +	u8 cmd[] =3D { SC18IM704_CMD_WRITE_GPIO, out, SC18IM704_CMD_STOP };
> +	int ret;
> +
> +	ret =3D sc18im704_send(priv, cmd, sizeof(cmd));
> +	if (ret < 0)
> +		return ret;
> +
> +	priv->gpio_out =3D out;
> +
> +	return 0;
> +}
> +
> +static int sc18im704_gpio_write_conf(struct sc18im704 *priv, unsigned in=
t off,
> +				     u8 conf, u8 out)
> +{
> +	unsigned int shift =3D SC18IM704_GPIO_SHIFT(off);
> +	u16 gpio_conf =3D (priv->gpio_conf & ~(SC18IM704_GPIO_CONF_MASK << shif=
t)) |
> +			conf << shift;
> +	/* the output latch is written before the pin turns into an output */
> +	u8 cmd[] =3D {
> +		SC18IM704_CMD_WRITE_REG,
> +		SC18IM704_REG_IO_STATE, out,
> +		off < 4 ? SC18IM704_REG_PORT_CONF1 : SC18IM704_REG_PORT_CONF2,
> +		off < 4 ? gpio_conf & 0xff : gpio_conf >> 8,
> +		SC18IM704_CMD_STOP,
> +	};
> +	int ret;
> +
> +	ret =3D sc18im704_send(priv, cmd, sizeof(cmd));
> +	if (ret < 0)
> +		return ret;
> +
> +	priv->gpio_conf =3D gpio_conf;
> +	priv->gpio_out =3D out;
> +
> +	return 0;
> +}

[Severity: Medium]
Can priv->gpio_out and priv->gpio_conf get permanently out of sync with the
hardware if sc18im704_send() fails?

sc18im704_send() sends the write command first and then calls
sc18im704_read_stat() in a second exchange.  If that status read fails (for
example, -ERESTARTSYS from serdev_device_write() on a signal), the bridge
has already applied the write while the shadow fields keep their old values.

Because those registers are only read once during probe, subsequent
sc18im704_gpio_get_direction() calls will report stale directions and later
read-modify-write updates on other pins will silently revert the changed pi=
n.
Marking the shadow state dirty or re-reading the registers on error would
avoid this.

[ ... ]

> +static int sc18im704_gpio_init(struct sc18im704 *priv)
> +{
> +	static const u8 cmd[] =3D {
> +		SC18IM704_CMD_READ_REG,
> +		SC18IM704_REG_PORT_CONF1,
> +		SC18IM704_REG_PORT_CONF2,
> +		SC18IM704_REG_IO_STATE,
> +		SC18IM704_CMD_STOP,
> +	};
> +	struct device *dev =3D &priv->serdev->dev;
> +	struct gpio_chip *gc =3D &priv->gc;
> +	int ret;
> +
> +	ret =3D sc18im704_xchg(priv, cmd, sizeof(cmd), 3,
> +			     sc18im704_timeout(priv, sizeof(cmd) + 3, 0, 0));
> +	if (ret < 0)
> +		return ret;
> +	if (ret !=3D 3)
> +		return -ETIMEDOUT;

[Severity: Low]
Could a 1-byte short read here skip the timeout drain in sc18im704_xchg()?

This is the first non-I2C caller of sc18im704_xchg() with rx_want > 1, and
sc18im704_xchg() treats a single received byte as an I2C status byte:

drivers/i2c/busses/i2c-sc18im704.c:sc18im704_xchg() {
	...
	err =3D ret =3D=3D 1 ? sc18im704_stat_to_errno(priv->rx_buf[0]) : 0;
	if (ret < rx_want && (!err || err =3D=3D -EPROTO))
		/* let the bridge time out the command and drop its late reply */
		msleep(SC18IM704_CMD_TIMEOUT_MS);
	...
}

Because byte 0 here is PORT_CONF1, valid register values of 0xf1, 0xf2, or
0xf8 match I2C error status codes and skip the recovery sleep, leaving the
remaining two reply bytes in flight if the read times out after the first
byte.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223063303.9907=
87-1-johannes.schneider@leica-geosystems.com?part=3D4
