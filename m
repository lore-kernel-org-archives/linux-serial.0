Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721758;
	b=CbfD1vVSHhTIjMfm2b/2z2YAGSaN5MO8Xus8mr9PAz73EMfiNoNrlZTgS6qqCIBnclzy
	 BdV724zDT6E3Ww9nw6VdOhoYF91NREXxOaBHJMdY3ht/vJGAo9gfh/T0arQoW+V0YUnNU
	 Qc4Ire2HXbCJw7rpZybEvDNZT0J6CfK+D3IkYv04bn9D9t2Z2kyCn2Pk7hHwHFe4QRYQc
	 SZ/7rfB3vpLp5IUbub7EebHTwrUpfwds4trQhN7AxOcgxGc1RpL56rfSaH/gcbheM2PkZ
	 /0qu5xkWOql2vH3HCjwqCAkE7DCuMHfgeCzXEI16SCuc6wSVonmS3Pvm6Dc1hH+LyyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RWJbKhIjXkROMRW6Xgb4VzqWXgE4nSI0kztBgsEAluY=;
	b=zRbcLqllNeJzH1BZQzlimrMBCD97NLxSS9jF3+DhGNGi+GeTnjxX9GQB2XM6QEKT1MxP
	 W5lJr3iaiWQsrQqEwHGdN0oLaFX4W7uV4BOuww/6RAZ+22QWD8KC0ViJZwnK44i47JBQy
	 XN8LfCOKoLWLTYPutrG9P+0bdKeAeboN0eRDd0z9TMLSWj/YMkYEWGzJwPZ92mrHlDAsh
	 k9JEPTgJC90aB44+UemLf4g6mYOTWq9a9znA0sy3r/pGfoqEusTuJG7tSG055Joji2CCQ
	 24cMoidwXdcMVxxuG8gTysVYdiUfMiYY8EwVt2HUExauTfBHAPXx97YNrUGlDiBhJKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUpGkDIh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70AF2606A332
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 23:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUpGkDIh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05E721F000D9;
	Sat, 19 Dec 2026 23:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721758;
	bh=RWJbKhIjXkROMRW6Xgb4VzqWXgE4nSI0kztBgsEAluY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EUpGkDIhmqKKhHm49Qz0Xscd8aJBHTcdPwkaFDqNwvIZvu44akFirH/ZzQm8cXuk9
	 pvlIKik8allVRsSUgoaXGr38uzBdsoCCWJK5TJMnm4enEppHjsao0xnmGb8wYcFydy
	 f+GjGuQLXitMUbJaxyiPjpusQj+brF1olMK0AfCo0E6nN9iqk7QSMgAAaHEhjNQE7+
	 g4ilCHhyFX6P8evLHEptYhHyPvH3GzZ30q1GpTAZbAhQ6MM3PsHEEt534rEjhhJ1Kq
	 gSjE9WDYWQb/cLYf+dbfOeG8zymyW63jve5bKMlNvxI7E/LNXY4UaMw7haiqqvSvxh
	 G/nKXfZh0ScJA==
Message-ID: <sashiko-outbox-279930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 0/3] serial: 8250: enable auto flow control for
 XScale UARTs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SW1yZSBWw6FyYWRp?= <varadi@v-m.hu>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261219225522.14866-1-varadi@v-m.hu>
References: <20261219225522.14866-1-varadi@v-m.hu>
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
Date: Sat, 19 Dec 2026 23:09:17 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("serial: 8250: do not enable auto flow control when R..."): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219225522.1486=
6-1-varadi@v-m.hu
