Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796548772;
	b=5tGgaYu5P5FavTsIH30sGVqezSBIycnn2pxnoy6PIVhR8gv73Fhm0Mr22Ob1uEsCbUiP
	 kX0nvAL6Nhrxpgk6r+hhLWOygn7CzythCBO6mboPOhXgnfMLCCAQfEsWONeCLzZku3FIE
	 ZSv93VtfygfpR3V4SS/9nyu4KjZ6ivkeMkUaeE5Nt0F9zzze/4vAxewNsRGCDVh6M2bxE
	 dFsXhaNA8eTC2yTN4rqd/34sLEQLBGACaeadowC3avCi3M9v7eJpyg4f8Vl/myUoAC5F8
	 3vqn0gimfD/eIBL7NTQQi4RIX+xc4EyqDS7xLCRRimDaMXaInQmsaOafcca1QnrtSeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796548772;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IkL2GCd8Cepr+HLkHkwdvyniQYajZZkKTKq7gm7ZWXM=;
	b=aGfqlOTvxAaaIYJ8mndQ2//yi9wSWW4747qftvwtmsujH2vZfbcmh6fUv1+OyBZ5KJe7
	 f8MD2S4loH6nyDaS6QzXNoc03RtBtClf6f6eE35DeK69j+PQZkNUwZJkkDlFDMGtLcHJV
	 5LK8oKfsaNKgG6XQrj0oeXjl3SovwRmWRPWE4xH9SDsJ8Pe6umbmHyBAvSWXCJk8s+feY
	 ag1X+CgULMByGFaHnZubEdyDA78Sqi6ONn3ewAS8a0JlUqbMSxPdgWu9WV0E7rxoOq9Te
	 tzafwpCC+sjgRtbY37uvj68k90FAd7mC3X+cX6SQX9SLKtIyCjXWUD9zwtXT35aeGrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFtdB0DT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FB9606A322
	for <linux-serial@vger.kernel.org>; Sun,  6 Dec 2026 09:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFtdB0DT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A071F0093B;
	Sun,  6 Dec 2026 09:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796548771;
	bh=IkL2GCd8Cepr+HLkHkwdvyniQYajZZkKTKq7gm7ZWXM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oFtdB0DT2TUL6DZJZ32LuIXfqPfIoPMcDVEHcFVOfHUTUp8BWoZeh5Mnljo5GBRlv
	 4GxbOQTQvan6uOfZMTlxDzmoVZlK4xDtr/l6imxqm5gJZ1x+mQf9d8pKSQD8VLTf84
	 EXjxEmDXNhKPRHG5eftpHHvaunbssSWQ20s1ZM3/f/SOz4EGfwPq2e9F6M7bYaHhlH
	 Fyl9iFpct5rhMWoiq5C/BzWlHlFC2/XZOsvi66+flKVoMnU+ywCpbG2Y5UdMgT3Xiv
	 EuCBHk2a4biS+ALCfuH7xLElYui4dWEoC4/A9g46UGUwqjMVR6Ki8J/Upn0aXqY0iQ
	 CXXLMspqr3RPQ==
Message-ID: <sashiko-outbox-252308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v2 0/3] serial: core: add transceiver interface
 select GPIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tapio Reijonen" <tapio.reijonen@vaisala.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261206-serial-rs485-mode-gpio-v2-0-b9ea0dc2af3a@vaisala.com>
References: <20261206-serial-rs485-mode-gpio-v2-0-b9ea0dc2af3a@vaisala.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 09:19:31 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("serial: core: Forget the RS485 GPIO descriptors when..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 3 ("serial: core: Drive the transceiver interface select..."): 3
  potential issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-serial-rs4=
85-mode-gpio-v2-0-b9ea0dc2af3a@vaisala.com
