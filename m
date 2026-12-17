Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529991;
	b=FovoNfwCLw7SyOOId2O0T+szOUaQ+Ih5XRL0h4zzP4+7gTC/EXjQymMYsPX6X7xpYjmP
	 E/MXkMikOBUHTvxFMa+wdpu+A8KYNePLXattTePd6wl4Wjs7JlOW9TO0QSJF+dyHu70t0
	 3qhjYINaVXMVQ8hAtMdPK+irEykkIsTYWZcDHcFWU8Wq8TR2+u6ZfqN5GWOyvAkTuBIMS
	 jhE/WHKCn55jPEtZok2BhbsGsgf3wlL/NxWYlrrKAYIdqAy5PZk3jN5Qf09DkhA7FlsqQ
	 nTYI/NixK1ODUuynNQP+VmqGWzbjUFFtQxCh0lkqNgc0kLQ4//J63m5+V6h0RYVk5ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3m8pxTfPfGJ7vhxn2JoT0nBTkf/asda0f6I/8tDKDIk=;
	b=5FAHEUdzwyirQgiHZcP15H7gloTCDKt3tpRVApHw7dhE33WZZ0FIH6l+LqkcKUiip1ty
	 enhwuVs5uxjVA+CxL7sxG/1sLxVDImjAZvyv+RBGrDdHAjT6REebx+RhIXX2GpbvzTvDf
	 xRAaEZrnPEYffLyiptkKd0EQLu8oHw6w/H+o4awqXxuCcriZceWmPAWEyaPbtxA7XCvUi
	 A6qZBKQu8/C6bA9MXeb9O5gfQA5/Cww4sKnzMydR0isewf1EWS5Qu4H43/3TDSulKHZPJ
	 Nt8npgPIzWsovqkg9YwDuyBq9e+EhhnWYkbSwGIdUSxiDifX89sG5X1qOgp6nz49T4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgt3ivEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79225606A331
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgt3ivEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 150161F000D9;
	Thu, 17 Dec 2026 17:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529991;
	bh=3m8pxTfPfGJ7vhxn2JoT0nBTkf/asda0f6I/8tDKDIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bgt3ivEYqZGws9j5KY8zQTUuOKM72Y5FysxEE4pPpjVvqH0On7MNV2iSCPgbNvkJT
	 vfPCNV2ZjW2stmjBs5eSfb+gPRaNNxd0RWNws4QTH6+08VAZD7HUc9M/zUmuZwL56M
	 XXOcBra3cNXHDniJISF7lCdiRNlbRxxncury3ybgNCUuF/JSN1CEDt+gxbXi87lvIZ
	 FbDfP56vgZCtQ7mt/DQk1UKCD/HeWhg9UTYVJLHQu/HKgthty8sLYaGd4wcEkIZhGL
	 3le/DLMi4uK4kRd36RiZWg/qdBWDYVvCCOZ9DOIKjFCvcmfSHYWFIkukFmaw7RT/r5
	 WFh+XX3NEGqUw==
Message-ID: <sashiko-outbox-275834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] serial/pinctrl: qcom: Fix UART RX pin being
 stolen by the wakeup IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 17:53:10 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 3 and 4: no issues found.
- Patch 1 ("serial: qcom-geni: Select the sleep state before req..."): 1
  potential issue (1 Medium)
- Patch 2 ("pinctrl: qcom: Warn if requesting an IRQ remuxes the..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-rb2-bt-fix=
-v3-0-e7cffd2cbdb8@oss.qualcomm.com
