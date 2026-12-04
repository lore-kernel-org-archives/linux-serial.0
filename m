Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378614;
	b=1wTpozyXOT4rl4ugyINcPSL82hcHQyDlfW5VCA8Jroo5lYq7fLlf/3ZWTLEOYI6EZFex
	 KicWbAIbcmh53npvguCtRxuOKH0oWv+YzQyRxI4XlsnBv/4K2EJpSM00MSOXe7YBS/1uC
	 Jex0bIBGohkAQTLAccjHBitmD3FQwPfhIqRg2EkCfsar/VSwFrPY2HPEG4cBXVxXWUBti
	 tZmkgCR/LcFPPYmkTZCW+pqyP4n3VO0EyBXNf71spMJyllcSo57Czyi5Y1oPzvjRML/1v
	 K8orZaWwKYthL+3QgBNPEfNeYKOUC/AkeNioDQz9/8fK9Etg9eh+eBCxOUb/YO/f08w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378614;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dhWyCqXwMpOJJiax4GrdfRIoe5pOllTgXtyPpWT7Swk=;
	b=0VCMWeo07tgcf6SeMuK7rAYigC5mpCgree9mD2Ccf2Y2STLTx9Eo/hgRDr/lbsl2i3Nb
	 wBYF6Saj8NZKWISAbu9YtnwftAQldcYjEinQJQGt9ovcKLNpnN/tNd5SZFOWtWTBnBoj2
	 elX9i6dK2vjvxGPeX/2ltJ9TT5uAQ0sm90XWK+Tk3cfZ1gwIRQLTA4IpGcz76Z79YCS26
	 JKgPA6VCNy9C7kBvGpW1a2GtKq/IAL5aQgLWqf10RzqAf+QOBZzhQ2jAtA9SADDjlRPSJ
	 RC1eUbQPvvf74KpHlE+8QTZ5R6m4nBytGwx47gwHEl1nVviiw63AkORp45HA3+yFxJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KL79tvnQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED98606A32F
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KL79tvnQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 061F71F00897;
	Fri,  4 Dec 2026 10:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796378614;
	bh=dhWyCqXwMpOJJiax4GrdfRIoe5pOllTgXtyPpWT7Swk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KL79tvnQmNtNAmaV2keIUuEARjv31t8eq2Kt5mCYIX6M9C/ZuXv9scjoJbSEGdnI/
	 9W4AWkoV1rnUThwOwsXsDcWP9/x8XE70uMNPGmi0IuaU73vToHflNvx2hrpeQmUFY4
	 jsf3F/HLkhafyXfm1HaAHp6DmCklnWnuF3A+SkOND7LYh9zkc68Io3GZss+usPuzR2
	 yz3n79hrOYI29INm0ay5llHvP7fyQscFXIWaLF2k/PDItqDPUXbFoA+gtiaORSIF00
	 JxXzbJ3SOzV5hZKKD1VCUnuLB+KGH0rGO/FVKNfWBilR0AMNL3CBPlOpxKLHu1d6yz
	 9zrWI7aLNEkCg==
Message-ID: <sashiko-outbox-249564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] serial: 8250: check DMA channel configuration errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261204-submit-serial-8250-dma-config-errors-v1-v2-1-fbfbd59a41bc@gmail.com>
References: <20261204-submit-serial-8250-dma-config-errors-v1-v2-1-fbfbd59a41bc@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 10:03:33 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> serial8250_request_dma() checks channel capabilities but ignores the
> result of configuring either channel. Those checks do not establish
> that the provider accepted the requested slave configuration. If it
> rejects the configuration, startup still selects DMA and later attempts
> transfers on a channel that was not configured successfully.
>=20
> Return the configuration error after releasing the channels acquired so
> far. Both the common and OMAP startup paths already fall back to PIO when
> requesting DMA fails. Check configuration before allocating the receive
> buffer or mapping the transmit buffer, using the existing unwind paths.
>=20
> Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-submit-ser=
ial-8250-dma-config-errors-v1-v2-1-fbfbd59a41bc@gmail.com?part=3D1
