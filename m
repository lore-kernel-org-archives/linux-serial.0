Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112936;
	b=E17Sx9/rfPWbeUeEa9Y90uAT/qDJymDakEUQuzcilgBWtU1le1ijovZnSoaF8EeqnfQS
	 2H2f+K2i3yOHwbe6JCHbdn0rxL1Xw64OGYMnHu+lEjA6whk1LfxlRwlLyxFFvtX22rZ2R
	 6N7L7+02Tq5E4ekvig32j9AXcuKy+SQLY/HMJgBrxVoD/IiVPi0ehikfEQvx2niC14M6k
	 WPsYDZINlB9lTmegZK/08EjMMZtn6b83W8WRuOYlxt86t+f6udYrKIaaBJMlAg72BH+sj
	 AKBmBLqs+u/DK1YxYjdakSj2MEA+emtzu84cMMItL7jfaq7x3A1quSLMJsnSSRHYZ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ftw2vKoChQMhCuJzJrrWlPlkasjN7qv3ljoR2p7s3ss=;
	b=N99DhI3sGn98BYS/vfm0WbX/CpbB7nPKpcCTUYu8rFrxeH7COJcCI7igjTLBLoaIOBv0
	 EEHsULYyilMi9TLSf5awTw/kgLTWFVPoqgkOGwgpnyzC96fE/KwnRS1htBxKMP45oeAs2
	 kZwdgBtqAi27qE44NwP3Ep3TYE3uVO0oEkPp2Ttcc0q1IpyPdyC6y0YSJCs9JKTP1nykw
	 N/4tQZZDdkDiv7qXc/Kn1zdLi7pQMZltJ9DJqRTUnLqY3Hz7pIg2EQ68UaHYYxMuqhFkO
	 OIdKaaIM/AvGEXlA/6Qq+yrrjhhuL58tWGd+U/2nccbM8WNw/7U9xr0qaMMcvGwf5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBZfmGuH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4C2606A325
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 08:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBZfmGuH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 834B31F00897;
	Tue,  1 Dec 2026 08:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796112935;
	bh=Ftw2vKoChQMhCuJzJrrWlPlkasjN7qv3ljoR2p7s3ss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gBZfmGuHmfnL6cC0ebWmzaS0awEGxRHln/Jaz2pjRkqFuv2+TFQnXwaTvhn7wrWfj
	 +Gx/ZFST5guiEA4hjPgIdz7vJtAxDbmwB6D/EhpMOrtgyMr20WUD7ezZL5gBqlPVtd
	 295TI8iGfXwPsZmznVQlfixv6Z6JvP23tY9aDwKdKikpB4ponZlLhsPPcZUkhKEgLu
	 NFpDDo8yl3Qttn6QJAeUedl5/16OZKtxzUzaec4O+EER3vgiHj/QW1c2sw9W6KApFX
	 fasBVWdOJkht2t2GVEHm+Xqj1SWeIYNGuetTjQnGUJPv7ngRyJbiBvSV3mErzW0/cD
	 Ma5ZhIf89iyTw==
Message-ID: <sashiko-outbox-242821@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dt-bindings: serial: Move rs485.yaml reference to
 serial.yaml
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261201-pl011-rs485-v2-1-35dd1fdf6d97@gmail.com>
References: <20261201-pl011-rs485-v2-1-35dd1fdf6d97@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 08:15:35 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> From: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
>=20
> RS-485 support is not specific to a particular UART. The rs485.yaml
> properties describe the transceiver attached to the UART and how it is
> wired, so a UART binding should not need to opt in to them, whether its
> driver supports RS-485 or not.
>=20
> Reference rs485.yaml from serial.yaml and drop the now redundant
> references from the bindings that included it next to serial.yaml.
> UART bindings that reference only serial.yaml, such as arm,pl011, now
> accept the RS-485 properties; dtbs_check rejected
> linux,rs485-enabled-at-boot-time on the PL011 UARTs of a BCM2711 board
> used for RS-485.
>=20
> Signed-off-by: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-pl011-rs48=
5-v2-1-35dd1fdf6d97@gmail.com?part=3D1
