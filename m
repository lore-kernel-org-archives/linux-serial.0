Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660258;
	b=aQmtawHyHEcVuWeSbmrbOQ/Z9czxo/WRfi/8mUfOz3YkVy9TCk2gqzfAbMH30yujh0q0
	 I0rl/Ck2+hhVdIWO+zU8kZhS1KfycuiVFew+LvFta9hm65jSLf/Fc59J6utqphDQMO/g6
	 GmVqVULkMQ/Q3yXdzEDnzRxRZW068PV8toGMvI4HlGcAIikGVe1rcEHNJYlN2koEiGEin
	 9w7QdD/0JFEVvdE/edFONATW6n6Sd+Eh9Etb2bI36+j4AdPzIbXyhsFXStAOIUlWT1OyD
	 kDoqCRrn1rAsQZjzrzZHh86GuFHD53XV8ShwwKUeoGWk6MgAeXcP62g13deKYJ2aSvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UYjPmunh++xVNsLRGh8AsoZ1uCQ/ZANc+bBEfo/uweo=;
	b=Yc2Z7UYMxpWPUyqYOnKVuo3mDKyFowdXlVpl7Jhf3ULqgwEqrG9BqftLWCLV4H0YmDHP
	 eRzAD6FiAFHX9rUoyPbDISfZ6GKpYJoYyQk1DJu1MFS1XU1m5fxYwvGUjr8PD1SNDCK/x
	 9+AiYN+TQ0XkwT6/WXxw3Q4FDW3tBMMX2Qrvcm+EgPjGu8XeAU9jhYkLWXCE6g1JOui30
	 Gl/03/viyZHQJem12GEW7dy/aQWbVyGwT1vO6wheytH/UxSK2CHmPkhrcbeaYp7P2Yhs8
	 DRQzVI3MH7pja1khDnQii3cAxa9ALt7LPbGic3VqkzsBIUDfdKsXg4kxNc+HUQXLZkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqKNql5k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405F3606A680
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 16:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqKNql5k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09B2A1F00936;
	Mon,  7 Dec 2026 16:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660258;
	bh=UYjPmunh++xVNsLRGh8AsoZ1uCQ/ZANc+bBEfo/uweo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dqKNql5kMXzAWspSLMEambYa8vyCAhdd0ebWh99IZ650zPXDmVSB8DhGM8LA79Upc
	 f08byfAriTx0Q6qFw3YuhTitQ4T3aZaoSsqkp9nOU39//JlU96okBiEUcIeqF6lJxG
	 AiBiu/pmzTAi9hWSD95qcBaHtCwCKv+V0OMSMNypoxW8Mf+fkjkTqq/qR/wWpPwrbA
	 VjIj6cSn2fL5Lr8Eqjbn7IcmTS/at6jUOSLo/PlyuXahWwNX9T4xzbQR5wxQz2xomn
	 ZeTruBvaeUPO/hPj2XqdMFhdBQ5PyxzHDPoLkB19Gud7INe2ETFFNMtiC5ae8YRMHT
	 9JfD94GvIGZkw==
Message-ID: <sashiko-outbox-254450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] x86: Initial support for MaxLinear Lightning
 Mountain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Golle" <daniel@makrotopia.org>, linux-serial@vger.kernel.org
In-Reply-To: <cover.1796654085.git.daniel@makrotopia.org>
References: <cover.1796654085.git.daniel@makrotopia.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:17:37 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patches 1-4: no issues found.
- Patch 5 ("x86/dts: Add MaxLinear MxL25641-HDK-6 board"): 1 potential
  issue (1 High)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796654085.gi=
t.daniel@makrotopia.org
