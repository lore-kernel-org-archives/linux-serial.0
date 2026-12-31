Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749863;
	b=5pIS230+II6d0GCm0gcfjX9ReZc3PfeMNlFRC5oNk34mRf2qCMJCxubxkNS9OGZmpUKQ
	 TyYMM74pJ8dPr54j8V7nlpEOuYgeASutOEiw5Giu9Eqspslv3LCnIv1N0uFGwJivKjQlO
	 Ydmsiw0ZpYDb/vDGd4uecV+fZyFbI/l9YwKAKs4sPow0ZXMnXCmRrUM9q5o5LW7ybSmny
	 YbXRch+rOwzaYfNsEUs7qg5dKxLAwLhLb/eGdoXfJ3uwa4Xn13S752bof1u9Mx7cY6Xpi
	 zVI94ttT1+rzcmgSFqtWyxh6SgrtqrRlSy+hOA4Ng4CtYWDZGVUZyPfleE5MSlQDBEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749863;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fa8pMa5KQrjWHcL6S5IXZ9o92TYm/31yn9nJgkDpS0Q=;
	b=PfScG95FGW7RJiCMfaY9dznFuYI6zm1K9tATA1OWJ47rKqN80OsyKsXIalaJ3wGDSzWJ
	 adpAIOk1xcHDCeAj9UwIKCAXZgp52p2tquokeefhUfIAgW40jlz8UNZRDLbJ4aDrdy2uJ
	 FuJDgITYpOgH3SfIpz/QY5aGKZIAwXtRq3Z4KGO/tGTCDXqlk0/7VTYhBIrjJiCF+/xNP
	 uzJ7+7DEupF2o4gCTNuNZpmaU+SANiY+AO10LkLeJtGMofy6WzwxWWJGW+DTO/Mv1O2lA
	 f7P6XquOqGQfcGhsvxVm41AsOFTnim1UBJF3rl5ZMcXC9C2YQtwUNEH/ELvxuuFzr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYOUrzBK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12BD606A31F
	for <linux-serial@vger.kernel.org>; Thu, 31 Dec 2026 20:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYOUrzBK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57EC51F000C4;
	Thu, 31 Dec 2026 20:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798749863;
	bh=fa8pMa5KQrjWHcL6S5IXZ9o92TYm/31yn9nJgkDpS0Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aYOUrzBKXPfc/RlZs7bkKn80dTgR4PB7ygSKZAHVSZ1KX6oKmLUdADTMyir1pmCDw
	 BzkMZIIAcuwyz/9vVj+OjsmSAZMPRMnrDT3sL9JLsvtoCOFHrEx1avc9AuI0kttyQZ
	 hHz7n27XQe0aob6d4wAW9J+WcfGQbJEOZvBIr4YRDJWFpNJC6EAr+gR7hnGPFNvXG4
	 KythBP2lZEa/i0ZC8hjhqw9vhrj1Jlp1ZW3fwwDUN3lUX3VUxjfuGb/Z/TtQ131BZX
	 gq9vI30F/fP2VDYU03NHTgkPTRnXDhytKj5nVuVIQjTCq5IgHjwuKVpC2hq+126QvJ
	 vELiT9iIDlNtw==
Message-ID: <sashiko-outbox-294259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vt: initialize SAK_work once instead of in vc_allocate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261231202951.3226637-1-0xbeac@gmail.com>
References: <20261231202951.3226637-1-0xbeac@gmail.com>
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
Date: Thu, 31 Dec 2026 20:44:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vt: Fixes tag cites 1da177e4c3f4 instead of introducing commit
  c2c88f109eeb
--

commit 538568653cfcf9994c93b1cb8b290baeb0798ff7
Author: Yuansheng Yang <0xbeac@gmail.com>

> vt: initialize SAK_work once instead of in vc_allocate
>
> vc_allocate() reinitializes vc_cons[currcons].SAK_work every time a
> virtual console is allocated, but vc_deallocate() never cancels the work.
> If SAK_work is still queued when the console is deallocated and
> reallocated, INIT_WORK() overwrites the active work_struct while it is on
> the workqueue list.
>
> Initialize SAK_work for all consoles once during console initialization
> and stop reinitializing it in vc_allocate().
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

[Severity: Low]
SAK_work did not exist in 1da177e4c3f4 ("Linux-2.6.12-rc2").  The
INIT_WORK() call in vc_allocate() was added later, so should the Fixes
tag point to that commit instead?

  Fixes: c2c88f109eeb ("[PATCH] Initialise SAK member for each virtual cons=
ole to prevent oops")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231202951.3226=
637-1-0xbeac@gmail.com?part=3D1
