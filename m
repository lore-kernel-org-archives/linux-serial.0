Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947406;
	b=BmG15tZEJPxGUFOOv6zC8RfiUeupD/vGyZXHRDvVObQHwJ7x2Hw5lEBF1kkCQFYZNhTo
	 u1ZPudWUEXKzO+rAxvSihVXRjd++CEYZV9mrmL58ygxr2WFtjoPI/YSWKx/UEXRKR9/EV
	 3HdHccLy7JGyEmyzFysLnA3nHsA39G98I+sjntgDacCqI8fBZ7HHGet5muhfKPSqEkRlW
	 2V/TTvuTDovB/j5ifN4qRhFa9H7XC1fYcVBpbvMB1maM32c95l+iqrgMq2odP9n9JrOKV
	 PZwnwYx5GBr0jc4Jh/1Utu+sA/1A6f1Vxyvg0QxC1xWCp/+e91xs4+/yiKK4h2XMBZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pYS+IfQ5fbkYza8W+qY+AygiCLk4Zcw1VJWaYmjlK0A=;
	b=K+aCe0z0/8oDOSmFKSqoggyyc0Jh1nHOnol+3F48+ICmFhMirkfVJHKO7j4KBlK3TIFY
	 MGaRTAzcxn9m120FlG8mFobDEDvqgNKJ3wuZzlap4hsxFxHH3oO/jUJ9+qP85SK9uOs8n
	 mu4dLeT1X3vWthG6mLAxQVkC18yq1Xf/vb4pkD0mFU9rJ7/9RrHuPOJz4yVbuS2TRf6yf
	 fTI0mrWFg/Z91L4Dava27GZREFNxkQ8/J06dRVHS6RsbeJQK4VbLq1Z8dESmIK/UJOb1a
	 SjHcGGS4ToAhCYPho9UaW18E+Q8tpjLKlar/gHOwVPjq57NW9Pe5/hX8+4qKSEVZ+ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i476d3/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE194606A31A
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 00:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i476d3/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5FAA1F00A04;
	Fri, 11 Dec 2026 00:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947406;
	bh=pYS+IfQ5fbkYza8W+qY+AygiCLk4Zcw1VJWaYmjlK0A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i476d3/voxUWn4KLlysAtOzCWNnvI5fZMAWB8+jQaM0wj7+Jhv4605jDwGh4a+jko
	 NzYEWmIZSt4rid0O75qu8EEjbGCsOdItlqEuSsQ0EXn+mhsbl5OOLjb1bv4n1McNDT
	 x8oy2mmzX2hN6tuTA1/msyqmD5jTepZkSDHN31G4GDP9KID28kMjswKiH/IJ3Ld+rq
	 6ZsAOxz6KWrTn2US2b0/92Qp8uRVg4ZRIkLKPzWfaBL3q5+WQesyfDts26YA//IAjk
	 pHP7QDd+ei5o7VvUxqKh3NFp2fUZqEDEMVbfz3zA7VZtSwquy5keZV5E+5O3F2cGoe
	 ppisX/1wQ+ZeQ==
Message-ID: <sashiko-outbox-262232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] serial: 8250: match peripheral-controlled TX DMA
 to the UART block
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
References: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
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
Date: Fri, 11 Dec 2026 00:03:26 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("serial: 8250: limit peripheral-controlled TX DMA to..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com
