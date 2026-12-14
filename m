Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238726;
	b=00fCB9EgsgHckoRPo5HAD3e7V1FtlMgb4wIJL2GazayS6O2CCSiOeoDBLbhe+Th9IZpm
	 YzFBHXhnp65ylg4w6pzhfVoW3aRPlff2+hRtRm3yfvwQdqJhJrywM0qdv2JdlfRLfDC4X
	 YFvKHWc9O7tuh93CfyW5LNc/HlXc982Jxyou1kj9AdBiwlf7xLbjwAjTDuI23hh6DGSso
	 zBov6+J1lGPU9XxHzcU+AySrRTIhUzoS+v2ny+j0khfk/LVvwp9JLHl5zQsrpisraYcLd
	 bkP8KfATXFL8v5ai2DUthnAuMrD2wrma46lgh1WUygXg+6PFSRc9BNc7F1iYbYfer4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238726;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F98izY28cle1hLo6tJMgCjdO5KLaYRFDDvzHWwVK3+o=;
	b=0oZFFSJvm3NU+D+WJTkD43G2W3gle+08k3VRc4QR8WqxiT3M19ZVaN7r/KM6708M4xGd
	 pReIVJ2hX19REJwNwZDc7SqF//Qij7UmxnfBMJC1eU6TR43igknFTHp75dpU3uhxLoxsP
	 QBzzmMiHm8HM5DiSiQN2kiR9UQVlxmapksTcDeyish2YUi0QXwQpUkkb/vhLTci5ZnX2Z
	 mJGiOq5jYjutYt94Qax14dyn/oW8zoEgXYdC4oPoKrJt3u+uQGsSyRfePsexdL2t85ate
	 NExO98dfXdAHqfVSUzfa6v5Fj/s2qxGeRF3niPFYdV42MbS9OCXbu4rINBjijJ88GhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVMxBeYj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE26606A31D
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 08:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVMxBeYj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 912981F00936;
	Mon, 14 Dec 2026 08:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238725;
	bh=F98izY28cle1hLo6tJMgCjdO5KLaYRFDDvzHWwVK3+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lVMxBeYj/eiFLCFX8R0SOrmc69xQQuWHSJvVmkN+K2akAOqFZ9e31H44RlbS1pp3H
	 lpFvJ2tex6tcTAiDdWRCP0Phk/7klvyoh985+fvAXP0BUr14VY4o77NSfYTOkFINbw
	 mM+0QUGCr0smjXO6j8bAYDBtCHMiyZPYsTjfeJV6De6ylIE3pDQzWJFXb6xt+yp4+R
	 4AlvXhk6zX7tgvD2pEoTUax6SMhts/R1RH/0t/btsGxbj3+cCP6I1a/m+T+rspf7Zv
	 xwMsxuHEQGfWRLnzyA6ha4EP9VzSVYLFDz+ZB1KuEnsC2r43RPw/Ni4OI/3ydY2u8h
	 qIEP2tuYTkElA==
Message-ID: <sashiko-outbox-268169@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 00/12] serial: 8250_dw: share RX trigger setup and
 describe Allwinner UARTs
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
Date: Mon, 14 Dec 2026 08:58:45 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1-5 and 7-12: no issues found.
- Patch 6 ("serial: 8250: expose RX trigger controls for custom..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-submit-h61=
6-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com
