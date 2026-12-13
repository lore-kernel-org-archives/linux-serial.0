Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151008;
	b=ik6ycwKsF/8N0Xben1LnjqND9nBJrLwCFG6Nr6pKQVP+HUE7pO/1lId+IECDGB0S06gs
	 JEAygx+FQ7F2tvOxm8Ok3nM8HzQBRENwdxit/7O7wIFkKxieTxkdOz0oIG4Gst5JoQ6gR
	 mCI6NDp9J5VbToOz9Ga1q6hjSvJmCPxl7uqXuEI2oHXauUf9mKW1QRWeCthXmUxyQDCqc
	 vXOnXASyvkcJJ3oXLnSklF1AHI6R9pB1QKKaBOihIDewgoX8Ut1TLczhjPkXnq4qOfNPa
	 o5GYf1GsdpgAz6Tnif9irNGjhOnOcRn3L0Ggczp+aeTKaTN7MQQLYIHPsPFbfE5xqjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wtrf/vwhsxsJXZP1mSQPXilT4B1u3aItaMKdyKNplMU=;
	b=P3CFSJqKWAb7+qEJv9KjZJ6HBIhxB/tFLTY587QIBF4wRyjqbaOMV8MKKFCzL1FPiDl9
	 ixCIBxZQSL67gxXsr7xAUch/hVL7lsRGaiKcWJGgZBETtNBWlGp8qaKmYBSJy4rYoaDQB
	 qiQ+T2UeXa6P9872Pw3NspAIgeVzDzuOqDyyhmq9WPwN9Nray7sQa+/dk+NokyhHuLOTM
	 m+ee+SfvEWyumI46LHvIv2q5swZpb2Lik/EoRSr+HtnthY8b3YF3rlxr7MxTrK5+nR3VC
	 pioSxbPR8eb3NXFfhhvnq7U2zEtnkHtrxcYGrr/+8HtViRZvEd3pgyH2fg89Y2PaCBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PaCrAgvc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798BD606A32F
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 08:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PaCrAgvc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 423161F01562;
	Sun, 13 Dec 2026 08:36:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151008;
	bh=Wtrf/vwhsxsJXZP1mSQPXilT4B1u3aItaMKdyKNplMU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PaCrAgvcXwum5Ze774V0W+ead1RMqWwJkL6hxTCNVoFpMwRZjdO/K8VNb9KRTDvCu
	 svO4cGwfVBBGPEI3iKZJ3ACb0wFzBpNFfLHbK2OhJf1vzfB3LSAfC9DlYW2736HDyX
	 sew48cCWjZyE8bL64GnGS/VhHlXSB1T5ABUAadhz/u4WYp7yad75IKU6UIEB5ppc/j
	 6wiyfoQgN6i1vQaa6DYjqfapcG5fQfPuDj/OEFAaLWc4jQVJZ2ekERMvrDGRKClpN/
	 UQTrHY9FG6Hxwt4yJRibq/iOBqOVHCbVZ0adTZUQPeUoo8bAKc5b78R2U7CMYOYTcr
	 0P3VQ7V4UXmsQ==
Message-ID: <sashiko-outbox-266434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: serial: mediatek,uart: Add MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261213-aries-uart-v1-1-4e1f24dd7992@yahoo.com>
References: <20261213-aries-uart-v1-1-4e1f24dd7992@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:36:47 +0000

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> The MT6983 (Dimensity 9000) UARTs are compatible with the MT6577 ones.
>=20
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-uart=
-v1-1-4e1f24dd7992@yahoo.com?part=3D1
