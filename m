Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323710;
	b=qjn/QZS6TUG3MNUZA+kq7DbDqgZaLqOwdCsqZ+dBy/ICkIRP2QJDiCO4fTqULqMQCyje
	 v3k6pJdA+f4FO6WjMMVkkp5en8+owEKkA4jZHM2RRvNYZTqKc4Gzhgo0Yty6v/Blgqyjr
	 GBM2apMVhRUc4Wbfbs+x5BjxOM4deUSI413RwPH0nvNavBpKkRnLHI5kWs57tMsxQPa6w
	 vuAJ/Fr7YCuhFtlVHXf1Koee5i2pMtilQhBc6A2rLi2sGbQou+E5FcOALHX0/MIzWKoPP
	 ATL1SSx4CtUIDzMPd/+OpinoUOrbOBNtDgbAW0eODNo02P5NcG9cfz/Wgs0lqufzneQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h9VLdjp5oh4a+65Kqci7AWbdW/8Ooubl+U+luCed5JY=;
	b=vC9Aq8exfu5dFH6ykqngUbQ1N6N3ddfIz/7ubKnx9IeyObDn0KxowPjmh4FFQGZMxZK9
	 im2hY3j5Hfg/F09YpZtaa/l2sNx41C0PWewsjXRvfu//I9U9U5kp89K18aMO1wcDJE5Mo
	 r1qFsFlS3nbenVuSLDs+83+5UaSTC3WZKLcXGHZbCK/5z4EiBli+Q2dQ9HX/B+rA7Nec7
	 JsWgZxBkSpKcjz9ZRtOrgLqjgaTqLJ3+oN4LbUeLp2jeMCB04iD3tGx7lSM8syFQe2C2a
	 /bCvRvDsjetrnN8hAapS1CysM3nRZmfoVE+lCYQxhJa7SLo/EV7i47Wz8n9vyYl+Zjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxykGDZ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BE7606A31D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxykGDZ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8AEA1F00936;
	Tue, 15 Dec 2026 08:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323709;
	bh=h9VLdjp5oh4a+65Kqci7AWbdW/8Ooubl+U+luCed5JY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AxykGDZ1nDhCC7zjDD983et6N9DiDUNR1ef1Won+QTYEH7v6Xqs7Q6J5jC2hhPP/1
	 Le/mcgwY8ZvwvtQxIJcZw0fLnuwWkS0g1oN6863IrAlxyBR4pC5UJXNCKetuwrSbgP
	 kxoMsn+sHPmH+IV9Ya82+tCEKqrBw5Z/9kDJNQBO6kK/RT/nXD2s0iQ5ECYxG3BuXF
	 fcWVpWD6ZBZiD+pf5oA2E+VHFNyTOA2FlJoUJo04wFWnEHFY8nyV+oG7juwzq44xur
	 lhKSOaylPvUmKcpr1yOnfIS2cwU45uok1v1DEu/tcJnkbQ4ASwF2liuV6IG4Ci/XZH
	 VCpnlGGkIYIPA==
Message-ID: <sashiko-outbox-270221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/16] serial: 8250: fix port reuse, runtime PM and DMA
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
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
Date: Tue, 15 Dec 2026 08:35:09 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1, 2, and 4-13: no issues found.
- Patch 3 ("serial: 8250_dw: preserve BUSY-safe fractional divis..."): 3
  potential issues (3 Medium)
- Patch 14 ("serial: 8250: keep RS-485 direction through TX DMA c..."):
  1 potential issue (1 Medium)
- Patch 15 ("serial: 8250: serialize live RS-485 changes with tra..."):
  4 potential issues (3 Medium, 1 Low)
- Patch 16 ("serial: 8250: release the transmit PM reference on s..."):
  1 potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 3 and
14-16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com
