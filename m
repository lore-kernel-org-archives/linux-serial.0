Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797643312;
	b=4ehZnRPdKUzeZ5OQMdbo1dV3ELbtE2MGJ1mdk7t0bgF/xqrisUI4digH1XcOCsLjT96X
	 j0hnFW9WuAi+5jBULuRJIF6eXUwBXw2AvT6ZVYqPqm00b1BBhAxiu003zIzqeSVRtWYZk
	 Qh0Rwc68n6esBfHWijQHOh43L3T0faY/q6FMky+m6Fl93OyKZFUqyzzS80NvrOpdb7Fc9
	 pCQVCcYoXgFD92oLI5zXoRGMcEAmpVL+ymJX6D0ghCm5D8yXG+D0Kanj1flwCA62FmpXp
	 44eIaUfkhvMbYXWDveCwYM9bbr7W6SerXuvHBHw+1k2yKcV2ryapGo0KtnojelMKC7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DAIpazmH+N1AVGToec6VAMhupIz2iial+YelcId6PWg=;
	b=RFTKMyhqJs2CWRwxMeA6FEz9tRB8S1ZeLi54XFSPd5Xplglj8leymyghN/4AIb/8NZYA
	 +S+yOk0Pxin0xocbwED1oYdF9e9GV++qjgkJ0M8sH0cTOj20pV8Q84mWudP6NwR9T5Vtn
	 5qLkiZdd28EzuwfqJ8cDOVQPn/8GT3fNMyB1/1u5zUp8UGsTP+yyacSyKck3vsrnIciAo
	 LHI0HPRPNhnehjqg1tB3QMK8OsHwK5jdxb4ztTjOSczIwCFfGpMzC00/Ut7BiRu0DZCoC
	 7Y04scJP/VQVcn/3oZ66YyRY+xAQaA4v8feNC1sBbJRzhq7SviN6VOX2fmsAssEYRvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kC8rfE09;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69256606A32D
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 01:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kC8rfE09
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCECA1F000D9;
	Sat, 19 Dec 2026 01:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797643311;
	bh=DAIpazmH+N1AVGToec6VAMhupIz2iial+YelcId6PWg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kC8rfE09EgmXy4PPANZTT1URtDSosYr4nep1BS7gUZOR6fuyl4axoIwmfXXvUpW4H
	 dOGSmLv60yOJr0rCpTZY83457HhQpOFtpISDAfzLLJ2zbPV5gHN/UEdbd/9hGpdgXU
	 4goVG2KqkU0cQeoHgMUtEUgkINcZBsxtaVpQfssxtPPrputsX/Wlt4lq+m2A8AZ5ve
	 kWh07vFEPGUoflkg7F4x5vpRGuJ53pBG5jt3ZRvz17X/cS4CapI0rp+p+j3e9i8brl
	 YafnwcdpLFJzqBB6CzKatKZA9bSjsDcCOpnt2gwSwq0I1dXeC8Xhz/7Rmfs5KlwoJl
	 52R0Eh5nOoCrQ==
Message-ID: <sashiko-outbox-278889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/7] x86: Initial support for MaxLinear Lightning
 Mountain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Golle" <daniel@makrotopia.org>, linux-serial@vger.kernel.org
In-Reply-To: <cover.1797641956.git.daniel@makrotopia.org>
References: <cover.1797641956.git.daniel@makrotopia.org>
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
Date: Sat, 19 Dec 2026 01:21:51 +0000

Sashiko has reviewed this 7-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797641956.gi=
t.daniel@makrotopia.org
