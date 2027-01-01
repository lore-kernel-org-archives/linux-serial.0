Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763011;
	b=hA5/OgI1ijR887gL8E8upb3dSv7YI2vs4R8tbxHaOWdF3D5vmziCDzRavcH9Fy4M8cP4
	 L2BKcthUL47N2/Tf6JJc3tXOmRNsaX6lLg2OdkrmaHJyCWGHPYy35Fbpqq2SqWhy70kTT
	 zjy9NMfS/XWwsufwHeuD+pl2xPOTFEVdzEKvNIy33df4Nj0yBxf1wuWbIrGoOROrPWos7
	 UXtZrg3uAVHRqlnwDxBs256rRTATc+Gi2XjU0ZQvWPez5CEGORJeiWRivN79+OtTJGqsp
	 sJVGZo9UZqvEKDh/92tGUsm2JLfyJRfZ8cSj0/gL5BZ58wZ+vJn7La3tRetm5elGqcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=24RoW5gXM3t+rT7dk6E8QiNNE6wV6LH1xBYDhwNbwJo=;
	b=IRoKgsi6P5xaMVuk0aqwumUgiwgi0gYre7z0mlbdC91SRQGrxRuDrRbYBvkRmypRTa5m
	 hrMzUNZawymLd1dpcY7XPWLxl/5QXB5tn33S3SJkm4PkQMlJUHqcL/j70a/4cKz+xUakt
	 VDvdfSaRgDGSeoFKlVo4cKVkc52rn+rE6w6MTIdWidkG9pIonsPLjVSf9o7VUPiLVM8+N
	 cAeijt6CRb3jOTFQJDFvZzc7Sex72U8qs5ZaeusrDJZmdn1o21x4clOgXPdqReBzGyHVD
	 HqCCDDMxFISttyO/k88a78PRlXakiq4lF30lIhLt3LKnCO6YV2f9QjXDWhHfnK4YLeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j70P8W9v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C95F606A684
	for <linux-serial@vger.kernel.org>; Fri,  1 Jan 2027 00:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j70P8W9v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449D11F000D2;
	Fri,  1 Jan 2027 00:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763011;
	bh=24RoW5gXM3t+rT7dk6E8QiNNE6wV6LH1xBYDhwNbwJo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j70P8W9v7D3IJ5dNxgOARxpUir4GHQcSCZ0pc6qmPciWCJcoXbW5GHeJgZU5mN6iE
	 X5jSkRay5xa/qNoypl21RQGQ4OGXXdj67TUpme1CIxBJpgg4gQIvPzrudSG6a+87cI
	 ccqAr5Pv6n2z/6wF0X5xHGcr1MT6bIVuCyfeUceUSMcZ64uHd3KdwxsdBPIxMTyOZ4
	 ItN170rdTVYjFhXX0oe00kXSjzSuWM/0f60hT1NCcqQBihzI925AKW3+qvR20zKouy
	 UQMRh1egVMlsfNz9LCHhlD9g3Nvo4EBiklMj9VyOnuOD/ksO44nD8qaCCdYuE3E0KT
	 nQErVEHmdISVw==
Message-ID: <sashiko-outbox-294371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/10] arm64: mediatek: Initial MT6763 and Volla Phone
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Inkinen" <erik.inkinen@erikinkinen.fi>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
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
Date: Fri, 01 Jan 2027 00:23:30 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1-7 and 10: no issues found.
- Patch 8 ("arm64: dts: mediatek: Add initial MT6763 support"): 2
  potential issues (1 Medium, 1 Low)
- Patch 9 ("arm64: dts: mediatek: Add Volla Phone"): 1 potential issue
  (1 Low)

Detailed reviews have been sent as separate replies to patches 8 and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-mt6763-ini=
tial-v1-0-5511d03af302@erikinkinen.fi
