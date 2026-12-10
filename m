Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936250;
	b=i7Kj/CAPXLjB/ZlSwOM8gwyk5XTaXkeWTaKWo4LZR5NGmoqjdNo7jpgA+I29iHQn+gL+
	 NrqRIo2EJDpx6Kk/IR0uSBQa+70Vlj19zTfTGVTfheBLAQjqadtO+XE+XJG8mTkESeexb
	 9eKvKwomRkuNnECBDTG5hUhgCxayc8bQOf8BXeUNrjTwpMVWKujDjJ0wGhkfr7rAX6mJM
	 7Zyk7H3wBWCkzUsbmgS/8wjRLfaaieVMe49gLbuqk9yaG+Mf7f9LKvLOapBar5Qyl56qz
	 Qgg8nm+PZKk8aoLgR6AtVcZQkqXA4qbheun29D8CXTXsupJbzj2pNtBfWyUBxInoCmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936250;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kebul2CohKXWC3VUYTj1u2cCeHU+JtHeMT1Lok3dnk8=;
	b=gJ9BOjaJjZK3Z3NbKzrBqvdNLqSgFycGzvGihRrcwWTfD8cr6+tcZWH3vmLV+kU8+CeM
	 75ktgExMXWA96g5ZJ3jRltF7GETDImdhl4LfyvWuHj2bCTSwoRFQWIyyrXvp3tyonr5ih
	 hQS4lLKSADCQB3awuUbRxkepF8LcLFv3xkwsd3Yp7/WH2z2gleU4Depwhor2g0S4Bp5Zt
	 mFWCnGh4LR1qkBgnEi9mgQ5DYIb+8pnQFUHmk+lS8hi4IxNFz5BV2XOgSRteLBna9FpH0
	 +zysVS3qmkh7/lxQrcmjJjCOkqDTf8QmnYNuFIZUS4zoggLBluu22GyTrnD4XtFMZ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIl+v8L9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8702606A31A
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 20:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIl+v8L9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FF051F0092B;
	Thu, 10 Dec 2026 20:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936250;
	bh=Kebul2CohKXWC3VUYTj1u2cCeHU+JtHeMT1Lok3dnk8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GIl+v8L9ysHnSxJazkckb6ewnGTSFKO1BMNHYGt9tVp7b5OqFn2xxcfpz1SO62kHw
	 XtSJmnnm+hi17ySp/PsgYaR75to2XlvoH9GvTesLqbECl5lUS1IS40sbxEtba9snAC
	 VTEk+CFDyiEvwpiw3ac8vz1TImZBgTid2L1aKMDCwzIh21GGEHlaQo9wYTNT9jQ0ES
	 ubTPr65HniCrLbjGrRy+hfrnacloijRB5mzqTQPZZ2nAPGCq/R+ZqwEUv7lYrwDazG
	 JKV5tZoIkNmvpfXsjURoK6u3LlR3CSJILrwr/+1P9Iint57Zn0UHtze7XZqmNcaI4l
	 Vzn7da6zVGs4A==
Message-ID: <sashiko-outbox-262061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: samsung: Fix clock name buffer overflow
 warning"
Reply-To: sashiko-reviews@lists.linux.dev
To: sindhukapuganti@gmail.com
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261210204718.290615-1-sindhukapuganti@gmail.com>
References: <20261210204718.290615-1-sindhukapuganti@gmail.com>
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
Date: Thu, 10 Dec 2026 20:57:30 +0000

> From: sindhu Kapuganti <sindhukapuganti@gmail.com>
>=20
> The clock name is generated using sprintf() with a u8
> clock index. The existing buffer size may be insufficient
> for clock indices requiring multiple decimal digits.
>=20
> Increase the buffer size to accommodate the maximum
> formatted clock name, including the null terminator.
>=20
> Signed-off-by: sindhu Kapuganti <sindhukapuganti@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210204718.2906=
15-1-sindhukapuganti@gmail.com?part=3D1
