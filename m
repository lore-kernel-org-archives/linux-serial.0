Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893867;
	b=Xl6RzRLZ2/FI5rOJeR2fDZrhSgqw1aVfyzKouuq7UwLP8WmxTswyY2EO1m+jRl/ZQDaw
	 QAOM0CILfVS2I4V73uVi3/gerlSJQw+zBEHJ79cF6Q8f025rbi0bEL5Gww+rOPrlpTiqy
	 wRvk85viPZbxomgh5xMsbHfxPSNbNMZ2EtatFiB4G2xAcI8iNmlk6CYRIp3OaGmZFG8Lq
	 H+AWHESISdcC44+XjRweeHT3BavtWcaKO1Dfre1ZvpnYOHiN1CDZ2FjjWCAITGHlx6nXE
	 GV6YVbujphA6SwkPd9SHUXhjGzwSR2zNKOyJW1fYgGWS8yF7UN4W5oq3IVVC7hI8nhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893867;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8xV8x4xgwKoeYmybi2nz96jzXot5Ct0gkY3zN7l7ehM=;
	b=Paxxg/E48pUbg7qx6yfysHEpz3PBKheuc6meKO/m33IuVkhwJSAxb2ZsuhHYe2MgsQdU
	 8/xNzPjYewKg2Gj95VBE2VMWTI8ntP12AKaPjbS4TxYVWJdW9NMtmM8h/a+tcvTvxnu2Q
	 Khz2VbggQJgYwrO8Z0WcoDctITqB5L9jaWFWvKw+gZOAmAr1J80dBiJLM3Eh40zXoOaQT
	 tFNIK2jq06snON94XyIfSUpWdtVnPVjHoO4aHeyP/v24TJ5JXJfeLtU00ZHM3xzyMvMjR
	 8kQ4lunFcGR0XKaJUPR8eiOgn4x/+IjQpDXMY8BM5DorN6h/aVmGejPQqXaNAdEmqhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jo6/J39Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F36B606A31A
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 09:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jo6/J39Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A1271F0092B;
	Thu, 10 Dec 2026 09:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893867;
	bh=8xV8x4xgwKoeYmybi2nz96jzXot5Ct0gkY3zN7l7ehM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jo6/J39Zv/eo43kATQom51I2/wt1AF9Mq8Jjy++8FBoXsAMfv61J44R6gv0AUI6Oi
	 tC7K9HwjN0gnQWuo+/bcq1kDxN8VMi/EbL5sqFTrur1SWvCZVEp1V5Mif+pkZXXU+f
	 ySY4R3GmZkhe1tun3FhVjHqoldTgnUV98lkZ2+kR9hMjlXYdSghYzmTev2wTmW1eyl
	 krPJZb+4fP/33lfjN9mQ5Oxf1eNjE3qkcuJZnHyCPg52G43iuUA7fRmAh0+gtCnIlm
	 kQd5JCrMf5cgKY7Ym2nLY4uqVj3UqOf1fsWaCxpmKhazItFERzj+zWd8evUYtSO4as
	 amkwExlKxXlvQ==
Message-ID: <sashiko-outbox-260634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] serial: 8250: clear RX trigger callbacks when
 removing a port
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261210-submit-serial-8250-rxtrig-lifetime-v1-v3-1-967a51d48f23@gmail.com>
References: <20261210-submit-serial-8250-rxtrig-lifetime-v1-v3-1-967a51d48f23@gmail.com>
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
Date: Thu, 10 Dec 2026 09:11:06 +0000

> serial8250_unregister_port() removes the device supplied by a driver and
> normally re-registers the persistent slot as an unknown legacy port. The
> slot retains its RX trigger callbacks and sysfs attribute group, so the
> replacement rx_trig_bytes attribute can still call the removed driver's
> code. Reading or writing this attribute does not require opening the
> port. Unloading the driver therefore leaves sysfs able to call into freed
> module text.
>=20
> Clear both callbacks after uart_remove_one_port() has drained the old
> sysfs users and before registering the fallback port. Its RX trigger
> attribute then uses the generic handlers, which reject a port without
> FIFO capabilities.
>=20
> Also copy the callbacks unconditionally during registration. A replacement
> port without custom handlers must use the generic implementation instead
> of inheriting callbacks from the previous owner of the slot.
>=20
> Fixes: 8a6c543cf8b3 ("serial: 8250: allow UART drivers to override rx_tri=
g_bytes handling")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-8250-rxtrig-lifetime-v1-v3-1-967a51d48f23@gmail.com?part=3D1
