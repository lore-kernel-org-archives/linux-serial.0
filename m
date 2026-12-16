Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414867;
	b=Mtk4cx34UtneA7PKpIf1TaTrFBD3L6rLiINpeB9HJvIAClRrUeWWExmGDBbI8VCrpR+N
	 rkzojY9xiwuS88ir3uAJuTIsd6Yc8kH6qFZ0Lq/0tcmIvlA0TZix4N7vOdBeUufKhs7k3
	 yHA9Qkk2BjKqNxD1xyuaKfA1ESMfi2rVaMagUuqalLh7Ygb8YxnBjuVoQl0HF/CEY4inG
	 OrCBT0CvGhvyDPaXXTEIYTUPD1yY4w0UOrO7N804g4hIbNIaKXB+9d09/Y+r0J1DWu5an
	 eiV8H2XmO+KDBKSgSKiJsOcUT0GZm0llgSskZOvzlzjdC/6vEnREGwjZfJDG03q0tqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414867;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ft/id1QvKsWq+3R+dUbVobLSQgbgT2JnpkpmCZ0reYQ=;
	b=ZNFNtUS7zulGYwPcuz3NcceCGiBJ/+WzZfBwxWeuE9V20H1GGVnl8qaDjbTufXpipWV4
	 rAc7dMPOHLDTC+SWAcUjJAdAHARPD66zQAODQHkfyNw9ulbViq87405oIsVk78JETXVBi
	 BG199qjJ5zLM2vR1i1ebMS527gCMI9MvoZ8hFkZ6LDJIytVozXO9RigVARZ/ilhiNW1DG
	 2wjty//RN2LXZ3UA7QNoWMB/5j2p7hb8XpAuo1Hn6BD2qdDBdlloozak9sQblfUsNYsNu
	 MwPsnbPa7GFP2LMqz/E/1S7ufZVqQmeSBdfEBP6V+3+74w8sG783RTdKiZLKTEedXLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cc0Fi28O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1077F606A326
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 09:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cc0Fi28O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D0F71F01562;
	Wed, 16 Dec 2026 09:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414866;
	bh=Ft/id1QvKsWq+3R+dUbVobLSQgbgT2JnpkpmCZ0reYQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cc0Fi28Oz+KhoHYqJGM+xcoEriVx4PASn7ntnijjNaxx8fEwgNuajwH/KD7jtSEOG
	 V6K6l8snOj/a+PY7fGHFO+UNdct8DLh5gVrRWxZAydyTT8h4my64h3SEleUMwDjd8q
	 Royt5ECu3c7ewMGGA1T+8iE1qBobcSbYrIbmjwFNBasYn7BEjeRJhFumTGOWtaO810
	 mjgLT71eCvFN20FS+0lImEVejTk6qS63DdugCr/zukwu9wJBNdGBjSad1eIIj1R/B9
	 U2fJT2VP+j80tvBadAXOI/HjIg3rhmU5v0pBVe3av0Vty0a43oLDuumZaFsb9+RHYm
	 RA4ZBgXndJDlw==
Message-ID: <sashiko-outbox-272683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] irqchip/serial: Prepare PIC32 UART for threaded
 IRQs
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>, linux-serial@vger.kernel.org
In-Reply-To: <20261216094352.137749-1-shanshanzhang711@gmail.com>
References: <20261216094352.137749-1-shanshanzhang711@gmail.com>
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
Date: Wed, 16 Dec 2026 09:54:26 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216094352.1377=
49-1-shanshanzhang711@gmail.com
