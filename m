Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219920;
	b=owRYfLjWLFVFNkj1nn/zrx8fD+fybbbxq3mhPmKTSnR/JLI8nRSQ7OyvUm6XOaBJntnU
	 7Z8QJCgydOxMvF8D8RPuLe60SGSah16aEGSjt2bgRKafw1DtQeH1i4xqqSphlIY6MkX+2
	 Mi8QNmjHJb61Iz3J8STQCuNJOyu6YnOCCSuTioBnf2UuSwqqcFOr6cWq2KcI9e0bDUvk1
	 C4IyMNN4/j1+4nnBXKET7VnlHGyM7fzbpgOEx/e0DdU7BmwTf2zbIEQmE2kGBNomZ5tIt
	 IVUjYCf2TanYrU2W09jjeHj0TEIf0bYjsx1mzAexJldK2DugKiG+1wEmA0x5TLoTYqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gQeuw1okIVe7AUlgH+25xGiDQTNH9MbJGkusgUsvM58=;
	b=y++fZIJlArLyYOD3mGbhPpNmYZsbbp6JlUxmioGJ5ARnahq9DeMgi4CHLOjSG2i4tTjU
	 0GpmqB/uwdgWIi/3XjhtpcsetFKaBPm+9vCJdS2DAfUGo6iCi3CAA3LrUU3tZ2gcHhbB+
	 QCCP+7T8EReadO6sQ0Oj343z/WAx0NeKH+V6aQbJ1XW63hK6g3Jg2F/r2d+kDrncFUQdL
	 FnmNUnr3hmXkB+e5B7D4ev2qXv5cvSSdLF9JRHm+WRprCQE9MvYniV8G+z3Y7gN5zEmNN
	 Q4mFO7QhYUyc+poLqFplNLkIOHS0o7zFYo4IEYr4wuWuf1Q4I6xQ7vhTcvwsmz4q21w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgELerE6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA495606A31D
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 03:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgELerE6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881581F01563;
	Mon, 14 Dec 2026 03:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219920;
	bh=gQeuw1okIVe7AUlgH+25xGiDQTNH9MbJGkusgUsvM58=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LgELerE693861Iomwksfh/wspmmeTZQlx18bQoFP8qUi+kOfQd5I9Bd5WzRdnIWQz
	 4f8nSLgXdpdUj5cAetLdSSEG5EtvsbWaGsysNDTHgJL7wjRd05HfszEyvibwWrCNiZ
	 bty8etXH51/Pkij127CMfaQ4jfBwZSbnUkO56paGMiq7pCYRmpM6vPSXvm0I0o8hPA
	 hnC/prR+JqlaHf6lJHMGdtlQeVKAM37NUBlwwxlFqEKSyFWaxbOyQYK+52145dk/Gg
	 f9ZdkIF5Qzmy54h7lO8YSZqzmpOMERY7Xi5JuWgso/p93P/rGqZ/IZ+WNvmQXCPA4t
	 y1QjVN8hU8+QQ==
Message-ID: <sashiko-outbox-267746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/2] serial: 8250: match peripheral-controlled TX DMA
 to the UART block
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com>
References: <20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com>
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
Date: Mon, 14 Dec 2026 03:45:20 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("serial: 8250: limit peripheral-controlled TX DMA to..."): 2
  potential issues (2 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-submit-ser=
ial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com
