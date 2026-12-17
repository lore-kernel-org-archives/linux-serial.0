Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501218;
	b=FZfP0y6v/pLCF0ywxhrfAp0SzyLdUbX3ZdMpGI94yq0RmIvpPdw+/pxWYFfQHwl0DJ0W
	 crZPWOExy9bdC8iQa6PV2yxDWpNFBQvqqdc869x7N2l5f3C+HtN1Kpabcm1huvijoCX6n
	 gFvBZ/QT7/CCQhNldOmOi6mnJ9Yd8zWCGff2gw4w/VxUuqEJbcSL47vsQhola3OHmdPHz
	 8jf0ql033bwRMgKeAbLMg9oyqC/UdO22cLCX4weYhgDg8sc461v2qUy7jUavAwppq97YA
	 lg8y86aOoV6UhU1y69+JaGYdQOFZ4J+bGBoBz7z6eMz3wSs1MNtoOFyFfSVmI+b9kHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IxLlS8ttTyGxD/tbDbm6JQLmDhD/VGgpLdrEAOsUavQ=;
	b=ZP/hRDOYg1jsehIc2Rh24bf77PYizcpka8OYRfALzQ1ne+Kj0L/u/+xVmL9cyBuxobKs
	 AWaPcSp419PRKRVPiuHkGatkgsA7p4I9WYvEi63mxoPynT8kb7ShraQL1T3DXdcZRrIcw
	 laqIsmT1c0TsRd/EVX1DBngI2uq5j3+C+1YRh8aczKP1ykJUrDxGU2CnUrkVNL39BCLQH
	 Yixy3+rsgqNGIDniqD4NlYYsrWtzIy8ThLFLb3Ke8TkH3H2LEr2cZidqntJ3u4olKFDCV
	 nhpEbqaUUJVvUTU0nye4v5W/2R6h7X+OMsW/IXDuJBRd4VuS/nusaPYzqgEOu5j5P4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzMHhKaO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A635E606A31D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzMHhKaO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AB1F1F00936;
	Thu, 17 Dec 2026 09:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501218;
	bh=IxLlS8ttTyGxD/tbDbm6JQLmDhD/VGgpLdrEAOsUavQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DzMHhKaODIramc4OUFJrOFQ/3mGG5blBwswDmRJMLrrJR/fMBKxvriH/uvMX2kycn
	 a/xNUfITQLRpDfeX31Iy+Cp157bjAm3k0iPyu6jacWjYDzF0WvnrXQzsUshoQSA1Ic
	 8Gxcf/NspIqtKBjkgugv1X/hmXKFt7Lri0xN+PKRZVSHL7zfDcEch9CW7fAG9/LVsU
	 +qYxDSSj1C52WEc7wgGwcWnBkAfFDgmCfjIs3uyaIwE+kpsRXeAN1VdwYPxfv8x8vW
	 4X98WVmVPgAzgQ/xG6lyEspbNOCtCiuZAw7dF1Bq7YCO8KHdU2ch6kbtErzHbYS/PD
	 SpEKI229+5UaQ==
Message-ID: <sashiko-outbox-274938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/5] serial: max310x: transmit path fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tapio Reijonen" <tapio.reijonen@vaisala.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
References: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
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
Date: Thu, 17 Dec 2026 09:53:37 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("serial: max310x: hold TX data until the software RTS..."): 2
  potential issues (2 Medium)
- Patch 5 ("serial: max310x: do not mark queued data as sending..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 3 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-max310x-tx=
-fixes-v4-0-5b2d46970586@vaisala.com
