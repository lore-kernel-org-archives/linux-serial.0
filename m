Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216176;
	b=j7XcpCyU/jwL+aTeD/T9eVmfg/3LeU2wmPimv/NttdUCMKhLT8yx69avHnIi1qmcLm6L
	 hjZ7wcAIMOrHl8Uu97Bk2uRxNAlzg7k7mw3tIzgUyQ7JJ41AS+Vn+z0bdZ504y12si/ql
	 DopupprEeeU8nMzXOHDWx8r2DILLZKT0C8FrCDu0qntz2X/l9aTcpcIoNeRLJ2TBEEzwj
	 mtGfdJgmWJf60/CoaQDeMokKrhxih41JVhtxzv+O2fyaFUV/b/d8FH3n6WIbVVrZ3Kx33
	 Sw/5eDyFbqw6EF2nZnnTA29wBEqPDzvw6d0luiiKH2K2TA1apaE9D0suc0ybQrBQ67g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216176;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1IN2eRJK1WROl1P30MvqXcw1D3nCR+XlqIsn+DuAZy4=;
	b=3KGCUC774oDsrhphaQqVMedYnTX8A9eqHQuTEAxgNZ3nZgEqeyENOaEW93PrMbdy8ZZ5
	 RVaUKI/WYuBPcL6psLoN0R+RTkZmZvwtyThuerpDyNEsAZmso93UvUb2wueJarOP7WcoP
	 QYybXtQu2KI7rPme0mEfV4ZBPS1Yy3yHEpNsegD52HqPw/nQoc7+jGCl2yhtQNYCs28yo
	 ScmywaJDA1DkGqu77iSYsY6SYSdWibDMsLVxQLSBLeUY16teCCW66udQVXMIsl+uueXcq
	 Br21BWRIx81l6XVD0qe4rKAMAyv77PqtjIbcOxvpYmDmYnGkdbzOlJtaYphtLqT43eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP1G23pJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C651606A31D
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 02:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP1G23pJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 804DF1F01564;
	Mon, 14 Dec 2026 02:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216175;
	bh=1IN2eRJK1WROl1P30MvqXcw1D3nCR+XlqIsn+DuAZy4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HP1G23pJa30WQe+Uu9bH86FZ4prO3Xjg1faZHpYoFYVZ2PheCkY69U8GGpbRCVwSC
	 jmBeuZLhDnkvQflufrUUoMQDsCkY83dLLB4PGxbpntX98K7jBD8E/6e9IN4XsYLXwh
	 8UQjZy19Ge+Pjtp+nIa0ghaq7F6njER12cucwzCeus7VD8aEGaabhSbP7PddHtjl22
	 z5UFjqG9WFpI4VLktIKcgvUN3Dk4s3p10NFiwud9vTFHBJ/LsS2+etvefpbfc63PJl
	 CGbeZtkb9lp9ueKmGGk1h5oVn3wtVJ8rtndoLj0YpCnFciuYnfxsUgVwM1UVlh0iil
	 Rrul+hjq28fdA==
Message-ID: <sashiko-outbox-267696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/19] clk: send abort notifications when a parent
 change is vetoed
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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
Date: Mon, 14 Dec 2026 02:42:55 +0000

Sashiko has finished reviewing this 19-patch series:

- Patches 1-10, 12-15, and 17-19: no issues found.
- Patch 11 ("i2c: cadence: Restore dividers only for a prepared c..."):
  2 potential issues (1 High, 1 Low)
- Patch 16 ("clk: send abort notifications when a parent change i..."):
  2 potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 11 and
16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-submit-clk=
-parent-abort-v1-v3-0-c1028917ac0d@gmail.com
