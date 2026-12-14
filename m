Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225602;
	b=sG+Uf+XgceicR3PTbATNAO1te0EjQks0mREgcfN5n4kzzQZz6SHdi+ZNcCyqNkhvLOpZ
	 LuzRKgeU+4giTxRUdnMZKmWUCJS/nxzifqSWrazmi27B6elfHEEi02t30IK5zwboU15O6
	 Vgdlq/WOq1bzvN6uTe9Ozh1oZk02xz5I5l9r3RcfgAgYghMmq7twyngFehppNcza76YNI
	 8MellZSZTqqmX0o8QoYzYGLaOEv6KpCaZSodSfvIUTVvnN9WdEIOUB6IIwdVx1sOrIPku
	 1bfg1NT90WCMRKh1OBItSnxOU+f15oXD2JB4PV7JnpvQmptAD3N9pP84XITV9zw6NFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225602;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3taxHb3f+hc8L6CRLW/1MNPZL4GyY+LYjPJacQgxx+Q=;
	b=DX3OjyR2mQTeOlU7nG0dRMCIOUmzkt7WsrYYU5gdXbFJCbLfUeRna+fL2FHNT4KkG00X
	 p3OR1T1oIYsE3dOAJEgqIOKtMb64SL/b/BFTNptTFNwSWR0DxAjycBmKq5wep+bSoVm0g
	 GEIrMXk/K6lUBAdVmPAKTKjF02Ajiw6gBn6tmQnW2qeUYxaKxbw5OrvaNO7WwJ8Q0kHaI
	 WHE7vEWkfiQdcryTmsZF9l6BeCGTlI1hE0zqpqjANEI1lCRBcVqu7wEN7qrVZqHneBEG5
	 oJRiczaVCtf7K+TTyx1I47WjmKex9h1LrHr5WQiGeG8HQY7appeTpZdixUJR7TWOjog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOnyCDdp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C089606A31D
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 05:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOnyCDdp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF6CE1F01566;
	Mon, 14 Dec 2026 05:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797225601;
	bh=3taxHb3f+hc8L6CRLW/1MNPZL4GyY+LYjPJacQgxx+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YOnyCDdpgl7bImVpbEZWos8vG5iuf1lGXzV/cGUdQS7vb0a0qNLP3JJbzJh0kyI5L
	 isgeiRnvvFO/XanQCPAmaa0BNH15L+sOhEEN//bfiTEHeHpHMZMfTKZFqigAgBlHDK
	 0YvoPf1Rh3FhqVITaafLDX2SdYaVlla1zd0460bANcl6ir9RfSdci97U29RS9++n0U
	 eJWbb5rWjXwWliMWjSaKaJWRwQN4Lj/gfQ8RElKihLZl1QbSlMHaVXHfTV7WnkQNTw
	 hACNXvk8ZHe99kSzb3lspimvP1xL5NHt+SYihuDnXqENmBYF+eHraPSRF1Y4V+lvxS
	 W1/HlBbhipUxA==
Message-ID: <sashiko-outbox-267838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 00/10] ARM: Add support for Cortina Systems CS75xx
 and Securifi Almond+
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
References: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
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
Date: Mon, 14 Dec 2026 05:20:01 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1-3, 5, 6, 8, and 9: no issues found.
- Patch 4 ("ARM: goldengate: Add support for the CS75xx SoC family"): 2
  potential issues (2 Medium)
- Patch 7 ("tty: serial: Add Cortina UART driver"): 2 potential issues
  (2 Medium)
- Patch 10: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 4 and 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-cs75xx-=
v11-0-982af5114756@gmail.com
