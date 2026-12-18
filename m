Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560829;
	b=aL0/VIHfHCdR0bKL7fzRh47mX5kXdmaWiBkOJDcncXYNtk8bIhMBGkydK8wOl/PpX4U3
	 ALnJpfeXOfFfQAM2jjKyRqDL55Iv1yyBQERovnCAF8jVlHQwjxO+lOfUANBJB7LQgQcGY
	 T6yi/oTwVqPoVmnG5ENRBBIhCe2Oy17ZCNAFrZuWwGO1XiAzNbFhZ7nQXYUgg0UXAnRfa
	 akxbyC/OoqBkrQY6UhpjqcBGhw6DPBxQU1xLakzrbTETHMRtYPzq73OuArXoQ50OZpOv0
	 tbfLmTaf0Jpcg26sVDgWNpjBUL3obMN1N4zOzrye2m6qUP4wABj7D0Re4z79WyuXjCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560829;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nlkL9dQHc6dzkjbxVXPl/eMMuziVwlU4jiXIU1taT+Y=;
	b=nfQuhWTlzmW0X5WUXm9fR2vuV4p7oKmx/Uqirdh0kLIiKjl2H5iHTbCCUVesmlR7H4I6
	 mDLVVAnnxQAe1WYFpiwHpoEWkjB5isUkuuk9cyQvk4bXbXVFvRDCAXPmp56hIiXVpR2h2
	 pTgHoub44BvaVoe0VSSTmppRKC3w2dUi4do8QNsFHP7iD3MTGprhLcO1RvfJ38bZP2KpZ
	 LwHWF5aWWoSVAurFmdguGFePf+kLd/Dta51g6ynhapUsdmbwBNugjoyZcbR7AJithiP8o
	 ZMAwwDtIs4b6kBXqSQ5VwFbDzpguV9YFyEQqPBaM8tGxenXnYeQHQOs+fWxL2D85YPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5uZTTJn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC292606A31D
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 02:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5uZTTJn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9521F000D9;
	Fri, 18 Dec 2026 02:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560829;
	bh=nlkL9dQHc6dzkjbxVXPl/eMMuziVwlU4jiXIU1taT+Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f5uZTTJnl7VgxAanzO2X72xatzKdZJ7kzOmtQs75915k/yITKym0V9MAwutRG0xYV
	 GUllRjY2nyaAubEmQM+2YlSeIxH71mEfortPJiCro2WUaSuDmFXlgfwOv49bDfGrvf
	 4MC7bPNlbz6M4xofz+za/9w6cWiNpobhpgcT4W3eNVZHwIt3hd4T9xTdGQfYMYqG7E
	 UtJQIX6m9q7SNi/0Hdbv4GKdU+ZD0Y9j08HcFpAQ/ubZHUo88Ud8blfD95ZK5qHIAl
	 pADCir+rhiVLaBG4mDtI1Fa7EBKWDm2AoFsLtjQpRznwgWKE8cPDAiom1RtNecN7Xh
	 LQdmPKK4NEHcQ==
Message-ID: <sashiko-outbox-276573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] kgdb: Warn against sharing the console UART with
 nokgdbroundup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xionggui Chen" <evers_chen@163.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261218022301.31414-1-evers_chen@163.com>
References: <20261217073956.16265-1-evers_chen@163.com>
 <20261218022301.31414-1-evers_chen@163.com>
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
Date: Fri, 18 Dec 2026 02:27:08 +0000

> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>=20
> When debugging CPU roundup problems with nokgdbroundup, other CPUs
> continue to run while kgdboc polls the UART. If kgdboc shares the
> port with the system console, a UART interrupt handler on another
> CPU can consume incoming GDB packets before kgdboc reads them.
>=20
> On a four-CPU RISC-V QEMU guest with roundup disabled, GDB failed
> to connect in seven of eight boots when the UART interrupt and KGDB
> ran on different CPUs. With roundup enabled, all eight attempts
> succeeded.
>=20
> Expand the existing warning next to kgdb_do_roundup to mention
> this failure mode.
>=20
> Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.c=
om
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218022301.3141=
4-1-evers_chen@163.com?part=3D1
