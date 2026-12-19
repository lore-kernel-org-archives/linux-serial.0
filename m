Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721598;
	b=3yxNowL5oQRmG+R4knzXhZ6c90XqM+Jj7FcMj2nst0ONOiFGQiTrCXtMYDUvdVJBjYPp
	 HCWumYspdF1sP1Msc+NLQ6uIruqMJ8zCvmMkE3/b8RK8aDH0LsTLhwWyIV0iYlRe1UoYX
	 EKaFWGOSZx9tj5ONFC1G+xy0DobgXxuFKZGE5JoxMS3MWQyFgLqX710TAP5w48ASi7lbR
	 pyN1cmwnnKNcyYL4xy94uyZ912+jmYdPmYP9EV5htxK+N2xnpRb91KLoGdms78wzS9Ike
	 k4knRFxgnBLj/kmp56KqKE/RZcMPlSyovv0AxIff0xX+wzCwIaXD8rdksVbAUVE+l0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i1VkatDcRPEiIbYlYDi43mf+ljOXr2yWCbpAKuMxxx4=;
	b=pr8FaCMBT6wcXsfVJuPYlJW7ENDJ4KUl3kwg1tsQRaEgyFmhucBPQawMkVhQCkjm8Yy9
	 DcX8RG9YJP1+Yb4uZ9PPx6RE5V93Q3DwW1k0AJyBPSEH3eJkO9qeB9w/jTkwfoofnjhTg
	 oHt+r5OfvxCgvwwrORXHh1/JR61SFjBEpLTAXaW4fp8NimZ7Enk5sPWLhBO4up6W2RY2m
	 8Ptpa3RTOj3r2AviR1fMHT5vGx/qcIYpUvdDv+4K/yUg9sFJW0qvnSlT15TuNJrWPXB5d
	 KiSXud9tSH9hVJRS6KdOTJk63gn41PV/OgP95CWJeZfe0bdYMuwhhIfO4HuhVbiceUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtTgUsNZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FEB606A32F
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 23:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtTgUsNZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097461F000D9;
	Sat, 19 Dec 2026 23:06:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721598;
	bh=i1VkatDcRPEiIbYlYDi43mf+ljOXr2yWCbpAKuMxxx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BtTgUsNZ5iVvts3YTMVSN4GWvvcMcsq2+kJ07+k1KS5l1IDD73I0OQmcxrKu0Re+d
	 oWwvxEtkfyzazJBHQVIGFfITDR24CGRkdwNlNTwqoJ5sYBth7wfAoURfiyhxPya5LP
	 5a9hZF2PWvKY+E1VPuBvXHylo6IY2dMKiWm/oD/eyaoYdCWT1ScmvoO/tuvdOIubPh
	 NTcoImE1tT+Fj6MgpCcKRnYe62zCdGRcmtYWx0Ug07F9iuybvbvNBu1QhlBhPxUk/L
	 jbBqd4CPbaJ2FWyBec6IPMUPMVUVVMdt5rPcjxvekokbOKjiTZLE/ou2apIX6jd4m5
	 4D03DzTD5zciw==
Message-ID: <sashiko-outbox-279921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/25] clk: send abort notifications when a parent
 change is vetoed
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
Date: Sat, 19 Dec 2026 23:06:37 +0000

Sashiko has finished reviewing this 25-patch series:

- Patches 1-4, 6-12, 14-20, and 23-25: no issues found.
- Patch 5 ("clocksource/drivers/arm_global_timer: Restore only a..."): 1
  potential issue (1 Medium)
- Patch 13 ("i2c: cadence: Restore dividers only for a prepared c..."):
  2 potential issues (2 Medium)
- Patch 21 ("clk: Propagate runtime PM errors when predicting clo..."):
  4 potential issues (2 High, 2 Medium)
- Patch 22 ("i2c: cadence: Keep master transfers out of pending c..."):
  2 potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 5, 13,
21, and 22.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-submit-clk=
-parent-abort-v1-v5-0-7134c0b13e45@gmail.com
