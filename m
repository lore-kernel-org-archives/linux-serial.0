Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594368;
	b=F2PZ87qiC5laXTFvhZLkxvzXJLCBJph8f1NGSbvc/RQExQfhVFivXRvkV9noRzPI917g
	 Nr6ufY7E/a8YPtXsV7BTIqzBqs+O1I9TePG8QsTiTfsRg9IcNh44A53IIO0YjhI6aII9Q
	 0FSumTgZWgHLlAa+xgeMGrLP2Wv0vNJtLVHPm5iFq7m4l6lKRRXT7X0b74p+rI2lTOd0H
	 eBkvoOI0mieSWCIyRcATzLdqjCWy0Zt6DGG8fobVY/V2Z52skMQ6HIvFpx/ADi/9D+XQ3
	 2RCILYsTHTH9vBgdlCRl63smAlbveReHXz/1L7kfRkoQPMXoYEmyQ/m6evFaX5kxLOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594368;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jNTIHd2WB9RtD8jF0d7RPQdxEKqypF59pIPN7BDa4/U=;
	b=377XvcL55ptTHuXJmmayBIMjZI9nwxNJ/R8eMVye+94whVmYT7HFBWZ1VjDY4QzpBbWR
	 Yd8KNlkrbnJGXjCWT6bTWtdzU1CKVBrQVNO6ckli1jPiZq+AgxLvaVHafLXppuQNaYTuF
	 u1+sOlq6bid8zYGP8ROlTJsVpflifMfxRiQU9/2VQXZ4/F7trEfksRRS56rxc6hq+ltCu
	 2Yyyqti0xg+YASnHOU0uLedUaMNXlpL30TLHou/zKPG/0TWXjHzTdQW3dRG+C1FpZh6Gy
	 u7TmXgGnqi2NgaGy8CCe2LA3RP4FSTPevoo4jDfWsbkuLDrH2z55OsIKDpiJqOOWm8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="grHys/uM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D1C606A681
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 11:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grHys/uM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1DD71F000DA;
	Fri, 18 Dec 2026 11:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594368;
	bh=jNTIHd2WB9RtD8jF0d7RPQdxEKqypF59pIPN7BDa4/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=grHys/uMBDT4ezjN7BmXcVUgFj6dLXLJzWyp0e/xT7Hb3wQjQypDhpDjKcqiZ7vdR
	 NA/2pPgCNYHOaKDbzsLuZTxujn/7JGWhIQK7+q8Yrxak11qsXcNcy5pIZLpPL0bgpK
	 yDz3lS8QwY+8p1gsWP5FQgfoYZdcSXK20BfpYbVhcVTgCGVl6AeRhcTX50QCIgGPoS
	 Ewnf3sHgU399U1mIQkaTDMEsssfzdfPrLgzOmjjThCORT95jvT2CO7ub1HcbW2NIe1
	 A4TPeqQYZbCA2cCT9Y6ShdRpIrKLrpqohLIHv1rXtfbhqj8LgNRw+uta9PygYuGQX/
	 vH/WM+FJFOzKg==
Message-ID: <sashiko-outbox-277502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] serial: sh-sci: Fix TX during suspend and flow
 control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-v1-0-4c53c57f2a4d@renesas.com>
References: <20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-v1-0-4c53c57f2a4d@renesas.com>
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
Date: Fri, 18 Dec 2026 11:46:07 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("serial: sh-sci: Prevent TEI from restarting TX durin..."): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-divo-ssgrl=
pcsrc-2996-rsci-fixes-delta-p1-v1-0-4c53c57f2a4d@renesas.com
