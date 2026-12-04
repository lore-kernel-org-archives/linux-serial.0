Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352748;
	b=uPBD6o7bYqcd4irunwLJGcMyadpUBpcIpv4/K/mYFWXAJ8HWzyWhHrXQaCvQmR5h18Kc
	 peR1PUaLguyKVw/wuA/G+Ne6DqUiBAUYIKqHmS50O7apg34aJI7HK/Fb9qYO+DPG/RlWb
	 YSp11BToiYeCOeMFh6Vk95sywBYCMA9IaAWKASOHWotnHKgPVs4ctSJDgbck+NK1FOu1o
	 ztTp2R/NLyuB/+ob6dw6tA9yR/V68Z9HCnld5GFowoDGMr2LMLOjOPaPVY3Rq6vKHJqOv
	 gKnJTFySr3pqk0DjRJkd2kFhskodedWcWOMNd0FRKnrHuhUz6tVlGdyB+HZ2CQG5l+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352748;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=63Zcb4bf+XXi5ALVfsbc5okN9zYEv4FM3xLy9DroZaI=;
	b=KfJUjnPWQtfdWQNllErBIIhc2m03RBOOCRfYIQqdVS3vc1EGhZDCZrQ9LAucgaey4goW
	 R6PB+0zc2UYDSniPXYWlUt0/QwSbeHBEWqpHGWdqcoKfKzXLjDPn2+qZFQY1Acp1jjdk6
	 QVT5HQey3207n9D8LTt6wTErBOHJvEPsAdV8s0yRYA1oJAnJVbueAOtUADPSr2mvC/O7p
	 1k/Rz+u5LJlJqJ1Xg5e2CvXEOQGxd+TYWDPKMyuujKoSu2EwViGfhL4ANLc2JiRxnLStn
	 JzCFt8J+Rk7XZEvpWaKHfoyjZNu6BMwWjwgVUZrsf1VvCb9yRR4z6SlXUXnNjbNMVmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DERbzR4k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E780606A32C
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 02:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DERbzR4k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07C221F000CE;
	Fri,  4 Dec 2026 02:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352748;
	bh=63Zcb4bf+XXi5ALVfsbc5okN9zYEv4FM3xLy9DroZaI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DERbzR4kEZbRm3R9atXWpH7yrRidDNVKaF7JDcy6f7EIJlL7MmFdiFbje3/v12ZNd
	 F62ZgxYADka2YbcY/oD+OcNF+IRPM+e49tblhHGTZmMegb8Q26A+DF/cvnE3nVh3rw
	 tAZC3+pO1+PbFzeYuzrVynm0hk49pr29n1gxdVjuIpWpqDLoB6DDz/1ndZ1JCZHt/7
	 UtvFIVckCi3jRJHzuoGOscK2t69KwMjnc42PSBPMFobGN9TYRHS+z2ziVARvuYgvfK
	 D0t+qu/BSd++9ObyzW/l9zVvvRnbLfopRKNdxoMDZS5LxR34nuM83heOd8uzTVLgsV
	 sbgxPDEjRPxYg==
Message-ID: <sashiko-outbox-249010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: pch_uart: allow DMA channel lookup with modular
 PCH DMA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <179635165732.74470.15556338453226119146@163.com>
References: <179635165732.74470.15556338453226119146@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:52:27 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> When PCH DMA is built as a module, pch_uart_verify_port() returns
> -EOPNOTSUPP before attempting to acquire a DMA channel.
>=20
> Test IS_ENABLED instead. This lets the driver look for channels when the
> DMA provider is modular. DMA mode is still enabled only after channel
> acquisition and RX buffer allocation succeed.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 3c6a483275f4 ("Serial: EG20T: add PCH_UART driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179635165732.74470.=
15556338453226119146@163.com?part=3D1
