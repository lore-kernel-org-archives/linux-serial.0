Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708947;
	b=Pgrh+Ltt4V89Fk/ox5txVr9p7KcjR185RMM5hYRy30zsrKF7PflznV4FXV0BhZlEJL4F
	 ANAs7DGO11sFURFbVWKlVxOsLtcYilrYP73ytX7PJMbSK5DDlC1WoJejCO8JBpxvvYlpL
	 m8vp3Ga0ZQOQT0Siv6NpsuLexi91Dl6A0lUVsMyA0KouUdzbjFROXlrsNyoLZtuaHh/o/
	 MRx2xbsgql+250TZj139Z6UI+JN6u9Q0JrYVzGGaBvVeCfQ3RVxceL9whx1ugD3vB860F
	 /frls904hrAgLsYB3Li4cmlBhUaemCUg2CUY5fRLFoyCtHPl/UofO7LqcMB7OpFaKNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708947;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=po103fRJurMNwAV1H/LBba8/28EirA236ogiyRhDgrM=;
	b=mQ2G4UpUz966WuIz8GqyjlHLyuTwpxKL0WR0J8a4n+mZpiXa6nLOOgzEYK73HgdRc7ZH
	 zG+et12Uu23SzV5fbgtmf8xYfXw2oCwO1QxZlu8W9kZj8PBWHEv5r+GIty+KRJkltoHC5
	 mMelfTB9OOYUhlm8Vdh2jX0OXtIj6jV8QffufV1JLvd8yXkQeLhnBI1Pw7dhxLg4zNBrl
	 tXZ3rjJglv7tUr82YJUy8GiptyPLXVd88yaIp3vHf2lRS/CVmaMuBusXqNcfNApsKyQYZ
	 gmHc7Hxg4TSdZIhaYqvSV8XjjJ7aSUI+AFh6i+HrzIoXx5wIB/aeLzULotZuNnNvAOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYfJUyjW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE17606A32F
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 19:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYfJUyjW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A381F000DA;
	Sat, 19 Dec 2026 19:35:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797708947;
	bh=po103fRJurMNwAV1H/LBba8/28EirA236ogiyRhDgrM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mYfJUyjWDN0I4SblPM9cKe8C1fCPECP/Pl0fPyQsK1t1ldtCZ+QgVOk3sAo2LdZnm
	 MtI7Xq5JbbrVaBVpsT+/Mh6uKPyTSnAA49No9dSyiV+P4/K/yVd5HnW91/QE79SAHN
	 pKwtCP9DCzDfz4/POFzx9NbyTAoCS1dyA117u+U8rnjviSrZfRwkJVC8A1e7z36rDD
	 QyFToZWO/JuKGdYsxw29KO5JNwlJZnqupN5iNJb1Ma/wG/g9iCNw316IWu109KgaZ1
	 Tu8798ESWJy/SMgMy2PfLLiG83uly5MgrO8BD876ON+MoHOAyc1bMjgBujLnNhsYVx
	 WfOphKBSwpOvw==
Message-ID: <sashiko-outbox-279796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 0/2] serial: 8250: enable auto flow control for
 XScale UARTs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SW1yZSBWw6FyYWRp?= <varadi@v-m.hu>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261219192433.98708-1-varadi@v-m.hu>
References: <20261219192433.98708-1-varadi@v-m.hu>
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
Date: Sat, 19 Dec 2026 19:35:46 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("serial: 8250: do not enable auto flow control when R..."): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219192433.9870=
8-1-varadi@v-m.hu
