Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507877;
	b=xiPoGTY4OrGXSzQV4hXbomIDkMv4RyjZRAuq2HaQ0O6EyJFKcG7FVwg6cnVzf8VGc5j7
	 MlnX9bxXZckPLvkv7GlGvSAGHlNuanTcFYQLXmJdfTX82dO8EJXZZOevNvnIK7fC0lBOr
	 8RpRXYRTxxpGwkZqD7ZvHJGfnP/y29PNJYQkq1lja2Cb+3vqYIhkYI/edFp880RJXOddO
	 fAKzv3vuyNa/plKnAsxfY748tmsuWUsxnGVBeXxrGkGEUrsI9zLgrRTRuAN/YM2L+Di01
	 P1zUbenFrhdOl8lqzEi9PK6hCiRL3QdmI6mQkLVoVHFsuSQH9JE/ApfWuVnSt/8uH4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8Hp5wBHBYLiV27dha51sEVaz3zTvVKICskK0L6+Xe2w=;
	b=MnqX4sjb+36krYouGYtqQFUzv2VgT0LNbUQKitom7+5Q9fe2OeDwiQ2RPur+or5KZFxF
	 OCgjGqd6yJ8rbmXKgfwNH0kw2KubwX8Qkh17xBg9ZVI3ynC8G+/9X2ACGFh9NrmSCRB71
	 2AECW0evAPFbbv30PGYrR1SBCouFYfVDku6sBhY4LRwxMq7KgetmixbUtkktzm27JdJ0J
	 MH899BtJ+KLEDX7rIE1vNcJvuof0TjdaC1c7VeL2VkqQ6nbdxShJuf9pDpidcxpFY/xG0
	 1/8FZYrPOJhV/MFKSvFROrx9v5RHgwwu2e7Az8LnutC/wlaU94+cWZhr7+6oN2oDzYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+BSIson;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E43606A684
	for <linux-serial@vger.kernel.org>; Tue, 29 Dec 2026 01:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+BSIson
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE7671F000E8;
	Tue, 29 Dec 2026 01:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507876;
	bh=8Hp5wBHBYLiV27dha51sEVaz3zTvVKICskK0L6+Xe2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e+BSIsonRTOQxy3Kf+YrQlg80cHQSqTs9o1JgPmB8y+AqZ9ePGKw+4/fi1uen+Ubf
	 gVuURzCTNoxrh68+nFDP5Y09NTW39YPXjoLxvp2TMI7NsYuhkxlJnj2IGXpM9ao/ZI
	 Bbit8UsdlcacPXzP8b+nTnsI2bpz1rT/W6OoKJpJqsxgLTSFTJOEBVDyPSy6nErGjq
	 44UXMQCFOr3CmpgrFPMvhAPeVnJQEt8lawzp+ZDl/UYwjYosK8qaa17wgL72YoKyUb
	 VklHun18ceobJnWqQz2LT9vC53uC43FUaUWb3I0fc6IhUUyWq4TMr3KhiSZjvbnwrv
	 xPHhehd9trD1Q==
Message-ID: <sashiko-outbox-291038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 00/25] clk: send abort notifications when a parent
 change is vetoed
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
Date: Tue, 29 Dec 2026 01:31:16 +0000

Sashiko has finished reviewing this 25-patch series:

- Patches 1-20, 23, and 24: no issues found.
- Patch 21 ("clk: Propagate runtime PM errors when predicting clo..."):
  5 potential issues (5 Medium)
- Patch 22 ("i2c: cadence: Keep master transfers out of pending c..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 25 ("clk: tests: Check rate change completion and runtime..."):
  3 potential issues (1 High, 1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 21, 22,
and 25.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-submit-clk=
-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com
