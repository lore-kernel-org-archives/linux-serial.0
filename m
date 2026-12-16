Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407765;
	b=aK4rRpxfaVaxpwrifHt/iailSUFhiBQcQJDp+bt1B+9QX+tJuBZHFOMpRkJYRgxlrv/2
	 0sOeCtgjpMiFj6hzSviIUcJqpKm8MGeuj3QMuLsWeAe/ppwz3budXfDtvY1Lw2BNa9iwA
	 pyqnAvmEe2Eomrr52LIem1LJT/ErdmnRf2ae/t2Bp+0rY5JixFO5y+HOYq6FFIYD/TiFH
	 nnhp+wUfLGHbhb3KA5mSyFGz0KOFQK6WF10QGhG4qBMCTQTiAq6v/31ShNvq8JOFoywrm
	 Ce6tPdNgymdx64gDqBx2dSahgJmGHju6A7Umk1forESrHkiDcZ12GZYaB/7J1B9vBog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4Yd6qvuDfqfaGfHQdlgI7EsoTl3lvwENQTkw/f4zLfY=;
	b=Rj+eRMqllTLUol0cFIBl1mtqf4LX1qUnYMfoWplDnzkmFIhpMytxgWxctW6Qm43kX7JW
	 hTTW79OxwisW0+KPLStKTGE6e6X5GmyJ0SfMxI5+Oqc1w9BJjO51poIow31CUtz/8koWn
	 Uk7li3K5sCAHjXdEB2PsKCinmGAdeQZVBv63V1dzQgFhPkFKSyz2DKy3f4hT3tSaF5mhI
	 J8bjkZXc7NIB6HIe5TKmU5BVCojT9QqbkMYotHBqLLEdEgaRQ2zIvLno6rl/l1O7HTlko
	 czsavAdR4DejazJ9wbSyvIO6NtJuqxEP7619sY82FMHm7bPvc8szRAbTZS/ZiaMALiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glpV12wV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BED8606A31D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 07:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glpV12wV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CA011F00936;
	Wed, 16 Dec 2026 07:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797407765;
	bh=4Yd6qvuDfqfaGfHQdlgI7EsoTl3lvwENQTkw/f4zLfY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=glpV12wVHBzgTpDyzBjbCduyKnJyci/OWdmPDpDdQFQnDGAlpGkNbf0nw59/OT9LW
	 UWYk8pkzIqA61CGMEx4dCj/Fh44b7N2KgCExVIhw+3NQHK6lGAgj8cxIBNVmNW/YBx
	 D9v9JT/bSwlXnHRjw83IsNlaHw0NnBjwFCu3SNOVvSf7zyFJjIHoBQB/CY6RyUtXoq
	 Hoswr1C+v0PyWAvumzye5PiFbv48Hh9RuaTZyYnFiZEmQOIVc2hZO4c/l5E6T20DoC
	 JkRfTxxru7wgVZFD9ic9nUUrcMWe08bDd7Jip1Thabl8ES7Lj1+5Ka9heiCUr1jfUB
	 Gc3hwJUyLQHQw==
Message-ID: <sashiko-outbox-272417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: serial: Add compatible for Qualcomm
 SA7255P SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ninad Naik" <ninad.naik@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <bc885a8fb12af6c337159f68e8e1e4d22e8774b9.1797397676.git.ninad.naik@oss.qualcomm.com>
References: <bc885a8fb12af6c337159f68e8e1e4d22e8774b9.1797397676.git.ninad.naik@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 07:56:04 +0000

> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>=20
> Document QUP GENI UART controller on Qualcomm SA7255P SoC which is
> compatible with SA8255P controller.
>=20
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/bc885a8fb12af6c3371=
59f68e8e1e4d22e8774b9.1797397676.git.ninad.naik@oss.qualcomm.com?part=3D1
