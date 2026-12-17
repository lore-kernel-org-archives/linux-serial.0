Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472711;
	b=PgvJz5o6exxVYrB/fkkUdMxPYfKOVx60RmLEQfsipS1rar5u3GYAP1UAaVKKeJGzjQys
	 N6v7dVAYwJrGVbqOCzxTaFpX+M61MJT2gmmCnLy9o9PYglYsUR77lLXPRB+IUycHBpUeG
	 GEvlM4+kNZjfYIXJ7RqXIlGU1v5WWnTC8fGHmE3zR/HVb6cDcL56jiKzWSKY7N7OPrukT
	 7YUDw/63rHKpstEdkbBR5bUDRsanSaCHWL9SqzWCW92lp+o0Mmi4kUzQphM/5IQr7Lw9j
	 skqRB6L6jvxFfK4sYa6AG67f2HBnFS8PaJrtvkop7DEaXXnyF8PgRdMykmtS3RDetFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kBGkqhZmvXnhas1i/OP31P6uRsmGoNboiu4dZmtCPhI=;
	b=2N6B07heNwS2hzJxmNOGQDxQMdfbGIhnQ4Hvpdr2zTIbXpKqPibQl+JzWQ1U2u9NYvBQ
	 jswMopOIDbP9DlZMZX70yQajiP3U879AXzKEkjyMOvNTIOwR3HaCt6Z5k1QDGPcV1yW9v
	 ezuEqgwLruHoUVX7NvhDWwLYym47B+nBYR6f0PfZIkE1qTSZ12QhhJLO7kLS2uXqQg2UV
	 t0GENm6+ILSkujbgaRku5npvrmsNQLRFeQlSitA99xa88mhpqPkrbrL3ic+GNJbnxbJqA
	 1l7K3KfR1ktGKIWcb6ii1wF2V/xIVv3CHQTpq6o8BdGd8X5QX/ZGUnBEiYPYk/L+ibw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irij0X39;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FF4606A321
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 01:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irij0X39
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89BFD1F01564;
	Thu, 17 Dec 2026 01:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472711;
	bh=kBGkqhZmvXnhas1i/OP31P6uRsmGoNboiu4dZmtCPhI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=irij0X3948AoVOK8uoWgWVOXMwv/P/Igtys+dwg6UyNwv0+S6KPzW01Ya3zouwyh8
	 A9fCC9xdcuI6JP/wJJ7PD7abtlljoiDZvNx8fPz7SMXUce4J20X++4WJxMbAr0Da2g
	 GTfsGZtlgXExnE1DihOzcJXsaysLv2uIad75+usKKUEWEXTvVuvV3WTUKu6Ct0n+uK
	 8vChCTn6OZ8OtEbOzwPNVwDF5rHJ3s10kdBTXMXmdyzyrd8PsqxPmEyp+R437zwDd0
	 RkVXsRb2aSzVpVBXlEqiTxF4Cyg1pfAQHGGqv07j2fSfEzrps+FCgKxhcqxS5WbM/G
	 y3B+6b7PGT27g==
Message-ID: <sashiko-outbox-274339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/7] x86: Initial support for MaxLinear Lightning
 Mountain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Golle" <daniel@makrotopia.org>, linux-serial@vger.kernel.org
In-Reply-To: <cover.1797469863.git.daniel@makrotopia.org>
References: <cover.1797469863.git.daniel@makrotopia.org>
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
Date: Thu, 17 Dec 2026 01:58:31 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1-6: no issues found.
- Patch 7 ("x86/dts: Add MaxLinear MxL25641-HDK-6 board"): 1 potential
  issue (1 High)

A detailed review has been sent as a separate reply to patch 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797469863.gi=
t.daniel@makrotopia.org
