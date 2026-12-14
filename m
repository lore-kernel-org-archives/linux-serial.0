Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249570;
	b=b3S2ryhAXvDARXAC8ionwvULQMxA0Kk2LlpIvJIQX9Etgmxi9a08kzPXyVDklUrg9/q9
	 LeS5Qus0VnAB7uzOZrPzpwDCrf+VmNpbSszFr7PXEluC/gCi3b5D2y5vSgzEY8nxVgvwm
	 Rb24iEcgo0PDMCQy9ZiLQB4iark56LSYVftMLAUqaeU93JjBKiA9zbK7TwbYtSJXwVYvq
	 10zJ9+rWv4ss6J984qGHbGFjSdilLd/Wgq9K6WHkrd6W6ghCOnugPO1i4nq0laMF/uoFM
	 3cffudUsn2ZL0QY0UjZdkbpx5CzqfEXwQbod8z4QLCtuhAPvl19/yCEV8uJ/3RNFaOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249570;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ek9uArILkqSvqr1V5l+IFqU1qp6AZLJEERlGVrtevqA=;
	b=WUihDMWKk0vEB+SMdEZx0PaMDFk2pSYJMzuQAQrUSrK9fa4Tv+sidvrlKX2HyaNRlAU6
	 wEx5MxyRtfwzdvzylUEpTUmLkn9C2Wcd8W0Wm8ppJbA5vZC3zI91tJaFPJ+Xw7TxBgkoK
	 gr3ZasLAxslzcn21mianDgBaxNyomCBh7mX60+4cvf1z6V9c2SAy10Ff9k2iEL0dBq35o
	 DtTIQpdGCD1NptFORvh3ULC53dZLSltThFp4swzGud6uGnqtk8ncwgiEqJueLRVpmZYck
	 hy1X8ogQp890SJFzmingumxFYMfYhrKNR7ugBe8U+UTcXk3cR7L2sMm8m0kpioPpVbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIW+G77E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1CE606A31D
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 11:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIW+G77E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F2661F01563;
	Mon, 14 Dec 2026 11:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249570;
	bh=ek9uArILkqSvqr1V5l+IFqU1qp6AZLJEERlGVrtevqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LIW+G77EWBnQeutFssBMXwjYkPjFiXwqNttWVO08+F3oxeppoTWqIq545QICwXm9K
	 ejLXim8CM+F5MYvwg6D/l3SaNmPBWF80Fuxck6t45Iz4f0CNx3X7KE6rV1fxmawUFa
	 3yXwiDqdVEJSnGejXGpDfMIuisyRnpcRchBFCJznWx5ufwjsB4vxu6TkpsAiph2HNx
	 /D8is2n/YlEAU8F3T7la4DboUP1I42r7mAZMc5cj3x+Ic88XwKRMiUiHzJ2kKAhWCq
	 aXfqQG+7VEDVpSfaR+Uezp+V/l1iJ0kWdODYn4YtdG4ReRwRXxLdUQVhW7MuWr0JGm
	 UpPvPIU9VIQGg==
Message-ID: <sashiko-outbox-268497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/12] riscv: add initial Zhihe A210 support using
 SCMI clocks and resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
References: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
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
Date: Mon, 14 Dec 2026 11:59:28 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1-6 and 8-10: no issues found.
- Patch 7 ("riscv: dts: zhihe: add A210 core support"): 2 potential
  issues (1 High, 1 Low)
- Patch 11 ("riscv: defconfig: enable A210 support"): 2 potential issues
  (2 High)
- Patch 12: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 7 and 11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-a210-scmi-=
v5-0-11697f355c38@iscas.ac.cn
