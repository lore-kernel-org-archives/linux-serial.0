Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798766077;
	b=g6qGka0Rcwjjx6OFzoywP80GZjIG1ku62OOoAF2R4hptPCd1aKbt8Jv3fqMIYxu1FRpN
	 +xUi6OHyoceQ2KjEf8Ow/MWorTnOzA8wHF0AexsnYufYhfwoaaPUSRIJtpnnQ+H6KxRVp
	 N2pAMJF7HDdE37L7exg3nRUM8mbqYMRnrlDSy3sccP0MA08ut9ESuI/icamZbq0Y53x/5
	 o1T0zWH9SVutBkfX65CSUvMObvP7I2tdZMd1QRAZQo47nAUo/k8CUfVaG9uDEdFKwcsjl
	 lSjOh8S9X6FyCM+w4QFsMEIA/DnF3gVN6VJ339TX0cMtWYeiEMwpZjZhPntMgu0LeJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798766077;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fN5YihxZ5Z87absvWAfdePiBAKvgeMRPfZ2YEPD/PDg=;
	b=vAkose2UJ5U9eYN4yjq05uhOhBQ6JrvvfUEplgHYdfOV0EVF7UJITSc2Lx8GD6rC+s2L
	 RTmmkp+dYoSG1ppyQy6WYDPxH1n2KtyZ4SSnXYSdM+XsNdLZh4Q8ytS6FvVf3IPBJhg8w
	 g1rlv/59agBNkb9Cr6Iw1i27wc3K5GbScUNoMGAoD1zbmS0fe9vb9w4iEnsiaMgpbF3ao
	 vvzBlmdHPWegXN3BQQNAoe2y6oHrsTlUcXT3gQw58RetfpHv/zeC8f/tajoqd8dgsJ2jo
	 o90GGZzNvXp+1zCkztN2WmbTUrTF3ThdkEYgh6SEIKGb2wLUsLJ7qajb0yd1I0PcHWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RxuQoq5/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DC0606A31F
	for <linux-serial@vger.kernel.org>; Fri,  1 Jan 2027 01:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxuQoq5/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58F531F000C4;
	Fri,  1 Jan 2027 01:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798766076;
	bh=fN5YihxZ5Z87absvWAfdePiBAKvgeMRPfZ2YEPD/PDg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RxuQoq5/DH5ISXiyWqs+4oGgg7mBJRamwGVjY1wEk/M10FOXdsxirMS90NXvIPjyR
	 gHWrybZmVsyZIIg44t0Keg9xLis6p6fss7Os2uqiBBaxtB5RNOVMTdRrS8ZnK702+i
	 C6gLDjn9mIexXrVg2IgMMHVFsV7s4hEi+0cpR8dkVko3ZJaBTwuSvJutLlxKNT0CAF
	 pSdtQ36rkGrciuslIJp+dpOZ3Fy3JKmY0uR5m1YcO+wPez1LSphYAE3tuuplTF+bYp
	 QJ7DbOkhAZxR56FKYKS/Xp7PYcsPCmHK4lOKieUWLX/LmEyKQznU0Gwx6HhTF27OIz
	 y7By/Re7BCyfQ==
Message-ID: <sashiko-outbox-294420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] arm64: mediatek: Initial MT6877 and Volla Phone
 Quintus support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Inkinen" <erik.inkinen@erikinkinen.fi>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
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
Date: Fri, 01 Jan 2027 01:14:35 +0000

Sashiko has reviewed this 7-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-mt6877-ini=
tial-v1-0-f92ca163cf21@erikinkinen.fi
