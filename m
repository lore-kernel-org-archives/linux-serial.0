Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970260;
	b=OFLJnTRP25IjLl6Fk2X6+1smOt7d4Wp5hXnx+PomgPw2DE5LblY/iiHViulGgRQHJl0d
	 0f3NykkLn9DOVMHi1KnBzzYRYAuPamXlZb0UlQ/f5hdFw5ciURCpM18ww8HxiviFEqP3G
	 Fq4yp0X6upIWb4CoebApKjByaZD66SMAqVyHKm7xwZxRHhzPloW7SJ0OyeDadBLW7lxse
	 dSebcoevQnVqwg81wC27Rbh3L5+scapETbGoqBWdctE+2Xh1MAFIjh2FwMZMXGmZhvWtI
	 +chESr9NCqyOTZAkjwQIMiCuaSDRBrehz3h+CUvW+jC4Srw77ZP9wE5PycPgRUdlodw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=djxozOyxVQeNgnNFaBI2p+llaRen+Q2QOfwDz7CBMRw=;
	b=cBcQ10vr3ZwSH07MPGhWv4ks+NMxuQU98LTf9h8ckM5V9ZTQ1dK/DctefxgxBRP5l2cw
	 Gxs1oB7EUr4UlRbPIaqgGWANUy7Ll9yz75nUikzFNX67h/mjcECrz5LJ5XeU8mArYduqu
	 HsOmw0OFPFesghLV/E0pK9uzdD9nIm9zbm3Gf33FxYIsZeI+ex7JQO28LwHSI77Tuc6jk
	 WdsOwCpt5cdBiRWXLWXpNrHH/wcmCO28IhnJ1+dtvuQ2ieCeS+rfjGu2SVSZmK3yG4P6y
	 Yid5x9mygsj9TFr5OwI1529itQoRxwCSninZYSOKj2f4ksLhNZydnm5nT9+8o6hfISg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEDvqeqJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0561B606A31C
	for <linux-serial@vger.kernel.org>; Sun, 29 Nov 2026 16:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEDvqeqJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1A591F00897;
	Sun, 29 Nov 2026 16:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795970259;
	bh=djxozOyxVQeNgnNFaBI2p+llaRen+Q2QOfwDz7CBMRw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fEDvqeqJZ2ZT2gnW6avVQHrW/W7HkqA0BMv2DaHE98+BotQUUj8cDnDNI2eXotDst
	 PWmgKufQj+Ok1vfRWlOECE7l0OYNbYv66Fr7LWrJlaxg3fC+REAxfmhS8+R88PdWpw
	 YDAewAJ649FcBKzggnisPjElDiUHdz2CO4GX2pslJUbM6eeCKiiQJElzUyCppD0o/B
	 LTFM6rBgWLEsR/aIDjXpkYPbs8cqhwkkJFYcS8T0fG5i9eyJ9gn+DIb6lXw5KXY6YM
	 CwNzKfN5IGqoPaQrvBvGnA/oVP7qQHwtqnXeh+tnK9amkPf72OwH3LQ4cgVF6+5GHy
	 gdQGB0OiXTspA==
Message-ID: <sashiko-outbox-239801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: serial: fsl_lpuart: avoid releasing DMA channels
 twice
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yige Jiang" <yigejiang86@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261127011317.4d10af6e584b.fsl-lpuart@gmail.com>
References: <20261127011317.4d10af6e584b.fsl-lpuart@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 16:37:39 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> lpuart_dma_shutdown() releases the TX and RX DMA channels but leaves
> their pointers set. If the device is removed after port shutdown,
> lpuart_remove() passes the same channels to dma_release_channel()
> again. This can trigger a DMAengine channel reference count warning.
>=20
> Clear each channel pointer after releasing it so that lpuart_remove()
> only releases channels the driver still owns.
>=20
> A tool-assisted lifetime review found the extra release. Codex helped
> draft the fix and this commit message.
>=20
> Fixes: 159381df1442 ("tty: serial: fsl_lpuart: fix DMA operation when usi=
ng IOMMU")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261127011317.4d10=
af6e584b.fsl-lpuart@gmail.com?part=3D1
