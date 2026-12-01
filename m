Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122402;
	b=1ATi/tJMR9epy44QEFgfso6BguuS6IwRFmHrCLgg4SAs8HjMcn1mRGbH1BaLujzZpciD
	 31NnIOK1+So51JzE+d5+H/sSH/c75SSB/YasRndh4EWhOVJFZLVsJgxlat/h7D5HR8pWJ
	 3fvKz6CkP3Vdydq+7XjBEuea/O+n1M7buGtMD5DJupffevZ4VNhQHE9rjT2MwbmKH11LG
	 8wvHK2nUtoUesD7FhVGNcHVpZMixL7g4BiTCMA4QUZDBi8bIhNIf4JihqhZVU57neXu/I
	 6vGp4jJd7m9T2osw6dASwWDRImDLPibBtqk+qgbqm+zpPOzSwVObb/QAhu3G35caeRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122402;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mJ9pEUe17EfVZ8FhV5xryvBvp4FWxBMktVD1Ozc9zFo=;
	b=hEs8PZPeV+PB9iWdTj9M/da5KwLd95TrDv6S9wsJug4tIb8mMHZfi12P2m+DIw860jfH
	 cbk7xhkDN893ZrLrIQl90AwU8VXUZm9645y40zHqW4USPomv9XG/uZgKaIEJJ2G8LAn5r
	 bdX23MR3fPyjXBzBKp3MXtb/iU2dMDU6eUHv2SySI/CMViW3ES411T1s7eZUJbe6y1Xt3
	 PHIWsEsJchXypOwVLfk69wv1CZAZxKe0EsdthOVxa0t1RA6lpZYMeADFwiqwhdipb2OT9
	 1+yZALmxJ6pGWrxFPk3STIms1ZzWBvNwXD9kOaKQlOq8Ye2TPmcvqEiE29AdIDda1zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYN8q6z8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14136606A31A
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 10:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYN8q6z8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A5061F00897;
	Tue,  1 Dec 2026 10:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122401;
	bh=mJ9pEUe17EfVZ8FhV5xryvBvp4FWxBMktVD1Ozc9zFo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UYN8q6z8h8f1Y6y+8gln+bcRmCvkfOyouVDzk1hhT17/YkZRT+j1vMrXsSrwpRF4+
	 Sj4FjBHl6Ht17ed2XSny6V35Y/b8sXRX0e3J/tXKYrq6+4uLuYELrxB9XU6xA1ClJi
	 QCd3EBakHVkNGvzDOgga/oiGzhod8gFB/eI1kmH4ZXpTFDAL5LUBwNRytIOhNWHJ0Y
	 bx55z2pDDsntXJLJLClv6PqcCaFsCqucVlt+Yg5BPDDov0wkIJd4cniIJjYnAs62sA
	 0C2pL2SZY8tF9pFkzwPIrAloOrs2Spu0cTBNCDx+SzRkSlPxVU0GYWj/iF2d1AC+sM
	 AEhxMzSTOZQQw==
Message-ID: <sashiko-outbox-243103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] dt-bindings: serial: snps-dw-apb-uart: Add Allwinner
 A733
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vinicius Pedrosa" <vinicius.eduardo.pedrosa@gmail.com>, linux-serial@vger.kernel.org
In-Reply-To: <20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 10:53:20 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> The Allwinner A733 UART is a DesignWare APB UART, but it needs
> SoC-specific handling so the driver can avoid stopping its clock during
> termios changes.
>=20
> Add an A733-specific compatible, with "snps,dw-apb-uart" as the
> fallback.
>=20
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201105034.1989=
5-1-vinicius.eduardo.pedrosa@gmail.com?part=3D1
