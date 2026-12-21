Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879794;
	b=SfXBgecupSpBI/XvWblIFMhwMV/EqJlxY0UiVTkzQQ5aLNY/Ya02MTCh62uuS6Nf/cuW
	 qYRJ6UwDV1vPFyPfsB+w7MWLI8MfJ23pq7miA96q+Vr8pTAY+ARoev3aNM60VeOjS3Pd1
	 qUY/dsuQsA64fqmu5mI1xM1o3bSIiuf/HccLBmaiM+CoaXZ5fXyfSuEQkRBDxF4XRRN9g
	 Di0Q0X0leXbN8lxXwLcukBvWA7k7SZ660PAYnKJp/5Fd6OUarppJywKWQWvtv8wDghR9B
	 84/HJx+HJna3Sw62s/0FoJM5kGFbSJ6GA/g8s5UsPqRC6PcQK1MT/oPx8Xpy4cEYLSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nwqlen2ZRn0KSdP/JFL25fozEB2shNh2N5hlaDYWnkQ=;
	b=mTg8wLrwYMY71O+seSyb/fua3jk7dnYpGFfHFuQSfy72skNaaYpw3GEV7wEBW43ObtOZ
	 fTS/g5dWk9rBeC4efhDnRWMMCFI3OqpVUhBZEEKNgmkIx7tD67JHIZk+IRJaG6Fdh5fa6
	 N2WEB/Lp7F0GzkcliC5WO2GBLbCeRO0SmMba+szI4DUaikRRbQrl7ge+153B+PGXK1zgJ
	 Pk1Ewvb/e2sA2xX1WzX8hENGWhnhsAUzAlLh6GAYxuL7gToftwpQGab3jbqnvFQuq+ovL
	 IVgxTgf4xiW9oafzNrYDamaoWwHNwncTnI9vpm0mcFU+fU0P9QYT3v5Lj9EriTNyTEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTAGaXdr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C276075ACD
	for <linux-serial@vger.kernel.org>; Mon, 21 Dec 2026 19:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTAGaXdr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA4E61F00AEB;
	Mon, 21 Dec 2026 19:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879793;
	bh=Nwqlen2ZRn0KSdP/JFL25fozEB2shNh2N5hlaDYWnkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QTAGaXdrZPZd1oCSj4KvCNuOd733ymXWhCwV2aINdckbOkQqHN6zXYL23/YlEgnkL
	 DjX6/TGgIMapueuZAVhOpPTJhkjcIpWo/5ri60RHV0eT1RPALWQm4/EviBlbHgQdUt
	 Pewfh8yN8Uj86Oo/qFNXwVT1lI2wZiMYxN5aowE7RZpIJpLaPbCDMUP8iMzHtH5m7v
	 /gJq+jSe+tzcUDmnWWlA+T0tRpY3O3LHiv982wPMCp+8pKaCQLsMShsTXpTwugmdd4
	 a3od0D9dNW5b+8LZ0LJOPiXFkcvpyTTAkdCKpsGDmIuFW5ZmfFYAOKtS8CI/RJMos1
	 4v3jqErntZBbA==
Message-ID: <sashiko-outbox-282684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] serial: 8250_dw: Add device HID for
 AMDI0021 AMD UART controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261221171316.1184659-712-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-712-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:03:13 +0000

> From: Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>
>=20
> [ Upstream commit 22a4e56a37c8b8badb325a55e72d626399070ffe ]
>=20
> This ID is found on AMD V1202B.
> Like the AMDI0022 [1] this one works with the same match and the existing=
 driver.
> Tested with a loopback cable.
>=20
> [1] commit 3c35d2a960c0 ("serial: 8250_dw: Add device HID for new AMD UAR=
T controller")
>=20
> Signed-off-by: Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>
> Link: https://git.kernel.org/torvalds/c/3c35d2a960c0 [1]
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> Acked-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
> Link: https://patch.msgid.link/20260813-b4-raven-ridge-uart-v1-1-fae44241=
6ba1@beckhoff.com
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-712-sashal@kernel.org?part=3D1
