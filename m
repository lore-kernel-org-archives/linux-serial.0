Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790971;
	b=m7TM8vyErCY9ASkSTaJBdN1q07NY9EwfPoiJMGwb57U/QHVKtSlJuvcfVEfqAdGrE26U
	 SNzu8zYjc/8jyVhYsxS4c9aXMqfvQ5DPoLnZHeaxVzZqXmdsveIqL//mCDsx8qGIGzBHX
	 C/jxtNAUkfcxYrE7jp/PZjmi2Y1mPMYfpspaX1wL1tblm9sfU7HU1isZxtv+D9bI8ubl/
	 06D5CpHHh1v1vLlW2SxsTSYv9usnHwr0wUxvGPgDE/L4RIgFBpf8yADUE5auOWdDk1qxF
	 +M1ZobDkFRqA3xyImGdpwonq6Mj3CZTt2RfDVyXGPI32MB8DVZJqPQf4aDcC5/w4DVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oF+GKFMlBChu8/bwg3tG55y6zocLn7hbnJp/usCBfIA=;
	b=uO6tkel0apq5OzFUOzgs6eYgXuq71QslT4RHpFJMw5hcxfM6AdK08KPJTeyiBjkzmBBr
	 rxLU30SuflKcEUd53iGu54Q08iNT4QAEXjkDRmRQH6RHrgtrDxhBxEMIxKBz9FHYU9PgB
	 uYB3LxvL1FIZdxSb0YWDG1bQooveBCZhQrDecjrXELmbO8QAVxXs20JJy4CV8FVzCUcBI
	 Og4ib86301C5hxprFOILOMnufQ1ZQ0Poa7zccF5/cKUVVXfYMUAXIOZ6DpXQMXG4bYTSY
	 5zJvucmfJWPKwxjSk1+nlDqfIlTqR5rFDjNRC/Z1TvrIXlHFu1nfFAWrd52/mKVNFMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0SUQyWp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDC0606A31A
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0SUQyWp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88F6C1F000D9;
	Sun, 20 Dec 2026 18:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790971;
	bh=oF+GKFMlBChu8/bwg3tG55y6zocLn7hbnJp/usCBfIA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K0SUQyWpBa7o+X9yolwdFg5imQ8/m/FjvHFKupE9/+tKgvPAOyZCC9wbU+k6/l5Md
	 BnED/aF2AVg5rkRJD9s82S3atvuC3Noql0blWB5bJquYBOpJdvxyuk6ihlWy3sO9lq
	 yN1o3qNH2dkFnzk3xlqOqKBMcAiUk05FvO7XjZO0s2mnXcdSyBKEqow/MDgscAIOOM
	 wQtWzQQgWsCNiQmwGHBQu+W31dcLiWqLrN3ZKXupkUSwE/x0BoEOeN9DCu2xAGq2rt
	 P2Ji19cSPVkuKPigI+S7x8C60POiwLATm2xSO0B9jo87AWK8AH24stOmlkze+ljd4u
	 CuIPYG03f/aEQ==
Message-ID: <sashiko-outbox-280619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/9] Add RZ/T2N minimal boot support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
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
Date: Sun, 20 Dec 2026 18:22:51 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1 and 3-6: no issues found.
- Patch 2 ("soc: renesas: Introduce ARCH_RZV2H helper config symbol"): 1
  potential issue (1 Low)
- Patch 7 ("clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support"): 1
  potential issue (1 Medium)
- Patch 8 ("arm64: dts: renesas: Add initial SoC DTSI for the RZ..."): 3
  potential issues (3 Low)
- Patch 9 ("arm64: dts: renesas: Add initial support for the Ren..."): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 2 and
7-9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-t2n_bringu=
p-v3-0-0c49efc7d5f2@bp.renesas.com
