Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675233;
	b=SyMnnEaIWxSipOtU7Ek7cGGvAn2a40oq4iHpYo1Z9zaqbr2mLGh8EYbu8eEBx8r9/KAE
	 HN0nWSNbbvnEl/XtoXZy1FL3RPIY1PNS75BqqZqRdIBYZjgbbIKA+bzYr/jVX+2ymgd9h
	 9fKnr0MfE6Txap4hVoQOR8m2ErNifPzhRYJvAjDAAJfHbJ8svtR/Q9ktaUjQO7d4RLutK
	 uILSQ+BAK+8IHLJI7QGxZ0bcQA5tPc3QdEMqWQr5y4xilgcGESOLkvKmEgJI1/AHZWuRT
	 xZKVVN7UD8TUPq7jNZPNnhqZssFpy6G3LZ7cGRRmCV/jE3aBjzSROA2r3s1P4jcvehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WzwJy6sBSDpVu3wLJW5RhQlyjF8Ado/2iGaVMOWSct4=;
	b=npWd4rC83Fp/buV56rvAG/YpEJaj8MQRp+hXgIAShLRd1/EaFipkcahKIVQOQqlhRPTF
	 gEesoFrsTkYsHfyXQrvvzEbTf3z4ZYRvVGcAGSjMrtJPDfMWsEUsjOSGJOv2ysoy8BcDn
	 8rtaKlEs//TvLHB8a40MvHf9ne9qT3CgB6ZUgj+Jfoh2QiWB14RXmP4vhoADntS7DtFCN
	 GyiZxjC6/aYTfk2pn+K9iiHGVEc2PjCEQzaLupcK3GbMpbJq4c0uSzMD92dYEHXLGXDe9
	 LQSCPKA5fZlSMLqk+vV6CfZQ+7t4iQxVZXviUkzs2FwizPlEAV92u3ahk636dJpbZzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3uXle41;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32986606A335
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 20:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3uXle41
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2AAF1F00936;
	Mon,  7 Dec 2026 20:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675233;
	bh=WzwJy6sBSDpVu3wLJW5RhQlyjF8Ado/2iGaVMOWSct4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a3uXle41k3GHMh3E4tTFLQT+x1zDiEZdZU2nk83epXSKQCXCaGXlVHOdh51QNQ0n0
	 eXu57/17H3vkvXy2YrHvY8WKv8O94YmJBHZpH2I19ZfRaGeFULOl54bFTWsYJE80jn
	 i+X4b4cerUeRgwm5hzNYjVvzbEa+bukqyHxdJ8eurZ8nnKyxTIO2cpbOOSvDh9BQHe
	 J6RyILbJQ3ynssk+LsP3v5xWmbYF9Guv2wPgw4U6FZurxb4bfjUnKb2Dhxe5k1A4DU
	 dBl9CkZEXgmSb4BccW7H7MuJQA1XeAyXqJiL7EXkh1vLHqEvq2k6TvF/wuAawcgjqq
	 7nBOve1IJrI8Q==
Message-ID: <sashiko-outbox-255014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/8] Add RZ/T2N minimal boot support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:27:12 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 8-patch series:

- Patches 1-5: no issues found.
- Patch 6 ("clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support"): 3
  potential issues (2 Medium, 1 Low)
- Patch 7 ("arm64: dts: renesas: Add initial SoC DTSI for the RZ..."): 2
  potential issues (1 High, 1 Low)
- Patch 8 ("arm64: dts: renesas: Add initial support for the Ren..."): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 6-8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-t2n_bringu=
p-v1-0-16d01baa330a@bp.renesas.com
