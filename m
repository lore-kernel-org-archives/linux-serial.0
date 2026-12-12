Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055962;
	b=dFabCWRFOoxnZro9eZK69ZXwupWl5c0ac/LAWg4RTz0l7oGxV3i/Zyu4bf0Jf2pD2m+D
	 i45HBba+ElJKws91kIlFLHkhmsa9nDdPsh/++LZT0z693MtvdQcE6HKHk412I+cJC9MAf
	 78CsmJ5YkeNNSGHnUKW1zUDNPEANG8x8kLxhSQJK3mmuMoJkug3b23shu/cguB9/Bj6Zq
	 mmaefOhWz/M3jV+W2xAU7APZTOboLKiodEeMm9jY/iRMteyJUpV2+VGGIEzix4nIifQlN
	 FdkV9MzMFXcOp+XkzcBS/SZdcQJzQGVwx+cZ79fIsADBvKEd/7VL4DWaUV22HGUezkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L1jRaE2OGOgybesGsb+t0XG0tkc7Gxkh3urqiTfKn4w=;
	b=xqct35gBZaKR/oBLc37kmRFhTSbKUyRL81nyWy7HdU7ZDtmX1YiAdCzBglS6G6hhpAtV
	 rmaN615YDvTRlUgVRSAj+RH0TQz80p95qbxzvSJTNVikyl3A3EHhBaWca7hytg4+OcmBM
	 8X75t5eWES+ec6L5sufyHO1T12fvCLMcgeHFNRRuaIoQOdfzN2VVwAX0WEALAJ8tYIrS2
	 gXyZsjC8NhuJwnSSue07Uqq5CAdXli5SvocUuzzfrp0q/c/GAaSy0Gp7GkHXw6OHXNTKw
	 Hkpeqtceb15dBpbDoyVai3D0loqhsLI0sN5qAy+Z+xbYTKYqC6FzB9ihNrkFs6tc3vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGKCyWTf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908D4606A31A
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 06:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGKCyWTf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 226441F01562;
	Sat, 12 Dec 2026 06:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797055962;
	bh=L1jRaE2OGOgybesGsb+t0XG0tkc7Gxkh3urqiTfKn4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EGKCyWTftVzkGy8cs3cnpvBMHw4p3Bnlgnt0IpmslVPFBa930p2B8N8yf/3zPSUFM
	 Uz4tVXhfxA9HHcaN6sJcQiQ+Gw6ZaSJPcOgqQ8k37uLKq5SzhCkImsFfTD5rqN4rLZ
	 e9pXIUFmCgfRZ0bBdoFFpoZEwAbkBYPEf+lN+vWnwi+lVu6aesxSyoiDGJQL+SUkwz
	 DE12T6qbjM0vL1VECt60AicIV+9G1TP1i2DsHvKIhSgvF4BtfwVBQ9JPSU8H7r8Tg5
	 PuWigqDBbjac5OvXiYudUQSQsFFCYey1hzvihAEI/R7z4y+1RAQj4WxUBCjlNXx8sB
	 V6onadobQFSEA==
Message-ID: <sashiko-outbox-265116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] serial: max310x: teardown ordering and CTS
 locking fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tapio Reijonen" <tapio.reijonen@vaisala.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261212-max310x-teardown-fixes-v2-0-32c637efcc40@vaisala.com>
References: <20261212-max310x-teardown-fixes-v2-0-32c637efcc40@vaisala.com>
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
Date: Sat, 12 Dec 2026 06:12:41 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("serial: max310x: fix use-after-free on remove"): 1 potential
  issue (1 Medium)
- Patch 2 ("serial: max310x: unwind only the registered ports wh..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-max310x-te=
ardown-fixes-v2-0-32c637efcc40@vaisala.com
