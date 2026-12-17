Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502249;
	b=S5CiNScDdDuzBzyyWsZ8DuUHl5pr88vqwMbujnae39tkxkWDtd6JufhzY/VwYy8zhMvN
	 TjglXdonLjueXYgDTrfD/MIagwF2aC4al2NGSTyZ4fnqiQsVsBxplY4Xt77AtYxouVb39
	 L2a02xAG/HCDG8uidjm9WqF92XlORT9DDzmemgYRXSrJUQc0cyDHp85O0adPzFExikx61
	 v2OuF0LGPvyz2M6CS4hEN9dPkw0xIB4JHiw48DSlAr7NEgnVBoIz2G5X2e1hI9GyexdNF
	 48kvOhulp2tOMlMR1Ox7BHnToMuWwZ3m/8LBAq7a6RIKVNljA+luqeXRnEbgqX7E7hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KTH8vXk87fQhY+iFpNPYQMKH5rKLcnyXSviiLinPZmk=;
	b=3rMjuMIqD5+AcASVijVchMDldsop0/WdL+eonG3JUzg423w+N8OtixHVEQSlQkM4qAw1
	 MSuM4SjJm47V39thPdy0bqhb+L3GF58+C6RweP7L4qQmHm1rnyyATQ5nIWlHZublnP3Bh
	 afEOhqvexYfOJVg2bpMhun6Tz7hxs6aLOziWAx09s0SNjQjhxf0zJrnWBb/2p/nSwEjtB
	 rFL2LihiknBJ7PiUaz4QtGosUazVsStTJMmMPkY/WNZuj4vKEW5Ul2BR1rtFvYxt314ul
	 Q2wh5Mn9USJlkXDE8CgY97ptDyaTE2Rs/WGAXaVh4UgNjaRiwRU/2J5odXcBIb0E+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNarqrhk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA81D606A329;
	Thu, 17 Dec 2026 10:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNarqrhk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 513801F00936;
	Thu, 17 Dec 2026 10:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502248;
	bh=KTH8vXk87fQhY+iFpNPYQMKH5rKLcnyXSviiLinPZmk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oNarqrhkg7RClGgzQYWTwv5cYPz4Cun2tq7W08sTTiaXBx39extpiuTQo4gQXGJt4
	 PZ5tzB7kYnvZBkqqSSbfius97RLf6g3AajGMdZUa2PdazVR8ix+3O3vMVcHUC9+spN
	 fKcY9pjad0B3OXy6BcPgqvI9D7f3wAgnEth1wzD7f1JDjpjAj7qtjDRTHSQoh/IdK5
	 IZrglmrKvT9JKYnNV53X6fIthUBCJ7x4Fltielb/PnMu+c7PTuXotvNc6ufVypSEXh
	 noVd2nBZHOJrwb6DC7aXLJ2DF9EwyYuhKqgkhg6cpCSMFBJjHqCjL3z2JD4F7vGbEZ
	 DAMZ0w9jFwe2w==
Message-ID: <sashiko-outbox-274956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner D1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217100130.2445917-2-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
 <20261217100130.2445917-2-angelo.compagnucci@gmail.com>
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
Date: Thu, 17 Dec 2026 10:10:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: serial: missing sun55i-a523-uart fallback for
  sun20i-d1-uart
--

commit 2c37699c7d4701e47cfc1a8640ddce10231ad200
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1

This commit adds the allwinner,sun20i-d1-uart compatible string to the
snps-dw-apb-uart binding with snps,dw-apb-uart as its fallback.

> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.ya=
ml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> index 7ba89b02fcf51..1e41fb8d359ef 100644
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@ -59,6 +59,7 @@ properties:
>            - const: renesas,rzn1-uart
>        - items:
>            - enum:
> +              - allwinner,sun20i-d1-uart
>                - allwinner,sun50i-h616-uart
>                - allwinner,sun55i-a523-uart
>                - ambarella,cv75-uart

[Severity: Low]
Should allwinner,sun20i-d1-uart use allwinner,sun55i-a523-uart as an
intermediate fallback before snps,dw-apb-uart?

Both UARTs discover their FIFO depth through the FIFO Clock Control registe=
r,
and commit "serial: 8250_dw: add the Allwinner D1 UART" binds
allwinner,sun20i-d1-uart to the same dw8250_a523_data already used by
allwinner,sun55i-a523-uart in drivers/tty/serial/8250/8250_dw.c.

Without that fallback, kernels that already support A523 fall back to gener=
ic
snps,dw-apb-uart with a 16-byte FIFO when booting with a D1 DTB, and the
driver needs a duplicate match entry.

Per Documentation/devicetree/bindings/writing-bindings.rst, either allow a
three-entry compatible chain with allwinner,sun55i-a523-uart before
snps,dw-apb-uart, or explain in the commit message what hardware difference
makes the D1 UART incompatible with A523.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217100130.2445=
917-1-angelo.compagnucci@gmail.com?part=3D1
