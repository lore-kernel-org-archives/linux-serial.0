Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049841;
	b=m+mjB3uxKR48v14JY4DatC5O8EzYkf18sAXRXsxJQXUXUSM29+/AoDbjJrNta8togwAV
	 iuz4JadRsUeDRuM2nIKGOBkYnUvbUZIqiTTAoPVnf5gnghh4yOIK7KrSAtv5F+rOD5pVv
	 yKOB8M/7zHJplmroe3Odyi4uc0hsTRVCelWlzv4bf7k4+fEDSbdrW6MEyCQhUEAGQEO+q
	 1xp8zrLmATr3DsEPuxUA9sqjcIXub0e+vJmSOgKPFEXw1XN4M4TOIWW0ASKXoh8Xrmd41
	 bivdlCJkc+qE8TZvNJ7UDhln17ruEv1Xqtg1wdvlSEsNXV2snqGnQYg5ge5+IOCMmZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RBQ0jIqN3f0e3wn/5scap0U9mSMa4kBVCi5iaLZ6VtE=;
	b=b2mcTcc0uHYVDFrkvOUlmV+VWotPEWbp6BomohLETutoRl9ZQJ4/nZ/DVxSA+kOQRRhs
	 Vd6YYI2SPWtI2e/tQHh5rtIbGkzF1ygXDkWakGZ7bKmcxyTzTWdEx/fi+73xSZrwIHBcz
	 s9WiBQfS3M0B8PvvV24zeGCEOj1F+kQuFKwT23Woozt6HPrnHDJP2qemOPaXbots5gL0c
	 BAGNRA+nKAFjNvURwONkE7bAKnom8hCvCRStlPkJYGMjvUNmTaI1Gw4jhKrzfyWjjN1SB
	 Pg+y00cLCY/d9WNIymf9bPoWMmTbv+MNHTer0qZkE+OcievdSS7qQfjeqg/THpakcXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6V9ZkXN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9D7606A320
	for <linux-serial@vger.kernel.org>; Mon, 30 Nov 2026 14:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6V9ZkXN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D16191F00896;
	Mon, 30 Nov 2026 14:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796049840;
	bh=RBQ0jIqN3f0e3wn/5scap0U9mSMa4kBVCi5iaLZ6VtE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F6V9ZkXN4klvQ1Vug6PKjNliRLXu4rfR1S/mZVn1JVOOOxii9TmQf4tTmGFJ82W0u
	 5S5gq6YwWez7haYxebW9BAFWuT0JXgSc40RSUr+VOxkyze+ZYgo9YQ5H0OME3c1uT4
	 BJP88jIDej4eCtnRxP5ZWJsWVlOlGP846qRxr5SK/5U2wZqiQ18PvnHeJwLdF3B2Fb
	 SIdZMB2m1uOZHQkyYSaTXDrTOOdkv3ESUvIO1rDS6QNx+zC7pwhcDiSy7izJ7IIR6w
	 zbAS5GtCxSQ4HSKDmp5z2Yf8u83Inj6O+FJ5A0T/WQhR01MSYvBo+fFzhG7h/TsayM
	 DootkKfNX4vyw==
Message-ID: <sashiko-outbox-241421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: update maintainer email address
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hugo Villeneuve" <hugo@hugovil.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261130144215.1018106-1-hugo@hugovil.com>
References: <20261130144215.1018106-1-hugo@hugovil.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 14:44:00 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> I no longer work for dimonoff, hvilleneuve@dimonoff.com corporate address
> will be deactivated on november 27, so switch to my private address.
>=20
> Signed-off-by: Hugo Villeneuve <hugo@hugovil.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130144215.1018=
106-1-hugo@hugovil.com?part=3D1
