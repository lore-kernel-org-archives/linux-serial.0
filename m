Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879402;
	b=2FA7I+ta4iKnzuMF3elfKLMYKZX+VOSzbQKeU16EpwF7jPawZ2OanQaZV+Hc08Lvoa27
	 1Vgy/tO5QG0IZR1KtN1NbTSdbPhqUVfbq9seH6JXJux6F54zbAgBxw3Mon+kJCwjEKnex
	 yuDU81rX+tP+IT1ALW6ry7XdQNwNXGXAFY0snZMpPvUtBHghQoyCMqZIhAcReBPl/emWl
	 7/eLAMNyKajwS13dGnrj2Y94d8nnLsA17QEZMI/eTszth9Xz4TOADzUPT7A13XNduD/FP
	 PDK+8EZ9tMeiiCFm++T6ftiOmPGl6CKxG8paWcpyRK4AiVZRioaQPKgO+ZfcNyrylQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879402;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O/ldLexnCPUUpdDBYKS6MQKT0NOnRGmFEWwM7zPnEeM=;
	b=iu62yJvqJEfLlj6AxRQq9Fu66XcEmWJ6Cm4cJmFg+0+8RffyBqLcNinxqRZODDN5PK5q
	 cEu8pk6C9BumEZj89W0hhW2JqEgFPU1ToZkIm4hUpaSk1W4qvuU1Exxj1E4HgGto4jtQ9
	 A6fxYqe0DZIZsW38uB4tIWsDCsqdOuvSFlzwFVkisk35L2Mj0qzv/K1WlxmCTdpOUa2P6
	 hZw6LrYTtXJbMRnjM/GpcRTjVNfyF9Nj/vErDFLKDKlFBXpLMrYNCyEaVifGU6vszx7tj
	 WZIHPFNt3NH/JlKcR6hz7wZcpdQnSpC6uhPDP0R0gzDZJh2B5TPeHDNTFFSPxq77A5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/zBQNdq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55402606A684
	for <linux-serial@vger.kernel.org>; Mon, 21 Dec 2026 18:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/zBQNdq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7C621F000DC;
	Mon, 21 Dec 2026 18:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879401;
	bh=O/ldLexnCPUUpdDBYKS6MQKT0NOnRGmFEWwM7zPnEeM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A/zBQNdqQe1z1VGFJsM5L27T+HXi2oACeeVMhpDZxA9F8BpO0tth4fSkeNxW0DmeK
	 0UxThJR2qqYttbz2YFzCuz2f9djqqBh9K91FR6UbT/sFfN/Hqq0PqoWE7UI/sCkycP
	 z564voSpK7myo8qYyQu9mTpIUZZBgTNkxLS6uIa/HmbO9BP5CVw8FBxsLWIuCZAOnc
	 35gpd4zfSfh/r5MyWEUQxL6ybre8gw8jCQhacXlVuaahvr6GJ7VMJrmKd8tUJnui2y
	 Y0u5UOR0oAP8Ll4gZ8trNFtUKloSFPVZE+d25iIu18j4KmnUjk9LxbtDUqQAuOvZAs
	 aQspXgCgQ63mg==
Message-ID: <sashiko-outbox-282623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] serial: qcom-geni: Avoid double-free of PM
 domain list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261221171316.1184659-623-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-623-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:56:41 +0000

> From: Aniket Randive <aniket.randive@oss.qualcomm.com>
>=20
> [ Upstream commit 4a86249c87ec07c0fa89671c39f7b3c1075394fc ]
>=20
> The SA8255P UART variants attach PM domains through
> devm_pm_domain_attach_list(), which registers a devres cleanup action
> to detach and free the PM domain list automatically on probe failure
> or device removal.
>=20
> Remove the manual dev_pm_domain_detach_list() calls from the probe
> error path and remove callback. These calls can operate on memory
> that has already been freed by the devres-managed cleanup, resulting
> in a potential double-free. Also remove the unused pm_domain.h header.
>=20
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Aniket Randive <aniket.randive@oss.qualcomm.com>
> Reviewed-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Link: https://patch.msgid.link/20260901-probe_cleanup_uart-v1-1-0bc2b00c9=
70e@oss.qualcomm.com
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-623-sashal@kernel.org?part=3D1
