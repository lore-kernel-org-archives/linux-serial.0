Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405039;
	b=KacYc8y13/d/YLsXi0VBFBH+Lx+4gJxHA8/s0qJiitIrqkqE3A2N4VErH2xNBozumpqz
	 WAUobrqf2Jasx98NdjJBthD2cIMCzHeFFGBC/pQiwbEdrKuhwb65D2k+dQYiFwS3Nbylr
	 QUZCPqhqCiYEWMnSnAx5NjV76k1ITWoHp5CT3o+mjRq41gUAReS4s3UQONua3IS54dJ4V
	 oCEutWYZeWKY8wa+VH1XhqeI9KWG6SIyr2ljvijiEpzNSFTkL5Ki+4xM4bP0fsZk0KB6Z
	 cGsIL+bK6k8tXaevL+UFOZPesF8l4/Z11qdIgk+LDzsKArszWNUhemI0ToiXvUuuU/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ywGM9qHLtTrfNULO0aOf7/Um/PUNIBAobprffzXcNOo=;
	b=VELPTuaVp0uYbiEfzG3vXAYntOJ6g2DmG7n5lZwI+YEaKBOef/sLrlUdAQQh64Y7JKtK
	 y/dXdts1Clv2LegU/veH5959WPEWo5WVB2ZH6ZbzSo6P1tjZePDCPfEh0E/c3fDlnkehC
	 n2aWCJ2Pg2COVuG29u1HBxbNomXzGJtcHJrCnoluoaZ+aZ3CV7bXaz3HUzJAonKME6e4X
	 Tu1/JEn6VRccbuMf3vLH+nHR/Qf0A6sG2D4aiPtUMjNo3x3LYLTbY/grPDz0usyxIZO7U
	 emDA6CiFpQhCENbH6s68GrktUIqSaliBIOpIX6QNl3zfOhxatELY9ZtKy0xeCGSNU3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JodMcT3s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503DE606A32D
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 17:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JodMcT3s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9171F00A12;
	Fri,  4 Dec 2026 17:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796405039;
	bh=ywGM9qHLtTrfNULO0aOf7/Um/PUNIBAobprffzXcNOo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JodMcT3sX1myuIF+Q5G7RZYqTYex4OXcj/7uhZFi7a2vAlYyS5pq5Ykf38Vf49Q/5
	 KvpdDhMPEi5ioUr01k6wAzn3I/tp1Lwq2TnGtZb91tinwWWunL9FrpYyYhRRwP7bL5
	 26TNj0HozWVlDSjcPGS9RRCoSqjTIaMh2aes34TIyQaiMyQoynL3p7pT8cVnkttrRt
	 PpLktVJubQh5GWxhgtD1fxLEmTh4k8MXzPpVd9Fq970+AGL8ipKMuRvlCef16Sua2F
	 xWfdkONh4oG0gSWE8km9ECgLkjYT2QQbtUkPvg7N+3CNb2SLVeVOdNPaA8pndO4Bmc
	 ldE799M/56ZpQ==
Message-ID: <sashiko-outbox-250307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v6 0/4] rust: serdev: Refactor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Markus Probst" <markus.probst@posteo.de>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261204-rust_serdev_probe_refactor-v6-0-0e12b6e6853b@posteo.de>
References: <20261204-rust_serdev_probe_refactor-v6-0-0e12b6e6853b@posteo.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 17:23:58 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patch 3: no issues found.
- Patch 1 ("tty: serdev: Add mutex lock"): 5 potential issues (1 High, 2
  Medium, 2 Low)
- Patch 2 ("tty: serdev: Export functions to pause receive_buf c..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 4 ("rust: serdev: Simplify callbacks"): 2 potential issues (2
  Low)

Detailed reviews have been sent as separate replies to patches 1, 2, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-rust_serde=
v_probe_refactor-v6-0-0e12b6e6853b@posteo.de
