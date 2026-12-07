Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675232;
	b=wO8M4TK+avAnIRqD6xGAPzf6ual/63Tb0U/Cb2iZj/gftbtqq31AcGXNZQkf86UWQQ9q
	 9jxXV/NxeM5LX7ufdjYQeBlLAPJInTOn5zCWHCxNjjEeE8eJuzsMGbcd7JcxUGDtOW0fg
	 NEtjlJZ34jqUT8lXTtrBNyyNMbjODNudmrOhkRvvokj+FNYQip4xpGHwDxkdhQq72+Z8D
	 bFC3KXspHmEiwb4dDt83KIgJmlLW82+4n6122aLbzIU55Et8FrahYXrorodvmfNmU4mdo
	 ccMxcILxyFucHTquvvNxt5NuLtL8qiOzbEwTWWrU+9GRSfdDOea4eyAUAWE6WFNlLQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qdzXLCZHFaRtN/s1RcpvuvOtn7i58hWVnyDMQmHH810=;
	b=BpjorTV0qawYFfGfH8YDRXovCTektVvw1ixIhdfzuhAho+gF2ESbYdOe7hkArOZ4mKxj
	 D4IlfQ9qT3Srp1nyRQ4d6hCVLgjjBQTxR4iLxwKSoDlPFPbxH4XuCio8UA9YwkZRPh7YM
	 4bKVB3/CbNoh5ILH2IzHOaHVXP4CzQztSFuPx6YUD+xGZc99ppR2WtGgshCbq02fn1Ey0
	 jHe4dMpfoTsa1dZ2xbggXU8zqT7kFsu+E5q7aZg9iGI5hCXXJvzXqKCGt/Vjrac/sHAto
	 RSVA/H/NT56JgHWJsCn6B9oStDFVxzyJmrSkqIzpV+sfgRIhKVhME15NYdrZG52k11Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLgI0Gme;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3C1606A31C;
	Mon,  7 Dec 2026 20:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLgI0Gme
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4072C1F00936;
	Mon,  7 Dec 2026 20:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675232;
	bh=qdzXLCZHFaRtN/s1RcpvuvOtn7i58hWVnyDMQmHH810=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BLgI0GmeH5wTU1q6tp6kmtWzcWYQVUyPTaLsgkqTowgvKPabYPDO/sew+Zv7TZgZu
	 V/Iybh0qvB5HQjzwvnaCjNQOCwrUcw0mVj+yNxmUKecE3VH/hrBrHOiR2GQekbLhW+
	 TrBvVGqNZX74PeYa/wlVa1qjFgLdC64tXIq03OTuCw4Xk1ptAG50j2ov356l6eK/Y4
	 oFUugWJ7C8Vlg+X14oAAdIQe775G+VVdsTZHSNZc0ikosHyX1JyrQPVrIM7SNTYaoo
	 UqH12qJQsARRVj9ymutmxgoLSZOCD/wQwpP/eENVlDFL7GJIZQL+HaWq9wHpS4Q9fC
	 Zsi9VnWVw9kKg==
Message-ID: <sashiko-outbox-255013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/8] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261207-t2n_bringup-v1-8-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-8-16d01baa330a@bp.renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:27:11 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: renesas: enabled sci1 console has no binding or
  driver match
--

commit 1286705aa82ada6dc436d1e3908bcf2d12f560f8
Author: Biju Das <biju.das.jz@bp.renesas.com>

arm64: dts: renesas: Add initial support for the Renesas RZ/T2N eval board

This commit adds the initial device tree for the Renesas RZ/T2N evaluation
board (r9a07g076m48-rzt2n-evk.dts) and adds it to the arm64 Renesas Makefil=
e.

> diff --git a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts b/arc=
h/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
> new file mode 100644
> index 0000000000000..f786be88926f6
> --- /dev/null
> +++ b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
> @@ -0,0 +1,42 @@

[ ... ]

> +	aliases {
> +		serial0 =3D &sci1;
> +	};
> +
> +	chosen {
> +		stdout-path =3D "serial0:115200n8";
> +	};

[ ... ]

> +&sci1 {
> +	status =3D "okay";
> +};

[Severity: High]
Can sci1 probe or pass dtbs_check with its current compatible string?

In arch/arm64/boot/dts/renesas/r9a07g076.dtsi, sci1 only declares
"renesas,r9a07g076-rsci" with no fallback.  That string is absent from
Documentation/devicetree/bindings/serial/renesas,rsci.yaml, of_sci_match[]
in drivers/tty/serial/sh-sci.c, and drivers/tty/serial/rsci.c earlycon.

Enabling sci1 as serial0 and stdout-path here will fail make dtbs_check on
serial@80005400 and leave the board with no earlycon or serial console at
boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-t2n_bringu=
p-v1-0-16d01baa330a@bp.renesas.com?part=3D8
