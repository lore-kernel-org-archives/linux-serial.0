Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674638;
	b=QGsFfdYBTkgLKF4k6ByYPo1SPPouU9yT6ZcBKuqPIpze964n6pX2RFKU1++fYTP66tcA
	 yj7fpk3ou/IbxnOEIXpCpLiomoZ5gkv4C6N7FgChMUIHVHTUoPUBORY2uchCB0Do9JXUS
	 ES1ZzArrmoWue9XZ6BhK87LK/fDzjHBZO66kk0QHqDt+slQnAlFoj2Pk7OP3K2Oh/nMVU
	 pNrjK4yBe6IR5UO/5AoP2biRS4nx0fhEG07VWmD4H4xtGFYc2s/9KYRTWnqMrnTZKLxlt
	 BhPnL77uT+95Rodbhl7dZaWyR/zZJ3YEy0x+4+2lBkNnj8WrSlJBm7ul6LjC2MjN2+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674638;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QJawN9rZrsGzGEskVfJJbKDFjfLFafKtetfdYGjFDoA=;
	b=Zg5RB2u8KxnqHOetiGEzC/JCxhgw27xzZeTa8reoSV3i2PDWVX7JQFM9WMFYZP6r7IVp
	 x/z44OJcYboBs77grUrA1wV664zyQkiOWBWrAWtZqDkiSKo6qCtwAvLImMsAcbtYePY/9
	 bYJ03XwSsCJHjGBeRDEcax9C+QgXH94GrlAEIumRqdbxDDjo6BFyYYjzQIgXi1lkt/T1+
	 YhF9Qs0vxO+L3D8xLxkWDlX5y5fg2qQ3lC8oShoAtK7+VkpiTDudiw/TGV+f3w+hWBUhT
	 Oqyb4riJNjpggIgS/O1O9JC1MOOp1F1gc8g0cFXrTQjnG7BFI43x+KgSqSdeKx5MNkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtWkeknt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586D3606A31C
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 20:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtWkeknt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D992A1F00A04;
	Mon,  7 Dec 2026 20:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674638;
	bh=QJawN9rZrsGzGEskVfJJbKDFjfLFafKtetfdYGjFDoA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UtWkekntqVFW4ymgmQ1TKf0vcTt9Scj6of2WbIXt4cny1YCtVEnhlte/3oJ+/y5h3
	 BftAiYmpbhkFZgsikQITZj1L+qTCcbuCotglQGUQlJlBtNzHSdeo/4ut8/FVd+gAxK
	 qzKHYNoWtVgb9U10f7CPsoRa+xmFIiC1tNG3+3uABaL/Y+p8gx++BoDWUIc8x3ywQw
	 LSuAmoIZklT6rJV/1exmJoqC1sFpf7syB/nc8WiwfOsHU4K4o51F9IFln3GjtA9rNj
	 9Eh8lRlRiPgyTLQh/cLcDFz1b22N8faXdAKV8C8F5w8gh64s1IlAvDIRAF34bNHUPs
	 gXNyzkGN+O/fg==
Message-ID: <sashiko-outbox-254993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/10] serial: Fix 10 critical and high bugs across
 serial drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261207165913.619240-1-lee@kernel.org>
References: <20261207165913.619240-1-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:17:17 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 10-patch series:

- Patches 1-7, 9, and 10: no issues found.
- Patch 8 ("serial: fsl_lpuart: Clear lpuart_ports entry on prob..."): 2
  potential issues (2 Medium)

A detailed review has been sent as a separate reply to patch 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207165913.6192=
40-1-lee@kernel.org
