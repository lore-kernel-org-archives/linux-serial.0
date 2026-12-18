Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552854;
	b=cmqm2GFRU58qhL6m8am+wDaNjobid/nm6CIvt3w7qrw9ZsalwE6AOmvMIkL12ZmkJXSK
	 l3HJdZ8uySmJckR22pl26c/q/WNV7mZvBdtI11vI6pniwF/zfBZAYCGEPLfmHpJiaD3A4
	 Ng54LuET3p+EjXw5bnE/EtaguOrYVE3rJBGrkXfUge8tRUO9yYIGE9EOE9QBxlwQGeIfu
	 3mbxyOBK12t+FduvgAboxTrkYfgzn+KYRRXsyjI2y/CqW4mElrFWBVkULtsWcfC1ew2oA
	 ZtAYc7/1zWkfhMDcHdfrmih1VyRE+Xa8wz1JaWMifjXygLaK7Mg3eFEZzOd8OM3exJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552854;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fp0TxapaWV0SVbqpjQ1CkpxlWePKZWv0xfyPgG3kFIQ=;
	b=YJNkDf0yHyxlI3OoNgsMPiYV31sdHAAjSwZImv7mqilv69d33Grxro86ySevlZM2s7cR
	 zaTNWS5LZIq7mmR7tDhgWwv/KY0ggCXJxs9uk5TxhnDEFUJxSLwIY8TvilPszh4uH7W2V
	 sDqVcMwyhEIFupa/rjysTBnDetBX+izclJ86GdAhpdK8a1s84TTZwvtp5XrxsPBj8PZlR
	 LPFO4yFb+ced2Fe8C1HE08e+csHBKu2su6RM7DrfXpxTnwXGz4BLWrTPywuPrpx+ZM2B1
	 6PqFuO1XhKq/MWOsMTzEWDF2vlL4vOV7jrETyzZvVVFQvuA5Gzm21hxwjQobMqOyRIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onUnK2PO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15BF606A323
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 00:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onUnK2PO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 807C41F000D9;
	Fri, 18 Dec 2026 00:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552853;
	bh=fp0TxapaWV0SVbqpjQ1CkpxlWePKZWv0xfyPgG3kFIQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=onUnK2POi5whzIlF3UVKzq5XDZUphsYrL/hnheV1lI/7XxDEakrFaAWx181cDuHJP
	 UkGU9h7rjStcew0w94CNR26ImerTmkK8dJcdE+jccW7V16IuyDb4jdDoARCW3Xd6VM
	 r4AlK/ETFBS2BvYrC8HKJ77Kww3++VlAviAJF6yogsIGBacw7IUMrLk72rrTn6e6sj
	 lm5pjFC6s5rZn3JmTOK3pUDqSr8vTCO7hrl2FJ8lEv9gfj8cWHJhXHQ0j6t3309Ji1
	 jU/EmatzPCcWhAw2GF5j/t0orimBHS8zTGC86po4l+L47Wmy/duvtKZEJW5Kqm6KB9
	 x92U8IkzqYgDA==
Message-ID: <sashiko-outbox-276471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: n_tty: Prevent input loss and stale reads with
 EXTPROC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Elias Kunnas" <elias.kunnas@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261218000214.3642672-1-elias.kunnas@gmail.com>
References: <20261218000214.3642672-1-elias.kunnas@gmail.com>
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
Date: Fri, 18 Dec 2026 00:14:13 +0000

> From: Elias Kunnas <elias@kunnas.com>
>=20
> With ICANON and EXTPROC set, input longer than the read buffer can
> be truncated to 4096 bytes.  After the reader drains the buffer,
> switching back to canonical processing can also cause subsequent
> reads to return stale buffer contents repeatedly.
>=20
> Canonical overflow handling allows input to continue when there is
> no complete line to read.  Once the buffer is full, it backs up
> read_head to replace the last uncommitted character.
>=20
> With EXTPROC set, __receive_buf() publishes read_head to commit_head
> without waiting for a line delimiter.  Backing up read_head can
> therefore overwrite published input and leave read_head behind
> read_tail.  The resulting wrapped count makes n_tty_set_termios()
> publish a bogus canonical record.
>=20
> Restrict canonical overflow handling to locally processed canonical
> input.  Use commit_head to count readable input under EXTPROC and
> allow normal throttling, since the reader can make progress without
> a line delimiter.
>=20
> Fixes: fb5ef9e7da39 ("n_tty: Fix read buffer overwrite when no newline")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elias Kunnas <elias@kunnas.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218000214.3642=
672-1-elias.kunnas@gmail.com?part=3D1
