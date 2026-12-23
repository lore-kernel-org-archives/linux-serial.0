Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008249;
	b=j50e17R45r4uhzJ+SFZJQAcuXW/3pgKIxwQ1VgfsMKblDgg09RWEhz6n4SdJhJijndfY
	 sNQGiDj2yJsRlOydYHsQWP/SnL4KcqiV+Dvnf0BD4rKOj+HTM1bz5vbJ/m78hpsZhtrLN
	 jiwO/3ZkPM70IqtJiAKC6D2zve1+4Ct3/wsgcN3XnpRajixnd0zS4dFRmSc0tNqXjdW0q
	 4dbJrR6EwRKJLe7Ktkr/xcEdyJ2cRKyzjVEKst9NsEReQHJ+dQBJT0OGicFkA3J9an57Y
	 cTIBpe4Rvye79IbgtmZ9b2g44NLCfWO7zyNB4qOaAxADeYEVXuQijsvOzATtbvWl7Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OiOtg/4TFvLSUCCSv3JPMBiN0ngSF39WWbd0fDHUx20=;
	b=BJyohFYzxUXPqifn0+X89rTeoVBUD/pDx6P3yqOH6Li6tjtQT2WAQgy5VSHszYnDf+vU
	 qKDE/vQ0/4mYzC2YMn4BCbURFfWujsa/ewzMnWo8OyNIWvirhLwcVffCLA4Pf74hX/dVu
	 yACoI7995UDJRDEXj2PUUgGGe2VAvOQSfz6LA6VXAK2nxIHgg3tA9rXjGaP0IuTBGUoqV
	 jJWVbqSyN83sc/Tpc45MW7k2mVjPwy3oNBxj8/qwMEys6Eggtjou2a8OqeK2HSjWPMBjx
	 v28LJf5cZqBcbESc8JA0KlNJIEYkiSn36BG22rJL5w/VnQs/wdQk5CDQU4TyECoUKYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BInZm+PQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1634606A31A;
	Wed, 23 Dec 2026 06:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BInZm+PQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 563B51F000D9;
	Wed, 23 Dec 2026 06:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798008248;
	bh=OiOtg/4TFvLSUCCSv3JPMBiN0ngSF39WWbd0fDHUx20=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BInZm+PQT+akthVQkrJZMe+y3qEZEiJe9SkD3HsSRVqNgE5jwWUo7x7i/IlMSALae
	 8enWccG9bAisBCMBk/Maq3Jc2jKVgG1743CjGKEy0L9u5K7tWk8hk0C2nHv9A0kiyS
	 6l0N00rS8H9vXqWely5kaxfhqn95u7afYdrUdXxkblCqfqtt7JFVoK3/pEKF+pFBgG
	 ZVlbGP879LMTCzFMw9otdejHYiQPpmD/Ml053asYR0guxZrszY+dTfbHfe5wVl0lek
	 T2+ZZCI7vx+H8E3soKeRoHWj0G4aWZDSWW3IeA8lbYMz4rPDhfaJEH2mLyiF6H00PX
	 L4IsNXGpaL8Fw==
Message-ID: <sashiko-outbox-285658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] dt-bindings: i2c: add NXP SC18IM704 UART to I2C
 bus bridge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Johannes Schneider" <johannes.schneider@leica-geosystems.com>
Cc: devicetree@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223063303.990787-3-johannes.schneider@leica-geosystems.com>
References: <20261223063303.990787-1-johannes.schneider@leica-geosystems.com>
 <20261223063303.990787-3-johannes.schneider@leica-geosystems.com>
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
Date: Wed, 23 Dec 2026 06:44:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: i2c: missing optional wakeup-gpios property in
  nxp,sc18im704.yaml
--

commit f16d1294881b78009237d4e7159fa117586b99d3
Author: Johannes Schneider <johannes.schneider@leica-geosystems.com>

dt-bindings: i2c: add NXP SC18IM704 UART to I2C bus bridge

This commit adds the Device Tree binding schema for the NXP SC18IM704 UART
to I2C bus bridge and adds a corresponding MAINTAINERS entry.

> diff --git a/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml b/D=
ocumentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
> new file mode 100644
> index 0000000000000..d986d8b1665a8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
> @@ -0,0 +1,81 @@

[ ... ]

> +  reset-gpios:
> +    maxItems: 1
> +
> +  vdd-supply: true
> +
> +  gpio-controller: true
> +
> +  '#gpio-cells':
> +    const: 2
> +
> +  gpio-line-names:
> +    minItems: 1
> +    maxItems: 8
> +
> +required:
> +  - compatible
> +
> +unevaluatedProperties: false

[Severity: Low]
Should this binding also allow the optional wakeup-gpios property?

The SC18IM704 has a dedicated wake-up input pin to exit power-down mode.
Because the schema sets unevaluatedProperties: false, any board DTS
describing that pin with the standard wakeup-gpios property will fail
dtbs_check, even if the initial driver does not use it yet.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223063303.9907=
87-1-johannes.schneider@leica-geosystems.com?part=3D2
