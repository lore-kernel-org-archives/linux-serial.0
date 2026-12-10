Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903644;
	b=ga+gRXNK6H6kbSLfvINOu5ymM2fmlmxzaZHy/KRSt3iLeVlHzJjyyU9F+zNKceswJcE6
	 ZoorBB3Yam1y0MKFJtYq1yZloh+HSimwR5bQpGOtc/8uhPC+B2o0xghMM2Nx0D6Luzmpg
	 b56CENMrksgb/Pe8KYe6nMLQ/ObHeil3TYI8McRDoczYP9c31AbG4Htb42KDO8vMI79kQ
	 Pr5uQDM292v8R+F21POTXBvHzh7h/IX0y22B9KPgrjfJBZuxiuhPNluBTc7muTcyZYF/Q
	 N7d+cuQvnXCFYyh5hVheidy4NTdmA+DFy+lK/9RvjMs+WwSprcxzFk+Lh0Yukr2/q2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZtPwvNZQTlVSPFkmbgJNd50IiSgDiRGK1ZrPMHURZKY=;
	b=Nv1svxRHYUAxUdNDmvJg8PtDtmqhUd1ozfptYExTnRklXXE0ue3pkCTqb9ac2X7oet/1
	 Dg2x5Mc8Qf7awVqjVcO40gDsXoUZC3L/aoDDjYabn5emeQgm3nnmyDu/X3Xb7gXnDeTn6
	 e3WHjQitT/8XusAlmLPKD0IqsJk0x7ue7aitqhvPa6dTTgEhrhE5S8aDx+0HSn+K8WpbC
	 ERtkP5Jpu+eIOFHAYyzrrf6cDbkHsHTs8fCG1MAX6UxBq5jphqB6wbd3iwND451KWCaL4
	 7JukoXyVrDgrbShPXi/pU7Un/4pRjEIz9jQZSYFLZxMc3X57EdPPC9nAy1XbYkHtEaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeTS4Wcp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41A4606A31A
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 11:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeTS4Wcp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FCA71F0092B;
	Thu, 10 Dec 2026 11:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903643;
	bh=ZtPwvNZQTlVSPFkmbgJNd50IiSgDiRGK1ZrPMHURZKY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CeTS4WcpvPRRAbNluYOpE4k0Erge5KmtEjucZisSWDoYnfnEZKLgwhH3i3OUUKRLc
	 4gpPolSM2gq8do0JTftDCGVV0sdbMeAuLQ2L06o7FcIrKN+qmnASBiD1E2NREygF7l
	 d/JG4W868zWG1aBPV5hjxqts3COrA0FfGhlJgxM72uFelR+klaPfhJixdqzFAilRwj
	 WkX7Q7nrO9MOlkZgGfKI596jjgzoVdORczgUK4K21I9DvcyGqhSqZqjxABa/iaoGui
	 M+n5XeqcetQTHRQUchme69vmtIDB7R5YM0HyMAp4byubqB3p0LtPL3kq9U+PnwMVkx
	 qRAohYEA/Pjvg==
Message-ID: <sashiko-outbox-260954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] serial: 8250_dw: Handle fractional divisor rounding
 carry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rui Wang" <wr574332525@163.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261210113646.418-1-wr574332525@163.com>
References: <20261210113646.418-1-wr574332525@163.com>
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
Date: Thu, 10 Dec 2026 11:54:03 +0000

> Rounding can produce a fractional divisor of 2^dlf_size, which does not
> fit DLF. For example, a 14740000 Hz clock at 921600 baud with a 6-bit
> DLF produces quot =3D 0 and frac =3D 64. Only the low six bits of 64 are
> stored, so DLF becomes zero. With DLL/DLH also zero, the baud generator
> is disabled and serial communication stops.
>=20
> Carry into the integer part and saturate at the largest representable
> divisor to avoid overflowing the 16-bit DLL/DLH latch.
>=20
> Fixes: 701c5e73b296 ("serial: 8250_dw: add fractional divisor support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rui Wang <wr574332525@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210113646.418-=
1-wr574332525@163.com?part=3D1
