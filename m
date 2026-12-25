Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191436;
	b=R9Gsj/6zXrm+epiwA0SzVSJsYchdh2n8t7DThS21cy38LNOH6kFYTsmtD0JGACOzS/J+
	 hQ3GLQ3JZpUD6pi0AzNgxXIcoT3UhL6h9z9WYdQ9pUv9kaxLPgxRVNFFX5+XJZ+qVJmRG
	 GHhbIlqbF7RqN1WdOsyYZYbZVlG+mZgvlSqAFRP9ZONSe+jZkmWWw2nKKXPD92paHP+OD
	 jCH869m9DyBk9cgSCH8kQPs1sW0nyfgUTzPAYOgan9PJiH487OyPE66gkRMPIW0Z+8y5u
	 6fTeS5EMTdBMWANKCYx+8twkUpOYLvu5ivQHHAUZ8hQtCyqxcbTT/jWPRADUJKPkOxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191436;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9K18zFllv9XsSaBEGtL6DE4M3QPlzTB1Q4kKIB1FCCk=;
	b=SDSt+pg5Swp8FeEQ8HlFFoYYmDebWAjh+she7eneoz9Lngv9JTf28zpjYWDmakoJKqnw
	 oU4h/+7ih0aqOVsj3N5qgQIERfm8S5r+ky2nQgjlkNsu7vXEiKW6obOYpUStkDl8WspU5
	 JnmFFwHY37rNFXLlNKHNwBXaKY9O47dbDr9YSB9EofMG/sVlmbaoV4L1E6cIwxQX7UXLE
	 EsiHOOdKZfTaPyY4g6NERCimOquKVYH+e5/HBQQbQqI1Iv92OPq7FU3m5x6FD/aWK2nLr
	 rtr29pyvBkBYNo4lBuWi1DKEwM0ITIQ6S5rA9EXVfy4y1rxlvZL7in0z1Ik0g1Fc87Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eSEB/ztR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB21606A31A;
	Fri, 25 Dec 2026 09:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSEB/ztR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C671F000D9;
	Fri, 25 Dec 2026 09:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798191435;
	bh=9K18zFllv9XsSaBEGtL6DE4M3QPlzTB1Q4kKIB1FCCk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eSEB/ztROW8QHaFGNV6EobV2E1k0JJBkQZcZaNTb7KmE2R1beAzyT7GUzwcwuDuVq
	 8/gZ2L7va3zLSJldUqIzwq8hWEvqPcC+/MMaHW3rzPpv1EOHt5tSblgrY1Xn2tmi8t
	 y9dsDJjL08wBHz/dvy54TcDolK+qhe6sPbewKbPT0iIf9sH2XiRe39mFB0XImGkW+R
	 FoU2jNRolVE3fFa2e912IkEQvInSosRcskKOTcP7ZlssmRSO0C+GciqvMt1Z9gyl+c
	 r+w8Xhe2OVn9HXiljJXAvL0kfjnp60u+TsN+swAEtMxP18/IPucEbqxQKK+ZTXmcU1
	 38IqaKJoxyBTw==
Message-ID: <sashiko-outbox-288113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] i2c: add NXP SC18IM704 UART to I2C bus bridge
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Johannes Schneider" <johannes.schneider@leica-geosystems.com>
Cc: devicetree@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225092235.1647033-3-johannes.schneider@leica-geosystems.com>
References: <20261225092235.1647033-1-johannes.schneider@leica-geosystems.com>
 <20261225092235.1647033-3-johannes.schneider@leica-geosystems.com>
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
Date: Fri, 25 Dec 2026 09:37:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i2c: sc18im704_xfer() skips resync on 1-byte timed-out read
- [Medium] i2c: sc18im704_resync() omits TX flush before timeout sleep
--

commit cad1cf6302f2655f661fee6dac8791e072f7a0bf
Author: Johannes Schneider <johannes.schneider@leica-geosystems.com>

i2c: add NXP SC18IM704 UART to I2C bus bridge driver

This commit adds a serdev I2C adapter driver for the NXP SC18IM704 UART
to I2C bus bridge, along with its Kconfig, Makefile, and MAINTAINERS
entries.

> diff --git a/drivers/i2c/busses/i2c-sc18im704.c b/drivers/i2c/busses/i2c-=
sc18im704.c
> new file mode 100644
> index 0000000000000..60839d95d2a0f
> --- /dev/null
> +++ b/drivers/i2c/busses/i2c-sc18im704.c
> @@ -0,0 +1,505 @@

[ ... ]

> +/*
> + * Wait out the bridge's command timeout, so that the remains of a comma=
nd or
> + * its reply cannot mix with the next one, and return @err.
> + */
> +static int sc18im704_resync(struct sc18im704 *priv, int err)
> +{
> +	sc18im704_arm(priv, 0);
> +	msleep(SC18IM704_CMD_TIMEOUT_MS);
> +
> +	return err;
> +}

[Severity: Medium]
Should sc18im704_resync() call serdev_device_write_flush() before
sleeping?

When sc18im704_xchg() hits a short write because the UART TX buffer is
full, queued bytes from the aborted command keep draining during the
700 ms sleep.  At 9600 baud they can delay or outlast the bridge's
command timeout, leaving it mid-command when the next transfer starts.

[ ... ]

> +	ret =3D sc18im704_xchg(priv, tx, tx_len, rx_len + 1,
> +			     sc18im704_timeout(priv, tx_len + rx_len + 1,
> +					       i2c_bytes, wr_bytes));
> +	if (ret < 0)
> +		return ret;
> +	if (ret =3D=3D rx_len + 1)
> +		ret =3D sc18im704_check_stat(priv, priv->rx_buf[rx_len]);
> +	else if (ret =3D=3D 1 && priv->rx_buf[0] !=3D SC18IM704_STAT_OK)
> +		/* a failed transfer returns no data, only the status byte */
> +		ret =3D sc18im704_check_stat(priv, priv->rx_buf[0]);
> +	else
> +		ret =3D sc18im704_resync(priv, -ETIMEDOUT);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can a timed-out read skip sc18im704_resync() and desynchronize the UART
framing?

If a valid read (rx_len >=3D 1) is delayed past the receive timeout so
only the first payload byte arrives, and that byte happens to equal
0xf1, 0xf2, or 0xf8, sc18im704_check_stat() maps it to an I2C error
and returns without resyncing.

The remaining payload bytes and trailing 0xf0 status byte stay in flight
and get consumed by the next transfer, shifting framing for subsequent
commands.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225092235.1647=
033-1-johannes.schneider@leica-geosystems.com?part=3D2
