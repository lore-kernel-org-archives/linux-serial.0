Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985088;
	b=eEgteSbzwG0LgIqo5GeQURUTMXiHMsIWW/3usq7JE5vtogtHKxttekwDjQ2783wVLuk1
	 /oxwRQwnUEzNITgW3CZekaDPBjUu4+1aJIRKH3HPnM5/RTwoi5fB8jwF8d/zSAWj+ABC5
	 uNDPd2WgEe8eCDdxwIoNpFnarLTxCVlX6L3anojg6lfXA7palYAnoMp8J+ZpmvHPKQaER
	 UxOEF54MNaoM9u9shLVjLLHh2Q3czgwTSrP2N6nfWIOPHq/XiSvGSNG1XwJHgvUGqwq2l
	 KiRzX6znMGw6n7aaO659v06Wb0aorJjTO5uey0UTIIHZDiZA+8k4TXmYUzx9VqyUcEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985088;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qVWCAGxS/YLLPi0fyeDglz3gPgRTJck97Lx1zsbFeHI=;
	b=IOYN3k0tuDZFn4LhwNrUT/nBLvK4nzFI7B+FwzVdfH4zM8/2bzysnlz9xrQZSi11UUV1
	 +d2FW+KA86D/q3DfUfZOvoo0dCZy3627ruNM7oZoNDQNybOtF+q7rODMXFq0vBuqiS1j2
	 V/CkA5beIy5raafOwwx/sxc/MZKS+St0z2bHubSTl4OUQOdcJSHU429zO7HBzBV540ZOK
	 /aoz5dXyRVwzY2Ay3+Lo1h2NsR2AEFuMu3nttXKkmxgt6zblOc1CebkqBlgjwS64A8vIu
	 VZtwUJAwmn4NgeLjWaxtOasCcI2DxOnbG5C3op0XcP92YNc8ByzEjT8+KEAI7Pf853A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BABEwC4K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EB5606A31A
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 10:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BABEwC4K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3271F00A04;
	Fri, 11 Dec 2026 10:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985088;
	bh=qVWCAGxS/YLLPi0fyeDglz3gPgRTJck97Lx1zsbFeHI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BABEwC4KGsDvnjxeXPxDruB3aQzfo89vSNE2wMWQ9JGmAukM1rSzIfkIPiGx2oa4L
	 SpZmO9jpqmFXv3w5odXTHzGUhlCdXJO5BNWBsMEhrRUQYXKXeTCPLoOBshVgwuV3UK
	 2JO5zfyElAY5mQ7iC/UG+duHSwKr2egnUDt9Znm8iquu+u2B7ab487RRtOr5aqaSL8
	 iKGFdcBG/kKL15KmSfpE4vM1Ts0fNe7DAFp3eATsvfiN1m5VTNQNR0Z6OZnW+aovOv
	 lEvVDDBvUoJg+q3Pg7jAjRea0pZAPHy7RGtG/kQrLU1zUTPtrTeuF9nAbAOehXmCNV
	 khRg5XTftnGKg==
Message-ID: <sashiko-outbox-263096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/11] tty: make tty_lock() reference-less and
 private to the tty core
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SmlyaSBTbGFieSAoU1VTRSk=?= <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <cover.1796975541.git.jirislaby@kernel.org>
References: <cover.1796975541.git.jirislaby@kernel.org>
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
Date: Fri, 11 Dec 2026 10:31:27 +0000

Sashiko has reviewed this 11-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796975541.gi=
t.jirislaby@kernel.org
