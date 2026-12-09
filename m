Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819514;
	b=SQSeO7njMrFUBAiyguRgpfSXdJM03466z5Zup+cJnXrfiQeCqIBex1TYS1yAo9OSayGM
	 ZWJ+1rh5gNeDSQNCTp59XlWx+calrHtTKO1vI9Jx0ms1oPR4sZgd7rqdkfi8a0GFcyH0F
	 HtlEsI2GO3iU33FKIJokrrZSiok8YWpJ7KeliZXwueuWrkR/o5pbJIJRO4F1EroOY65+1
	 XdO/g1XkS9FHBRm/jtT0f9v3fa4ygpCaUAOQxnSojMPdEuZIs7axtnwQU4xuFqhh+oAa8
	 Ucx0vg55M2KWy1I8+pajvzvzTNpXpy4kUM/pwPNjasrKICNL3YsQA3iNBHNuac1O27A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819514;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ru346G8pJJHdcm3KGbPd71v0QMw79CLHTaQ8v7tmlQo=;
	b=4MJV9RjLbbnvT7Jykm5DMT3CY/b3A78Gskpnm6ZhVKiOkQfWJ7bfPuWJiEzzb48U1UJr
	 jfmlSo8TeiABQra37zNDbeTBhgYFhCwYb1NBYPWUWw/YDIcJNHmuPVsYp19VmoNXCc2Nr
	 KAe+Ucsy4oHqiwSdzE/RxPgi36Th/q7aCTxsAm3bXWI420NpjquXamtP8RLg1vDA7nSwG
	 usDA0gmLCF/Ur3OjVP5duL4HmuVbccu11IGUPRxWex/3mkiCPPVE/34mKbTIxj5xoVN2i
	 qUJaiLQjxnwTMD8QpGEixi+k7mZjAaza/PbKNnocfrfoFzAWDYbg3U+c6GLAmoutpRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohh65Dbo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2E5606A335
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 12:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohh65Dbo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E331F1F00A04;
	Wed,  9 Dec 2026 12:31:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819514;
	bh=ru346G8pJJHdcm3KGbPd71v0QMw79CLHTaQ8v7tmlQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ohh65Dbonz6PCqyPtxi0KGSiUy5T5r+f8KeOd6NCkstcTYXWWyPkGKBLGa8OjVTnd
	 M5K9gniDb8OTI1OEQdwQTb7v8Zy1mw0c1icW0p6i1HqTPSsldGzCv6xMLzuaVo6cyh
	 pk3hjVBgKkufkofhBI0ozTYShiZtO3QVULq3pCZHNVJvBv+/Kyui1kftoUCLhwM5IY
	 GzIVg+7iUxgyxPYiEoQGldj0zGabC7J6Im64lIrUTbQpoDwnI6yUbHmRG22nqGFnjq
	 pK9GZ5K45rWtgV0rxpXKxjtOvJ18LQullxLL14IV0jSmUe8UqEYnHxPTuNdCRnkQQw
	 048hihKLqMo0Q==
Message-ID: <sashiko-outbox-258735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] serial: 8250_dw: Handle fractional divisor rounding
 carry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rui Wang" <wr574332525@163.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261209121737.1855-1-wr574332525@163.com>
References: <20261209113600.446-1-wr574332525@163.com>
 <20261209121737.1855-1-wr574332525@163.com>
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
Date: Wed, 09 Dec 2026 12:31:53 +0000

> The rounded fractional divisor can equal BIT(d->dlf_size), which is
> one greater than the largest value supported by the DLF register. The
> driver writes this value directly to DLF without carrying into the
> integer divisor. Since the extra bit is outside the implemented field,
> the fractional part becomes zero while the integer part stays too low.
>=20
> For example, with a 29.4 MHz UART clock, 921600 baud and a 6-bit DLF,
> dw8250_get_divisor() returns an integer divisor of 1 and a fractional
> divisor of 64. The effective divisor programmed into the hardware is 1
> instead of 2, resulting in 1837500 baud rather than 918750 baud. With a
> 14.6304 MHz clock at the same requested baud rate, both divisor fields
> become zero instead of programming an integer divisor of 1.
>=20
> Carry into the integer divisor and clear the fractional part when the
> rounded fraction reaches BIT(d->dlf_size).
>=20
> The resulting integer divisor must also fit the 16-bit DLL/DLH latch.
> For a 52428795 Hz clock, 50 baud and a 6-bit DLF, the integer divisor is
> already 0xffff and the fraction rounds to 64. Carrying unconditionally
> would produce 0x10000, which is truncated to zero when programmed into
> DLL/DLH. Saturate an out-of-range divisor to UART_DIV_MAX and the largest
> representable fractional value instead. This also covers integer divisors
> that already exceed the latch width before rounding.
>=20
> Fixes: 701c5e73b296 ("serial: 8250_dw: add fractional divisor support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rui Wang <wr574332525@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209121737.1855=
-1-wr574332525@163.com?part=3D1
