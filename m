Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965204;
	b=RkYKS2oGlzsulWrW4fnqQFv5j9Fody0c56s8E1jbMx+O6Kvs4owBGIqXI0wO5axpiVms
	 2UgEn5WXoeHawwqMdL9rL7xwBFF8AbCbQssKVVs1SrqPVCmrpe1P+ekyeTev47Elddr1o
	 +WPXnmT7/1SGbz69ebtuLbua7fvVgXTHDkWD01k9+gg7/nHr9rksic8PUtuIgx0vHJ2N7
	 ZGvitKWwvI3JofiO4WCle4MoDj+G54yUBuQcABkRz0BmmseAXcqPyNOI8fTxh5FreQgrZ
	 VuSyHIrDwKFsbJmgkka5XLGmzH/1HPj9hXFUzK2RW3JXcATyKyigBDpZUM0fBFlBSDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z8gUwJdWeVxBpE5VKWiJ5pt20jPZu0+6u2Dn3IvFtjw=;
	b=gpzfjkEciDnJQqpYpJLyCrDYDRKdAAhncNk05ZGBgkZTyOw2NXOVtWhAcNWKHGfmILmu
	 aKo61udwjTtbwMgrky5be69xklS6mHxLRop6UX5XT2QlVHbesWwu16wM3gWuPJ39pzjbl
	 2i8ocbAThP59YH6paWQZ9RPyG7Bls3BLC4NZRbbtMeanlvdUaNMBAWQ/rF4pugSg/ZULr
	 Gzwvoo8jNSe164nXuWxcW3Y1atUg0qRFzY1uSkaRv7R5SsyxupkFqomlf6jmy9JoUEVRZ
	 wAM3cUz5QYLwKP9N5WKp7X0pAriDaUOINkaItdK8Atkl59nkkL8B2wxNy8+Fy7FOw3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVNPyPue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67E9606A33A
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 05:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVNPyPue
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 359711F00A07;
	Fri, 11 Dec 2026 05:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965204;
	bh=Z8gUwJdWeVxBpE5VKWiJ5pt20jPZu0+6u2Dn3IvFtjw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RVNPyPueHnSkVXTrSAZ0UAAKZPhWgqg1TRRS6IUbOzrSswltyzlHVagq7uFfNmGMV
	 nR/yVvShsF/Cs7XR8mmByMsePgAfpFmhcedebnKCX4UEOfCM6UXzyDAOLiRhlodAxq
	 16opKzniK2HIBzbCc+Y1YPZj06L6UMcJqu0yfigLMFnC3WTYnz7mRH5NpG6dN8X0Ua
	 yKxgmgPAY1r/Dg8ZXPBEjYIbQvXvrr+/Bc/giE7NpKL1QR6DnPIFidJg/A98ct5xWh
	 5hKQXE9rox3vKqq9AQDLC+pBHbVx0pnK4YurIFuIYLaK2ULbstb+2a6NqcRUxyLrPy
	 Uk6KaVlas9YYw==
Message-ID: <sashiko-outbox-262586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] serial: 8250: always disable IRQ during
 UART_BUG_TXEN startup test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anubhav Gupta" <anubhav.gupta@rubrik.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211-fix-uart-bug-txen-race-v2-1-eec0cfa10ef6@rubrik.com>
References: <20261211-fix-uart-bug-txen-race-v2-1-eec0cfa10ef6@rubrik.com>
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
Date: Fri, 11 Dec 2026 05:00:03 +0000

> From: Anubhav Gupta <anubhav.gupta@rubrik.com>
>=20
> Commit 55d3b282b906 ("[PATCH] Serial: Mobility's 16550A ports need a
> helping hand") added the UART_BUG_TXEN startup self-test at a point
> where port->irq is already registered and enabled. Commit 24b98e8664e1
> ("serial: 8250: always disable IRQ during THRE test") later added
> unconditional disable_irq(port->irq) / enable_irq() around
> serial8250_THRE_test() because the live interrupt handler races with
> the test's UART_IIR reads on SMP systems.
>=20
> However, the second startup self-test immediately below it --
> serial8250_iir_txen_test(), called from serial8250_initialize() --
> toggles UART_IER_THRI and reads UART_IIR in the exact same way without
> disabling port->irq:
>=20
> [ ... ]
> sleepable open() context.
>=20
> Fixes: 55d3b282b906 ("[PATCH] Serial: Mobility's 16550A ports need a help=
ing hand")
> Cc: stable@vger.kernel.org
> Signed-off-by: Anubhav Gupta <anubhav.gupta@rubrik.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-fix-uart-b=
ug-txen-race-v2-1-eec0cfa10ef6@rubrik.com?part=3D1
