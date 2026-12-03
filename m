Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275459;
	b=AWxnC+pKBdqI8AepS4dFbY62m2FQiaLFLB6vMDdagEHos4FbcIxVJLAHsOH9DGY+imsI
	 0yG5XYwpeUodXQ0nGrX3O3PmeVkwvWCiRfn4gZKHRUrNoIIvSxm2BrUAov/cljEFsRBWu
	 ZK1GXGJl5DDtoHuPBmQdXt3bcKoO2GknVny/AYl/UKZZn/JBUMu9iLMrigm6pjSkdtuxU
	 mXUuso82uyI0imLBxG9R24JDEOHLV2n5sLrZZIaWmubJ4ycZqHp1tQvQPkoutDtQjjwjF
	 YT96W8c13xESjJhbOHPBD4q1pCtFMOj+xVTDRH8701WglmebBHLrmmRE+2GnqBWE6hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275459;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EKURhMhq9PQnWLZgzuaRSJw6zJpVtF/nwwA4LlNGAyw=;
	b=IVhxruNOmVDN39lmHQvK/j3Q7j+cDsDKqSHGH10ffueEEfCK6tSTWDLxCSaYVktWqlju
	 djQ+bpD9Y13rKkCrpq8Id7uhH46ZuCpL1baXU0R89ZzpuSyDlNu7kMprhAVnCnCv95YIZ
	 yMaytgegvynJbwUSUfKcj9AIGHuvW01uh9eqdGhuKx00yLJdR/ZbaVZYk6J2uG8+BiXD1
	 fn2ZxfjG1vCLEbvp0Vuoi/FVe5UfhXbXIm+x2muKt4dNIAasKKf+ue3KNf38B3Rfww2XD
	 BP+WW5ltRl2u0O02sY/pc66lnVGqHBmgPTVPp4hsGT6vCTjBvwCTGtA/DOSdhwANaYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vq4Fc7Kn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F9F606A322
	for <linux-serial@vger.kernel.org>; Thu,  3 Dec 2026 05:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vq4Fc7Kn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC8A11F000C1;
	Thu,  3 Dec 2026 05:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796275459;
	bh=EKURhMhq9PQnWLZgzuaRSJw6zJpVtF/nwwA4LlNGAyw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vq4Fc7Kn06z4ur9zo0ffnocgVe2mX6D2M/FajnQHT26Xzz81+PoRibfAwhVdwpbCc
	 hKj75mesmZEl8d98ExAF774csd7Um9G/pIy9QSw9WB2mSqqnE0wji/pZbCfdRHpFj4
	 F/tukFPTA8b9O/UCiROqqLiChzwFvvAWe9Xtbdm0d+4G45RIdRTZ+UmD3/B8TWz9Th
	 +kmiGfAZoRii3TiLdWhwYyDDIllMQrbgEURMajo7acBDSP2JRDhN6UDHC0U5yU5C+x
	 IcOjoKjqf42fXDHXgvvT+5fS5qzQAm1QJf12ImFYJ5dIeF7flrooCYYXZPzsMaWIHa
	 QhUjB/elul9eg==
Message-ID: <sashiko-outbox-247192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dt-bindings: serial: snps-dw-apb-uart: Add RK3572
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunhao Lu" <1579567540@qq.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261203-add-board-ok3572-c-serial-v2-1-4e5205e92e43@qq.com>
References: <20261203-add-board-ok3572-c-serial-v2-1-4e5205e92e43@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 05:24:18 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> From: Cunhao Lu <1579567540@qq.com>
>=20
> Add the RK3572 UART compatible using the Synopsys fallback.
>=20
> Signed-off-by: Cunhao Lu <1579567540@qq.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-add-board-=
ok3572-c-serial-v2-1-4e5205e92e43@qq.com?part=3D1
