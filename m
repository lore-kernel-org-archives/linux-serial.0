Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389888;
	b=vSaJGPeRSTOkqXQfUv3+iJeXOAjIqJ1q9cmCRT4Q9iIyN+Na4KJnmoghku8T5j6tg03P
	 jwUDyoshsZeY7zk1InorXuxXcce+3vW4cvrSl6kbwK4JOL6fCFjK5stffDaKBQZLSfDgD
	 mEmji81O74qAN4+CSULl1qYYG39QpIik1eLUmkgQh8I0gr/z0dpVXlEjDrgleILJuUKou
	 Rb0cNTPvP2AWmHSUeZ941MhUoUPypXA9cBF7GwXFV9KeN6RrB+UkySb2hTtQjXRnsDqNU
	 gOVgw9TwyiqNYIRtai1Zyf2fOieaRdxzIhVgu17wRxbffP0O+P6VCbblsXmZgTY3FeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XL+GNTNOgZ4gYyqsK2TpQNmHFqRpOtkpysvijauO8Mg=;
	b=HqaJC5HDvByKi0MoK5VFA1GBEq53qooLasrU2vR50HsGYAYrQA05DD5SA2csbmCvroXW
	 JWX644ikO7xqQeB9BnSU4sY4hBdgrR3CZeNGaAvU9fuMDRWQyoFeUxgxCFyZqU2TaRX8S
	 3EQlJWcBkzz7MwwYuxnuONrxM55BF4w+Og1/LESLDxhLl4wz3xJqN7UF781P9idP7paPj
	 J4L3LFO9XWcihcgdKqKeyj56/LX2wz3RV4SALcfXIVlYFdEE4abeNEmnwU7kXy1CUEVd3
	 sa333C4z34j1iBSMLZ/VEpu4HczQcUFkXWr3YbatIFOprAnbVaRJL99DOXaTXDax1KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnGx3hVz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDD9606A31D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnGx3hVz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C9271F00936;
	Wed, 16 Dec 2026 02:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389888;
	bh=XL+GNTNOgZ4gYyqsK2TpQNmHFqRpOtkpysvijauO8Mg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PnGx3hVzP27jsAjlmrBzxIW84x1BZzzGAnELX9IlLdGbf49ayNAjLR4KimFNT2kjr
	 saXZX3jAqleEaJWg/Nv5xz316A9ywFIkNI+2HTmGQYSPKhulMTiLphbr6YfI07M7gC
	 RjhKEt/ivjZA/myuo/CA3k+h+pgb2MRDzoJx3exPBCqE41bh13jFbUUVnnqd9zW9MT
	 TZ3ICzmvTS/+yoeGAWoRaOCiaHihgMXgHniLs8U4PKlFuWSY5n3CPCdfhDECPSR85A
	 JLMUIGIDAkEEKbop5PDFWskKPn23bQcG5aYB/D+2pZOQIOXfwAdvUDnNyLbp8JAEth
	 HoDbzfYrJqf1A==
Message-ID: <sashiko-outbox-271922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and
 DMA handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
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
Date: Wed, 16 Dec 2026 02:58:07 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1, 2, 4-10, 12-14, and 16: no issues found.
- Patch 3 ("serial: 8250_dw: preserve BUSY-safe fractional divis..."): 3
  potential issues (2 High, 1 Medium)
- Patch 11 ("serial: 8250: prevent DMA callbacks from restarting..."): 1
  potential issue (1 Medium)
- Patch 15 ("serial: 8250: serialize live RS-485 changes with tra..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 3, 11,
and 15.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com
