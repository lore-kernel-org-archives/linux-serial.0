Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932438;
	b=1cR2nq7v8T8yvX1MawEVjgfm6/ASWjNn0kU0HGGZTv9nEhxBtOzGY1KDu1db163QyeDw
	 Sei5vehiwIs7bc13mU3f0y65KCodwx7KxV1J0TrnrkQpJP7ipk2GtjGBfBSYPefNSIMw1
	 AaHT76/eYyIvEWHReNUkvxiaNnSkpXj44h1ohpbTwCIqBHp5eWHZpqQ7nUaoSFEQv1yNc
	 hBZ2XeCjNEdQs7eaSlQMZ33fUi9zAhtjQiRoOSfB4yoj0zpEyZYtnNt4824iLuFRkeHH8
	 wGGqWeT9ePGXMaJLtmgJf0nPSP+rYU86aAhp5M10sVznNjo/KfEJMSGRtad3fgI2GxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932438;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XJ5C9ACH1bLt2AAUA4EPCDij8dCYgY9qDjEgRJQLI34=;
	b=ilos/yAicnDbmpWU61j0AGZPCbZPlWmcH0J5w5GvWkO0D+zoNaSk4GgGvGSGscyP8upl
	 vn6F2hKWZV+1h92ceDgswzuea3j56m7W91FguewRal/ygFOr2MWLpxgucA8gMNkBgfQr/
	 IJd6zSPpHfBS4Xy5Wes78IFH+RlxamvVDn+iSsi3p8CJOlywzz2b5jwz0NNXIX1cY4A/m
	 avx20Urba+cWi8rtuM90Upmrh61G3PKPR2wp9TfLkh8w2xkF6yQdbOPvKISrraWwkhEKL
	 p9WqZgtkHxbg+CgljGDE2F1S7qypjl2pf4gRPWA/Z0aFxF+7+QGgixEvabHFFdI1Bww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPgvdMgz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36153606A31D
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 19:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPgvdMgz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4B0F1F0092B;
	Thu, 10 Dec 2026 19:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932437;
	bh=XJ5C9ACH1bLt2AAUA4EPCDij8dCYgY9qDjEgRJQLI34=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HPgvdMgzfEttpuov8upkMikY14S+olViCcvCI+EAPLfWlB73q9kl0oDOjFgPzslgv
	 Sz1u5yFhHn3miCA0XVUR/XRTbbX/9ccGCpFvH6Sdl7fnSbrKqecRAgSMKHpe/omuu/
	 pWg5gQZNFaNjFjai/qaWm1VJ4AfdW/zxnQohmxkJyq3J1LZMOXpJ8S2K8NHcT7vdSH
	 /PLdbq5a08HkKjTirmTIFci5IuP652JeQUuNqtrK+Ugm+F+fcHlOg4Ls0Kz/VUNThO
	 zSfSekRaWjuoc42i6a8Wi8A1mDNZAQPOXbBLdZCUpvhZgA6zEPnoRUu6ZkVykVYHYT
	 PkDv1m+N5Ne0A==
Message-ID: <sashiko-outbox-261969@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/8] serial: add atomic framed transmit with 8250 DMA
 and io_uring
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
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
Date: Thu, 10 Dec 2026 19:53:57 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 6 and 8: no issues found.
- Patch 1 ("uapi: serial: define framed transmit message ioctls"): 1
  potential issue (1 Low)
- Patch 2 ("serial: core: add atomic framed transmit execution"): 7
  potential issues (6 Medium, 1 Low)
- Patch 3 ("serial: 8250: implement contiguous framed transmit"): 2
  potential issues (2 Medium)
- Patch 4 ("serial: 8250_dw: enable framed transmit on standard..."): 1
  potential issue (1 Medium)
- Patch 5 ("serial: 8250: transmit complete frames with DMA"): 2
  potential issues (1 High, 1 Medium)
- Patch 7 ("io_uring: allow device commands to use unbound workers"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1-5 and
7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com
