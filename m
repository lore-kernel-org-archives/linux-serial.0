Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846088;
	b=2dm+8y4AoeAzeFC5jdj9EU+lnmE/DWpOARIqCKCWBY8Xcd6osjprRqh+aQPlhlUkIK9m
	 jVV0NQr1W0MkXlMiWcFGSMcx6Q7/eaURJMKit02/MkdPQjqIlgt6fUyP7JVOIaWispQtd
	 N0daB4pS+uh72ga8nGcEUziRPNeziIh8oc1wy1oyJT1ElOJQXywjh/skG7IjHz/aOjXJZ
	 RvFcAEqWCFZpTsvHleCcIEwKwLZfB5NtZhPIGB0UI5gkVUIUsP5OIqayIrba/8sMJc+ju
	 sia3S8AabA7g/dP95PNMHEj0ipx4JE1VGt2s5pmP3dP2ZypE8MsbgsvynSIkoyPWpdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846088;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kM+USwxO5+ldwhgExnhR7g1mpEJO+Q0WhKgch2YiJwk=;
	b=sn8ac1k13y4TP2n5f23aYmSFCafmiDRiGlgFQUz4VzTUfUOyRJktNMQXKLFKqjhLkDzN
	 OyHVKwe4oALD1Dg6uKuttcYXzluKLM44Ri2WLkLnGH4IS438H1eSMq1uO7KBM/KySm+Qo
	 kC13WCTqCnce4KI308Fdrrr7/6rXQ5fsq9r2VR52LBKaSHo5+wbE9+k9WlQOCg2HQ7jlj
	 XvynVxAs8Ll4/cuHLYJNOVhCZN9mC5g5uP+FwaXnkEkmz2eohZy75frsqeOpXj2gT3cOZ
	 nRCnkyI+Sf4HM0059HyxeVne8kdtK+7uElmASIny3OGrRq+QeZggQAaqEXUVj+yGdeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5cOYsUI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD0A606A31A
	for <linux-serial@vger.kernel.org>; Mon, 21 Dec 2026 09:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5cOYsUI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C670C1F000D9;
	Mon, 21 Dec 2026 09:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846087;
	bh=kM+USwxO5+ldwhgExnhR7g1mpEJO+Q0WhKgch2YiJwk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N5cOYsUIeuzxky1P1LAhjnQvaHCd74YksstSwVwhxKEWPuGBWorib3+ej43yXgi38
	 5kBklUBiAtCpwIMneH9RETHMqk8FvcMCqC0bDFvsq4BHREcpxpQWNCnifc/bBB0tS3
	 7AII0x1roTmCz1zoKaLSYbgEmTNV44MI2QtA7EvT/Sj6u8ailxOxFenSOCmXpckEb1
	 iBhHdk3KuDxXjadf/HowxnMGsVU6Lz8hrTNj+e2lAqz4qnVq+CiqmWnRHK7VgUhdeD
	 3fds6vVkY7Rx1n4P6csq7Vv6jVK2gJDckIzsR8g0nMRWd7FgwDP8cJS2b+Bben9k2U
	 4pAhSR5UUZx8w==
Message-ID: <sashiko-outbox-281353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: serial: amlogic,meson-uart: Add Amlogic
 SC2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261221-sc2-uart-v1-1-8e735643e1c2@gmail.com>
References: <20261221-sc2-uart-v1-1-8e735643e1c2@gmail.com>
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
Date: Mon, 21 Dec 2026 09:41:27 +0000

> From: Mayank Raut <msingh2127@gmail.com>
>=20
> The Amlogic SC2 (S905X4) UART supports the same divide-by-two mode
> for the crystal clock as S4. Use amlogic,meson-s4-uart as the fallback
> so the existing driver can select this mode for baud rate generation.
>=20
> Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3=
826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/amlogic/uart/meson_uart.c#3=
49
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-sc2-uart-v=
1-1-8e735643e1c2@gmail.com?part=3D1
