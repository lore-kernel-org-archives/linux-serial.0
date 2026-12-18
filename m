Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610282;
	b=YH4cezLJH3ul+rIhpdhfspk0efmmUUMWq8HqPc7Vmh+MlDZvh8ASydNlPvcAysvAGOXz
	 vaYvJ5KbIBYpgz8QTfHZjTjCUymSNYH3YA8fIp1kK/qnblDQ25xNIOlhQ4eUw8c0KZNgo
	 +piOLVfrXiI4agEy0kevDtsReaEhpTNMQpIehnW9Lmexj9naFik6aiUV7uDuFxRMas/i2
	 YF++N+byez8kuWydv+WGOPfizxeiIeppfPCQqqpK7voZnFX3cSZV/F5iXG4CtA85DHWiE
	 IqK8wFjOQOfo3p0lxIKAcm8ZVUy20smZlZRZE65NuryAf4I1ILk+2WR/70Fck2aFCoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610282;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AK3TllN34WUbt82vLiEiME+lOoIh9FfxIXml/H4mY1g=;
	b=31Yx06uIoDxAkd4LF9gT3XWaUXTb3gXGfmHmfXdhelTwHgNdoEVUU2bJ4cleehO3dy3s
	 IcgP7C3yMwDzRgkKzPLXI+6DHDpk4aU3GhMaFdsoD1EBFCsq/PJGVehCXkiW/AYLglg3y
	 WS2xFJR8CI84P6zIYDZrhPgzgHwaamT9wVnHcLKU/tCYaZEULCiIZCkze0u9OAgMtNtGQ
	 sLoiMQQCwxEX9YhDbBaYioGNgHhrKZRAuT4fgf/xkGEoJrFCwo79/Y0geTeh4Jt9lOKt8
	 oSZ2Lbdd/uE6WJld2VcYz8t21uruxZFNWK5/gcwvQAktIAlY7Mz4QcsefOEBkFSUU3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/EZyT9R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70854606A32D
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 16:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/EZyT9R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336951F000DB;
	Fri, 18 Dec 2026 16:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610282;
	bh=AK3TllN34WUbt82vLiEiME+lOoIh9FfxIXml/H4mY1g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W/EZyT9RYvMFkvgy6Dcntab606QXbJcZOfbXc5bSGX6aBrLwvzmqYbrvgpmCqQbhp
	 7vD6Rrp4F8hZZ9wazQ5BpN36OSbuC9PUKj0h6p3VUffyfgXg/wy1QCHQMG6OhG4cq1
	 W02rFUy9ObidU5jUgu/b053Re1ZFxeKmG5d41L2kIGJH2mnL4YzkQrRcF90EkvqNSW
	 N4r0bquEXxxrmSusUaDsdTXw0HmwJ4AI6/d4mRxxM+Oke9qZEN4xMN+HUsflxu92Fa
	 Wf6ib+3wvM2zhlS9ulbYrwflvxg+EkBRuBdysSIHvQtjF804t0IP2X378kkSKufK6+
	 yigUQbS7/mwmQ==
Message-ID: <sashiko-outbox-278149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: vcc: release machine description on allocation
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: l1za0.sec@gmail.com
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261218160328.3859305-1-l1za0.sec@gmail.com>
References: <20261218160328.3859305-1-l1za0.sec@gmail.com>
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
Date: Fri, 18 Dec 2026 16:11:21 +0000

> From: Haocheng Yu <l1za0.sec@gmail.com>
>=20
> vcc_probe() holds a machine description reference while looking up the
> port's domain name. If kstrdup() fails, the error path unregisters the
> TTY but never releases that reference. As a result, the old machine
> description can remain allocated after an update.
>=20
> Release the reference before jumping to the cleanup path, as the other
> error paths after mdesc_grab() already do.
>=20
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: d81ffb87aaa7 ("tty: vcc: Add check for kstrdup() in vcc_probe()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218160328.3859=
305-1-l1za0.sec@gmail.com?part=3D1
