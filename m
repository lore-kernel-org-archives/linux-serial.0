Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534731;
	b=DhlRHTAP1nTly6KVvvQu2VYGkLK8Kwi20zeUch1h4QJ0HFMpXOY1TMhPx2BT4LLZoxiQ
	 IwHF07u9zr6iyAY1pRvKuGYQTWLspjjR29LQHUf1wLVQej6eP2XfKoxJRkWbgQ8GOCK7r
	 mAEx2lRvX0h6rjOipnlRoAYFEGmUX6gPyvMJEMu+Mo7/qxdhfxKbQE3EjkHg/4pbQtxK6
	 Y6HZLBRe1JldBGRdUkpe8xa7dkfYmmVv2ev8LGHWb+/+Cb6NXPmfJPOEszMmF6wWZlo77
	 FAHvPxuOQDCI0NdH2C4Ote0OPojtcRHrkwyh7M2LbPHambXDFBWo1Cxn6S5imgfMMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LRg+KjylKMUjTChFAM36bU3zxHf5eJf1RGvsStO/IbQ=;
	b=f62DEvUdgz4hlTQSQCkTSFkGtqWgIVGZvNhfeNBc3RHZAQNeaLMkA5KRcFbmwt5aw9IU
	 aozkRIp11Stn8Violst/yTvh27OntpyWwS8k9R/IBuy/nWaKiItGVSdIUU38LYjaC4zDJ
	 QuVUlXyP8BaqWsSsnQjIdoYPM3AFgzkhBiysjT+wP43j4mgkSSZOB9IWH+CA23SKD6shB
	 piyeN5esxQrc9DXVm8b8rOrI8UC+apPVrxAMSir2AYegjU1Lg3a6gfWRJSzEF3y+T6cCJ
	 alU5jsGn1+/dHiS3UerrT2OHtGkn5/aF9GAkKqhw4AdAgpn/hfE2yV7RKFjVlNdfgQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSwIQsWD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466FE606A31D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 19:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSwIQsWD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3AA41F000D9;
	Thu, 17 Dec 2026 19:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534730;
	bh=LRg+KjylKMUjTChFAM36bU3zxHf5eJf1RGvsStO/IbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lSwIQsWDHf98qrQ1ob7HclOqTfw0yk6AYkh2SbULC+t7OrOlcjHdP7JVFZW/BC/0S
	 xlwCcXS2gX7IdJttAoqRECUHkXGIrbr0n3B3nRBup8+owA4bIVOuZKq2gsDeikoYCT
	 EXllPiuWyCcgAmeGbi/JuJhlmjwB4eEU7TwhfwtictqU4aIvBEljsVpBQ7x8LGEtnD
	 +BwnjIQ0rme6BzL7y3nxCmYFfogOmkuVEcmzHTLXwzXV1ZjfeBa6xrKllNgP9sqRnI
	 V6Y3Vw91f1zSjkBEgdYMj6QI+t2G6ROdi9LCuqb8v6Nt6XovfeyVhQWQ/Rzt8pejWD
	 R6aZwkei7TrgA==
Message-ID: <sashiko-outbox-276014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] serial: Fix fsl_lpuart port lifetime and
 annotate 8250 hash_mutex helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261217185111.3570567-1-lee@kernel.org>
References: <20261217185111.3570567-1-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 19:12:10 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("serial: 8250: Annotate hash_mutex helpers with __mus..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217185111.3570=
567-1-lee@kernel.org
