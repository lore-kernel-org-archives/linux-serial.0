Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008614;
	b=fNBBw9B1kPgETg5vDQ1LQtO/fz34rDdKiPIdF6IZhTEBRdsT50EDM7nZqSkO58jXHMUn
	 6Hv9yiKGUD7icNpcplcN6OxEPwUjoDlwktO2oRQyevUFwG5UqHFF/77cBLzpA4+1rxMl9
	 C2NAFfTTDTxtEDXUCAlGT/E83w7DD/f8MIB1YRwQTMWxrh2pTKBvXYnzEV+u0E3Wy1ZSn
	 mEAdr+qCEmBjVmfST4lVoOuHb3CopEac6fSewgER8ZXLSfiQrZFMs0CQ26DWPVQuzqklj
	 osOU8g1+RUsI62an2wC+T57WPT6IkEOJgJ854Rr/lDMylKKu/4eJY/30PMfk6TPmxOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008614;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D8nbslelaXAeXMd9QXnKummIOH7/WWbtjmgbiPnHm8U=;
	b=aUnQQu3/9X9GAzUTQNJ8Q5QgMykg9VTpB3gT4+uR4Z0pNezBm/ddyR5Qj3KXH6YFfIj7
	 d2nDMjokY8S5mioM4yxjk8rgtwtE4xPShZBvuZGewUVhEPWaKUBPDQRUBrxBeJ3hMswpE
	 RvjqefB/l/x4ADht8PB87iXNPI0eofhnPPPulhRdzDSqWdxeTeGVaGf1t/v9AB2jvrTRv
	 uSHqZ4PlTYv1qXxlsDxwcz0hGn0z/9e2+OzbNXm7rLzrB541avNxBGkKb6wk84fvcH9f2
	 4RSVG4rbtAgIt24hIRkvc7KPRvvVecjs+kaPeqBu1uN+jzf/xXBw28qIbYuaWc9JR4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvO9gGEx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8199F606A31A;
	Wed, 23 Dec 2026 06:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvO9gGEx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16E01F000D9;
	Wed, 23 Dec 2026 06:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798008614;
	bh=D8nbslelaXAeXMd9QXnKummIOH7/WWbtjmgbiPnHm8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dvO9gGEx84YoOVX5OwGsWYiYXlUj4cjPOq1Sj8qpvU3r4LtDnizqYdRNC3GMIJODm
	 y/gf0UEU55myAWU89O0UeA7cwCxcnRwvhvb///SQg8P2YVu84rpGhaMvmv2secGOiz
	 B57JC6jZtgvSJAaAfXB4fSgB1BjqJ91g8uiCXz+pcs+6mV9/OiTQLHNU9Ws+BWy0dw
	 RC54fHgpqfGk2+XcUbY+b71hxsFlgXq0aiwgKQJhbWWVzvGxFnNC6YXRS/P+WO1nt2
	 Gw0feRsoIMqfaYdXtJQtKgxFYUAY46Y6AsU/h0vz3RfmpCo2cDvV/9MvYZCnjSkZrd
	 QOwWlu/QlFO1w==
Message-ID: <sashiko-outbox-285666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] i2c: add NXP SC18IM704 UART to I2C bus bridge
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Johannes Schneider" <johannes.schneider@leica-geosystems.com>
Cc: devicetree@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223063303.990787-4-johannes.schneider@leica-geosystems.com>
References: <20261223063303.990787-1-johannes.schneider@leica-geosystems.com>
 <20261223063303.990787-4-johannes.schneider@leica-geosystems.com>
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
Date: Wed, 23 Dec 2026 06:50:13 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] i2c: sc18im704: missing timeout recovery on EPROTO in
  sc18im704_xfer()
- [Medium] i2c: sc18im704: sc18im704_xfer() sends up to 259 bytes into
  256-byte FIFO
- [Medium] i2c: sc18im704: reset GPIO not reasserted before vdd disable
  on teardown
- [Low] i2c: sc18im704: commit message describes unimplemented GPIO
  writes
--

commit b3ce091071472368ad573476b8347f7f283bba01
Author: Johannes Schneider <johannes.schneider@leica-geosystems.com>

i2c: add NXP SC18IM704 UART to I2C bus bridge driver

This commit adds a serdev driver registering an I2C adapter for the NXP
SC18IM704 UART-to-I2C bridge, along with Kconfig, Makefile, and
MAINTAINERS entries.

> Register and GPIO writes end with a status
> read, so they have taken effect when they return.

[Severity: Low]
This commit does not implement bridge GPIO support or bridge GPIO writes;
sc18im704_send() is only called from sc18im704_set_i2c_clk(), and bridge
GPIO support is added later in commit "i2c: sc18im704: add GPIO support".
Should the mention of GPIO writes be dropped from this commit message?

> diff --git a/drivers/i2c/busses/i2c-sc18im704.c b/drivers/i2c/busses/i2c-=
sc18im704.c
> new file mode 100644
> index 0000000000000..f877a310d5da1
> --- /dev/null
> +++ b/drivers/i2c/busses/i2c-sc18im704.c

[ ... ]

> +		/* START, address, length, data and the final STOP */
> +		if (tx_len + 3 + (rd ? 0 : msg->len) + 1 > SC18IM704_FIFO_SIZE ||
> +		    rx_len + (rd ? msg->len : 0) > SC18IM704_FIFO_SIZE)
> +			return -EOPNOTSUPP;

[ ... ]

> +	tx[tx_len++] =3D SC18IM704_CMD_STOP;
> +	memcpy(tx + tx_len, sc18im704_stat_cmd, sizeof(sc18im704_stat_cmd));
> +	tx_len +=3D sizeof(sc18im704_stat_cmd);

[Severity: Medium]
Can sc18im704_xfer() overflow the bridge's 256-byte UART receive FIFO?

The bounds check above only accounts for the I2C frame up to
SC18IM704_FIFO_SIZE, and sc18im704_quirks.max_write_len allows 252-byte
writes.  Appending the 3-byte sc18im704_stat_cmd then sends up to 259
bytes in one unthrottled serdev_device_write() burst with flow control
disabled.

At higher baud rates such as 460800 baud, all 259 bytes arrive in ~5.6 ms
while the bridge is still executing the write, overflowing the FIFO by up
to 3 bytes, dropping the status read, and failing the transfer with
-ETIMEDOUT plus a 700 ms recovery stall.  Both this check and
sc18im704_quirks.max_write_len should reserve sizeof(sc18im704_stat_cmd)
bytes within SC18IM704_FIFO_SIZE.

[ ... ]

> +	ret =3D sc18im704_stat_to_errno(priv->rx_buf[rx_len]);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Should sc18im704_xfer() sleep for SC18IM704_CMD_TIMEOUT_MS when
sc18im704_stat_to_errno() returns -EPROTO, as sc18im704_read_stat() does?

sc18im704_xchg() only performs that recovery sleep when ret < rx_want.  If
a stray or stale byte precedes the reply (for example on a write-only
transfer where rx_want is 1), sc18im704_wait() completes with
ret =3D=3D rx_want and skips the sleep.  Returning -EPROTO immediately then
leaves the bridge's actual reply in flight to desynchronize the next
transfer.

[ ... ]

> +	ret =3D devm_regulator_get_enable_optional(dev, "vdd");
> +	if (ret && ret !=3D -ENODEV)
> +		return dev_err_probe(dev, ret, "failed to enable vdd\n");
> +	/* a supply just switched on: let the power-on greeting go by unread */
> +	if (!ret)
> +		msleep(SC18IM704_STARTUP_MS);
> +
> +	reset =3D devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
> +	if (IS_ERR(reset))
> +		return dev_err_probe(dev, PTR_ERR(reset), "failed to get reset\n");

[Severity: Medium]
Does teardown leave the reset pin deasserted when vdd is disabled?

sc18im704_connect() deasserts reset with gpiod_set_value_cansleep(reset,
0), and no devm action or remove callback reasserts it.  On driver unbind
or probe failure after that point, devres releases the reset GPIO without
changing its driven level and then disables vdd, which on boards with an
active-low reset-gpios and switchable vdd-supply risks back-powering the
bridge through its input ESD diode.

Acquiring reset in GPIOD_OUT_HIGH before enabling vdd and registering a
devm action to reassert it would keep power-down sequencing balanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223063303.9907=
87-1-johannes.schneider@leica-geosystems.com?part=3D3
