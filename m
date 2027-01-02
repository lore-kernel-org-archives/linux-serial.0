Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798865443;
	b=xo6bNxeVsWkSM3uAE6amqx9fTlZEzzh4Gq1gnrk7KV2Sj1tI05sAdWjDv0oVxScD6d+b
	 TxCRyB4tqrQDLSmisqaNQMwzB/JQQh0XiM9es/5336f//cTWWp3LbiEF7XFkkCO468nUW
	 2pum/ydl1JZE5retTYDBeYlOG7bwMvyWcpnHzqOkuJu62jnJbx7lEXTroZ0KzE8Jm2S9W
	 jg08cHKC4uYCOC2WaTlG2k+O1MCkvDveYArsq7Ha3rNihlLYiImxZeznDK4b/Awy8Z3J4
	 FZlcjTEupNA5Fo7gPonuGY/s41YemIgxFkmLyjte3CeeawgEO90f1QUg+JHeFwFWM0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798865443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XxT7G+fZvLXIct2xIrcFIKR1XpFs91N+AeTEOkcr1Fc=;
	b=KjzfPE+OmTRTLH7ErjQ05wJjUEGyWB8HdQno4BsWqCRrY3IlgXq61zH88mZDIG+KfrnH
	 xVDqn2mvHyF5jVl9HwZEYROldhXaDVySObiHHZk/gxE/orie1j4+0q9S4QpqKbslERAvY
	 O+ymxeOoB3d5Pkh9Oq3i2WsaTOGL+mQnuCr9DNLxlYjhHEDL5RLfTEAfVfypIbXYTzQgM
	 gWVLShXFcPHztHhTGbFsCWnzPN4E+yGmIAG2RQ00lrv3pPRi8F/x+xCfW0Btq/nFwuniW
	 Cz5KHLGzpfKjFldz5hp+al5DGKdRSZhigsOuo/hnI4Syrl+WWfkfAYnbt4Pmiwa6UEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiI9ZQVX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28396606A31F
	for <linux-serial@vger.kernel.org>; Sat,  2 Jan 2027 04:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiI9ZQVX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8191F000C4;
	Sat,  2 Jan 2027 04:50:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798865442;
	bh=XxT7G+fZvLXIct2xIrcFIKR1XpFs91N+AeTEOkcr1Fc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KiI9ZQVXYywgb80psE/6aBv2IzQ5AGCuCsR11an+bCAVlHIdyUWmvUFE929EdiaXI
	 RSJ3386JXcPX6pXnlAbslLs8BX5b+orlCVdZQRGT3sD/w4Q6/zSMJMx3lAPHe/Ql1X
	 +aFsiBjeWGnEjJoV3G+gGNIGieFVolbvSUws0FGrQg/ZfXnlr2O9tGqUh+t8Qq7VtY
	 xAgLML/lkQ3Xhh46stpkv6LCpO4eXGHfhtQJ5+jRieFBIXNW0soSmUqrDY0GYdGxy5
	 NRQht8SPh9A+WrXQDoxrShOhWKKOccUeZ2mswZErejU9DRM9eYs3cLgNnmaPbrJDH/
	 jzaxd9N4cGkcA==
Message-ID: <sashiko-outbox-295182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] vt: don't draw cursor on a hidden console
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tyler Ross" <ardentsynapse@vinculumcloud.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20270101-hidden-console-cursor-v1-0-d30c9bbfb709@vinculumcloud.com>
References: <20270101-hidden-console-cursor-v1-0-d30c9bbfb709@vinculumcloud.com>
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
Date: Sat, 02 Jan 2027 04:50:42 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-hidden-con=
sole-cursor-v1-0-d30c9bbfb709@vinculumcloud.com
