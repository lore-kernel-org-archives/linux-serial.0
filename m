Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791605;
	b=NKbG4TPaK4cBs1wzhBwKJeQnRT3kTd3+phoV0iC8eRImOsg8LdRDpXMVUBYVyt8w3cR/
	 KcPL5GqUxSRIfobpr4cSYVBE8MoOvtFAKUWtpKclwEGRx/aCP+4mG5HyDWxOrp3JTE4J6
	 TmsCUNt9gZy4qb8375rnz1h05rVVHmg2A/fM3ws2uW7OYIuNeZmjEUOxinotAhqm7HPVO
	 lTK3hjil6tIVX5wdKUuS7UfFaMji2rOMzNSVZ0ahbLw864lsZ5Qhswkd5mQ2K+cn9qJdE
	 GwOKa4UySLitL1sq9kUGH+cteOyXLu8R9w3QTjhRUWXaoBlysBQyZzAN3vDqU1oweag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mSuKSHsc7ZHz4hwH9QTr8HWATWU5I4fZ24H4wpqxy2M=;
	b=DlJdzWnH6NHQiJ1KUNHmd1VOcIIupnSTKc2neEEo8pQZv5EGqFUNgrS7/vgdW945Vc53
	 FPgqXxs9uXpwBhZ5ALlTUzkenPt4+tSCw4S9ReFhgFdbmyXf8NpW6KSFmC+BbeHsYPZDR
	 QGIfi8mhljj6eMo+PjzOqFoRUhpwuTscjBlvePpe9LvQGFRdH0GbBQwXI887AhJkHO7b+
	 ppBLb2Chfl2La7mx3xn1CsIp7QTdCuLY2lytWk4606MBuhoHcxzkm43w1Bp/PprklJi+0
	 ZEESxumIYbTd77Xi3StN/DiTgSBGseaWbHfwTqwCIKqqvQFhU6tVCWWV8oc0JkA1srA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R7G9hT/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F736606A31F
	for <linux-serial@vger.kernel.org>; Fri,  1 Jan 2027 08:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7G9hT/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF7971F000C4;
	Fri,  1 Jan 2027 08:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798791604;
	bh=mSuKSHsc7ZHz4hwH9QTr8HWATWU5I4fZ24H4wpqxy2M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R7G9hT/xIQX3Hh90RPo5eNy/tztcC0/Awv0Ra184R4HplBwNw8L/weF3fWDqrjl5D
	 TfJ/gilmHIFArIioOhhxwOUgphQJXWbIXJCWD7uyIoQ0iQ9mzzouMfr8yRADkUa4Ku
	 Vw97nFUM2kqC0W2UDf2KvimjDVNftoSpSy1lIK0xK5/vMmVxJVVntGUoxJN1jXYg1V
	 fMzyOr5PYRTN6i8LqMwi0+IYtVBUAhgLvmqunDkCbZInrfclUfawifFv1amYbf5v57
	 3TBPcpY5kNyY3CuFWopMOUSWSQhaNQoIs65YuOaox2W9zJtFQu2v1CeH7BNk6uZAZb
	 Lzfg94G2wqFXw==
Message-ID: <sashiko-outbox-294564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y] serial: 8250_omap: set priv->line before enabling
 the IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20270101074558.634-1-liu1298662399@gmail.com>
References: <20270101074558.634-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:20:04 +0000

> From: Jiri Slaby (SUSE) <jirislaby@kernel.org>
>=20
> [ Upstream commit 8276a44f0a0b68c07b2331cc0058036ac4c4190d ]
>=20
> omap8250_irq() is requested in omap8250_probe() with IRQ_NOAUTOEN and
> enabled only in omap_8250_startup(). The handler obtains the port by
> serial8250_get_port(priv->line), but probe stores priv->line only after
> serial8250_register_8250_port() returns.
>=20
> The port becomes visible to userspace already inside
> serial8250_register_8250_port() (uart_add_one_port()). So it can be
> opened -- and the IRQ enabled -- before probe stores the line. An
> interrupt in that window makes the handler call
> serial8250_get_port(-ENODEV) and dereference a pointer outside of
> serial8250_ports[].
>=20
> Store the line in omap_8250_startup() before enable_irq(), so the
> handler never runs with an unset line. Keep the assignment in probe
> too, as remove and the system PM callbacks rely on it even when the
> port was never opened.
>=20
> Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for inter=
rupt handlers")
> Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
> Assisted-by: LLM
> Cc: stable@vger.kernel.org
> Link: https://patch.msgid.link/3b3a642f7df2285f49a7bbbe5d1c23fa442c7d94.1=
791873876.git.jirislaby@kernel.org
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> [ 6.6 backport: Set priv->line before startup runtime PM and IRQ enable. ]
> Assisted-by: Codex:GPT-6
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074558.634-=
1-liu1298662399@gmail.com?part=3D1
