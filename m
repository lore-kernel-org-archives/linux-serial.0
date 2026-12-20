Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791657;
	b=rtMLgpWnAmxkWvqJ0WU3v3+avfzZWVD//6D3DH1srEAQr89lF9NyiIdW2NYQqxu1Hzhm
	 bafcELT9qj9sEMxJPAs5zY8BVNfHiwG5g7yFNrxZBxqPikJmdl6ICR5GQrvrzvE7/cPJU
	 Z4IJTOM8CgCOtZtcgF5xAQRaNi/p92TFTDf5sYNk+rNXIMfZP2ZTlQyGkKARp7YA8XznK
	 1wziryEc4kidBTMxDfGPv+W/KPpbErOKhodJ2HTCJ8OyqeICMOscrYVP5PxXrTy9XrptF
	 aTiCGQDvH2MtUzRpeQs+H6amDDxVG8o5FkBv18nL8uYHsiGTpXqfK76nyP5SMiV5obQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791657;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IWQuN0TWuFgyVkGssKP7gksEABGC+9xkoccmjaZwvLg=;
	b=OJdyujsKDIfeRyR/JrJGxs2wj5drPUinImM1OTcDk6P2/P5WOqE3fkgGQ6fsCxeDtQi2
	 Fy3rW8BIUE3COhKv6Nysiq3F6dEIJ5VFAQG71Hb03quyainwMoapCrP9wXpDu6lvAZt/j
	 T2JR6wRHrWB4luXWf/fKI0yJcLhdmRtD8JfgfJi3Hol7dpODLY3U8EE3XV03a84Uu+cHU
	 fVH8Dpw2jeYUYgJwcv4nyKZ3UajChg0zXcUlKOqdVl++fF0N9K/rBfz2mht+8i38PZGvc
	 EY2pNuX3X/U2ut8OMKRTSCOKQotdWwyOzvBN+Ew8aXgPtf12yQLrodxAfT5NQW1+kEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YABB3bNR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C6D606A32F
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YABB3bNR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C212B1F000D9;
	Sun, 20 Dec 2026 18:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797791656;
	bh=IWQuN0TWuFgyVkGssKP7gksEABGC+9xkoccmjaZwvLg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YABB3bNR2fmscHycs+Redl2hOmIJHafQyxB+mWFe7YZADMYKMWAgAyGG9O8z5UaDN
	 cc2E7idBLGZo130YDT3eMRwMsmEDTdp3CcOTkXK+KgYjCtyq++JISdwCqXZOVopYQJ
	 H9Ac3tkN1R9fviKuD3Tc1ZLgyaVaj0l9Ctc8oEReRdbagX3Otqb+1gaw2XPpAZurtL
	 ID+SeUfh4RtrpbiRYocWu+CXASEY8GbMlaUF+wy5hPlMgrxi8vjGpAIq/0z4GpE7NC
	 V23VKrPVhGdGdfaZdkhyDj/1nmawJOngBkJHOixb9JhkwF6AGlIRRUZ5odscdSumLS
	 f/R4csrZTPAfQ==
Message-ID: <sashiko-outbox-280625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] serial: touch watchdogs in nbcon write_atomic()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bramuel Barack" <bramwelbarack89@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261220182422.29287-1-bramwelbarack89@gmail.com>
References: <20261220182422.29287-1-bramwelbarack89@gmail.com>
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
Date: Sun, 20 Dec 2026 18:34:16 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 1: no issues found.
- Patch 2 ("serial: qcom-geni: touch the watchdogs in write_atom..."): 1
  potential issue (1 Low)
- Patch 3 ("serial: tegra-utc: touch the watchdogs in write_atom..."): 1
  potential issue (1 Low)
- Patch 4 ("serial: sifive: touch the watchdogs in write_atomic()"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2-4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220182422.2928=
7-1-bramwelbarack89@gmail.com
