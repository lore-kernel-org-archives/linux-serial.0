Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960545;
	b=4/b+7pySpb7gFa/BPkAnjflAC0EmUMko4gwo2cFoOlBO9GVg5GjP2voq6q9jIJYn4WlU
	 Wn7OkRYPCTS4euhkP9A1sg3g8pOFhBlxz4SqbhHijrYeNTNy5aIMA1dV5VQ8XEXhQnN2Q
	 /o4kGqy4UvE3VrC8eLeULCpROAKcblTnVnvLtcPxsbBS0L12uNHYqTxBiE0Xg+S+zkwZ7
	 RjFfgmFHhb0+nWg+WtXzGRvHOKd2wQSA0SpTUJQPZ9C9u5sX32HIReFQGyn65IB+Hx6yH
	 2g7gv1vSubLOHIZatXzOzTjavLYYemWOZlp84S0RTCc7a9ijcbbfPzY0sOJSIJfJI7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UUKLXMWr5e3ykLXibU1Ktax+V2rhQmxBlEVgS75EZXg=;
	b=lyDdaBbedFBteP8rxIt8F1Yg8KJWVh2KUM9QZRY9El1R+KlPoKx4vqrQLP40NPIPIIQl
	 mbEcvsh+xtgGttI1/HdUqlbY5XZR/vCGHR+QND83/kR3JZC3iBOec3ZDJ9Ruiz+AIygFE
	 QKWIWiatL189AA2UsnB3Cn2jO740Ql7rLXWOST7idhhHE8O1LKGGlCJEoe3HpVTBT2iUS
	 TcfS/6vEHmVqkCVWJImyQcdwIRk9NE87pAQXIX6K13+YbsOL7OrmyASRVKHf/Uchgk8zT
	 6FbOWyumszNT4HRyzaKnYmKIvICy9c25xde/gf6X7h8Yb0SsbsNEd03GedIsPJTEx7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6aex7ZE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29948606A31D
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 03:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6aex7ZE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE39A1F0092B;
	Fri, 11 Dec 2026 03:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796960545;
	bh=UUKLXMWr5e3ykLXibU1Ktax+V2rhQmxBlEVgS75EZXg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D6aex7ZEuK9PxCOiHdQkElfYybbe5xnk+wuHvTUz5B9O/VeaEbOGT/NpGHnZSVdCg
	 6SbIjRxJx54ZpFXcgk8HrhxnRdK8Ch0mSfqzwAlsqo7vuJ/wpQS2kDGFcYRTmhMvC1
	 4Q8K5hHk6LKgPY94cNbJ1FQkF0afxaATbKCtaIUDGP+pKQj10npvWG2FnQtdshMjzu
	 lnbNoib+/s3dTE7TPT5ove9c21Kgapt2x0J41d/sQttWPp7xkx6GUEeS3hMWMuOFP8
	 5H3u7V6CJMgkqlfoI64L7PKHAh8uVQKB9JZ/uk/IlF9TSjDPkPRQ3BVoU2zpXg7tUt
	 5piGWD1+1+Yuw==
Message-ID: <sashiko-outbox-262527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] serial: 8250_dw: Handle fractional divisor rounding
 carry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rui Wang" <wr574332525@163.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211032859.646-1-wr574332525@163.com>
References: <20261211032859.646-1-wr574332525@163.com>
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
Date: Fri, 11 Dec 2026 03:42:24 +0000

> When the fractional divisor is close enough to one, rounding can make
> it reach one. DLF can only represent values below one, so writing the
> rounded result directly loses the carry and programs a divisor smaller
> than intended. If the integer part is also zero, the resulting zero
> divisor disables the baud-rate generator and prevents serial communicatio=
n.
>=20
> Carry into the integer part and clamp out-of-range divisors to the
> largest value supported by the integer and fractional registers.
>=20
> Fixes: 701c5e73b296 ("serial: 8250_dw: add fractional divisor support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rui Wang <wr574332525@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211032859.646-=
1-wr574332525@163.com?part=3D1
