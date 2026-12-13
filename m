Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169286;
	b=YQoNaZrbB399AuVu79/OQWv2h6z54Rguoom5ZFK89Z29mzB0Xr7QvGYpmkfoW8/Fkdv2
	 JNzSMyV9aYezShtf1VzheCNdPEpB+8AHbfcmS/iCpagJIL0f1zhpiNmFGIATZeJ7jOAjo
	 ma+xKH7mBIbU6c+tYBF1R7JVGkk4tSFaSHyby/RuyH+YoVjF2zzEPRRbxigDnKFKNaayk
	 5TBl6DhUlLYAjzB7YxVQLzgTBRe8x50xhl67XHGparB11JhSWiF6yYb4XP2HEhktUYv4p
	 8lXZRu3lDgBbrnDBKgaGcWgT9UOgHJaX7Q531EzQhgLrn/5POUsamvmwbH7V1WCjsAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rwMLTLfwHMKJ23gnpbVFkssCZNiGxKKfXLYaZU5ThSw=;
	b=ZT5mCgIALQzKgl/iErKirgfJDNLkUInlhOOFvifhSJQD158nGSEFShgcTauf/pcqtxN4
	 UndIwlEGw8vHb/b+vQUnkRvvd1r6U2fPzDLkXgnukoI/KbkQ9ZErPBUnUniQiZi1DvxWB
	 ujgopXUhbSQNETuAdjfensnCcO+6FuPgW+UstY7mUF7jyPtBADLSLJSzlrxMq2E1+eEF9
	 8mHvGG53ds84NhjscYtO9Ro1KdU6Xu6Tjxavni8gw4Mgrui3jos9xUaPZTyjmjumgIzxP
	 aDB3wHIjsZxEeC5PaTru7COmR3sajl6HyaUleEmtLhI5VqZOgtOfTV/qwYLJQe1WkPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="krTvVH5/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90794606A327
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 13:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krTvVH5/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F03511F00936;
	Sun, 13 Dec 2026 13:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169286;
	bh=rwMLTLfwHMKJ23gnpbVFkssCZNiGxKKfXLYaZU5ThSw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=krTvVH5/wLcpthVuldyUiX51yxTO9fcEN5Hk1XLLQcY2OGYI9kx00Kz6kcs0YNR2d
	 gXjn7dTD8xnI/X3uayKJnUedLb0KzuYvUdrpCuBclq5+wOBqxwKqI9nj/4/0u2+qm4
	 ZHBcQB2qdDNSAHhUIBmiSBoyu0Jhdsn9ZMJGIucfhDH/cgsBusM/Ewx5alyHjbRIjM
	 TLlmUkCE5g5ognSqsQYxSrUXjZYvxmSfEIixJjlvySQGuy1wM1XWJ5uZzDRuURKl2m
	 C0Occp1Y7S/ZuDrvndy/v1qQ7GVnx3bpGEHdUa0b/g9nx87CLcQeABsbr5pk70+dTy
	 1Xp4FJhp7p0Vg==
Message-ID: <sashiko-outbox-266828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] irqchip/irq-pic32-evic: Set IRQCHIP_EOI_THREADED
 for level IRQs
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>, linux-serial@vger.kernel.org
In-Reply-To: <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com>
References: <sashiko-outbox-266387@kernel.org>
 <cover.1797168239.git.shanshanzhang711@gmail.com>
 <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com>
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
Date: Sun, 13 Dec 2026 13:41:25 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0a79dd708e4e86c789f=
5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com
