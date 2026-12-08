Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709811;
	b=aqtpg3h1zPh1lh9qeSm/64QSWKGKgO0C1P9NvJNfb2fq8KZRJKrtSIQF0ugqlLRKgRCz
	 hORFkrEXZv43nCj5ZPt2974zr0muvz2/pDxGGHxC37P/akf9p1oSZySJThfxNBvlM9cm3
	 RUAHhtOIP11HCjCzz0/hckVfy+LWx4xLkWzvUXtW7Z+Ic9RPWaOgaG1fl14npyRioB0U9
	 m7JaK1+XUaNvq6nOoBJySTVX+hcQQP2mGKcVa/HHUk4wT6FAl2W8UojLanDgFv3zvjlT8
	 IGxEqliPDnu/eGxJoMimQvMdAFEgePn6u0x7B5VCGsbKaiAPe7xj03PIjJnXOeV1w3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rM3fXy+rniG3wT8e7S4iZ6YjbV5Eg0bytJ6XNDT2Dks=;
	b=JYMUJitRJWIB7l4rLWCLZ6+b44Zgyq999xxv1+96/akDvXFFdS94FzNoy0myr/XAbJqT
	 MeA1nBJGCprZZG0sVdyoQL99gd71Jm5ehAvOt/gcbFa9XHkNTmNCFuREpn6/84N11sJl9
	 yz9ReaAVrcjq4Y0ejnY77pRkoDtkUfZ1/SuhSws7L57SaYrgNvUl08oXyP8OlK6IzGuNe
	 tZzHoa3ashdyhlPdBgxnVNMHXFc763v5q2xMdMRyeO4187zqfGtPZozWWz+ca3c9kA3S7
	 y7GioJx/W1oTaj8iz8uuO67W49Nv+KIyqzUm7n2iX5+7vgD3UcVGM64+X4cgFaHeOIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mj2pJmp5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8C4606A680
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 06:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mj2pJmp5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733701F0092B;
	Tue,  8 Dec 2026 06:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709811;
	bh=rM3fXy+rniG3wT8e7S4iZ6YjbV5Eg0bytJ6XNDT2Dks=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mj2pJmp5EAK789TuYR/lgcXEv0SIBIHNZKQXfyxSoZdSBLC7bu2ixHi1WyBWr5dh7
	 GQc2O1zrLy+KH7uE8AlVasuy7bcLUlHve3iN+mVQWbKoAAwhl29oYo8+dd42e8L/WY
	 22xTr82N20qLzaZzPc9V0L14Io+fX00Wv1y/96NGxtxN+zq5j2GHwWSNL5ON0kq7ja
	 MmawxyBT4aP26NQCf4KVELQt0qQ2l/v8UvblaF+2lV5wWKITE3abYxy4yV31VVRzBa
	 CZcDtu9j0H4AmoZexaX9JhOgyuQOU8GPhAZ/W5I+5yz74bcxK1TMhARVzhbxCFSfDQ
	 gOrTj7pJwGu8w==
Message-ID: <sashiko-outbox-255845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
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
Date: Tue, 08 Dec 2026 06:03:31 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1 and 5: no issues found.
- Patch 2 ("tty: turn the line discipline read op into a read_iter"): 3
  potential issues (1 High, 2 Medium)
- Patch 3 ("tty: honor IOCB_NOWAIT like O_NONBLOCK on read and w..."): 4
  potential issues (1 High, 3 Medium)
- Patch 4 ("tty: set FMODE_NOWAIT on tty files"): 7 potential issues (6
  Medium, 1 Low)
- Patch 6 ("selftests/tty: test that io_uring doesn't sleep on a..."): 3
  potential issues (3 Low)

Detailed reviews have been sent as separate replies to patches 2-4 and
6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nowait-tty=
-v1-0-ecbf614149f9@kernel.dk
