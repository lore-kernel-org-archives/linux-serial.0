Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548930;
	b=CKC68+4MGvqgYrwyqbNMYcZS/YsPH9C69RVll+Ub6CtIAM6YUk4/VVyV4GGkeWm2FyVD
	 QLRF59Rj0+dl7+e8W3s8kmhq37Ltb9/WFZKdtU9Y9ePvR6ApbW0gCWoYgBgkM/xp73+W6
	 iamuV7aNLq5hpcR7s3Q+6udrDM8QWeN2cbahdDg16tiJBY0MmXf0SZhcxbZh1S40PYHFn
	 cnljMB7kqP6xW4grCS99RGYpUbBTuAlfqtvPfLs1sOk77KwXsiJuQ60FAKicMG+nCHyPX
	 2R0eEZ4+i8rDKBb78J0jPpkSs3mHV6MnGx3CqLIShQ5I5GPzm5fpU78tFOR0Pq5R2Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9r28aZfVSUcpNJipNwtKkI6rGZh7SLMNG+7G0z35J5c=;
	b=XsqW0wJWLoJ364jvOC5wKoEFFqr35UxVk0q5fzyOwpcE+mFNhqIEqi8M6Nu2mCzAIP1y
	 cII5EsIp9Az2fJ2kNhwgMc2qXYNxszI32i1qJTqOU3E4lBd+/1GQvuFCMOGYzeRO9U0Cc
	 wfXdWQbDB8ifhDEYzJ5NaU3t6lHfAq0feh6UfiiWB0xl3hTs+WkaJZGofKWN7gsSrIUsk
	 raflRvzJaoPMhICGWoxENwSphvO7o4/dkDNqVJ3lydrhEp4LEYtSGH8Ctv7OeD9jEFr/3
	 PMsLSuaM5Jz3PyZGNES92dPFPGX/tLsF7+LujkDelrKSzsxTUGvzzaX98xTJjdi1gOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YG3s3xlc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC8E606A31F
	for <linux-serial@vger.kernel.org>; Tue, 29 Dec 2026 12:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YG3s3xlc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC9091F000D9;
	Tue, 29 Dec 2026 12:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548929;
	bh=9r28aZfVSUcpNJipNwtKkI6rGZh7SLMNG+7G0z35J5c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YG3s3xlclhQntjy0yxI9ZMi8UypVsj6cT9YpRCvNsliWhw2+hQ5Nt/MKWFgDN2NE9
	 tqJ/pwWnDhx0mWp5OTKQ+pKOySGogrxgEuZHE+Yw22A8I/WzPruELxmvC5sAbhkh1E
	 2c1txWG2oBFApAYR8IxyXMVd805dmJ0jtvkpSDzFLYDMn88acroZHT6r+mXhbqSBpc
	 1dLo1PerdG246N/Jb8p6HgRbtJeIj/qOWYAFDTFUNz8YgFFrDhaCH768VfyrfN82N3
	 ZZuI9y9xF3JVj2fFk3RIQJm4FXHHS/9Xl+CXrMZUNdp+u62Wh/aIH1ae7AfPYEK8s6
	 4fLiUvhrW3P0Q==
Message-ID: <sashiko-outbox-291545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] printk: serial consoles without CONFIG_PRINTK
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261229124402.30726-1-kaloz@kernel.org>
References: <20261229124402.30726-1-kaloz@kernel.org>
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
Date: Tue, 29 Dec 2026 12:55:29 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("printk: make the braille write path work without CON..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229124402.3072=
6-1-kaloz@kernel.org
