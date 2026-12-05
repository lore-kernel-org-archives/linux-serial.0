Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479540;
	b=IIFcCQJCoRUwgJXfaiC4kL45VohybdzLgHchjNnuLFoa9Foku5ssPYxEauFmj5vaRt5g
	 LIQ/6KXTVvHOfHZchoc3pCD3slQEEVYV69Z32GlIvPxMvJKqRSQkR6V6wF+vmxQxgeStW
	 f6sacaflU03e0EN+QFSjpckG+YAH04hRjXkNDsooKpcyAd81VEKBBcXryEHASluuPAOv3
	 qUW7wvMnidAtggTNLauSXlVNzICaMryvZpz9WlBEIYKtx26lalKHVXDgP3McrGKvA9FEH
	 pbcBwNMFQ+Cl196oFtCaLuCOp6JAlCTZpwuF79Xg7vhD9hUQa0bx/ZstGHGRaCPdy9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LaLfJkNMKkw1w6skuKSlZ1FeSWs/zpOgQMpgI1wROvs=;
	b=Olu7Iyys4DrO5ccWmiDbMIHhKmSNfhQFPp2UI5/ZBIj89Pr03aQ4NyzDLVojVDyDBMIY
	 9Nbeh06oJevVOn2G6zvfUN8tsO1FKIcZRHukC5GCzRhTXDp/Us5ODgLhOkxgIO5C+c1iI
	 ZPJd/NWR3DP0+Nb4yTjhyr0uSps1yUzxnSAJvtMHiN/oAXu0/vSbD63dtq4I9a82O8Uef
	 tP7C4qLmyC5T+Up+71TrT/6uFVkcMMyGf0y+ojDS3/iCupKU7LdSmBjCgHTjDFLG2FCiM
	 npGIK2PcK6sNCeb7QWnSPVtR6Xw9abKU7DuoTvbTUdGcU0MyAXxRFbnFEEpLtnIE6CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtTgh3Ps;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165B2606A322
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 14:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtTgh3Ps
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C46C1F0092B;
	Sat,  5 Dec 2026 14:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796479539;
	bh=LaLfJkNMKkw1w6skuKSlZ1FeSWs/zpOgQMpgI1wROvs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AtTgh3PsGkUv+0z/hkLuT2hgZkvykhupCXQTouK9HzEsRwUE3+zlhN+r8AhlsmA9u
	 cLM+o/aMwoDxyG/xhfBoLpD2lkW0Wm91RXTjnk7pTpFqsAWv6+RAdtiHwwTB8Vnfyg
	 ETWRFycUBncm9lrsPhks7xj8IfiFU7eUv4vMklpy/OyY0X5IPH4N0ev15GA7802L1x
	 UvKnnS8YWMYQEtydcecaoHtVLlQWYUFLB50jAQw1DnAqa2xAP2uAxSv3m52nEFzYUu
	 Lnw0v4tqzUNs8I9nRYEIoaxYUPiCAmV8ednYfoP6i0LYtMnnSq8148vxZDy1XpT1Od
	 GDscDYguYQuaA==
Message-ID: <sashiko-outbox-251616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] serial: core: fix NULL pointer dereference in
 serial_core_unregister_port()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dickson Wu" <dickson.wu@certik.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261205-serial-618-v1-1-ed1f370c3295@certik.com>
References: <2026100500-unmoral-shrunk-9a8e@gregkh>
 <20261205-serial-618-v1-1-ed1f370c3295@certik.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 14:05:39 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> From: Ruslan Valiyev <linuxoid@gmail.com>
>=20
> commit 499485a67fbacf4d9afbdb43522388c64f853428 upstream.
>=20
> port->port_dev is NULL when no port device is installed: it is cleared
> on teardown, and never set if registration failed before
> serial_core_port_device_add().  serial_core_unregister_port() passes it
> straight to serial_core_get_ctrl_dev(), which dereferences it:
>=20
>   KASAN: null-ptr-deref in range [0x0000000000000040-0x0000000000000047]
>   RIP: serial_core_unregister_port
>   Call Trace:
>    serial8250_unregister_port
>    serial8250_remove
>    unbind_store
> [ ... ]
> Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
> Link: https://patch.msgid.link/20260826084654.1392851-1-linuxoid@gmail.com
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> [ adapted to 6.18.y: release the explicit port_mutex on early return ]
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-serial-618=
-v1-1-ed1f370c3295@certik.com?part=3D1
