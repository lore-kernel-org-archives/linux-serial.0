Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940128;
	b=329YHlaDWbEXli2fP93t+J6ayPgSIkcZ0RZFSgO3eUIICEUoegRhNrP1Gg4auz21aKqh
	 9bBec3+NQshJt+YAZf8uhb9+XEtpaPCPJxcFDHz3b+0+6PnU8OlvOuoBVFwVCBI/aaevf
	 UWLjO55zwZg2JiSgHzmfRE2069dmwA3iay3LYj+hPCuuqc8PX6TiKvUbe2bUb2r+PqGAd
	 PagQQE4tWo1GtYZnUjXQSuzZHgxluLl1R8jN+e499z06rnC5vUQ546l7Eukxm4DEoR8jw
	 UQ+X6VQND/UzMMUc9ZYzAbMTGkP8G6eYil5Lm0vHSbxjYRVLZl8s8vukeGlj2Kz5rsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YOBwXsqTJAsT9FD2rqETMAAZHJ38eLmc51RF+8xY1EY=;
	b=bvph/ciF4usgowEVesKjm4+j9EM8O9zQpIyIQtlqC99hPIFO2BUDHabHpMR7rGJQSewt
	 r40VQruiQ3Zf1+j25MdJgU0524FSPqHi/8ARR5Dv3zAwueu/xmDwPz6/So0FEVnLMyANF
	 GoKTHKHnxu2GTTFgushXa9wntraa/5teDTo15gYtvgDWiwKUV3L1nP/ZXrWLUaJ1XCWlH
	 QMqe9KnG+DnFVOV7RQvUyIpOmvJLhvO5VX9fR0owzQ/ErbaZVRkJrQQRt07gQy54uAUES
	 5QWbLQf9TY9e6gWZoxyjD8hEFSH7BGQMy6XuVZ39GSBg8q1rqs+ePblZYED7F704iVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXYfQ5SD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98529606A329
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 22:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXYfQ5SD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5380E1F00936;
	Thu, 10 Dec 2026 22:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796940128;
	bh=YOBwXsqTJAsT9FD2rqETMAAZHJ38eLmc51RF+8xY1EY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jXYfQ5SDZEz9L/lrdSz4x+/RFqc21MIwAzK32krFseIhC+HwJ9Q2VHmNh6Ilu/d+N
	 bty78xXLioKRdi6rEfrHMVuSKKj4qDy1k4WvpHuDya1DK09kFxzGXSmFor9akAdZez
	 kPZElfgluJXnMxwONp906xQESp8V4tTtMdW6Y7IPkrhsJPzeRVdbTCVlowT4gKVBIp
	 svLW2bI+dvSLh0QIntif1InuSEBvvdlCtsHWJkw0OwAKPILM6K5wgmAC0uW8GtiSks
	 bimFlq6CGtNntJ15WIFpp+mgoLdO0vqURmLRhYD+jR4PtNGx+dM8Dw16T7s0VtNZbF
	 plcVXebzJoN8A==
Message-ID: <sashiko-outbox-262138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 0/8] serial: 8250: serialize DMA cancellation with
 buffer reuse
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
References: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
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
Date: Thu, 10 Dec 2026 22:02:07 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1 and 3-6: no issues found.
- Patch 2 ("serial: serialize asynchronous write wakeups with th..."): 1
  potential issue (1 Medium)
- Patch 7 ("serial: 8250: retire canceled RX DMA before reusing..."): 1
  potential issue (1 Low)
- Patch 8 ("serial: 8250: retain DMA resources when termination..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2, 7, and
8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com
