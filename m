Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716281;
	b=pW/iaH9JCuRGbZwtpez3snY/VCz3zLWKLwUFUPP+c0W5zwhXcn0BW9kFGSHScrrXysO/
	 2aeVyc9xUWesda5hBIumMc8SA9MHth77m7qj+vtW2wOXemDuCJlhNwsUzJvgcHWHDcq7/
	 teTHSgaXNZJh4qPbq2H6v5cHF1Npz+Ll4SPMGVrnJLtY2bTRpGyjudzThoHzUfwmzduWf
	 OpECPBPqDyO3qoT8sS+mP7TIAyTjCyQ53nFXGpZPmF+YibWcn6qcCZdYeAP8glGoEp4SU
	 uvgQQy9m9Chss5YzE5dWxctQtEQM+f/pTY/zbEWm545QQKtEOffxl4Ny1a0tZItcbKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/JgCqFyVvMYen1kv3m9/chFpmPJWf9P5Jo5ch/jWzTQ=;
	b=Ftqbhi1P1+LRktSj5/UYOruEHz9AwMAU5/oa+LfBbMVBJzMwzAs0p+D1flvoxHrVKvSR
	 JTxIsFUZKrHQFiU5MLhSuA6kxFnuU0fWRovAtpcIqOG9ohng/ohGmx7NAg9dWMuYmQ40J
	 Dll4bvo75AG+AAoh6eS/SyPqYtwHyqLnfZcUhtxdrmyBm2Mcg67IAi/AlOKfydHhhc9/U
	 XPdI/8YprIkxZwqQHHxnIzOmPVlFRgOoKL2oOvyNl+Ov/RHYwSkjlqnjEnCsA7Uk9AI2J
	 jrtB/hY2/G0j/cj7v3fXka3lWqCMv3lNolEr7DR1NKCzp5yEABSIKANRHdh7IVAxYwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgCTzrKg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF84606A32F
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 21:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgCTzrKg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EC531F000D9;
	Sat, 19 Dec 2026 21:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716281;
	bh=/JgCqFyVvMYen1kv3m9/chFpmPJWf9P5Jo5ch/jWzTQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TgCTzrKgQiolkxz1/056v/C7ilwd0qf/3hPaIWn/YxcrjRb8bjwJiuNqzovOWd58i
	 oQXtVxPvZHE4IGm6bIW/nQL87uOk6uUdujQgPpC8U2LUs8FG2EWTT2D0oNjFBkL32m
	 9l8qSE9I9XtWQyixQCd3BJ3+nJRZi0rAh8+ps5uJP5wDOTgLFXO2b2SmXHiCgb9gJK
	 /Wi9GCUgD+b8ZuY3NxlRjV8aZHR7cwV7Xt2i87/UIOAJAcfDy+s1dIaTeg4y1JlBNP
	 Qzb2JdC+v4JA0PtyiXQ1sh94k0Nd//+K/JP/96J7+fEEzS20DbQQ6FJGcmEhOQK7Rt
	 vPaM54Jb9qTZQ==
Message-ID: <sashiko-outbox-279833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: pic32: avoid freeing unregistered IRQs on
 startup error
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261219213105.21991-1-davemadmaxxx@gmail.com>
References: <20261219213105.21991-1-davemadmaxxx@gmail.com>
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
Date: Sat, 19 Dec 2026 21:38:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: pic32: missing Fixes tag in commit message
--

commit 43fa9eb4e84888389d32fdae013c5e0384247ace
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> serial: pic32: avoid freeing unregistered IRQs on startup error
>
> In pic32_uart_startup(), if any of the three request_irq() calls fails,
> the error path jumps to a label that calls free_irq() on the IRQ whose
> registration just failed (e.g., request_irq(sport->irq_fault) failing
> jumps to out_f and calls free_irq(sport->irq_fault, port)), triggering
> a WARN for freeing an already-free IRQ.
>
> Add separate labels for freeing the kasprintf()-allocated IRQ name
> buffers so that request_irq() failures only free the name buffer and
> previously registered IRQs, while kasprintf() failures still unwind
> all previously registered IRQs.
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
This fixes a bug in pic32_uart_startup() that has been present since the
driver was added.  Should this include:

  Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219213105.2199=
1-1-davemadmaxxx@gmail.com?part=3D1
