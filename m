Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410572;
	b=23N5Bv7AURetzbq9lAvTEPJ9exO7LQBzIacVr7twPr8UoVnpLd7+34BApLtF8xXGUA56
	 eexOBrXE+RtgHAv+anBQ7RbkQb/VrSuiziSMfX08oSsAyQCQZEAKqRkWkjajl3N5EzW+c
	 ZBn1OxVeYO7B89HgoOo61yRFKwGafYnxtdNnwIguwPUCodnyvup3e0XxdZnrUNWQ7wwak
	 slkBI/mKF+ljj7kI/MKtltQ6H3rPltbiQkByjxNPlwDo9WzdQi3pkgbH6hftJRuxPEZOH
	 +eZq3Gi8a/w2wsnwfjgIL8xADqs/tItnKXmyH1oLjeJ2YKWBWMT7q0xDeWBkIJ5vi/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410572;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RAa29liwit8mF3j2j7RIjLG+MkOIOz2Ry+xLlk37Vh0=;
	b=lWa4rmV9K8dhxLw2wOtmc6h3HgA8ntoZBRjUr1xpp6oqODdtSRcS68vudq1yy9TxC6m1
	 0DfzcQ2Jmmww/+BnIriMYkIW/Batmf0/eRQgvCg8XwCQxGGdWe1tYOQQ7NCsQxCpdagY4
	 /AnI/gJ22Jo8r4KkS+57E4On8pgvFeHZApHxvwW4VeYdehUf3663Nu94TfB76kxYfKv7G
	 kW9H38qjjNKc2pGOlBTnKe4OU4xLQQ79ISa04FnCdex7jX0Nb8tpZkP3/eyRPskniYD4O
	 8ac3mw2m33R6UhdUz5uyG1XvfSfb6zFQzmtWCzb31/ccfDRQKk9/VMaql3Q3d6nhKrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fPf/3OAH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACE3606A31F
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPf/3OAH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 256611F00936;
	Wed, 16 Dec 2026 08:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410572;
	bh=RAa29liwit8mF3j2j7RIjLG+MkOIOz2Ry+xLlk37Vh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fPf/3OAHr5GLc2opn9V9+rxPWdAQ8748aFpVeAg3RvD5gKA3hFVhKyHYOuWm+WyFG
	 f7boWJOxVd+9xAwqx7qKrfOwLHgDZg8ASypRWoQRkIS3HzAGUeU4f9JNKNVbLj5Wai
	 xbdqVkL0rbLIb1+jR+7FnE7EktB9bujeXvyTZ3as0/SorlyJJhNhEVPW6YXKVHtyKy
	 v7ecKXmcvhbAh+mskKbrXgwnxKkNYQ3sCJdeGmqXDNh6GsJn0jW0G/bHFEmZrr2aEt
	 9QI7+u/Prc7+9UtVwLSIz74brZ4/IeG2pbOSSP4z+ZjuXTQxVqIC9hvTxkwC+ewZQi
	 w0yNC5CzlMdaw==
Message-ID: <sashiko-outbox-272543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 0/9] serial: 8250: serialize DMA cancellation with
 buffer reuse
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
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
Date: Wed, 16 Dec 2026 08:42:51 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1 and 8: no issues found.
- Patch 2 ("serial: serialize asynchronous write wakeups with th..."): 2
  potential issues (2 Medium)
- Patch 3 ("serial: 8250_omap: serialize RX DMA completion and f..."): 2
  potential issues (2 Medium)
- Patch 4 ("serial: 8250_omap: quiesce DMA IRQ handling before s..."): 1
  potential issue (1 Low)
- Patch 5 ("serial: core: allow drivers to reserve flushed trans..."): 1
  potential issue (1 Medium)
- Patch 6 ("serial: 8250: drain canceled TX DMA before reusing i..."): 1
  potential issue (1 Medium)
- Patch 7 ("serial: 8250: retire canceled RX DMA before reusing..."): 8
  potential issues (1 High, 6 Medium, 1 Low)
- Patch 9 ("serial: 8250: defer DMA cleanup if a channel fails t..."): 5
  potential issues (1 High, 4 Medium)

Detailed reviews have been sent as separate replies to patches 2-7 and
9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com
