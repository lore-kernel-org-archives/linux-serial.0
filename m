Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945181;
	b=VKUG+4ARWmhMa74gOUxtOfGAR2jPiNzYz4Mu6ZuZC1u+rdRmluw+nwmWAqQXLJ94rOQ1
	 i8v80UySdCy5jNoKSQiu4Y/85Fr8jGLlpPv1DTLF7bcKV5WKh2fiiewRI1aSBlb2rS8T9
	 HJ5L7yByDGtsIdgO3I7eSPvyGdM7MXAjijIr7VExBPNQ7pZ7ErxOKvXZpkrM3zsaSUUUC
	 tTlyGbaUHSTRSkNUidyeFYBq3jIT6SwmkUceBPf/aWeyhBt7Q1yqGpNmGGHyC4CNpOanp
	 NGcaeO05E425dRn/SsUKyIVV2Xhrt8woSc3kk4a9VL9mfogid3NVBtJT9E509HyjKww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F5I2PXX90cWyo9WfOgxT7u74QVUprKbYFdQ/+KxpvME=;
	b=zT/1Um5kGTgwyhzqfQT9aXMTmNRAwlRX1UOD1/kbPcUSwhIczAQEx49tq6T/Eo0XooU3
	 D8jzFj6PQCvMvoy9nG65qGIi4VywltW7QWWDet/HInbgReF1zKjMm/eSw/fr2JMstWjIR
	 xK1UKevi2So4IXrTrbNffQATURe/rw+4Lfu4rx2vfRnJoV0fcLjUbSy69jS1r8JcLykLk
	 x4Ng/R/W0+CoN6rSjzJPhbu8fXA+Qes0aroO/QShalzpmHqQRA3jnNsfH5PMIdIVyMuR2
	 WU/KipfXAI3J7MGYH6q7FspfpalxC3KkFc+eLWxj0hvvqQIwOB5lidsYABLoRYRoWxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZBKgA3a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E0E606A31A
	for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 13:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZBKgA3a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18B551F000DA;
	Tue, 22 Dec 2026 13:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945181;
	bh=F5I2PXX90cWyo9WfOgxT7u74QVUprKbYFdQ/+KxpvME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PZBKgA3aqnbHQYGFdbYELwWLQJ+Ps5BPYlABnZi6u/bfXqBGAJqIRH50B/fhTHDgQ
	 C9YmNp/RRWD3seA/dvMYNNbHV/2eD2hQpg1xj5GmhZTfDtHFS9sq+MQBFpj0m47UyQ
	 rCOdq1AwW2DboQAMqYp+gaCDVlS1dSLDwuy4sjyBlAfGJYpPNEIu6utmEs9sb9C9Nz
	 zVjeCl2V4DrTCgBsexhRODqoXVIOmYBWaUaC65La7ooPRYhi+k1crnyn/EObw8GuOl
	 85Wu+3lNLGORi5jaFam91KN5hAafVtDVcYO+P0quuVGFCPKHnSErTSikEV/qX5MeyR
	 Pie+wchb3aoCw==
Message-ID: <sashiko-outbox-284368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: hvcs: check the tty_port_get() result in
 hvcs_get_by_index()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yige Jiang" <yigejiang86@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <rc-900-20261210-vc-427-50f92d8d8a3a@gmail.com>
References: <rc-900-20261210-vc-427-50f92d8d8a3a@gmail.com>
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
Date: Tue, 22 Dec 2026 13:13:00 +0000

> hvcs_get_by_index() ignores the return value of tty_port_get(). An
> hvcs_struct is unlinked from hvcs_structs only in hvcs_destruct_port(),
> after its last port reference is gone, so an open that finds it in
> that window takes no reference. hvcs_install() then uses the
> hvcs_struct while hvcs_destruct_port() frees it, stores it in
> tty->driver_data and later drops a reference it never took. Root can
> hit this by removing a vty-server adapter (DLPAR or unbind) while
> /dev/hvcsN with the same index is being opened.
>=20
> Return the hvcs_struct only if tty_port_get() succeeded, so that
> hvcs_install() fails with -ENODEV as it does for a missing adapter.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/rc-900-20261210-vc-=
427-50f92d8d8a3a@gmail.com?part=3D1
