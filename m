Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413519;
	b=S7fLEZmkkr6i4v1tjDGRBxa7rNnAXAtAUJA7RqU+6jd9tYJS/1RcfWIyL7dCD+eCNQHC
	 k1tj3mpmpZFJF5xJYh3yL9N982xtTvBkDSElRwbEBgFz0i2akWsJaFmBkjl+njovmgpwa
	 sxndeThuRYL5+WVMbt3Gcz++wxAengDouo0v8y7NuH85/QQoz8fVblUYOUxAUUY25mdz1
	 verKkNeVF6I09k7+dKnJpMYx1qLnsR5RaaQB6/eu8jszMFvFjEHBEtdxWSL9zYeeLe8tL
	 4LNvtIe5+8MAeO5RnkTPkYydSWa+yzl9xX1KyUoygqPjNkazGOL7DitewTaRXDxQXew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x6LIZwEBUw6OIssW4y2W8gKj0fNPTJIXnEek0MqXWTI=;
	b=pci+P+qr9R1f91FN59A23IfstqLFXLPPv+HFBj6tzGZraOLtxMyFPsy+U+73QMllO2Yc
	 bCiHOLQH7M+XdhgI/yrkBWtIMI3CdG+FUppDfwihN5X9nN5Kl4jW+04v902q/alXBHvuL
	 Cn+oUiesMCmwWsHmOnA2cpvN83hFNl6TMaEuX3kCMiE8Xll/OXJ3YaIkI70m7+j53QBmZ
	 LmnFC/dY36I0+yvP0Ra6kS3Ks2h6Xh3kaoVFkCoFwoFY/glylJ4Mg23eRAgIjfZX1lGBm
	 djcoMLtQaiLIXcQqYdObPLUSxDR2/0LAA+5bduIzLsQppZDvX5dn4DNIgU0yUeB6NLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzxgUwTg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAFF606A32D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 09:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzxgUwTg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5C41F00936;
	Wed, 16 Dec 2026 09:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413518;
	bh=x6LIZwEBUw6OIssW4y2W8gKj0fNPTJIXnEek0MqXWTI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MzxgUwTg/jb2cmSkSmNM/ls3ecIueSbJlnJfjCIrmjDE9oLHWJekJUHUONh29MOKO
	 8IGidd3CzJm/RWyn62ylNCLJv6rtWrqHpQDsLXu5t2mGy0iNGgTFi5YFICrYt3vGkh
	 2HBzDqTslzPQnL71WJK9cEpOk1PBn8ZZ0PJ95313pFyOaZqOkh+f6Ios+qm92jaw1A
	 XFSs2c6DEmQBL+eARvEaFGFtYZ8Yg/fwwkZXmodY3/3rFPrvavQjCE8ncxXK7otfhQ
	 LOL+jMubzw6AA5QrwSRh5PVwqSwx11hhPlUHEML+Gqk+RXCPaAjxOdhIeUQHxVmmRK
	 XGZ4AAUTloiaw==
Message-ID: <sashiko-outbox-272644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] coccinelle: of_table: Update Keywords for SPI device
 ID tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geert Uytterhoeven" <geert@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <45edf46990f2a355148692a08fbb2449bbb30dc6.1797413242.git.geert+renesas@glider.be>
References: <45edf46990f2a355148692a08fbb2449bbb30dc6.1797413242.git.geert+renesas@glider.be>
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
Date: Wed, 16 Dec 2026 09:31:58 +0000

> From: Geert Uytterhoeven <geert+renesas@glider.be>
>=20
> When adding support for SPI device ID tables, the keywords in the header
> were not updated.
>=20
> Fixes: 347b564599fb01d8 ("coccinelle: of_table: handle SPI device ID tabl=
es")
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/45edf46990f2a355148=
692a08fbb2449bbb30dc6.1797413242.git.geert+renesas@glider.be?part=3D1
