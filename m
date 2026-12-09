Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855724;
	b=d0QcrY4c4DSpIho9t75r4Ji4aS8kvMl+C+Q6OWRh11yCjHKqhBezj7937c7QKuSjP4nV
	 ooCSXjit6fn+1VZeQavypEUusxg3koeTj1hkWWCYCPX5MAWGB3T7nRp+cHdojpY5frwVJ
	 a/AhUmMOxsl2oaS9gYJbZr7VKW7RNUQwdyq8KxQwaVjTs8UgKe6rM3CfunnGbc5TRpiKT
	 U1Z56LIHQu13jbnKrkkUeeP0sqrlE0IyI41JwwoQpNMwQGEzVcbebMA5KAUY0XGZw9mqT
	 QugwsXmolCSONgQlSIU3xQeFr9s85wBhR9+EWzIYTchEfUra56BGcwjqXTU+UphQvGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855724;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=muppHblcwSA7HD+z+hRR+WsEP9m8RvQQ3StCfkZKJZo=;
	b=DnwYsicgn7xqlDBHT4lBrzcqy+agGSoQ7pVEqqasMnYpT+MJ60AoOKKuMIrxCCwQNuvH
	 CIdFHq2TMKCYlpVV0SMePlBio0Ll8wDE2xQZyW1CPllaNNxT6nbKsEzggbweVrWWLQQ3J
	 5pDA3eImQ+qCr5qwZvkqsDzJwGfO2+Ti/MKk8ZL1nxWMUYnVHIHA0e7i8BDXrrUwyYi5d
	 EL/q3VaJUAVjqZyBNFHHN/D8XhKgZCYitxbd9XDFPVS43L9o7WJN+Ky9cRnJ4QVleDMIi
	 9VfDt5NHPYHeVmrJLNq7K5V6yVH6lmQRYpnsdqpZiFmFnRtwjEO9pqoLYLGoFEFwc2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXZPftZF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D22606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 22:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXZPftZF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B88EE1F0092B;
	Wed,  9 Dec 2026 22:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855723;
	bh=muppHblcwSA7HD+z+hRR+WsEP9m8RvQQ3StCfkZKJZo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KXZPftZFnu1G9okHROxszdmxa06gQUc+xqnjJGqaL7PNQwGMUVeMsN8Aa6Ba3dfto
	 D5z/svfNEzbHJO62DFGRL44U5+OEoW3bFZlduNoAxHa/PINE0tRjljABx1Z8tdIWUq
	 OgN1DZ9G/Nl5thkLbMVa2URn687nV8BOCqjj64GVTC4IoBgk8doc/qgcClDT6eM8f6
	 OoX21iLV+Jpa/ntitNOMdDUheH5zOB/Gu10EgAeMPU4XOpx27glU+21UdBdCjaEfZc
	 o6i4xDf7FjeBmiWaWWEXatx2hzJSZ+TIroPxoJ8fIVd+jdOJqg6VDA2KJPQ/7heNSr
	 UVuVA1M/DtG2A==
Message-ID: <sashiko-outbox-259803@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] serial: arc_uart: Use platform IRQ helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>, linux-serial@vger.kernel.org
In-Reply-To: <20261209222517.14081-1-rosenp@gmail.com>
References: <20261209222517.14081-1-rosenp@gmail.com>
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
Date: Wed, 09 Dec 2026 22:35:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: arc_uart: inaccurate commit message claim on
  irq_dispose_mapping()
--

commit 581a0b352af740d68e1d8716c756dd923a8d3767
Author: Rosen Penev <rosenp@gmail.com>

serial: arc_uart: Use platform IRQ helper

This commit switches arc_serial_probe() from irq_of_parse_and_map() to
platform_get_irq() and moves the IRQ lookup to the start of probe.

> Avoid calling irq_dispose_mapping() by letting the platform_device
> machinery handle it.

[Severity: Low]
Is this accurate about platform_device handling irq_dispose_mapping()?

For DT devices, platform_get_irq() calls platform_get_irq_affinity() ->
of_irq_get() -> irq_create_of_mapping(), without storing the IRQ on the
platform_device or registering any teardown callback.

Neither platform_device_release() nor drivers/of/platform.c calls
irq_dispose_mapping(), and arc_uart.c did not call it before this patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209222517.1408=
1-1-rosenp@gmail.com?part=3D1
