Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798680328;
	b=RvjgAhiIgxtXkZJZWFPV8wlKRvxILi/fEqATYDRalkHZUppcljXv6E3yt6qAx4EIqk4I
	 8CCf/TFZa3DjM1J82E0aeC5J82n78U/6uX7zZScvCJJJHeq9xZKUeVPeG9H0hHewWFxcR
	 YoAYfAg28427Art/eyyn6bGFQpvC3TX+6cWrddUf3wioz+r47R+h3svA5XOiafnRQriev
	 /u5lNp9ftUDcI1bEfIuKQc0LoyoVYnAkPlA7B38cA6YQjYhQ+NMRgJU+Hcr0iAlps4eEI
	 ZOFpp1V4NvM15/XJL+mY4VkCval5YSmmzD//swCmDwiL+bfoMK1Y/gYt1W0nwQ9VuOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ts/RIuWTfv0eaMJBAjRm6S8r3Bu6yT0PcRkS0GMRF1U=;
	b=4dY0TxmgTOUPzQzvNXMMMJ4RWRju63j7xwMiFL0Xl+Aysl7PNOIFFBUlSaV/8lBvNFqD
	 mKA7HzUypWwfLW1RpbjfSwOzLjZCRigIaCt5iN/7f9yyR7wiJP4MiPQxM42uDzZWT38Cb
	 YzlLUc14Jldz9WgCa3i55IIDsw08IB+i02kLELDIU04IaLEhLvIPJrbmHCUeGO2mF7YAv
	 JtbJecodjCH5cXFdc3IvGzupo0ePAyqoLe7eR+G5hSMPgEeK91Ej1t7GPwUoOx5UFxkK1
	 VbivCJczZQd3g65S3pUBaekxfUb2pGEOD/w/RpLdOANuNccAet3uEp1T6kkU+SE4RaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Im6Q0yX6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AA7606A31F
	for <linux-serial@vger.kernel.org>; Thu, 31 Dec 2026 01:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Im6Q0yX6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6771F000DA;
	Thu, 31 Dec 2026 01:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798680327;
	bh=ts/RIuWTfv0eaMJBAjRm6S8r3Bu6yT0PcRkS0GMRF1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Im6Q0yX6QgLANro/TbiKNFX3YmoJF9COtNdfJRWmOfBD87JXD1i6AKEkKNvM0ww6e
	 JXh9M+DHFXI5fRi1gdnVRQI7sDIgOVtCeWhp9Clo8Kpn3cCTv/CzdbNmWstuRu6P/K
	 FP6uXhrK8ymdgGHUvf8eY4M/rrkC2XaS/THud/s4PRWPC/gHx0m4V62kKHNVbyU5KT
	 TjdeKbjoj6qnAyySEQ5Yd8QMwWNGRwJo+q15tNQvpbrHbxZPN026i/d4UDJZqkbhiS
	 +uU06WgmUsJHXxcVi4zQ0u5J5LXtuCFjIokSUxXrxacCJLCfcNF1RPrgUWWl344OIz
	 gsb5vtT2avfXw==
Message-ID: <sashiko-outbox-293469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/25] clk: send abort notifications when a parent
 change is vetoed
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
Date: Thu, 31 Dec 2026 01:25:27 +0000

Sashiko has finished reviewing this 25-patch series:

- Patches 1-5, 7-18, 20, and 23-25: no issues found.
- Patch 6 ("clocksource/drivers/cadence-ttc: Pair prescaler writ..."): 1
  potential issue (1 Medium)
- Patch 19 ("clk: send abort notifications when a parent change i..."):
  1 potential issue (1 Medium)
- Patch 21 ("clk: Propagate runtime PM errors when predicting clo..."):
  8 potential issues (8 Medium)
- Patch 22 ("i2c: cadence: Keep master transfers out of pending c..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 6, 19,
21, and 22.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-submit-clk=
-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com
