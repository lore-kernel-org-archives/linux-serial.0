Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153399;
	b=ek+IrK3w5RjZ1cnyqTOJcjFsmfTPFdmahfywgZtYX2Joe3cweCs/YRu9SYvRCXmmN9hu
	 w7RgSi7sK57PLAjXOfIT4Zi2Fzbo+0YMPKmrXgVnFFF2rTC3kj61hotZTh/NxL9kRXJ2h
	 x0dHuTFmOTrtdY5+UlzyKVMZq51LAeMAB9PBsSwYsEGCqZyK6vx/Cwtr0lbEQW4X+2uI9
	 NwJbmc5RGOEsae7sQUNrI9D+pkWsOARtTLkJw0szoelYjV6bFxgZow/sK7fKAG6GeBikw
	 N8XczySrevE5oio5Lk3f2hhJc7IzxSoN43h/86qIMKLg7no3sQlNoTYWEIrJi7BoIIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SECOqWU4tLeJfRQeSMY96I38iLOAqr1EIW0C4ARwIbc=;
	b=4CrlmCixMAK0Ux1FLoI8hgHtUoms0BOjU6fuiCKM+a2KBLfr07B3EWV8w/CAdg29K6wR
	 5Vdvcl1ZrSBBYA7t04QdpSH+iwZhgcDL1m1AZJ+yaXMDZjVy511PjRSjhdTn8dgRQw1Aj
	 Uv50hVzi5/cAp/rBWUlUbsUVWLlz+kc+V1Hx29NGCW10F45/9PYvl0sSXlXFnWRPfsi0G
	 T7ZKWHeQOOoCMzOAfkhpMlseZnBlB7eomTyXRbjFXLVfesA3UW9I1xdGhevTP1SpxygZp
	 ew8bNh5si8Yz7llBab6L+8LriwkhF2EBGPp/kp0U9YJ+nFkgh1T+IFCZ4/nfeekM8lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIlcf4Wv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E177606A320
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 19:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIlcf4Wv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 348531F0089C;
	Tue,  1 Dec 2026 19:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153399;
	bh=SECOqWU4tLeJfRQeSMY96I38iLOAqr1EIW0C4ARwIbc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HIlcf4WvsDw1z+Yp6ERpLqhBgtpU+6sIQbviN6tNN0085i6m+ugB43w2MHEZO/99n
	 LjsH2nES2VI0biB02euMr5JkxFLNnA67c4SVd0wyNw/J20ixh2H0J95Q2aB9rnZGkP
	 fsifaHeBqbN6G3xQjesFlNLd5YuA4vyMgBEwB1Q5jxQLnJguvUQnhqZ4j/FhUFlupi
	 GaUrfuVAsMB0hOtPhHz78qvNkYGKt0RUEUxhooLwZ4P++ofpfX+toVyYBHFunLUwT0
	 Ya7YHyWiK0no0neRDuoE90A/rrTrrsSVDUJB9A9KEogPTuEeR6Pw7vBW4iu8DLjEM4
	 FuY2eBpJ/Y1mQ==
Message-ID: <sashiko-outbox-244071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] serial: release the port resources in release_port
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arina Kharlamova" <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261201-s2p-lpr-tty-v1-0-599ae5139f12@mbzuai.ac.ae>
References: <20261201-s2p-lpr-tty-v1-0-599ae5139f12@mbzuai.ac.ae>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 19:29:58 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-s2p-lpr-tt=
y-v1-0-599ae5139f12@mbzuai.ac.ae
