Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845247;
	b=EGGQ6YAFthhPdUQmiUwjRB07NoKj5yqbSV8UAq08tZ3K8w1xnRvIQu59/tb4Egq9f27d
	 znXeQyfKc3gAOV60YE0SFdqykEWKekj/VlmzSRlr9E1WrCzbajUMdYkMu3jFw5xgFFRJv
	 /xkTZk1w86UO91XcwPjV8lQMoJM97BuKNvDu7nnhDw2ONynVoGRcWWb7whkRv8Ckpu814
	 vKWc/gugHcH2ht3xR9d1AbU5KXHv9BJCTHi3VQyqiqZrXmf4y9sD957m3QpEV9t3d00x8
	 P35NoJ4nqY2H7VyWXvI7nPLdd37Qx4uSSocXtJ39DZw0snOj1h9vzILD+MWiqoM3Y6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845247;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4Gme0o28N80M6Sc5KaEt4HjiVha82b2zTnX0o4eMzaU=;
	b=syr+qwGKcKzQClwmIhOJY7J8Jw+rX7Cj5Z0efNKf81kQodDe5AFfY6dsjAPmseLlYSO/
	 BXXXxP/YF53v8CvDMCQrWhq1nRhilpITWevxkjwzmobfAtnYRLhnupvjm96b8H+Su/68Q
	 8A3VKbyxMza00rRFvCypcqKd5KQixV4K5B6RVPdwxWyZIvXbnRC3sC7gt0Xuw7/RsrTTq
	 iHQnO0CZFttKUQ39z15MVFzuiSq53eFRrlZ8hGvQe89id+3PWPI+8WkiDCQqrmG8utoB1
	 nXEM8HyNJ4DvsCTXV2QFOMU8MKaLaqE5+UPJAHO1Ys5YTjurgBtRYIR9+W7Wkb4MIFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn8QuOG+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A51606A31A
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 19:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn8QuOG+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3AE61F0092B;
	Wed,  9 Dec 2026 19:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845247;
	bh=4Gme0o28N80M6Sc5KaEt4HjiVha82b2zTnX0o4eMzaU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cn8QuOG+PGveiQOHYK2PgF/ml6wKM6KIjR4vm8GnsMeLJI24fAuqsJRqnSQ52jJTt
	 zvNz2RKtICU/k7NMGe2Ul2Q7C1vzxHNtzKWXwqg9Yleu6O/NI4LdQQIwM7nbkYFAJ/
	 x93BzRoqUN+aswevpdKZQgrJXVKohhFGiOPS306RgxtZRtC6bTvVilmNqWLxj7edUY
	 tCm+bXjz40dJjfhOss34pE6uJbEQn5vtnvnJzdbZaA18nRi5wFtfO0vQBjwZ1emBS1
	 dsPg1el9tXtsfc+3nzRig67SBhQea89qk13kq0gs5kiHh4yxVs0iE1W5D/bJvXzbUX
	 ZAbXS8WsgfmkQ==
Message-ID: <sashiko-outbox-259523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] dt-bindings: serial: Add compatible for Qualcomm
 Seca SA8787P SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yadu M G" <yadu.mg@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <0ad61e54ae14ecf042b85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com>
References: <0ad61e54ae14ecf042b85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 19:40:46 +0000

> Document the QUP GENI UART and debug UART controllers on the Qualcomm
> Seca SA8787P SoC, where they are managed by firmware over SCMI and are
> compatible with the SA8255P controllers.
>=20
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0ad61e54ae14ecf042b=
85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com?part=3D1
