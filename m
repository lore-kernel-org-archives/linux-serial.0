Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453949;
	b=BEHFSczVefFkGbcrgX1T/MmrQw1nXOrayoicea6fc6SCIzCT/B0bcpT/g6fTej6AZ/sq
	 pF+xJcAPDszbtkRbmaJou2sGaTCdwHAs+PrFTXJTlsrfn0OAbGCIy8t4TXRQnc4lF87uG
	 +FPF5345EVrC+ELIEEjrBmflQH2n05rBRwyFu9aYcxQFS6N6ChA1lXbzpwpWrR2zEN0CT
	 qiiDQEsAQns/n7+nI18Xpc4A0W+BTJ2brG3yyldR2VkxA9zIYP0gR5Kqhj+pQni3zsUrY
	 WWUYnuIcL5KwCCDi01SXrICpXwro6QmGDtv+5CieSoIOPnBoKXz11TCwpbNZ9j01bDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453949;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4d75Y2WPQRqTyUWb5F9yjDaouBo/Z+Gg+94u8N0KMhg=;
	b=HthYgvmhxg9jcpiVaoVPfLa4e7xvApPGb0gYhQ4ykSQ3MvEKGtLoSJgFCRqLIumeuk/m
	 0uD0Bryc61c9EM/MqLO/aKS7D8aJnGiyl5JPm9cqzyczkVMgAOngHoVocy+ampW8OIfRR
	 JfH+Q9xEYff5l1djCYBRTG7Ggqg53lHWNTcziPntjCbV36HgUYgJhNtiM9XVkGRd1+r1D
	 hv1TXDxUTTTSwqdLn3fmTCSuZqMIcqboWrNor0cD9euv8ZcB4MWAyNw3g0ZEseaLpy8w7
	 yciKGbzjR9s8ZmiujqNy4jZ/TPyfznFtARRgxMTscM9t4jCmZjKrR3XviHhKt+v21zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JK/qNVD1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2C2606A322
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 06:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JK/qNVD1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF7E1F00A07;
	Sat,  5 Dec 2026 06:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796453948;
	bh=4d75Y2WPQRqTyUWb5F9yjDaouBo/Z+Gg+94u8N0KMhg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JK/qNVD1WBwYxzhGBI5eHuJes83zw74L9Pr4x4+LTmQOwCumxYjjFWz0wJJKsLnBK
	 ZWb5f1im589/2/2CNbubF9mSVJxagMm9dO8mpVSvnz66ISFgw8HNhqIREET4ck5kmm
	 Zdl74Dnp9MO1/6zlwVXnx8/uh3woZJJLrA7S6TqFBL8enArUi0kCjI/C4L+0VyiBEF
	 IcPMne7Ob6CmlB0Ehp8K/tZ/i0HLErLZvV5JPGYDSUESsCv31J6lasKknFtMyMN4xB
	 aM8ZRf8+6WHRX0eFGvsTpkVZIkqLviYZZvReEv+GsyUfvKcKZul30POutnxrszNdQH
	 aEwAf+H5Ucr+Q==
Message-ID: <sashiko-outbox-251174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] tty: fix a stack overread and missing locking in
 serial drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Praneeth Balasubramanian" <praneethb2002@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261205063536.2519566-1-praneethb2002@gmail.com>
References: <20261205063536.2519566-1-praneethb2002@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 06:59:08 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patch 2: no issues found.
- Patch 1 ("tty: hvsi: fix stack overread in hvsi_version_respond()"): 1
  potential issue (1 Medium)
- Patch 3 ("tty: atmel_serial: take the port lock in console write"): 5
  potential issues (1 Critical, 3 High, 1 Medium)
- Patch 4 ("mxser: take termios_rwsem in mxser_set_serial_info()"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205063536.2519=
566-1-praneethb2002@gmail.com
