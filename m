Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764403;
	b=WLXMxc63iJHy4Zahx7va/lwwC6nC7/ndPmfq6EEF3GycxHeQ7aovqXpf/pLzMfwxOFfg
	 073xD2jR7aoUy2JCBw7fqYXGeIYehvOf7FNf5ojFQnkT5woZXHVAQpxADd1X4MhahKGLJ
	 N2N91DS/E2rWoOC1xn73VVFw/8GajdpLdKrk0sv+ATIBLDPL3LiOrY0XbJmSN49bmUY95
	 2usJxWE/bCLqOGuzgd+YgUY/lDCTt5nfZEszQ/kLG+O6TZEXGfTCHxxz0UsgYWkZlQGUS
	 /lLzWwCuai2+jTQLAbc6WD3C7rQBE2t+Vy8fvj+e5SNrcLJ/fiIdwSJ5pD2rDcR/yfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CZSLhSXm/Cc/Dms2CaCp/P80LfMVU7gDLw3GnjK5Yh4=;
	b=q0BQjeOtWGbk0Zg8SjYcl81co2DCF296MzUsmBTrWpBcXc9zk4E36Rao3dU0JPljQirB
	 3F8Aj4JkZC4Ba2TdcC1zAprRwqjUI4hGjH7ypX10h3MvVUUGnqnTRM2iC9rTg7TvlmdEA
	 6ZFN5hOM0+naxlWAQfmqRM/qSoojuNzAFZHK5h9UWJ9BmNzBoPMBZk/rnTaKstk8/3bU5
	 kXWiU+giR/sdjNi0S7aR2yhcQ5btCUAAWr5ktYfPjCC+ZsRVQSfQr0iHdrEJKge7ILvGv
	 KW7rFJE7KioyEtYgNrmYi82cYx70xCEXoymTYNFFntj3H30huiY7ZBJWDtsMosn1k3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDhcA7GE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2CF606A32D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 21:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDhcA7GE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D420D1F0092B;
	Tue,  8 Dec 2026 21:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764402;
	bh=CZSLhSXm/Cc/Dms2CaCp/P80LfMVU7gDLw3GnjK5Yh4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NDhcA7GElsqR3mWyFgfhD4eB361Xy6rJMHaJYIA4PlIesok73oxTF3+sJkoliWka7
	 dTNvcNVpntrEWAvQetWZKmB5jlN3j7H2v50xDqbqnqQGVtPB3p6xkCnk918kdsXM2K
	 v1tOKcKHrUtOrucON/uj+5qn52c15KmAGqXlxcRXdDLfBRVklJ9Y4vY9j6UlVSqS7E
	 9kyTwGymWOSaX+ahrHJClHLBPOWwxjgU4XTU2QXqT44vs7+mhvBwSbsYSN9gaFh0zJ
	 nJzFqe1rbwgRvUvuRuWbS98zPs49szcVNdo+TK/1CPZu9AlkA5b75p5h9WSF19gKQ0
	 3EBxtsN4RlTyQ==
Message-ID: <sashiko-outbox-257488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: Drop __maybe_unused for device_id array
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261208210550.4155398-2-u.kleine-koenig@baylibre.com>
References: <20261208210550.4155398-2-u.kleine-koenig@baylibre.com>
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
Date: Tue, 08 Dec 2026 21:13:22 +0000

> Since commit 5ab23c7923a1 ("modpost: Create modalias for builtin
> modules") MODULE_DEVICE_TABLE uses the 2nd parameter unconditionally. So
> a __maybe_unused marking of the respective arrays has no effect and can
> be dropped. Drop these markings for four serial drivers.
>=20
> Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208210550.4155=
398-2-u.kleine-koenig@baylibre.com?part=3D1
