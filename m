Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762939;
	b=3viBK+jhHDIEcWnR84IWSFvckzn4vaqlGIzM5lH6NPh+jqwnQGsL4WVzSfiqqncaid9v
	 XJHhgi4t4Jz3KhvL5cNKTnbgHqGLOM+UtxZWBRX7CBCYiUy9fhAH5r2u5mPhQhzasL6ie
	 RhMV/8NDdx1JyGUZEoisS5GId+S80mBhUy9FJw507YzPAU8hYtc9mL1dzzRzl7CUZ6EcO
	 X0lZc0I+DRgf9Go4QeRpAzfMye6flbwCy9Y9YSts9HKOWQdU/AXlbX02molkPeXG87F1S
	 6gHfSiFsXdPpwj14ySV+zRKWZCNioE30zzDC/5WipFxleQasrgUUfTBck95ZyPxUb4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D7gMtFClIEctaJI/8ZceZumZ1Gc371gicXL4bVDNU1o=;
	b=cHfeAB90IOQ1BVreX1TmpkE04emO2eXbqFBOWyqgpq1LBsB0+xrJUP7YQ6u7SnUYnfCl
	 K7u1swG59Hy5n/Qfxe+MZUzDAGhAkV4SC0MPFZ29r8vRgAJgW812L/fagyElZKQRAWCQt
	 KiRH4sjn3JVn+nQfHO0LaziQhFPKCGa+nrnpdxaJw76VYSmJirVsqXGwhjvetgC/+/6Zj
	 YabzrVsMnpqJus0OTQsUbxZMuF5hrWjde9kJScjwWJyNuTrx6meA9DGuQeKVb7XBVbyyr
	 3QE3Ve6CKVPZ0n7VWkfSp0ME98uq6r+2leZ1izt68ALgfw/hOv0n5VSboKlxMaoQhnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQI1p1rX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7DC606A683
	for <linux-serial@vger.kernel.org>; Fri,  1 Jan 2027 00:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQI1p1rX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B86181F000C4;
	Fri,  1 Jan 2027 00:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798762938;
	bh=D7gMtFClIEctaJI/8ZceZumZ1Gc371gicXL4bVDNU1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BQI1p1rXwA+xV2s/ynB7vj7LNI4vUy/BqjINsXx1TNh5CQI1uGEAyQodyWavJ0JwH
	 1Z+jsRo7lBj2PdSfAgpHvEQDDvWQUr6hBMzDbjA8q5r5evf+rqttqg89i9WlkLvRSK
	 l0a6uYdUcr71aiyUs5siEA+4MsKgLBwETkhmtMReburXmi4bYYt7AI+RC0jbJSCAMt
	 PDiEW5cBurv86mu5tAD2Zy79EjagfjJ6lrQsu7DunrnnTW0Tq2MoDD7peS5C4daDHF
	 wVoqmO07OPB4/JvsL/lADRIARNpPJC/gXm0pkP5W5gnaM8sUPcTn3DHPdjN6NYrkWt
	 Kf7dL4qBXVUzQ==
Message-ID: <sashiko-outbox-294366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/6] arm64: mediatek: Initial MT6878 and Volla Phone
 Plinius support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Inkinen" <erik.inkinen@erikinkinen.fi>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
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
Date: Fri, 01 Jan 2027 00:22:18 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1-4 and 6: no issues found.
- Patch 5 ("arm64: dts: mediatek: Add initial MT6878 support"): 3
  potential issues (2 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-mt6878-ini=
tial-v1-0-6f23e4566dd1@erikinkinen.fi
