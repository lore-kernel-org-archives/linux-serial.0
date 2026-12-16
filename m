Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406507;
	b=k3IZBI3dxyN4PzYJLUg9AG26sw5GwCAf3bgLvDnW7xFw0VDj3HzFFxbZ/AH36G649cE7
	 gBkaFb/dcluJdIRTLjC++by9mmJHCeU7cs9vPOlgiRKCbWeQ/SKLJnMPajcAOxhJ/VXnA
	 DB5XoqsbN9nWAMkdnwQ2aoBu0wxagRrV46XGzLAWJMrmuGU1kzJGm0B1qFxUE4bTvjE2u
	 +JeP2G1lGaPt+/tUCLeq8WWhE8/1UqqvEBeaZbX9Md3VZ+iV+AdWel8pfzKd7x6G6mWx2
	 kdJ+4xmTYR1FFiRHtOf1EkNPJfecjSmcWNhoI/a79opp6i+GTK++tfkNFQNY7GRBB+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8sXkiz4Anybjc1mUOJuW39E2y4JMObMdKDJuToMHn5U=;
	b=DT7i7ObrJuhJ0ryV25f3JUp5CK5SQvqABvNB2hgpLi0j99kD3yyjR/gmC6kNOha60MPo
	 qWlHZbmzaDEuvCKl+t72r+QBqhn1dmtoHozIj3BVeQoYOeyJm9dSAw8gUYYkaaf+v3fXT
	 CR7tJPeH25y9sG48+I+Wj3mqGnzGmt7O74P4AM9NI+Retq/xtqcVlHLYB3+BCi9Yy1f98
	 5EA2vxEqa/3JoioeilWj0clDLgXY+8c/Hqx5NtGxdacgMyTiX4bbCQERi5Cq6U3V+zcYw
	 2ZC4yIhT4x3TBZ1/LPYz4XYAeiUg2Jnx6fvc1nyl/WSSiWlb/IE1pyOYlo4J7bWPZ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlk9BFg8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C261606A31D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 07:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlk9BFg8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24E131F01565;
	Wed, 16 Dec 2026 07:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797406507;
	bh=8sXkiz4Anybjc1mUOJuW39E2y4JMObMdKDJuToMHn5U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nlk9BFg8u8Yi18aF8ivkBQ2oXjEDunX4aYrUTCi/8SdzvcNeTBD9AAw2xAsapB0qp
	 MxYO7qMYrYmUgYhHtASUDvT+nl76GFzQT/f33RglwJlrva1YSFHFNkj0SzteigYqO5
	 8Lnl8FE30TGNuIf18TlFWh/OkC89PUNFzbupm3NoEqXk2Bg3rNXfx/rtnzsgLpX/NW
	 BqHpsl7UyepnR1ax9MIX4xIw5ewMm0I9aS1yAv3hypN+S2zStFyajcIxQSVmkN2bp1
	 YwDz53gMu3cAsDw4ZPOAXB2V4fQx+vAr53gGbTkkVJlypaUnWMSvWg+o+NxIg0ETpI
	 GsMgSeCZIDd9A==
Message-ID: <sashiko-outbox-272388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/5] serial: max310x: transmit path fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tapio Reijonen" <tapio.reijonen@vaisala.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
References: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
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
Date: Wed, 16 Dec 2026 07:35:06 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("serial: max310x: hold TX data until the software RTS..."): 2
  potential issues (2 Medium)
- Patch 5 ("serial: max310x: do not mark queued data as sending..."): 4
  potential issues (3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 3 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-max310x-tx=
-fixes-v3-0-a4fd07b5a38c@vaisala.com
