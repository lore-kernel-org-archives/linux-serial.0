Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008620;
	b=dHut80ay9M4RP6p426B8hC7FIqh6DOAxwjFfcZJCq2yPTgSYe3wqX8tZ5E08FOsNf0zt
	 dQYTOHwLKl8Udr82HRli3ZjLvjs/41OfMza62WUHbSoxm6iypxTFIgBpfColL7sdt+rsj
	 TdtnWhkmJ5zmzSrl6cWi6ndgM6kHtOkoLTXmwV2B8Namue8a2rth6VD9JLI7dJZJuxIqr
	 35ISCtqp/h9Sg9wy1P2F98nSthGXXOSbZBBJjKST8EdS34+THesxqGZ3b+i96oQs8C6vD
	 zzqjmbBGrp53cql9VxCvDw7OlRnKleZK7S0tMV3mYlTLHVi9ryWuqvy1+3GnVNJ+yoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ceb39ZHL0RJ/PFigunAcuc64wAAvXU7Bjp9gDJJYYx4=;
	b=lELjPrCKaR9186o0jjXag6H0Zi2svm0SSsByBaCcfHXapDHvo2BVjmCnzfKT0EWJYhv9
	 4q5DoaMO5KzvYQQU5uRJPwK1oe7uvRxcIgp4j9RbYNg1430a1qModUAQpp/1trnlZ8E4e
	 fPKlf1Ks7PpscsER5J9hM8FFInipdtJ7l77IsUJilblcEnsw8q+CcmpEtw2AxpOy0mY2z
	 WWK0SS80ZUmmOxueYVlrKOL1UU3FW6jDeWbiYkzAIwZ/WA8FkzASyKWAkIpeaqLAAKpKm
	 scJ01CUuCsHwO6unZ/296np3yCuwkm/e+iE7mNisfU8XYMp4STWIvhWGWubyt/4u+OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkuOeJtg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C59606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 06:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkuOeJtg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A9F91F000D9;
	Wed, 23 Dec 2026 06:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798008619;
	bh=ceb39ZHL0RJ/PFigunAcuc64wAAvXU7Bjp9gDJJYYx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OkuOeJtgoj+CgLgRIXo/UfHrpHq2v2MzSRpiyvZHThPJLtEhoWOCPdfR/UPJq6FAt
	 7/fWQHJ/zrCAilAOYgX2KeShp8f0h56ilbs9s0wWmd5cHoc+0zfuwZ/XSYeLIFklDV
	 ZS1H5+O964KKrSWce0P2Zctgu5KNixY37ufurK/yqyY78DUlptR9BiohIKEXMUEE1i
	 MNWgQH1Kzdl80PLV8s1BIFxwpVF9XG9fvSNL9URJ5s+1EzByrE3GgOHCOZdnv/SWgs
	 qNfhriFp0IQX2Peo/ffrYCKnvruucNZzH6G9Mku9lOLev8t+cb5CGDx1IFIY3Et7Cl
	 gRXDpWO1Y3IPQ==
Message-ID: <sashiko-outbox-285667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] i2c: add NXP SC18IM704 UART to I2C bus bridge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Johannes Schneider" <johannes.schneider@leica-geosystems.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261223063303.990787-1-johannes.schneider@leica-geosystems.com>
References: <20261223063303.990787-1-johannes.schneider@leica-geosystems.com>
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
Date: Wed, 23 Dec 2026 06:50:19 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 1: no issues found.
- Patch 2 ("dt-bindings: i2c: add NXP SC18IM704 UART to I2C bus..."): 1
  potential issue (1 Low)
- Patch 3 ("i2c: add NXP SC18IM704 UART to I2C bus bridge driver"): 4
  potential issues (3 Medium, 1 Low)
- Patch 4 ("i2c: sc18im704: add GPIO support"): 2 potential issues (1
  Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2-4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223063303.9907=
87-1-johannes.schneider@leica-geosystems.com
