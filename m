Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235185;
	b=t0VwbBFGOLCbx+qmmfQSFoniLkIu9c1h2CF05tjZR5u2ClZcQ0EA+ArOyXgG9wgRFhgq
	 DT8PYWz/U+de9IRQP/23mNmTeZnlB3qnP9ZVHtJKfL1wEhZKGqQRLRx2KIX2vAj4uOOHm
	 mRCJA14VbZhKIIBzGWJ02GDkD7/XvKAD4y2Q/hOfSY2WJHmYaub7fmTvjnEzk67/wN41u
	 +o/WFqV6IGMSykmerD4O6dJR/UqPUmdweQty6BggSD12oYwAYoOBcY5SRGm0SMSj3IxjW
	 JxUeRFAODRYPzC2NocwC3friGeF34oyUfm1Zmqvza/ZnREbMyuzjKm+QQWCkItSxcNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235185;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3v6HYizioDRETRr8F8kDLsfHvAkrIEkDBZ8csNYK7H0=;
	b=mixeDCi9Een2D+yeN7rAEtP/X4XX2gY3aQRISvpVMoQIReDTDhNpHBCKrm817Y+OjjNL
	 qCisGAh5I4qPwStNzjlW+rEeqRQqhYYyzH9cZEQV1nax/PBRbz2YxL+eYMk1ZuWFWs4BN
	 aL8ztqdD9AGD3GzjiJBs4CVFax6fDOGicRXi+J4woKiu9NHn3zFSEoJJNYsg4zwV0LLLa
	 3ty6LQhggTFfGuvDLhvpxoBnwZ5zvva3pFXWsmdgCfkr+sMWssFxOjoY0rPj0KEUEoIwl
	 lBxQ/2DSaCq9Ng7RvCwCjIcB41aeO5IEBGxOBFcytWoW27SMVR4YFtMaj1KOquL8mbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mELnDFQY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE15606A68C
	for <linux-serial@vger.kernel.org>; Wed,  2 Dec 2026 18:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mELnDFQY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5564A1F00897;
	Wed,  2 Dec 2026 18:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235184;
	bh=3v6HYizioDRETRr8F8kDLsfHvAkrIEkDBZ8csNYK7H0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mELnDFQYCpdD8c4gjTPflmLEIjagyAVdayQQgoacESQlk2NLeX8H9tANE0pr4Byto
	 vbvNikQSGeBQIieRSW7Dch02wAMxcaN+C+ws3ARLKUeRJ8EaJrrh3cnjnmmQx8skDX
	 I6lZUOB1MTCooMfpLKt3OM/TwIQU99Pt9E3x0r4m/8rmXJ8WGSHOfqDGdtHqEos2ID
	 fpabupeC3rnA73rF85Mlin5TbvqegA8ZQkgKoKSthJ17qWvCgaZ5cUlHCIQb6WITmz
	 8npd2SKZlDFakyRHV41uGfk8LBsNINi7rkJuVjU+THMOr7VVrPxC/w07ZG9GfVrln5
	 P77AzJH6qRjLA==
Message-ID: <sashiko-outbox-246416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] vt: keyboard: take a tty reference in fn_hold()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayi Zhang" <zhangjiayi1014@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261202180556.4149260-1-zhangjiayi1014@gmail.com>
References: <20261202180556.4149260-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 18:13:03 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202180556.4149=
260-1-zhangjiayi1014@gmail.com
