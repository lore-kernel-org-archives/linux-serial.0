Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350994;
	b=Hk/XVXHS4RLv9WGiWpSd+ZWbIVu0VGK+ZI0SR4+wgXn7YLsMbp7wFdP2bYzDqKxb72i5
	 QVl/+CsBZRR7C0gURzuivePENmtQJN5PBU13SnnxvCvHQjB6o5Ma/oOpKt2uYD63E0x4W
	 sfceGJNOm4hJR3fCdHxT9W7/M5rSlpJg27MSGOGliy5BYcZ1QfwM43Vu6mvVtBjgb+RMp
	 le2QZ55UVRlRW0VrXiawrypdxCi7XfbSK1Omkx8AD8LkvoxLae4DXO1eK1xo3PLhuecLg
	 mYQQtWxPdlDAYwUEfx/ye1h702KRQXpRJO22UZZn1Tok9Osz5c5m8PAXYur0/PwQhTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350994;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=C7ENA1mtEin+1Zn/5D4AZrzxoQQn+Xj1dSL1DmhAJc4=;
	b=3jTMAO9+7IIeNfOTDls9/5Pht2p08JniTPhbND1yWaTbrd5LHNJU6FnwiwOPv1+0ZgQg
	 5D7PPDpY7i5PGl8kuQMCPyb5PWP9SfdlgFkwxNFDn+7lPjeB6NGK6NrWspdXVJMm7PtaP
	 dKAvbyYOTD5N6dk2omA3Lj3LS6oiGs/NwnskWLzTH8ZIRzLX1y685oZacust8VuSB5sMd
	 vS1wcfM3cOBw1DekDpROUOhObPkJeTwk7jFwUbinuJ1LUPQAcMY5o8GWC0p93e5D8355f
	 Fru8KfW7y2HFmdtDkFYUtlByXSoXMd5ZXYPhYNQr8a4o2WFDvGYnK1NdGNWoA1VzyJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2PECI5D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FDB606A322
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 02:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2PECI5D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E466B1F000CE;
	Fri,  4 Dec 2026 02:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796350994;
	bh=C7ENA1mtEin+1Zn/5D4AZrzxoQQn+Xj1dSL1DmhAJc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R2PECI5DY3U1xtS+LYQeqP8pi8yn/ijDAz7gXKYLZoFWojYafo4+rjBPtnvGekvtj
	 06Gams3qK9gvQRPBUizvyKHDQcNYAD8XPO0uRTJ3Iqxqw8AO71+PCP0sOhp9oGqQuY
	 0vuNBsCSGqYGJzYiIFTIitWH4hvGoS9sLL0aEKtiOY1UOZZLSLhcH3f2YOSWF349AY
	 sEd2V4fotGc/nx4QlUrWqyrSViYITsHfahGUIs+qwyevOL9ROJppVhRqY0M2LZ2KWS
	 W5POWB2BABxZZ3QAqIkQdvqp0XdezR3hKr1kVJ03ChlZqDet8PK95cg5cZOYl2RWtc
	 wY6fAMcmh/QVw==
Message-ID: <sashiko-outbox-248967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hvc_vio: fix CONFIG_HVC_OLD_HVSI ifdef guards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <179635042485.74470.11009210054559560119@163.com>
References: <179635042485.74470.11009210054559560119@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:23:13 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> When the old HVSI driver is selected, HVC VIO should exclude the
> overlapping protocol match and stop after its early console setup. Both
> tests currently use HVC_OLD_HVSI without its CONFIG_ prefix.
>=20
> Use the configured symbol at both sites, without changing the other
> terminal protocols.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 4d2bb3f50036 ("powerpc/pseries: Re-implement HVSI as part of hvc_v=
io")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179635042485.74470.=
11009210054559560119@163.com?part=3D1
