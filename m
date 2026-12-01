Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153038;
	b=ytc8jVbLJd3EXMxXalcKBzYnAddjlnj/zOnFXVxzvpuYAArd5tZ0eeq9x5L50Cpnz/U0
	 MMnjZP5eRdo54wUZqfDp+ydDJvAwL+uxu1LjK/PZgbeSwrRmhieuGwPdhIcMaCOrcY93Y
	 1ntyJ0qzAgxONZ4puYwWfy9zR2RrmrgokCFe2ym13a9n412ZlTsIrsFhuEHXCWLyYgBo2
	 OJ3Rg9ucj0Yv87f/STk/dHAMMPfbrxtaYpipq9XXl7U9hdFRv9XPpnP2DMsLbBfqQt6OH
	 ZZRTyaf7g242DShV5STpO87YGbNz6vRJl0dCuK/t0+Habamr8jeXaoHdXbDOyZ38MwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153038;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8UQBxVqPmrNxHyLgWkSwuctDDz+EaYEYGc92RzNMuWo=;
	b=bIHaEuAJDUtPjh2928AYbqN3l+2azVIDHcGFsnFHHHuBNr7GUIoG5H3UjPyVYQ29MXz+
	 qx/G8FqOjiz//qGjOo5ySLcUTFC8hRieNAUEjsRpVnMvR5z2skwroXggds5wgkCzOp3Ug
	 DFc8ETqC8LmN/iAD0y6aDmEudJY+PH6Uf/RPZtM5s6TKTUoVgEImOr5c4C1cGryPuPjfZ
	 NVOEX9+2dtzcgwUpnH6TE+QSHhTfBbn4is2MWE6hkz/lyzIFeN8gjThI9etOXb/pjivu6
	 wRpIDFINLTEBtE6tFRSqnMyArTnXiWbmFMN8HEIfvheA47PA1+Xb45RxoZ8cEQpEjrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=df8D4fWB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3AA606A32D
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 19:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=df8D4fWB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DB9E1F000C1;
	Tue,  1 Dec 2026 19:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153038;
	bh=8UQBxVqPmrNxHyLgWkSwuctDDz+EaYEYGc92RzNMuWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=df8D4fWBh3bSMieometPQT779vJ93+dGKn8i0xCyHmUwFgfTMnCvpqQ/ooCXVPIkw
	 pHvpOxJ2n5FSEq4LnaWojkHjysYWo7fhe+HrNzlEmjPKl3RZ2Pm9JDe0CDZXyM8cLG
	 aT7N9oI66+/SIK4JknWnEMJhZk2ve+rAjVQhmk7DSeQIaQISbDkxpxydxRMPgElWMJ
	 TfdU8GfGMYWsRkQfglru3mhq/GO8X4rK/34QLlGhsQgiywUJGToPFUBVOgNHu4Aefb
	 J02ildR3nGjfZ8WXUbP2D+NuH6V6RVAlExvlbJTGwCBt3oT+9PIzYkV9qz2tuv+jVN
	 oSUNwQKjtmKdw==
Message-ID: <sashiko-outbox-244048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] serial: owl, uartlite: undo clock setup on probe
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arina Kharlamova" <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261201-s2p-tty1-v1-0-731a5142143c@mbzuai.ac.ae>
References: <20261201-s2p-tty1-v1-0-731a5142143c@mbzuai.ac.ae>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 19:23:58 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("serial: uartlite: Undo clock and runtime PM setup on..."): 1
  related pre-existing bug noted

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-s2p-tty1-v=
1-0-731a5142143c@mbzuai.ac.ae
