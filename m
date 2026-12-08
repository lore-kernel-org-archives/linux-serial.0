Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765117;
	b=rEdItNYFZ9uaa9bNQOKub2EIuPEMyGdtwyjDWEGTS9E3QildMwpYIuvYmX4XAd5P0RQn
	 D4AuY3Gw54oCOB5yWp7Tdqlf4s0SRkjdRde7X6f02H9rAs9J2gTGchKfBqpgEulTgIo6/
	 wsQuHcyirASkj7mF6Js6/j4klLpu2/Zpg4+lqP5bwzlLyqZnkTNj+tsT0ZDeYihO/m+Ti
	 g2u3tGs+jTQ8oBk//aVgUDEU7bCId8JiW3xA5R1pYQGy2DBrDUPuQSO0RUY/FAH0Ybjhb
	 M+ktvYvC0dRJYxrP0J+8EYac2cGmDdwbHjhmOThzcIsW8OyapW1TIaCwcxTPn0kmY9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765117;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RLt9TOOt1dNLBICd9U7dvYm5+npNXg9UokY8+x5kJfc=;
	b=T8+fXIPkri0+zTtXuoyvHFd1Qp76KaCkSf6eK0+1827qMYR8beM3z+Pjz3QNnju9s8HY
	 scIUoSPQ1dQX8jG3xNSaryYRb/rBIS5tiZFugCi6FUjdMo/2BfC/uqcCvFNJ9kZM1Ddle
	 Umupcj0NzNVew3El+iMx50vsnaEa+j6+XXf7zyGn0RIxhIakmk6ACJIZjraoRUxaXQciW
	 sy/dLWjSo6zdl0IYyzRCLBa/+dHk3doVO2H06y1uEENj7txRQnTAh1BpMgI7jaIBuZSeF
	 lmTUSN2PGk64K4g0PsOa+2usvwtB5W9+fW7QLRBbryxUZK3HUTcHVTHVbyDD5iQxVTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VneaDsX8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C77F606A31D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 21:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VneaDsX8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A1731F00A04;
	Tue,  8 Dec 2026 21:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765116;
	bh=RLt9TOOt1dNLBICd9U7dvYm5+npNXg9UokY8+x5kJfc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VneaDsX8CaNcUVS/z5IE6oUKQCXqaWL8Xt9Ikv42fxRy1KVo+aZsm3cEEFblBKXkp
	 HzQqmJt2XQw27pdNj7tO5TZDTnxXPMc2WA0fn3XZ7ozGkk0BbfKl0nWhl4Y04Pjzpk
	 eQgsLRGjQaaFyVa+Z/F0UzP1+kZuwrNCUx/iuuP26MZyEp1TSVAtSX5X/JZ3IMwhkO
	 KKYEo9TtKB+sja4XK8AdkBYSzU+ACiCD0DMjTrL2RSxDYOx57K7B64YOsR6IXdp0fy
	 Zg+pzIMCjw0taOQX8xl1x8gZTW7G1fKsejiz9uoNzgRK/30vno8M/8XmCRmaXnAM/X
	 lJSedwlo6ovmw==
Message-ID: <sashiko-outbox-257501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] serial: sc16is7xx: Two simplifications
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <cover.1796764294.git.ukleinek@kernel.org>
References: <cover.1796764294.git.ukleinek@kernel.org>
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
Date: Tue, 08 Dec 2026 21:25:16 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796764294.gi=
t.ukleinek@kernel.org
