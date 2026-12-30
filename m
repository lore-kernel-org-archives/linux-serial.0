Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639941;
	b=k5CSY/SM0j/2ZR7N6tmfosudVJHAtCn6wsn5VS/ffesp9CiAcGau1xYrqJIvkZj3lgS/
	 RnSQE2pfSdDWiozSZGlqF0UK/E3k3UtySLQd5BwpYn0Qsg5ufi8fj7hdLjiVRyOYVSK5A
	 8F7iRvB9pgk98Oo2arCzlsxIp1WZ9x/g3vpMilm4dTt0UeeFuFo6MQH01jbhTXdcRjHyN
	 lXVfyxL5XfSXpRdVXRGKP0T3QVQsmNxUdfDsSbcpa72g0QPIiMSC7XHm/TvVty7qwEDbZ
	 yMN/hNwSjLzoPAO0W3ZRgZJBR3gyRoGXVavL9VEWw4ulrtd0XxBqP7GPiPpm8nm2FTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sGRoGd9QFvsRO6GhMJuv0qpoxhJOQ7yiP+2ki0+Roc8=;
	b=AhGisvdxF9Y71ofr3ZaIDLOIbQcfvM3oBP95JQGEIdjwEBfnNd6Xslv91gi+dlORU8oX
	 Jw3zkwOSBtdahDIO1uDVY9OEPRBi1n4Y8PSdyMfGEf2OaJ5cJdlLGe0EW2PSi2jw2xTiG
	 93WFXsnuXcB7pDGwQrIb6RTRraVDlKRLjSdSeLfAftXLgKV50SJJhmkvdr4kRpexWl2D9
	 tJqS+4ynshLL5ji21kNk9n2OHIdW+7SGkKvpSzjxy6lWvKtaTAjVMajfEqH0EGqaIbOs9
	 YPAykhOEUl6mT+gFEyCYEhIGQ6keQXgiSYIqxpa8AXbGqV1esNfcR6XxdLjlwItiRWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fClXCYsM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF51606A31F
	for <linux-serial@vger.kernel.org>; Wed, 30 Dec 2026 14:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fClXCYsM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0181F000D9;
	Wed, 30 Dec 2026 14:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639941;
	bh=sGRoGd9QFvsRO6GhMJuv0qpoxhJOQ7yiP+2ki0+Roc8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fClXCYsM26XfSpGjsi2zrfHtaMNJMpj7jJoxGV10WyErYLgClDuI9dzIK+ilTq9Kb
	 hzvPxvm1ioOPpFnIOcDnVu9MTP22vPNL5LlWgC5SMwR524YduWp+i4m0j01kiHR59E
	 SuNruLC9+MbkUOnsWe4DUzxFwuloYHl3AzNe8IWjCu6fNmNFUAZ+u/rZsUmMRFKf+K
	 vV+pvBDDkypTm/lAnLhbW/dELNQDxwzLtWeNFfjyDX7FlFyQNYJnnuV55p+mQNM8vl
	 UdZ9g2594dQnQWM3NT54WROq8fU8ekiTXxMBTNaVcYn3qDmR4B8o7wrUg+DZtgrDGR
	 d4gs3O+Nw3yWg==
Message-ID: <sashiko-outbox-292915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: pty: Send flow control characters while output is
 stopped
Reply-To: sashiko-reviews@lists.linux.dev
To: zengwenzheng <zengwenzheng@ncti-gba.cn>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261230-pty-xchar-v1-1-4204734223e0@ncti-gba.cn>
References: <20261230-pty-xchar-v1-1-4204734223e0@ncti-gba.cn>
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
Date: Wed, 30 Dec 2026 14:12:21 +0000

> From: zengwenzheng <zengwenzheng@ncti-gba.cn>
>=20
> After tcflow(fd, TCOOFF), TCIOFF and TCION succeed on a PTY but the
> peer never receives the STOP or START character, even after TCOON.
>=20
> Without a send_xchar callback, tty_send_xchar() tries to restart
> output before calling pty_write(). TCOOFF prevents start_tty() from
> restarting output, so pty_write() returns zero and the character is
> lost.
>=20
> Implement send_xchar for both ends of UNIX98 and legacy PTYs. Push
> the character directly into the peer's flip buffer without changing
> the flow control state or allowing ordinary writes to proceed.
>=20
> Developed with assistance from OpenAI Codex.
>=20
> Reported-by: Cheng Yongkang <teel4res@gmail.com>
> Link: https://lore.kernel.org/r/20261115163638.226086-1-teel4res@gmail.co=
m/
> Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-pty-xchar-=
v1-1-4204734223e0@ncti-gba.cn?part=3D1
