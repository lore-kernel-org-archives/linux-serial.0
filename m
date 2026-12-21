Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847988;
	b=HzRZRzBxEimiSPn+26qlkSt3nQsrvAdofupnsgx+28qF9GwBpg6EPwyjWh6R0MFIueMg
	 aS6CNVIJii+V7OJB8EIivwahnwPw0IFxG1WysxURZupzw8RmtOvzZtJ3wfd+VxiVVsTPA
	 9D6Hpwdsrp71XpYr02O79ez44/00JCru+yoDRXwviy8B0yvyykB8YqIS2g3bd2EsZYlnj
	 mjjWotHqElO7Lc0pFd+cQIZj0yl3SgClwmUq2CuM5AB58KU/60gd20NC2OVHDqFD1fxGt
	 7nDBEJE9TxGYe9BFkiSb+C1YRqB7W/bwJ61lUeOfvhX7S4DWtnhFra3rPIIYT+pu8eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nIvPOLNMTdblhhyXP5VLT6p90086zq7vHMt9Q8mHJX4=;
	b=qWLC2/LlPFRjqgcCLvlC+OyzydPZPzCUzR1SYccAkeT2Yj695Fsm6LenCNLoHvy4eqzY
	 DN43H6lU3jXho3nQaTyxrf0prRCtJeqiYRztk+nY+sIA4+ud+4XZb/ezFXTV4672VV8f8
	 1xJnt3aIzwK97B+RQ0/gYUJQ/gnPuZoGCo6zU03I21FoF0Z5ZjVgJsMxAwQU0S3tAhgaz
	 Bl5Jvn28kP9AMWVzhFVPQ1qDMRMwm7zQXeiS7o3Hhx18TXaSgeNtgm/xLgRkjXRdqLo8G
	 wGPp4WSjjkmFM1/juIfvzJhK63y5C6XoANhvfuXk3CG0orHDgznZS4XildbrWqlc5Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auzT8cAZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0024C606A31A
	for <linux-serial@vger.kernel.org>; Mon, 21 Dec 2026 10:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auzT8cAZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE8D41F000D9;
	Mon, 21 Dec 2026 10:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847987;
	bh=nIvPOLNMTdblhhyXP5VLT6p90086zq7vHMt9Q8mHJX4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=auzT8cAZN2haoAXbdWiSa1mM2Qy5SHmalAehiJ/7ufkh3XQpnlUucujnn9/LQU9Kt
	 wgczlUBJGW6/ykDbV9jv+jfUSwR11elr+UZ0Cf4V1lfVMOHSYaUSgVYx+yEEZnh3cs
	 4IxTnUhCVcZu6DBZMXA7l0wnBxtaigzhYG5YeS5mDHpJmjAb7iOMu60pfjmckhZbgj
	 Sl4yiDAdbOOsYeQsDmQmgEVsfedM2EoI8fq9nYLnD87arojGwjk+BLVRApea3BHG8p
	 xH+rvgJ6A6+1rfM2YkV5XWp7cMw6Hwe13nqE1ryW7DDOVQwmRFddJvqRnGUvL7rkii
	 1/HwTaj7G3Jog==
Message-ID: <sashiko-outbox-281433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] kgdb: Warn against sharing the console UART with
 nokgdbroundup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xionggui Chen" <evers_chen@163.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261221100913.10712-1-evers_chen@163.com>
References: <20261221100913.10712-1-evers_chen@163.com>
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
Date: Mon, 21 Dec 2026 10:13:07 +0000

> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>=20
> With nokgdbroundup, other CPUs continue to run and may interfere
> with the debugger. In particular, sharing a serial port between
> kgdboc and the system console can make debugger communication
> unreliable.
>=20
> On a four-CPU RISC-V QEMU guest with roundup disabled, GDB failed
> to connect in seven of eight boots when the UART interrupt and KGDB
> ran on different CPUs. With roundup enabled, all eight attempts
> succeeded.
>=20
> Extend the existing warning to highlight this limitation.
>=20
> Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.c=
om
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221100913.1071=
2-1-evers_chen@163.com?part=3D1
