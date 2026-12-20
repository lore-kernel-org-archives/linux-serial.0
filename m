Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791651;
	b=4dcc21twhaQKi9mCJACUL5BsE5iLI4LbTPakubXVRHQr2diT/2xZGaxoyvNVbXuyhzMN
	 hUZl2WNrwqQRn6/sVM8fjS4HEICO6Ovx0sqjSKeNr2YJzr8Kzt7VUa3gf/onq7/L06yIr
	 /LnAkQVAjVxhF66yuCmvtPaZFINz86/iUW5JKnztm4iYIEjGZMR3vIsFst4AoemkUR6/V
	 4R9R7v2rKw9WHnR8f5VUhroi5h4Gcbi5vu8CpvvcBq8FDiwg2CBVdZKNvUNPURyZjNcql
	 9cAbQ2Z9mLB1jEEm47ck6X30OCTuDWXnPmfbhWYSqViY3M+Wcj5shxyqdBAE8tNgmzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791651;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d+l6tYMUbMtoUIE499NP1cVlgeq/dXLbCI+4+gsRpTw=;
	b=xW6UwjHIj0e6Wad/RxnU86assNmTw7fpoDz/FgW8SPdR6r3dr/KXJd86t/hXOoMrRwxn
	 bWmsj2LlBA+ql7PBRYi1UlrizxSR6ID3glAKs7vD8lZBkkRmL0RFHpZTVgPnqwFw9feIG
	 SyFtg0GWvMGnAdxe5Sq6IEANtcTKC9arm8qOawHojC609NoqgiaKedmfHiPK4WC4iZ6ci
	 2E4SyTpl5DzcJPusJgzE4iLZ8Uzo2VtuBqbrSC6q/ngBdLxtXwvxhlTQ8dC0r1PFPjOvF
	 eOFiZKYlV87AzsOyF8cO0xog3pB5CWV9/krlCqWR6w4kRUmmA6LFXfC2/ti4bqBM93Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyYjjdUB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F44606A31A
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyYjjdUB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D6E81F000D9;
	Sun, 20 Dec 2026 18:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797791651;
	bh=d+l6tYMUbMtoUIE499NP1cVlgeq/dXLbCI+4+gsRpTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CyYjjdUB0KYym4lMRLL6k2l5gTj5SZMhkujbw+l3xQgpaRl7HImpGUQlH9g0kfXy3
	 Pz+h/0tG+HZQhvVEPJNCuLuB1rdf1McBv/ePBMayo25R4lkIrDnrKgQBHC4D5roD+K
	 xN3sav9zkQRxVgO1GTnkOjwYxeA+v1vfSVqe2spKmq1++qJqI+IxPlVc4kxwL9yubB
	 wVY62A43270lsF0LkMmi+vW1fWia3yO0pyrOFh8rN4P8IcVwueFNuzh92mG0979FBO
	 l07847L4PZ5bZQNKqdNKZnn+rjG46scMpzFHbk1rh2kLTo6ZYovQ5CxweSqKKFpK/w
	 QmRKqFyLHoZLg==
Message-ID: <sashiko-outbox-280624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] serial: qcom-geni: touch the watchdogs in
 write_atomic()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bramuel Barack" <bramwelbarack89@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261220182422.29287-3-bramwelbarack89@gmail.com>
References: <20261220182422.29287-1-bramwelbarack89@gmail.com>
 <20261220182422.29287-3-bramwelbarack89@gmail.com>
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
Date: Sun, 20 Dec 2026 18:34:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: qcom-geni: missing Fixes trailer for nbcon conversion
  commit
--

commit 84ef134cfec7b0333324a49fd24bdf01cfe1594c
Author: Bramuel Barack <bramwelbarack89@gmail.com>

> serial: qcom-geni: touch the watchdogs in write_atomic()
>
> In emergency context, such as WARN(), nbcon prints pending records
> through write_atomic() with preemption disabled, and on arm64
> potentially with IRQs masked for the entire backlog.
>
> qcom_geni_serial_console_write_atomic() polls the UART hardware while
> transmitting characters, so flushing a large backlog over a slow
> serial console can outlast the hard lockup threshold and trigger a
> false hard lockup report or panic.
>
> Follow commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs
> in write_atomic()") and call touch_nmi_watchdog() after
> nbcon_exit_unsafe() in qcom_geni_serial_console_write_atomic().
>
> Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>

[Severity: Low]
This fixes a hard lockup watchdog timeout in
qcom_geni_serial_console_write_atomic(), which was introduced by the
nbcon conversion.  Should this include:

  Fixes: 74658868da2a ("serial: qcom-geni: Convert console to nbcon")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220182422.2928=
7-1-bramwelbarack89@gmail.com?part=3D2
