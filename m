Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759839;
	b=TcMJXHI06+lQHL8yk2DtR6VR+i7YIOTGLChXVNb74EFKPFbsAqstKbpwMwL+75Q9vJ23
	 cD4F2kid0PSWpVAIkwbZEsq8HSz6tra5V5jBUyTUGv18+iFIoYCaYv7okZJIMfjQOoU0/
	 k4wJWlRBovki+YdygUMbXDbx132UUW5Q6x3lYZHRqGnPB7awzmc24x/Ol3EdGxDPZVoOt
	 cZGG/mKZW7gJuhhuHyhMVjOPnFf2Q1exJtL/uhHGEytLO5I7SizK7Ut30EhFD2jTa6DiD
	 I+9sKKzSX6LidCdTS/N8L4acQ2lE9pU15oSj+2xCv6D4VFqzZ+C2wCfRoP/tE7xSmjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759839;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fRu9Z0j7qq50hc21Uo3JFFLwnen50alsgw+ytceP7F8=;
	b=cQuN3Nuyg0y6lclJgPFz1OOI8TM4LxUdCIBSMQq69vWayZguYdNof3JNrMpSenfVCqRX
	 hA1Y0yFHlRbDi9M+FeedngbqvkeoIXsFUfSahtrarnRQgCKGinDrkn7pazdMsN1+qLXe6
	 po2Vlr6+dmcihD9ybB468/LAU8iuMuNIkkmz7CWMIA2qLU9Sz5NXzN9bbV6vQCC3xDM3p
	 Jw/BUwaBmxyJQPL8GK1U4nN+LGWwAq8V9djLzp4kF2YykYN/wmKOrKnhOIqSeqzI9NAoi
	 EsZMl8ig4Kzln5vg4kj8B7R1LiIdcG/wa4QyF+TKUk0XxNbJXfyJnhkxBjQSCWCAZSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QG4BxVdx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95919606A31A
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 09:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QG4BxVdx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1699E1F000D9;
	Sun, 20 Dec 2026 09:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797759839;
	bh=fRu9Z0j7qq50hc21Uo3JFFLwnen50alsgw+ytceP7F8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QG4BxVdxaO6rvSxyW91xU38zP0AgBXp+IM5QGQ+Cm4DcwXXqIP6VEu0vFPIKDmbFQ
	 3wuU4UFloySCE9EopiERwQVMVOcWLyQJkgvazXy6+UDgsn8PMRkwo/9347xI5yPnda
	 ypfebhO7W9RtfqRa11D+LpB2MyOR29tTTTrtp40Hf/2CCu15IXVeicZ9moZ+1RDTzk
	 4Ad4ADTWUqgNlxyTRcoE9wvjIsHGm8nf6x9hj2s05pn8sMa0/lN6IhwVI67s5uGYAd
	 hzznm5GxR5OP5uJLdv7W/HfJHBTMxDv+D740KD8GVS0Okdithk3HsY/GstQchBGak5
	 pWa7wOdzvxcTw==
Message-ID: <sashiko-outbox-280233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: sh-sci: free IRQ name on request_irq fail
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261220093345.183251-1-zihengw03@163.com>
References: <20261220093345.183251-1-zihengw03@163.com>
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
Date: Sun, 20 Dec 2026 09:43:58 +0000

> sci_request_irq() allocates port->irqstr[j] and then calls
> request_irq(). If request_irq() fails, the error path jumps to
> out_noirq and then out_nomem, which frees irqstr with
> while (--j >=3D 0). That unwind starts at the previous index, so the
> string allocated for the failed request is leaked.
>=20
> sci_startup() does not call sci_free_irq() when sci_request_irq()
> fails, so the leaked string is not recovered later.
>=20
> Free port->irqstr[j] before unwinding the earlier IRQs.
>=20
> Fixes: 9174fc8f1119 ("serial: sh-sci: Fix up pretty name printing for por=
t IRQs.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220093345.1832=
51-1-zihengw03@163.com?part=3D1
