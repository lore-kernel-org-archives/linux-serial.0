Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625357;
	b=STaUEI9axsuAqckoT3PoGpZTytm+aJDfMoi8IS4y3jwQru0VUWpIQ6WrJqb77dqV749B
	 HIk9fDMGrQ5gOR9LZbp2o4vFu6/JHqJH/tGdLOWkDKKDSpoqrxeqi+8468nGEO0EpHGA7
	 bnWysZ9xtT7YRSHSqZOUSUlAdHhYqJ3G1wUEFWaDGNpBYp5abXgjtm6OHKBXR5s3sLBxx
	 LtfNiN+gFXoETzr37aSj7Z412oqNJdnBZLPo7oQFY/uPqjqUpg+b4nD4Jf0m1rOCHwN0P
	 bziiMorwC8Uj+F1LCxZJnpmSIIZBgTL5lWBjEcucPHZ6RBMwePaAKmJlxvs28URbtvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7wZNfcyBbjFuofCyUakM+1k+i7M2ydH6WltkIEdO7Fc=;
	b=SCkoW5RKJozij7pMX/yvdxN6HjW7+jzPUkVfiSBLaa65fbqgBuAI9NN1nidhZQ1TLex+
	 ctZJ8ab5d0QQSrcwCIoOxNW8VPi3zCK/ZjxMIYmU2KNK5VwfINDJiJwadNXrPZYleCDTg
	 oUH/FErQ7gPrB49qtklsCmWVmQHC1YqUSuRS81qVTVPCMqy3y2rlkOUShpGT0laBcA741
	 ab2wP5xjllRHuklLM2uOk5+G+EjVJF8/DqUn+aaX5xpVzgVNzqTVv2sUFAGL8obd9L5a2
	 WnQWwpEQpvRdVdqbbYXChrgsKzKuI9XxtqYjOsve21O48ev/p4yjyFqBYHIl40wAMog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYWPsmhE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A60606A32D
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 20:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYWPsmhE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698DD1F000DB;
	Fri, 18 Dec 2026 20:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625357;
	bh=7wZNfcyBbjFuofCyUakM+1k+i7M2ydH6WltkIEdO7Fc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lYWPsmhEnrpnghpoDfu1nT1CxStEkvnQOr1ioJN7RPrnBz+XNdCiqsv72rd91sq6c
	 GkimYWJ0O6poD9hTOYy4VSm/fSoaZ28rKKNuc3D9bJtTtBAN7GjVii6nRfrMVMSpg2
	 sVFWcFbxsLo7VTp2WRKMUeaEjEzG3Dvl+YUa9iziBDRHO1w3atp/5/UKIeA4b7cmWw
	 4D79JkDM5hNEsniQk+T9dUaw4h9XKSAu4M9J9E6XdYb0ut3iYRcnkLekUHehYyQcN9
	 6x0iChCqAmZbFAL+Lgs3m0nB5JpIjOs7XvZJbWplgEIvSH3XNGx49XUqJac/yzWd6m
	 YwabZGKai+z+g==
Message-ID: <sashiko-outbox-278635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] Add RZ/T2N minimal boot support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
Date: Fri, 18 Dec 2026 20:22:37 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1, 3, and 6: no issues found.
- Patch 2 ("soc: renesas: Introduce ARCH_RZT2H helper config symbol"): 1
  potential issue (1 Low)
- Patch 4 ("dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2..."): 2
  potential issues (2 Low)
- Patch 5 ("clk: renesas: cpg-mssr: Handle RZ/T2H reset register..."): 1
  potential issue (1 Medium)
- Patch 7 ("clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support"): 2
  potential issues (2 Medium)
- Patch 8 ("arm64: dts: renesas: Add initial SoC DTSI for the RZ..."): 3
  potential issues (3 Low)
- Patch 9 ("arm64: dts: renesas: Add initial support for the Ren..."): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 2, 4, 5,
and 7-9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-t2n_bringu=
p-v2-0-ffed55f99d27@bp.renesas.com
