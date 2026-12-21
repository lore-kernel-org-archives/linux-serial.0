Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880044;
	b=0UlYLciMzmq1f4AzrPNyTsAdFlwu434yYboW50ii8z9Z0L62KE+34vpvy9ZgN+8YtiJ/
	 /qW3CtDOZm3M60zOCrrVDm280iiFRZ3JdohdN48cwSvpTGQFCh8MJfkLPd2zMBQO7x3GP
	 oOQqD+xsS1nGq2/cu4r3ZQM8T50PbisqLmlHpb1tcODGu7alwUiku1PgnGylZTEZ4uF8r
	 Tsa3T5CzSPPngdfifU7CWS0Lsdn7f3k+myc5k7/D8r2of3Crfb13Bw39xiFZ8geiDs+4y
	 EyOTwSei7HEEV6NccnTQ1UDflbdwURCagEjDqfcsIlrG8zu9nBYuRCa+4lp5q6DJoyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xz+lr4tyb727UzR0nAeOWMNMJeHdDGpxX5Ik5yhgTxY=;
	b=noa67rCmnUpk18RmfhVWV6IWVPLQUEFUGnqyIJHXI0TbjMMFjTNlsq+H92o77x/Qpxw8
	 E330R0VW85CV7pG66Izoy/upeyc4JYLDcV7M8qKBsgAGau+2tjgOa1HPyuRDGQ1gCOGM6
	 POPpXV9/MM4UGnIE2Sa58tqOCRGKl+/lw6N180LuyV0TC+L3sySnh4HahAUTt0mfY+0BY
	 coJuTMbJTLYPjZLxv0jyj77bA4pHb3pKaCH2zNgLnrlUoBxJQvbLAIGAUXUTOPpctaQbV
	 c0ti18Ch6UzgUqeL7DfrJNeWrLENjYmOLHI++52tG9r5Sn8WbN6p9k/Y/dgodsORIGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYO7Vcbm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F308606A685
	for <linux-serial@vger.kernel.org>; Mon, 21 Dec 2026 19:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYO7Vcbm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70831F000DA;
	Mon, 21 Dec 2026 19:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880044;
	bh=Xz+lr4tyb727UzR0nAeOWMNMJeHdDGpxX5Ik5yhgTxY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fYO7VcbmSTx4w/Nf12Fm2ZUPSYwNfDBreSRnvHM7iGdkwzmaYEZ1V/DA4bl402ZHL
	 puQOiuezHZF5gl39Xs6TwU1oUTdWToe22DRHTxi1BKOORzfRlzeo+Xmu49MZPIp7Kz
	 DwlJCGaoe/68rQvUdMvnNe4ROpJIr5xbQrtvFEes3QY21Zzbon4szLR7zknkYIhEkj
	 ScKVG9UNInehzeUzo2fdSaV6dCHSvdEG150jEQAXKzhyNIChXc2XTOpStng5e4Pvzb
	 laQ7/djHXbAIXSfUOFwoKmYvNhzZkyHojMkrAYOyjz+vSZTzzoXKui9TJ10fabBle7
	 RKLRlDnmQrGeg==
Message-ID: <sashiko-outbox-282709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] serial: 8250_dw: Prefer SRBR in bogus RX
 timeout workaround if available
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261221171316.1184659-733-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-733-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:07:23 +0000

> From: Yicong Yang <yang.yicong@picoheart.com>
>=20
> [ Upstream commit 7c08f3c4da9205fc64a9c99180f9cffc3e435f7f ]
>=20
> The DW uart could get into the cases where a bogus RX timeout
> interrupt is asserted but no available data. This could be
> workaround by doing a bogus read.
>=20
> Currently the driver's using the standard RBR (receive buffer
> register) for this bogus read. However the reading of RBR
> in this case is allowed to raise a hardware error if vendor
> choose to implement in this way (our platform). It's also
> allowed to do the bogus read using SRBR (shadow RBR) for
> workaround which won't raise the hardware error. So change
> to use the SRBR to workaround the issue if it's available.
>=20
> Signed-off-by: Yicong Yang <yang.yicong@picoheart.com>
> Link: https://lore.kernel.org/linux-serial/20260907074035.77796-1-yang.yi=
cong@picoheart.com/
> Link: https://lore.kernel.org/linux-serial/20260629075510.32854-1-yang.yi=
cong@picoheart.com/
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> Link: https://patch.msgid.link/20260908141524.20302-1-yang.yicong@picohea=
rt.com
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-733-sashal@kernel.org?part=3D1
