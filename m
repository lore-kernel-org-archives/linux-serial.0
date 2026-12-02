Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245426;
	b=0+2Vgorcp9OHRxB7R9FO2rC6NtUNlFRT3wlaKpxrWIkuftWUmTxo/fbU9PIZyGU2ko1b
	 QzSTD11swcK0rCcXrR4sTtpvaR2gFiL5XpKCgveAY2ScW5l0OjkktEsRLBw/MLjV9tBTb
	 psgLLNC5DUEekOnhjG4ZrwG5IbQd5FahDyjYJCO8cnG8cR2Sqx0J1BN+IfVjrugpI4i7M
	 aZ+kn2dAFV70bafKebPRCFs9VMHRk/zFDYbfj7wR5tp+k7WPbZITSzi+mIRqsmPT1qi17
	 4dbsAK+AGxhkNxsQVZE6xZVe8vMKm5e7KOZxXkBNFoQjIUay3HBghE/pPa13nTZpz3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KXct6tnBLYs8IPmKDw/H3MByd8Ll4KrYD+72ZFndE4U=;
	b=3/5xWfhvymgJXu44budB1ftcufnZ9JRLDdYZF9rCjs8P/sKMIz7Dsk2TS/Cte7YHp82q
	 Twj+S5aXoHhyaDIlfWEAw+4+aMigbKZUmQEyXLq8AJGvtaqCXreQ8wg8sqF8Lo8QUGW6s
	 q1H3jdXbtbyUzV4HtJMXMWXg6jV1hhM8OOVdKzUZFAE7GghxQ/mXkBuCZriSnheDtvu+3
	 3oDkAghyLSBHLo6Neg38nCuMwYzqYWdmG5V6bx5OPOkJl8TS0hukGDMtliS+9CbYo65Ti
	 sjdbtZGxqTiJc1ISC4oSoK0+noRl7+bd++pQZowF84Ca1isTNHC25wlOkj3C8WaATEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2N4XRmu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81C8606A322
	for <linux-serial@vger.kernel.org>; Wed,  2 Dec 2026 21:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2N4XRmu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 297021F000C1;
	Wed,  2 Dec 2026 21:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796245426;
	bh=KXct6tnBLYs8IPmKDw/H3MByd8Ll4KrYD+72ZFndE4U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=V2N4XRmuqwHz7Tooljz9+S8XN5hMyf/Rf7DSPLAK5QLPZXWh2z+UN/Z/H20AR0rPm
	 klb7nzH3nEmW/1tCmFh2LDIe0qaYsZjh+pZ1jrfN34RkruoRxEcUDe4pnjdIyFCT5j
	 QoSngF3+U/zURwL+611yRm4R72F+/6oDK/naG9dfj4a4orEEMx1AI2LWFwIio5u4kW
	 9JdOtfgO9DJ/6fD+/QGewJAyT0tXMcpPF1AVnyMI5K+lIdCRZuEl9pBYjnRPJ3Y8YH
	 BoWx7CqzNc0vR+zAYKU5O2OKyDCghaSobmxSoJiKwVH1/l+OvUGUG+hcGvEGagA5B/
	 C8QZ2B2EbIm0g==
Message-ID: <sashiko-outbox-246614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/6] x86: Initial support for MaxLinear Lightning
 Mountain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Golle" <daniel@makrotopia.org>, linux-serial@vger.kernel.org
In-Reply-To: <cover.1796234065.git.daniel@makrotopia.org>
References: <cover.1796234065.git.daniel@makrotopia.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:03:45 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patches 1 and 3-6: no issues found.
- Patch 2 ("dt-bindings: serial: lantiq,asc: Add Lightning Mountain"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796234065.gi=
t.daniel@makrotopia.org
