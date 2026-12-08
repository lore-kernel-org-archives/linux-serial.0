Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709062;
	b=VKV4v2tEhuhlgFuou/4p+boDrfzSgfF5JIpfoZp21KrXjcLW8Ys3wPr24LnGEI210Yeh
	 J8PAEw+LT+M2Ci+UbBpOULaXWN0hWeTfmpFGF18VVVyB+un5V/ylQeEICX810gb5nempK
	 eSA7wF5TuX5ii0GPKVuKrKE6wIU4VQNGktS5rfOux30iSqrLaf3UIGs37R+OfubsVkOVz
	 xW8j7dZuiyCLURR1QWwJe5vNcsnnrC4tqSor0Fpgv4TA8Br8mzTcwqArAVB/1baTEb7KA
	 HRWXIO9GqljfyyRjD6h+UaBWo+R0kR6ilbJfvTb5TiREHUwaJyKJDjx5JxZ32rTQCZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709062;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fbAdrJPmE3A5Qj3dATKqHgr7mh9NzmkmXB5QqovLboY=;
	b=K1xLazFzwgmCVdwQ/n6BIxF8eNXER6W5kyS+MT8EBsHJdSpM9xDuOPX5T7H7JeL9fbgr
	 kunB+d+O98JhNimMRWu0DnciuS64z7xohLbHtKGM9Dcj4vNrYuWlkQNcg6aZaP0n4s+Uq
	 guTbPdsAYnHJrYHbeB7wX/71bg8878PnqmQLun7onpFg5ukKRYgxh8rvZUPuPVyXuP3G9
	 vPGyA2V47zjc77jd+li2E3eKJQ9uI2y2i/FIgqjh1auS3Bz3RS/eA6lfuU4MQ4SdD0Jin
	 /Tt1lisJaaa+AbtWuAHTpQ9lOMkhVC1PgsTqfxXCjjYwpZpyagNQZdi8uwwkwP7KFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEUmpp7b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7A4606A31D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 05:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEUmpp7b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E3E61F00936;
	Tue,  8 Dec 2026 05:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709062;
	bh=fbAdrJPmE3A5Qj3dATKqHgr7mh9NzmkmXB5QqovLboY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AEUmpp7bNTrX0Cb6/QcvXFZ1ntBUY/TRGFlvGiZGSpGqJ2W7q1SwQec5WJ8dst5eG
	 I2Ws+2ISkMiAeZtKr0mvglZWZayEXSY4C+V+jF6u5eDJJg/B5qsmxqxhTTSDTI7Shv
	 z7B/E3/hosjVrxAHBz2ktXNokQGxcwGN4Ml23bGo1e+wSB5LjJCx3+TtJKmBPp3aak
	 r1mGuqVBQTbXNZFKmAMRml9+aK5ME1YHYe79uwV/GfRcpEy7XWLmCTdAncRqEERKm3
	 1y8cCIBwIXzvMc6K3qj4gCnfNkcM6KG5Wlm7djIvQ+iSbYdAHgl3Kd0Rojq6fz427/
	 Maa43ags7ZTNA==
Message-ID: <sashiko-outbox-255829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: goldfish: free the IRQ before unmapping the device
 registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-serial@vger.kernel.org
In-Reply-To: <06DD93A7-EDD2-4A46-9C4A-A090AC4C78E5@stu.pku.edu.cn>
References: <06DD93A7-EDD2-4A46-9C4A-A090AC4C78E5@stu.pku.edu.cn>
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
Date: Tue, 08 Dec 2026 05:51:01 +0000

> goldfish_tty_remove() calls iounmap() on the register window and clears
> qtty->base before free_irq() drops the shared interrupt.  The handler
> reads qtty->base without any check, so an interrupt that arrives between
> the two calls, or the handler invocation that free_irq() itself makes for
> IRQF_SHARED actions when CONFIG_DEBUG_SHIRQ is enabled, runs with a
> stale pointer.  On x86_64 the access ends up in bad_io_access() and
> produces a kernel warning; on architectures without GENERIC_IOMAP it is
> a NULL pointer dereference.  The warning seen when the driver is unbound
> in a QEMU VM running 7.4-rc6 with CONFIG_DEBUG_SHIRQ=3Dy is included below
> the --- line.
>=20
> Disable the device interrupt and free the IRQ first, while the registers
> are still mapped, and unmap them afterwards.  This is the same order the
> probe error path already uses.
>=20
> Fixes: 666b7793d4bf ("goldfish: tty driver")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/06DD93A7-EDD2-4A46-=
9C4A-A090AC4C78E5@stu.pku.edu.cn?part=3D1
