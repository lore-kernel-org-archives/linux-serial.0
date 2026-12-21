Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882978;
	b=1I2AW5NVVsAyLkrbeaQtBo+b/bJ8+hV8aYUAvn0o/VMreiQ2ilf2BfKsrgFvfjrfYyly
	 ZrzYC5js5tkqhZSji039YbQC55MxDZAgAx0b8m++sOTW4SQdq3MmJ3h835Ed4nLFWFLrV
	 X7x9v+DQiEpHX8PIO/hUfR9A2QkGDfk17hPhpTqbPX2Chs0/OX1AjEUzZ32Ch4GSQlCLE
	 hNnbSUb6f3zCeDckgB6BXr/PXPagWVjBqwQfrnocfRpl2EhJVt5AvKDumSK9DzAlPMxuJ
	 hOhbExMlm7Z1oYwBBnxxjHYxJ9BWxi3FczGz6w+dBv4H429jwNwqnKgA/Qhgb4slvZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882978;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+O50w6Rb1B8gyj9j6pWKpgKZgGzze7sfFkg0TvUpiW8=;
	b=O9cYiemDNY3TI64usoW+GrsjKflRDmc+gzLEWt6FSwmfovKG+jh4Z+/Pawww2pQFnsYn
	 DXEXbRcRC4edXCZ2FXntzCxbrZuHi3NWCU1OY0knalMh92fL5QD4gawQRsc8g570cF4wg
	 VdYwjm+eWfa+getImgpzobJSRD191xCNx+GDODblBVLdGbqBETdLLdVrigzwwPlwpppQR
	 U2/4+5hJfvmZO/xkviUTHRXMAQ8csSu6BDuzz7fr6I2qAmX3i4uSTdjip7pTrAe1sud0W
	 tecaYX6LDx0nx540MKYVq5eCqj4gxo4+2DMsuv9MzLpmFsi+l29wrBdBiNywrQWHnjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnEdHpsF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55ED606A31A;
	Mon, 21 Dec 2026 19:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnEdHpsF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A95CD1F000D9;
	Mon, 21 Dec 2026 19:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882977;
	bh=+O50w6Rb1B8gyj9j6pWKpgKZgGzze7sfFkg0TvUpiW8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EnEdHpsFCTQE6vJSyDMio1lWM0RLZ0SSVf9dCTddWcDFDMKi+xCQcgd6FgCRoivN4
	 rqsGBn8/sjikkhc5iicZXtLxon53mDnkd3g0QJAqwsbYk8uVViFrO4HJ5XuZiTM0zQ
	 uWF3dS8bD6SDHAvtyJivQVroXqT5v7yiyp2Yz3uGsrRVgKnuMNKLqJhvZ0BOJqZynk
	 CQowVJWbM5UyU0Unk1t0On+OWsrBNJ3FL9VvwHIS3cDahE6gJFVitQWUyWenzF0xiN
	 4UJyYUSYEQKcoRbG4Sv0j5WJmxmg5cYHp09yAWfVMhT0Cf51ZTzzdbMCDQpwePuDqc
	 v4Fb3h14tnmEg==
Date: Mon, 21 Dec 2026 19:56:12 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH] dt-bindings: serial: amlogic,meson-uart: Add Amlogic SC2
Message-ID: <20261221-driller-smite-c143989de65d@spud>
References: <20261221-sc2-uart-v1-1-8e735643e1c2@gmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="LXAq0wLJcxCIxgPB"
Content-Disposition: inline
In-Reply-To: <20261221-sc2-uart-v1-1-8e735643e1c2@gmail.com>

--LXAq0wLJcxCIxgPB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 09:38:20AM +0000, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
>=20
> The Amlogic SC2 (S905X4) UART supports the same divide-by-two mode
> for the crystal clock as S4. Use amlogic,meson-s4-uart as the fallback
> so the existing driver can select this mode for baud rate generation.
>=20
> Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3=
826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/amlogic/uart/meson_uart.c#3=
49

Again, pointless citation. Random links to downstream drivers prove
nothing.
Get rid of it if you respin.
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
> The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
> same peripheral register map for most blocks. Mainline has no SC2
> support yet; this is part of a set of small series adding it, ending
> with the SC2 SoC and Jio JMSC200A board device trees.
>=20
> Testing: Built on next-20261217 with the combined SC2 series.
> The revised device tree has not yet been booted on the board.
>=20
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> builds, hardware tests and drafting these notes.
> ---
>  Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/serial/amlogic,meson-uart.=
yaml b/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml
> index a2702319685d..037d73e38c29 100644
> --- a/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml
> @@ -60,6 +60,7 @@ properties:
>                - amlogic,s6-uart
>                - amlogic,s7-uart
>                - amlogic,s7d-uart
> +              - amlogic,sc2-uart
>                - amlogic,t7-uart
>            - const: amlogic,meson-s4-uart
> =20
>=20
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261221-sc2-uart-5d385a5ccc2c
>=20
> Best regards,
> -- =20
> Mayank Raut <msingh2127@gmail.com>
>=20
>=20

--LXAq0wLJcxCIxgPB
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymEXAAKCRB4tDGHoIJi
0r0UAP0Uav9Xfq+N9PjJKO5iqhqxlz97Wz9SUKRDK6hAmzljVQEAwoBYcCAe/lVk
Sb9sIBqRGuhNX95CY5IooL+whSfPDww=
=Q4M7
-----END PGP SIGNATURE-----

--LXAq0wLJcxCIxgPB--
