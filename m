Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791646;
	b=nyqK22XezIxvBuggK61WTmDxGnILrbHwCl0MZZTAHAsSnOOMH0ZdCnCpovMOeamnkVTa
	 r3In5yRRA7hy95vNzEZItfNlpS+ufrhlzJPJ07eYDUunosI+e85uf6nNomq1FmRXWdt5R
	 ip6EZlUmfN47aeUVNHKfmkDB55rKP2zr1xdE4J8kSX1ZFeenEYtG6UujRCv6GubfV1/gV
	 xyZKXjVWVHC8gFRedxH288OesO+9GWaB5gJd+h7dt/Vj0lUwY4Wu49tl2wljn/5+QwQy+
	 vnJRYb2njtfBaf1ro6gckQ2cvUQiCrK2ExD0k+npJdbm71nUX517SJM5oIZ+6BopQEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791646;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fF8LctrgD1WZqpacXtJMDbL5KErtnS3KXQBZSYyHPms=;
	b=0K8pd0lbwgEAYNaXAuunVSOFDoe18DrpRcuc83TYhLhvWArbzvTOlxLxa3gX5K/ny1om
	 4+/JYivN8BPU0J/gTGc42yTyhhlWP+D6IF8Lfh/IPYKtnm15uO187KGPYkkXmoRALPQWy
	 2P2kd3F6y7se8gPJfJo1w+G92O71QEcxsetY4rGLAPP/Nn7perQVRw+G3I8qH3pMeuj1/
	 bvLxX1SThvYav2EK6jkj4Jj0vr/dQz4UGatgK5/SXppS+M/60GmTHOdiWmsIqaGvY2JXj
	 gTwWxXffqdQK3bsTSlcImG3d7hv5cqornDYrCpjGD2fG/L4OzEMrZx305uiy3P0tftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCVf5xWo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B46606A31A
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCVf5xWo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91471F000D9;
	Sun, 20 Dec 2026 18:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797791645;
	bh=fF8LctrgD1WZqpacXtJMDbL5KErtnS3KXQBZSYyHPms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gCVf5xWo8BYiZBuzRCG+etJTZxu3XpRGVLR3blieNgpLk6y72mAK5dGH44pcDj3+M
	 QUK8ZcMbBXF6Tds8Gzj0MZBdQ6O2N635xEMu8SbOI57yvhHIrtwI8jZrChCf3FIply
	 q3HxG2Fb0txEGIGIyJ64IwsQXHZz0oiwREg/f58Y7vUPPiIbXlUOiZxcKk7WPKAHyj
	 4NPoj6hbiqaAa8SEj6/168jh4sKR8nVPhY9mYQat3ajIn24kcs8NE/7dplc4iUkvKM
	 dDahN068vt+7JIxSPeq5QpegMBDebA1bKCfM7rvm1/U6+XKZuJ6n/vm4uVfKBTqAdS
	 AvPPOLVW6hL+Q==
Message-ID: <sashiko-outbox-280623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] serial: tegra-utc: touch the watchdogs in
 write_atomic()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bramuel Barack" <bramwelbarack89@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261220182422.29287-4-bramwelbarack89@gmail.com>
References: <20261220182422.29287-1-bramwelbarack89@gmail.com>
 <20261220182422.29287-4-bramwelbarack89@gmail.com>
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
Date: Sun, 20 Dec 2026 18:34:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: tegra-utc: missing Fixes trailer for eb07e3a94679
--

commit 73b31024db1a8be9a9c215b8fa22cf4143972c06
Author: Bramuel Barack <bramwelbarack89@gmail.com>

> serial: tegra-utc: touch the watchdogs in write_atomic()
>
> In emergency context, such as WARN(), nbcon prints pending records
> through write_atomic() with preemption disabled, and on arm64
> potentially with IRQs masked for the entire backlog.
>
> tegra_utc_console_write_atomic() busy-waits on the UART FIFO while
> transmitting characters, so flushing a large backlog over a slow
> serial console can outlast the hard lockup threshold and trigger a
> false hard lockup report or panic.
>
> Follow commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs
> in write_atomic()") and call touch_nmi_watchdog() at the end of
> tegra_utc_console_write_atomic().
>
> Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>

[Severity: Low]
This looks like a bug fix for false hard lockups in
tegra_utc_console_write_atomic().  Should this include:

  Fixes: eb07e3a94679 ("serial: tegra-utc: Add driver for Tegra UART Trace =
Controller (UTC)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220182422.2928=
7-1-bramwelbarack89@gmail.com?part=3D3
