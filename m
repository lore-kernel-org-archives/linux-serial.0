Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127523;
	b=tRnJuk/wdiX/rnF+MafFenBdvnZl4TnHNvfa18oSFU38gUSvyEsHq/J2WsbUv9scATPf
	 1EkvJokORmboWFHwJiuUhlUzanqnbuLVVXfdTgnAgMdx1TXoMWE3baLWNsmXwGX0Seto4
	 T9wKeG/MRlV46e5LprXvaMsWyv8yri0S4W3C/+GMkRCKgJ6TbqoGuwFYQz751bq1+3N09
	 DNknM+XxnMJ3yC5ve4FPKewUvJZp8jugaNy8yn3OmhGyzhD7mn76IRJCZvnloWm4mjv7r
	 eouhkBCgx+dCd4QNSYwvj2Pxd7rRFvC54+ZSTMRIc0RdgU61AflJ4wjrH3Ik7I/9FjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZFHUvTkdQt62BU4Ev31UtG/NLBBWgvSyFFJ7phXBikQ=;
	b=SvYmCoVFWLyLeAfcR7fOrZXx+zufmtkIDMIteLRiW4RWPSKU3ek05/2BqaNa10GFGpc8
	 MtsVk5i8KhaLQ7GI/vTjQWKaiCoI5YvBRsbG9fk/aU+wsY45paYouOYyPpcS8xfNYDjCd
	 FIa+MyoFehhth+NTrSby3rgKG8M29ON6s5mCsX5K+UNdTncnNGAcgejBN/73XgtPVHGVM
	 MQMa3oVugKP4lhu0H06GuBuPcIDf4YKV9cyOLpaH5CLjpcwTb1FvZx2/+b5kH5Yhc7fPx
	 ZIXY41a2K6as0vPP82Uje99xNWW6dz8S2Ev+VQepZxBOmnhDB1w3+CSI3aBJoaZjI0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loiC0FE6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497B5606A31A
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 02:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loiC0FE6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB4741F00936;
	Sun, 13 Dec 2026 02:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797127523;
	bh=ZFHUvTkdQt62BU4Ev31UtG/NLBBWgvSyFFJ7phXBikQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=loiC0FE6UszNVZXmwqYIwP0Gk30K2yGOwwtdhm2wsUyfSkP3JJ8NhvN1/iK1wn3LQ
	 qIDEuAYa1+pCZK7OLP7KAi/DXA+DTCVvJ308fZ/oqglWnQXV5fJ28rvqJYen+lwV5w
	 Et0JT7Vv58pJVoh8sx3g8E5BLDKuAH4cmi787a/dFVkNedEoCdP5c5sCE0WjghJGml
	 QUTt5syKBmFcEADGE21ccOkonxsCGaR5GenjA6Jk1hg9mc4dlinSt4iC9wAnnEx1O+
	 oLIqwrbSAb2WLfFCMfQ5M6C3O8wo0IKFR4Eut2syDbEoXMRCpxE/KmHYJ76/kW7nHx
	 3qy1KMPkMnHNQ==
Message-ID: <sashiko-outbox-266197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] serial/pinctrl: qcom: Fix UART RX pin being stolen
 by the wakeup IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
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
Date: Sun, 13 Dec 2026 02:05:22 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("pinctrl: qcom: Warn if requesting an IRQ remuxes the..."): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-rb2-bt-fix=
-v1-0-2921cff85262@oss.qualcomm.com
