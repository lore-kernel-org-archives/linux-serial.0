Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999537;
	b=5LoNiAw+HY+eMPf6l/p40CH5MBu1D8gWxQ/BDU95Vv60Cwbvuw3t4gJTD8Pha/XKlOvj
	 Xr8W+fGYFtgO33nFAZkF3Ici86CpSEbh6Aj5GeyiIdunIsAsegLMtfv5hiFlx3R3eyPvG
	 pvhNntzritRHU25sdf4zhjHvTm2Vwt7GTrjaSOmp4MCR1pvXE3B6lwMzUJ9fcZCNt2cjJ
	 +zH5iBwhtRTidbxoGCGKmAw92CQk0WUQbrFawP3/ZbhfsKTvZk9pskVgi0JXLYpqDGpTa
	 8COyp14UdfPaGRON1odl7/NrpVBiVUjw/xw/W/NQxyr7dnGJ0a7Sklj7yKGZ+wLQQrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999537;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rmRX5vd6nEzCzYjmRXI4Wda7BiCREc6ngd/h7/5o8Ow=;
	b=SqLJaMEZ/dRSHsSUWbeaER90+Iurl9lVFbFvxhCic+kF6jOx+kf/tJoNy0NjHoQDZvtU
	 yYCsVmJD4KNf29AKEnqI0zJbX/mM9ma4Dkka31LKHecp2X/aHNNd9i5R3+C/yVPSeSLd4
	 05KA2c+FfMpn/xnjJim3c+9GSyBeM0UMu6CVy2WVuP8rGhMD7idzx9f96zmQXQ8HlDL+6
	 Ujmsinyn40eJrQdQhMln1P1KkrjmTaN8Q/vpvHrqi83iiRaJMs73cVOINytHQNV6Jkvyq
	 1t5amabYEtG+gyjqexmjM5apDUbReeAVyELtl8KibgXbebi/lnMsAZ5u+6H/lzQSRkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1G2cQKk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F08606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 04:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1G2cQKk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0ADB1F000D9;
	Wed, 23 Dec 2026 04:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999537;
	bh=rmRX5vd6nEzCzYjmRXI4Wda7BiCREc6ngd/h7/5o8Ow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j1G2cQKk69ydOfsFYCQkJkmZqY73/0brrMzeUftrJjb3KYX+GwbJulREH3tR5euQ7
	 HAfZ1XvQ9iU1JpKpRgcpsIkzRPSBJdMDMGQyyY1YMG3N9SrMrFn15vWKSwyu8dfi3K
	 MRRZJf/WkO/0dCYd4HIxclfh7LEjl02Sa2a2xOyTIYe5NBwibKvwWVHEncNvuhqn9q
	 dnHv22RMJ89BLFe0UvBmCM99TZBlJJYBZQCXzZ0JwBIgM0DAo8rpec4AJKVc8DFzi+
	 VTMF2OFg+Q5qfr4yzLCWnPDjzKuEY2SZoLQXjZzRexHKOc03tEcg7eNqkGgMZIl7RX
	 90Y79OMGmBc8Q==
Message-ID: <sashiko-outbox-285472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 00/26] serial: 8250: serialize DMA cancellation and
 RS-485 shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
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
Date: Wed, 23 Dec 2026 04:18:56 +0000

Sashiko has finished reviewing this 26-patch series:

- Patches 1, 2, 8, 9, 14, and 23: no issues found.
- Patch 3 ("serial: 8250_of: defer clock rate updates and refres..."): 2
  potential issues (2 Medium)
- Patch 4 ("serial: 8250: exclude console setup during port repl..."):
  10 potential issues (1 High, 9 Medium)
- Patch 5 ("serial: 8250: release the transmit PM reference on s..."): 2
  potential issues (2 Medium)
- Patch 6 ("serial: 8250: share TX DMA submission and completion..."): 1
  potential issue (1 Medium)
- Patch 7 ("serial: atmel: serialize modem status and bound inte..."): 4
  potential issues (3 Medium, 1 Low)
- Patch 10 ("serial: sb1250-duart: serialize CTS and console line..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 11 ("serial: core: propagate carrier read errors and drop..."):
  1 potential issue (1 Low)
- Patch 12 ("serial: 8250: separate explicit receiver stops from..."): 1
  potential issue (1 Medium)
- Patch 13 ("serial: 8250_omap: serialize RX DMA completion and r..."):
  8 potential issues (7 Medium, 1 Low)
- Patch 15 ("serial: core: restart pending output when the port b..."):
  3 potential issues (3 Medium)
- Patch 16 ("serial: 8250_omap: bound automatic CTS transfers by..."): 4
  potential issues (2 High, 2 Medium)
- Patch 17 ("serial: core: support retrying a line change after T..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 18 ("serial: 8250: drain canceled TX DMA before reusing i..."):
  5 potential issues (2 High, 3 Medium)
- Patch 19 ("serial: 8250: retire canceled RX DMA before reusing..."): 5
  potential issues (1 High, 3 Medium, 1 Low)
- Patch 20 ("serial: 8250_omap: retire canceled K3 and SDMA RX tr..."):
  5 potential issues (2 High, 2 Medium, 1 Low)
- Patch 21 ("serial: 8250_dw: defer divisor and LCR writes across..."):
  8 potential issues (7 Medium, 1 Low)
- Patch 22 ("serial: 8250: centralize RX DMA callback entry in 82..."):
  4 potential issues (4 Medium)
- Patch 24 ("serial: 8250: hand off fixed resource claims and ser..."):
  4 potential issues (3 Medium, 1 Low)
- Patch 25 ("serial: 8250: propagate suspend errors across bus an..."):
  3 potential issues (3 Medium)
- Patch 26 ("serial: 8250: defer DMA cleanup if a channel fails t..."):
  2 potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 3-7,
10-13, 15-22, and 24-26.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-submit-ser=
ial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com
