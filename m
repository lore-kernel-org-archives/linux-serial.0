Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322512;
	b=Ety7qBxehtJr+Hquv9f148ej7xHt1uXxzU7FLtQiCBPvqMT83+Af8h5+i04MX/LJ7Swj
	 CqFEVnA+a34cMmxWasPKkZFeoKTXHRl+4JrIn2pi1/e6QFqDieIQHmlTH9rLaCXY1gAn5
	 NumFIlF1DPcV3X5rzwJ+N2ZZ09OiUIB1g7qq5yUz3k6vQQjVE/SBVwe+3eY1E9KDKb9nB
	 B9MpZImIsrwi+bQIAj6dtOajkWozoWJkZIVem7Qvjsx9mxor4fLfzgM8F3pvgDUjS/gn/
	 SIfLVhC1RyG9IWhCwPP+OQlc/6I5oqQVnEujSh7Cc1392ww0rutnJCdHs1EnmFtBIdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322512;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XePcxmGQ/KS/C4Zcp7ewJnmz7f2jaukT+HceFi5S22Q=;
	b=F6rkipjLif+4oJemeJFdVpuW17eerq8e4GHhZbCP9j8D6ePbGr91YaxUriF3ebLb4oM6
	 Nc+sefpepKw09HrTNy5wllqNWcIVKo9mk2QtGb2xDNHPj7VUxik4eNLY/52PYlZKDxfGx
	 ARVFXVHNJWfTFIvlYNQMfxeXmJdpddcBfqOI+YMH6UZiGdVM9ff2jcoeWchxV5zIC9ecN
	 tUGTPbnHISBpjq1oC8Zuand58JjPgrVTRK9eU94O5xg7Z7ZyHYQHDIZGjXzVIKi1uFiJf
	 siJWOIEI8F8XwZZS0kptO6pqfiR8GudSsCViaIOTFUCLItSvzN8R1SiATmHGXGAKEKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Co5J2lmg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E13606A31F
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Co5J2lmg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4835C1F01564;
	Tue, 15 Dec 2026 08:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797322512;
	bh=XePcxmGQ/KS/C4Zcp7ewJnmz7f2jaukT+HceFi5S22Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Co5J2lmgk5HKBQSG9Ff24gEZ0xR4CuGqPbFhIFYfNXaeqOSNbhoIJJLfATD6sE5fR
	 hWxfwKoiBHr7N4yXZJYiwwo4hITo+xZyOulwCN6QVd2N6NHDS8ZgoUPESFgzzPqJ1M
	 Ua8oFxFwb1LR2xvfSiixko7S4Ii5ad70yf0fmDd7f9wTTq1xjxefRD146RV+UgqqrM
	 PO7kYJUmmFN/Ce8g//Ylj7hyEgqs70otwH2WgnTSg77GPs4Q7brf0cCw15DKyxj54D
	 wr1OSbKfjjvbhc6ZraDM9vhFq/7l9Qydd2JC2XZZZbNoc+MVk3+3+i2o7flPSXW3i2
	 vG+sSx8/hPU3g==
Message-ID: <sashiko-outbox-270180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/5] tty: make tty_lock() reference-less and private
 to the tty core
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SmlyaSBTbGFieSAoU1VTRSk=?= <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <cover.1797321601.git.jirislaby@kernel.org>
References: <cover.1797321601.git.jirislaby@kernel.org>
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
Date: Tue, 15 Dec 2026 08:15:11 +0000

Sashiko has reviewed this 5-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797321601.gi=
t.jirislaby@kernel.org
