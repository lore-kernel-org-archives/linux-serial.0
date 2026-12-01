Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114626;
	b=zL9xKonNKr6kkr1adJmZhU/idiG91TubvCw4Jp4r2flwbiVkO4KFEt6kJ2KlQ88Yq/Qg
	 H1yVQTsVnVVm9WVj572+1WMYLzOfAIyNzNv3HaLFWLI/6jGFZrHKPT05ceuxt9WW/uToO
	 cZkX9z1i724lKii+7/5VYbWgExQcrCAY8TKelDMEwCEkNVPPXIVBEuwB3RH+MA2poH8jW
	 zzwHgEExT/NvjxCIjsODXq5+h0tJvy4pjwV1LuBLQQaTAz1y+u1ncEx3j/Ny0KiTKzydd
	 M2Ui+zWK3M/1CtA6K8F/crEJsNxTY0e0XdIkoUwYWRURVTf0njQXNkJcYulO4wrCXPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OktF9S60UNlMQ7VwDLJJLPz6VledXkyuc9L3IX+sdZ4=;
	b=4YxcpcYAbmILQ+qC6AG8xoZLbO1Dsog1TwaqTe7/21kjrqYWn4T0UKRImiF7G9Xl0MF6
	 wtVbvFTEApTdehq+hPEIuQqOs26BaA24oiflqbGfAQBWiCXrN7G2EHUuj3AOCP16+egc/
	 QVMY7OurNR7y6unG+Xyh1zu6qioN70I9/2vZMAkTdrR1hvvoclXGVbDMiHmPorcMWwBLq
	 k4Cvw+f9ETpdZtFZJAFBYCOlqVjUKAFi3ke1Kj7QfYOgLSZg3sscqCNljnM+JMpK8G6Hk
	 EtNsqE2rk9jsMfapcT4lmSDooz1YmWo2MQPgxAHA2UWv9hTftDC9RTbmDh7tnRy7E9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZUPyQxK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BCC606A32A
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 08:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZUPyQxK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0E7B1F000C1;
	Tue,  1 Dec 2026 08:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114626;
	bh=OktF9S60UNlMQ7VwDLJJLPz6VledXkyuc9L3IX+sdZ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jZUPyQxKeojEVUsqMBziDkLpa3uMTlR6XchUFwRD+IeLw5M98vjlUvULqMy4adHgM
	 GAOBlu4m+FzsaFogFG1o6Umfplnvq9XmjlLL/YCYBa/bWVpmNHxRuo0gLmeyMH3Frg
	 sKXquB4CxdwLNC6+uHLRfyupg0azaQxkYbPAVAo07n34kfxTpjhIwwuUOTouHW+Fz5
	 TMrZwOXvaTLKUnOrnX6ASzcaZZzHzOph9Lnv/oHZ4cgIS3dVdi1vZiEkBacUgfaNFd
	 9oHHlxqBjuXwblEnORhQfSW1WvEd7jOoKJ8wQr2LLw8/Gw9Xh8ZQ4pKdGkFj2XQ8jB
	 WPzxyjLz6t/Rg==
Message-ID: <sashiko-outbox-242880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: serial: mediatek,uart: Add compatible for
 MT8189 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Louis-Alexis Eyraud" <louisalexis.eyraud@collabora.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261201-mt8189-dt-bindings-uart-v1-1-fc430da08e05@collabora.com>
References: <20261201-mt8189-dt-bindings-uart-v1-1-fc430da08e05@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 08:43:45 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> Add a compatible string for the MT8189 SoC.
> The UART IPs in this chip are fully compatible with the one found in
> MT6577 SoC.
>=20
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collab=
ora.com>
> Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-mt8189-dt-=
bindings-uart-v1-1-fc430da08e05@collabora.com?part=3D1
