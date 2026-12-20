Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791599;
	b=lzKU8udLWUuhz2xkcwq75kMj9xadg99rUg+kUHQ0JdkBkGD/SAR4XXCGwV7dPCm5f6bZ
	 0BwJS+WSOQz63a/TOL6xmKs8I65ark/3mnpOjC5AKJlhnHA7i6MM5gjWPXcq4Ief89Mo7
	 l0Ok91p7xa3NVlcibZ/OHCwFYjYbNT96rmv//+yTjnKBX7yi5OuwSA1KgUoO3+OzGhktf
	 8m/6Jr88pqPex6esA1SW64mj7VfPzF0oF/bAbmMwew0xq0XVEFxJ4c9yNr6gYfJRsR6K7
	 Vd+25wlWdgNNuRqJqga3NdLHK3WUR4r6fDj2JvtKdPEfHKUMGqPqjTIML/74NP60RqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H4fHA4MmC9tCoDkW/sNF5tBfqccT/d02rVHgttA8KrE=;
	b=kPBwU2OE/UFrCroRxyAdEY84J9CQy+gp5OJy2ZUlY5mCFOv8UFOi7zeu0Bj/5DUsLB5G
	 agVxusETUPny1smPDx66zAtcQcjyrQaqCv/5LpOlniM8UbS/j3Yb/4WhvegDBTEhG6Vkl
	 mTUWa6k2MGckEkpeh9IuHCaoVmGKMv0xzI++WOlFHbW4kUfbmYd48EkjJUvONaSgcmckE
	 QBvIT479VrK3VlPGeeo+ATDcxo70DLZ1p+iTW37tImVEyYjZWzhJhkkcsVetBkFGdRC+4
	 ttNlKZeePcAZxKgT9YFXrZYYCs/drPikqPCKj7vfoLR2xO+R43IrjIaBDvdv7ctnNEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B069DKaK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C4F606A31A
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B069DKaK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16B2D1F000D9;
	Sun, 20 Dec 2026 18:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797791599;
	bh=H4fHA4MmC9tCoDkW/sNF5tBfqccT/d02rVHgttA8KrE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B069DKaKLgaDli58s7nC34pHn+hmj5cJ0YE66klt28xTJUIGwFiNchqjCcarHxCEL
	 m51sediiV75PFayJ+uu/GqT/vKglyKOZzGSNU1KHmeWTtAEaOPVZ7blB+ewnsk45Jq
	 UIAn8xMc4avx+EyCsl29bOE0gQZIhZKb0VfyIEy+2iH2N/og4Z5h5wOcQN9wr8NtNe
	 MmlNq4J2i/LRuS/xuRgqQSuz48n5o9FrXTG81uEbKZrYLcKQ7DuH7cmAdolhVj+dRG
	 bFjtzP5oFOgK4EvxW9KUlxbt3kGlPnP3nSeFcYKCGk4/nBk63LPTE+u8GAw8P4zXjU
	 4w4tEdeS9KSwA==
Message-ID: <sashiko-outbox-280622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] serial: sifive: touch the watchdogs in
 write_atomic()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bramuel Barack" <bramwelbarack89@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261220182422.29287-5-bramwelbarack89@gmail.com>
References: <20261220182422.29287-1-bramwelbarack89@gmail.com>
 <20261220182422.29287-5-bramwelbarack89@gmail.com>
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
Date: Sun, 20 Dec 2026 18:33:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: sifive: missing Fixes trailer for nbcon write_atomic()
  bug fix
--

commit 8fa32c3d70f3e244eeb2a7c3cdedb3620ab7ba63
Author: Bramuel Barack <bramwelbarack89@gmail.com>

> serial: sifive: touch the watchdogs in write_atomic()
>
> In emergency context, such as WARN(), nbcon prints pending records
> through write_atomic() with preemption disabled and IRQs potentially
> masked for the entire backlog.
>
> sifive_serial_console_write_atomic() busy-waits on the UART while
> transmitting characters, so flushing a large backlog over a slow
> serial console can outlast the hard lockup threshold and trigger a
> false hard lockup report or panic.
>
> Follow commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs
> in write_atomic()") and call touch_nmi_watchdog() at the end of
> sifive_serial_console_write_atomic().
>
> Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>

[Severity: Low]
This looks like a bug fix for the nbcon write_atomic() implementation
introduced when switching the driver to nbcon.  Should this include:

  Fixes: 66f5f70ce07a ("serial: sifive: Switch to nbcon console")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220182422.2928=
7-1-bramwelbarack89@gmail.com?part=3D4
