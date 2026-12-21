Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883229;
	b=uAY9HKSCp2aOhbjAqyrdnkCasR9QIoI/T5+J9uIEdeXQELXPTesF2n9E0pb2naXDwUuq
	 krxtsNoXKC9+fiOtD55f+LCHTAnRLNGJfeLe59tC+gJY/7puLK/kWrhHQxhn7TaOcNY9l
	 opA4ZuL9DVM6eQ49VMJXYRrUaWBQOZCJMQMxia2MEpyN9fZA31mg+ZApqUEXXfnAme4Jw
	 DNgSdfAy3qFLt763X5rfVOCWw6JeEdc1c3WqYGN6zmv6Quq7z9sng4ZhMCCcT4XLw1C3g
	 a4I/oyNdkrjxfoOmeNHnkTnFl7CISs98sW+Axi1ZsTjlrAq8ccvu2dfBkZBtUKpjfuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wvRc38Ax/WTqZL7tPZin/F2x+Taw7u1l6Y9C//TcxV8=;
	b=KKM1m2pljlZCNJwN+UjVlCRNh7OC80nVAqm870jwUO7gXWs7xiv8ev/2U4hkjYmvZELU
	 zLmR3kHGTzw/cj1dSgPgzNku3uR0f38f2oy+8deEw5+UlYrIXB5M8DIgRRPpo4nyUHPrM
	 CuhvROLW799IQ9ARcCY1lc1Mrq7DtBh2KTpWCwqZ1xkvHaxa6VT7xPDXgTmLheh5kmJm/
	 ZLISk63Dt6nMgavYmlcUnL2O3x3q6hNNOTYBGISe/IEetVR4j9HEPTRW59FVSTNr8Nm9I
	 HaoB4/Hq61dOmjUlgj70CCexU/i6uqy9WOKeQ/wNuW2JmvzB+J1T84O+uaWHsNXMqTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHuTmmBP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5714B606A330
	for <linux-serial@vger.kernel.org>; Mon, 21 Dec 2026 20:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHuTmmBP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 200EB1F000D9;
	Mon, 21 Dec 2026 20:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883229;
	bh=wvRc38Ax/WTqZL7tPZin/F2x+Taw7u1l6Y9C//TcxV8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CHuTmmBPTQzbOPRihBiuMewsleVBgWqkKwbtIqYvq0KfMh0va8lBJ43fVCIDD2gbK
	 8+21Csr046cuKB8YLsE0KglJAeLIVoTG32Z313E4z17OKbVe1zHFPU/8k0r53Z2YgW
	 yB1hXdD/xDJdpu+nvv2chxwRgvALx/zB/yJuQGbezcKlQ6uFJYi+bo4xJrFuxuTz0w
	 En55JamUO13Sc3K/fCfHHWJvhoQ+KZSgChLIErUPt859ze+J05N0XW68SPjkCHeDUg
	 l9+DI5v6Q6ZRM9Jj4uGUZqNTZUa/sLmRoZnAuGUBn6MT5O/lW3sR2K+WtZ4FI295yG
	 RDRUkGgXwGJ1Q==
Message-ID: <sashiko-outbox-283112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] serial: core: Fix a potential NULL
 pointer dereference in uart_parse_earlycon()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1174-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1174-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 20:00:28 +0000

> From: Xiaochun Li <lixiaochun@open-hieco.net>
>=20
> [ Upstream commit 9d3aedc075ebbf35f33cdc4221e02341760c0b9e ]
>=20
> console=3Duart and console=3Dpl011 can reach the preferred console matchi=
ng
> path without an options field when a comma is absent from the command
> line. In that case uart_parse_earlycon() receives a NULL pointer and
> immediately passes it to strncmp(), which triggers a NULL pointer
> dereference during console matching.
>=20
> Address this by returning -EINVAL when the options pointer is missing,
> ensuring incomplete console arguments are cleanly rejected while
> preserving the behavior of all valid earlycon-style command lines.
>=20
> As this is a trusted string, this is not a real security issue at all as
> it can not normally happen.
>=20
> Signed-off-by: Xiaochun Li <lixiaochun@open-hieco.net>
> Link: https://patch.msgid.link/20260806084827.16239-1-lixiaochun@open-hie=
co.net
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1174-sashal@kernel.org?part=3D1
