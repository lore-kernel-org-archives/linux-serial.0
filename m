Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763540;
	b=uUE5m4QrRuJGJJckfOxDPTJZc3NnCQqo2YolBekPfplyw5kOmISOeqhuRVDhbjJ/YVzN
	 817YdxKvspykfzbV3egsHU5jCtHuI+WsHbhLr3ARcvl3mskRcmAM3x9/WvxTlsogQY60L
	 oqJCgkOMG3uNu7MkWbt+f4HlydOtbMhMQA57Hazj3al1ne0YzkBYY3cAZWzx/DB8pGYql
	 yh1uewFcKg6EXppBe2VQNJ1SqUGMcIKSfBAjTZMmnGLtqYvOVosLB339jUYjFAE5w/l0G
	 ZXxUAgdM9Ix6zLoVQpyfspIsgZME5DkhYGyn0OFt+RI31z5oN/CI8xfc6Sld2cDvBSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yrdOaGIIHfQtl9Nq6c2mtNtEAIm5kQ8mI5CVDMDR0XM=;
	b=E4AhbrXQ1a89j1iBP2BteIy7ZBETopODeJRKWB+542zCHLX0bzRDbcP22/3Ef8h+JDpg
	 apDOoaG6C1pIxJj7UY/xVNzZi6uwN29hhbvFov6V6xbcL8TJ2DWHa03l8RtbOqiOurdyo
	 IIeeyC8J1/DFD7LQmd+axWoy82272GzR9pogFdlpg/ucFu7931bFhlxXFS7P2HbVhuf9w
	 GHBk4J9Bp6r8QBWVGRnsmyD3FuA+zQ2snM1az7wUFxanonaNVpd1pW+0E9ftWINQtSwxI
	 SFcdCgKRAs8JBsmapVLe654tgeMTO4AEh+MYn3qbHKSJ4zhZVsLO95G2Dpu/iMJkgdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouKfdDgW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581EA606A31F
	for <linux-serial@vger.kernel.org>; Fri,  1 Jan 2027 00:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouKfdDgW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D16931F000C4;
	Fri,  1 Jan 2027 00:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763539;
	bh=yrdOaGIIHfQtl9Nq6c2mtNtEAIm5kQ8mI5CVDMDR0XM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ouKfdDgWD5BuDUs8c5sIPpZd4MB62SXDCOu48adkDpMHAb9R5OQrzHMYjt5uHEOUI
	 lfEYBCH15PxfZVHJ86AGb70OnAprZeTQeh20MTSX5/DpKOCQpY6qXidrw/lK4Fl1oI
	 PZEjRauQl3JwF1USrs4US9rEGy/CBp7kWn1xK1h5WPt6mFitd5W3bkV3NjwXFm5yil
	 sPMNhKMHLdjRGK65Z1wJqhj9j1zGVIS0hN30KIx2rRh7NqZxMSZ+MUFEK9ar0tXAMl
	 lvswsHc/U6RMJIpHePoDcrWtlY6xRZshqHswixgB4QDyXdMz7UrQo9H+Jasz5KF1HL
	 RXekCGwniztVA==
Message-ID: <sashiko-outbox-294390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/8] arm64: mediatek: Initial MT6789 and MT8781 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Inkinen" <erik.inkinen@erikinkinen.fi>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
References: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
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
Date: Fri, 01 Jan 2027 00:32:19 +0000

Sashiko has reviewed this 8-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-mt6789-ini=
tial-v1-0-285a59087049@erikinkinen.fi
