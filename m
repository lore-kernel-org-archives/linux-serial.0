Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896239;
	b=tmdQsmwTtI0iTWZbAG24Z1PKi/1Kt9bmvPvoF1WY6prk/xTIF05n8+zBvoDj5MCMCzXD
	 EQ1ZZsXr273MuqrbsngLlmpw6bnNaI9OTXsmRl/nP4nbHUk6g3gkR4ge72TUUMD9DuWFI
	 1BjFvEfHVFoNIhdOTwyGrPoi6fDtqsHVwOcibzKJ9yMT7GFMy3oXsmcKan9IF5kaRrOLi
	 gKUq5yLiRBrSpdITRju4DlkXEAfXuNKT3/CqIX0W2r2K/G5IU8NxMeAm9yxpFCAUMIyYm
	 Y/RGWQ8ggrbF1SINA+/NSqVTkpCyBkJ5PnLz1rGdNikeHFzG60ytoFknbhnCk6fEnSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9PJleXHzBbZ/Pb0CdXqJZMEjBD63GZMHjOuarCeM+8U=;
	b=odOTdaXRPDCVPCaKtV2eM38mi0XvaqpxO1N8bkkg5uu2cMf2LGOh8/0UKc8Bw0SX7PH4
	 6sVi3TavKcqJVHamEkPtZI5ogZQT/65C5gqSK7sYn0DAJ46tOwYGqzvglcQ/w23buciz0
	 eFsrAvMZc7B6gWOv64EDtO8KzpOhl0CyVOuF1D5Glf0YqYlfHluXkRu5uvevgAO/hPYD5
	 0j+AJfzkQgRYp2P/+49IwTl62pASGaYqN1hru5eD9VUcXgcA2tv6XZ8tMgq9eUs/TLZVc
	 RJTLUvevM+OupUVHljMpc+tCwXGtT8gtWhsAILKkYIILz0wnw/U/JFonREUlvbja+Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqcbHpiE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB164606A329
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 09:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqcbHpiE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956851F0092B;
	Thu, 10 Dec 2026 09:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896239;
	bh=9PJleXHzBbZ/Pb0CdXqJZMEjBD63GZMHjOuarCeM+8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gqcbHpiE3Nv55cXQ6rO/bEA6He7wtkfl7buTixegAC7+KfCMVRVrVsrvqR1APgH9P
	 XZrzgzj7HuS7SM7HNDk6mHFUNPo3fapHcD+qMRwYDyIDo9KU1sUa62doHdukyFS8Kd
	 QQ0T398HDT9XnjMHXJTWRkuB/tnYaymF/idQS8ByLDx0jTaGrk9GjyHqRO1AYtO7YJ
	 7OhHZk755ETTfaI5iPUSZuuU/Pw4tVxS6YNQWWoLTPzlSEVdOXrolxdxQbnY0pE5nF
	 8MyzdLbMNpVQFyE1lGOGf1Sxj0yMykAqy0DehLXq6iycYbQG0w/OryCBr5xOtpf50v
	 gLls0n/GIB27A==
Message-ID: <sashiko-outbox-260725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 00/11] serial: 8250_dw: share RX trigger setup and
 describe Allwinner UARTs
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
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
Date: Thu, 10 Dec 2026 09:50:39 +0000

Sashiko has finished reviewing this 11-patch series:

- Patches 1-10: no issues found.
- Patch 11 ("serial: 8250_dw: configure RX trigger thresholds for..."):
  1 potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-h61=
6-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com
