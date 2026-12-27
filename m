Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798375330;
	b=4GII2ecJ4hfCDDKRjgImcWrP7VnfdQkOtoNyVu4FmcSETcC+ME/xx42sM10bKLiMGsT5
	 G6PAkELe5u09Gtz+XRiduiaVx+MqlPpPtHDi0ksM4A46aJC8FU5W62Ltzjl6YMuT7SzpM
	 4hGdqEcLXjlWnNSVfG3+7xBuIlwW79uS8qVBA/J8pwdh7mowwHW/o+oTOGIM+COf4LbFS
	 ISslUaAkfspDrACy4oeRZj4r8p8s84OYyVmd05EOGdl24FHXBL8zwDVfgX9Uwjx2bisij
	 7/nLRovAGpSBOUEYHfpD64El6s5bVKryMyshBKXOnz9Es3IS62TxZ/X6jJE4BZyEyvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798375330;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A4bPLItiGFXmUlTF4HHaR4yy6vQjCodYgjKsCJSr+eg=;
	b=uiVKEi6WK+ChoE5FTXfHIiP8sY2NIbqTKOnG3v8wWltJbthTX2uH0ToKkbLRmMqgHnxr
	 ozV6WXpJOUa7cU1OSTFCMaKOAKZjVhDHJ2MeZK/WXg3K/EoONhaim2RE+Pi54RHa1G14N
	 uuS2R+AlfGf6nQZ33kqdlXeu4dktM1iwrDSIUSrc/D/ERtNwwusvZ9ZIqzst0hfyhfFFS
	 TUm1FI3dP8kDXU++y+vxpyspearbqJU32FDrIOnM5+V1z4lsiWlyZ2dPex3kE6Se1RHV9
	 sH44jvwPjEEIyq94a39ZjIFLSgFwsz3tqXhn615r2DHoaQ0//RhOHgKEsfsNx6s1LqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1eHCBMd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE9F606A31A
	for <linux-serial@vger.kernel.org>; Sun, 27 Dec 2026 12:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1eHCBMd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CB9A1F000D9;
	Sun, 27 Dec 2026 12:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798375330;
	bh=A4bPLItiGFXmUlTF4HHaR4yy6vQjCodYgjKsCJSr+eg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g1eHCBMdkTzdmq6z4v62en6tSeor8Bd3IZXqClF9pIzej5dDbTh81KaxMapCiI4e/
	 Tb1uYsspnKUyd8bY5pP4EYjvkh2yiIffLbT3Au6XBNeiUJU5D8yhG5710MfDuSaU05
	 73RmjCiltDiIIW5M6utiK7W4buQXmCwR7bPuYKKFcYNM5dQN/2PQuVOJ+T5WV0K0d+
	 Lsr0AwPeYuz+mLdUEXoPYnr8n+Hysq/Kg8Mn0aIHlTrM+h5Usk8TANnxCiKBbePrgV
	 6kJKva4VAEQrZn/PTHQxes+1W8kkEDpYw0k9o9uAKoEaCn/mOcNhKBSbD4440H+eHQ
	 h10ACifjoUeYg==
Message-ID: <sashiko-outbox-289579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: serial: samsung: Allow baud rates up to 4 Mbaud
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammed Benachir" <hacenbm144@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261227123318.615-1-hacenbm144@gmail.com>
References: <20261227123318.615-1-hacenbm144@gmail.com>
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
Date: Sun, 27 Dec 2026 12:42:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] tty: serial: samsung: div-by-zero/underflow in
  s3c24xx_serial_getclk()
--

commit ec34798dac700cc4eea4da78031d28d20fe03360
Author: Mohammed Benachir <hacenbm144@gmail.com>

tty: serial: samsung: Allow baud rates up to 4 Mbaud

This commit raises the maximum baud rate passed to uart_get_baud_rate()
in s3c24xx_serial_set_termios() from 3 Mbaud to 4 Mbaud.

> diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsun=
g_tty.c
> index 7ce8f2f993e21..285e2b9665ebd 100644
> --- a/drivers/tty/serial/samsung_tty.c
> +++ b/drivers/tty/serial/samsung_tty.c
> @@ -1485,7 +1485,7 @@ static void s3c24xx_serial_set_termios(struct uart_=
port *port,
>  	 * Ask the core to calculate the divisor for us.
>  	 */
> =20
> -	baud =3D uart_get_baud_rate(port, termios, old, 0, 3000000);
> +	baud =3D uart_get_baud_rate(port, termios, old, 0, 4000000);
>  	quot =3D s3c24xx_serial_getclk(ourport, baud, &clk, &clk_sel);
>  	if (baud =3D=3D 38400 && (port->flags & UPF_SPD_MASK) =3D=3D UPF_SPD_CU=
ST)
>  		quot =3D port->custom_divisor;

[Severity: High]
Can raising this global limit to 4 Mbaud trigger a division by zero and
an unsigned underflow in s3c24xx_serial_getclk()?

drivers/tty/serial/samsung_tty.c:s3c24xx_serial_getclk() {
    ...
	if (ourport->info->has_divslot) {
		unsigned long div =3D rate / req_baud;
		...
		quot =3D div / 16;
		baud =3D rate / div;
	} else {
		quot =3D (rate + (8 * req_baud)) / (16 * req_baud);
		baud =3D rate / (quot * 16);
	}
	quot--;
    ...
}

Apple S5L UARTs (s5l_serial_drv_data, where has_divslot is false) share
s3c24xx_serial_set_termios() and use a 24 MHz baud clock.  Requesting
B4000000 via TCSETS from an unprivileged user with an open tty computes
quot =3D=3D 0, dividing by zero in rate / (quot * 16).

When division by zero does not trap (as on arm64), quot-- underflows to
0xffffffff and gets written directly to S3C2410_UBRDIV.  On has_divslot
variants clocked below 64 MHz, div =3D rate / req_baud falls below 16 and
hits the same quot-- underflow to 0xffffffff.

Deriving the uart_get_baud_rate() upper bound from the port's available
baud clocks (max_rate / 16) and skipping candidates with div < 16 or
quot =3D=3D 0 in s3c24xx_serial_getclk() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227123318.615-=
1-hacenbm144@gmail.com?part=3D1
