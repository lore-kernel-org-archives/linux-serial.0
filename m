Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717428;
	b=idAe4uYCMBHhVP1lyvZuCzeaGsju24y1QTvT3w8Syz4DJfaULFmPqwX4tUTge+KSM6eD
	 +Ce+Fi++piodHv942kvhQmGUkK80M2xQWKHwkk/EMywx7bN6Q8fPWrEJXkCvi9LqFlQJ4
	 zFKT0mWF9jazGa5/MC8XQmpXrQUjZAv1j48S4VB1o9vWqcoshucgTDNuWpvrlvIGHF3rJ
	 WTVaVXqWx18eikIiYpJINB3U3iLxcqpdJulp5EZSzuvjRd237s4bHpU9Mvgy1gcFcOLKO
	 RZaJvqlwK9nfliF5OfMGAivCCq+YpZXYlhUXliZc5+JymWDxxYOThSI0VVFOCMqJjsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bLeiRRh7tv9JY7pu6U80LWqj/F6hu6CNwIo8dOqs0Ss=;
	b=K1cpv1QulOB5QVEYxUIPvYYdqI67my8DZlVpfBXM0Dzexmp9zq2tL0NOS8YB/VmLqYC8
	 yHxkHYAMXswwAtcxRncgJyFL7UuPpJmv9K0Rmsi4FftWjwcBiBLDe5IqCMscLXumAudbw
	 F9KvK6Fwon/VjpgjQrb8ZXY46yiTQZVHl1h+8Var9tb+ca25nm7Qp8mugbrZi+nRi/is6
	 Fs9LT9eYTuWDS+0XEwArPMtlVz5/asx9WcM2MyZK0h0+rMy+aWETCf9bdZbQ5fEt624V5
	 16P9s0S2SdrzTNA61A7LvuVQPBejBdHoTezBQot1Odre2i2BIKgijQWAmW8ryfgNO/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIqg4vU0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A64606A32F
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 21:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIqg4vU0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FDEA1F000DA;
	Sat, 19 Dec 2026 21:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797717428;
	bh=bLeiRRh7tv9JY7pu6U80LWqj/F6hu6CNwIo8dOqs0Ss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cIqg4vU0t+tjSLapRzYZLGeCShNYVdzuUQmjTFfUYPtpyq+CY7256yALcCxGkLB+9
	 UpT/lFPoURl7NSUmDMyk231unP5wOnWBWoouqcNMOUtuQE/ZATSx5SF5p6sKT5Qfie
	 j4S0wwgMuiMCRWFHR4wQ8PppOeFQ1LWpGYapW1w6/oWdWZFemc/Hm85G4LpBPNCKhc
	 86/r5cj7sgzaZioeBmoiWwKcxuPpai6PniYmGJ30LKnN6rKpVKzlTP2fXYL427lPNf
	 8afihqD4PmcQaoML9yRL2d3Zt3UoHYD+svOUAwaXuXRIc2NzLsiZDJrycMxagRLd/T
	 C7d6WYKyfZ9/g==
Message-ID: <sashiko-outbox-279850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] serial: pic32: avoid freeing unregistered IRQs on
 startup error
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261219215146.23577-1-davemadmaxxx@gmail.com>
References: <20261219213105.21991-1-davemadmaxxx@gmail.com>
 <20261219215146.23577-1-davemadmaxxx@gmail.com>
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
Date: Sat, 19 Dec 2026 21:57:07 +0000

> In pic32_uart_startup(), if any of the three request_irq() calls fails,
> the error path jumps to a label that calls free_irq() on the IRQ whose
> registration just failed (e.g., request_irq(sport->irq_fault) failing
> jumps to out_f and calls free_irq(sport->irq_fault, port)), triggering
> a WARN for freeing an already-free IRQ.
>=20
> Add separate labels for freeing the kasprintf()-allocated IRQ name
> buffers so that request_irq() failures only free the name buffer and
> previously registered IRQs, while kasprintf() failures still unwind
> all previously registered IRQs.
>=20
> Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219215146.2357=
7-1-davemadmaxxx@gmail.com?part=3D1
