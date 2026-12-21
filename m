Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883973;
	b=0BFBQcvEg6jcCiaTtqeu1GAbpFU644GH3dtLNTZXazIG5aL5EFhGNbNk4LRhZMmitcEn
	 S4yOgOPEP7lEBViS//eM3f30VnuEG8Fa+GmrEQ8B4Q3A1F+40NrcDVrvNZPppXSQh6ZwC
	 IHQ3f+UZ3Tpe3DfSYjzyhmgJCL26A0+ZW4LwJNMRuOD9XXFaar+SKamBmPrGFFwKhuIUy
	 vFLrVBCHofXWtX/Y7K5Xc+GqmLfi/b+wyMnSP/BOKFSk7zaUTbRV9i7oFukWg3gKrVmg+
	 9qazApvym8YOYp9v+W+CuZ8o+my1+4NxS7trq8E3Ci/O32GafiGC6V/dtHX38qW/uRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xp8iCYdTqVJ5z/mYjjA2iEd9/LQsvB0mJaBT2F4po8U=;
	b=3mENFMD6XEufHGQObgXLDmjyS1rj4hLDWlfUd9Frxq8QuToW0b7GbLmtXv+IuFsiA16y
	 bYnxbIDXQuBVb3cWc0UmbtcxuvDe99lQocUnP5OpXlBcNhViNGy7o3odTfzIXEEqpqdCA
	 xIMRpXpUoY/gGI1xdCYuiwE8364Alc8p32an05wNVlbwGfljLMRKLKWaBNYMwMFCSKR1z
	 3vVRs5vSsND+bsmtA3YKmq6TLBGKt7NHzsBzAV9HYB9ig57d+mSmLonkUAi7arIL2xad6
	 5lMD89uCGq4FFa2yNdoJskhV06Ti8csQRlDOVpiSI9pxuRT1hqFgGBv13HV9NnBkw3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nv0p01Ig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3829606A31A
	for <linux-serial@vger.kernel.org>; Mon, 21 Dec 2026 20:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nv0p01Ig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55AE01F000D9;
	Mon, 21 Dec 2026 20:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883973;
	bh=xp8iCYdTqVJ5z/mYjjA2iEd9/LQsvB0mJaBT2F4po8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nv0p01IgwEv7Tulgl1KnByjx+4sS/rmQ9Z5mEi0SyaC73ififLWatY+hfSVhBgfmi
	 zKFMqY5cKxRjUOZMX/+59RTx4RnYEDkVwh9cokNhR3TMp2LKu8uRcv46PzANSTQCka
	 tes2smDP75YvF12IA+8IZJE9dhUrJBLw5RWzd+frcyUvWo0+Ltvm+dnaA79eIrj7ey
	 Pahg474oEvjnahvNy41WhXRULIfpXwALNfxvIBnPBjQysqkM4ZFGZw6kXXdMdpQLUD
	 7BbGaUZJnkIyUQIOqOIdJxr8LCjj8+DwZdMVPf8fEtmSLlaDPJ0dbi+DLj7kwN5ngD
	 bRsKjYzvofxMg==
Message-ID: <sashiko-outbox-283203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: stm32: use async DMA termination in
 rx_dma_start_or_resume()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <179787678030.243262.12253524350443819310@whu.edu.cn>
References: <179787678030.243262.12253524350443819310@whu.edu.cn>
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
Date: Mon, 21 Dec 2026 20:12:52 +0000

> stm32_usart_unthrottle() acquires port->lock via uart_port_lock_irqsave()
> and calls stm32_usart_rx_dma_start_or_resume(). On dmaengine_submit()
> error, stm32_usart_rx_dma_start_or_resume() calls
> dmaengine_terminate_sync(), which may sleep and waits for any running
> DMA completion callback to finish.
>=20
> If stm32_usart_rx_dma_complete() is executing concurrently, it attempts
> to acquire port->lock via uart_port_lock_irqsave(), causing both a
> deadlock on port->lock and sleeping in atomic context.
>=20
> Use stm32_usart_rx_dma_terminate(), which calls
> dmaengine_terminate_async() and clears rx_dma_busy, matching the error
> handling already used earlier in stm32_usart_rx_dma_start_or_resume()
> and in stm32_usart_transmit_chars_dma().
>=20
> Fixes: a01ae50d7eae ("serial: stm32: replace access to DMAR bit by dmaeng=
ine_pause/resume")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179787678030.243262=
.12253524350443819310@whu.edu.cn?part=3D1
