Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663514;
	b=gPqSMfXTV03iiCcGJuMmVVb3r2VQPXdgn3n1xes18FWc4VN/NRBmFnXC0kggllbKPhRg
	 ABdpNohIz12WeTd/zlMK6cmfmc0zMWNhzWShjCPUBuefuyayx+H0LFE/8aRzO66jIlwPC
	 d/RGiiNZPE7Doyj2COjWxH6bzLjoq2ZrcudK2I66ZalXO5lrYASsKFr2+nbJHRr27x/Or
	 8qxAerx46PJi4yKKNYQ98T837bFwtVErhW6Xhbit4o393abb4BDIw+KHwuX/NTAIVSBhN
	 axMRxBQJG553N6J6g295ZVzeHcRoXLehnTUXf2WVmMCyx/0Os7ljm2sbt9n/DKET7NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663514;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ydsmTTFaBpQ80znekP8ahuznpVaUim78yB7h930bjAw=;
	b=jUapADfvJw8q3e2Y2h/1fWWVTCb8pr7tliSXp2wTSwk98KRnMnqqqh9fJxzGfk1NPPhv
	 3ZS7NmEoeUIdhOso96V4E5KkYoajgJVlSvHCbSopNgY+bB/+ihXlCzHrq1pu8hp5x/Pvx
	 XzIEQDT13fGn24N+T3baG+Ao7kfHu7afNNa9RAuX5NB4ofmtWBbZG4yIZEu6WEeItkypk
	 jZ3gBl/RrxXyENvmC2wtV8PlVVBXyhyYeajBtg4IZQIyxonGuSSZhQGrzUPfYgIORZUzB
	 id5zPXJPXXab1mC3kncgWdjIyD+ALoPu4iLFrnYCeWNmMGOcsLHCdzArRzgOMLPSkJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzZy0tQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D456E606A685;
	Wed, 30 Dec 2026 20:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzZy0tQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 027DF1F000DE;
	Wed, 30 Dec 2026 20:45:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663514;
	bh=ydsmTTFaBpQ80znekP8ahuznpVaUim78yB7h930bjAw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IzZy0tQFrCp6UyFZ7kOhcQp8IiDtOYwZGlkHgR6i/3VdszSq1DSe6QgVIWYgX2dv9
	 4wfwXye66xz/oU7+cYUmhjO1PPhCov4HLv9rU9URttyIGh7D0McgPO+MHGMFdVs0Df
	 ItC5Dhc0UHr4OUWKN2VvDORf/orH+Mh34h8RfBBy73AXomL2i67LcPU8ubPVJT+HX/
	 Mgk7cf9rGdV0Ea181wMD0+HC1ibu38YGTmXy48Z/YVI5FeaD0roskEXcu+2LTfETu4
	 F2hthzp7IOEFahPM6ofdlYeMVIBCe0apiIJDh41CQ6cHXcm2p53BczP9qgDkhrLXuw
	 p16eQE2c6Es9g==
From: Sasha Levin <sashal@kernel.org>
To: liu1298662399@gmail.com,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	jirislaby@kernel.org,
	gregkh@linuxfoundation.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH 6.12.y] serial: 8250_omap: set priv->line before enabling IRQ
Date: Wed, 30 Dec 2026 15:44:42 -0500
Message-ID: <2026-12-30-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <nh-49f80845-0499-4069-b168-ab3cb02a718d@google.com>
References: <nh-49f80845-0499-4069-b168-ab3cb02a718d@google.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 28, 2026 at 12:01:18PM -0500, Jiawen Liu wrote:
> Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for
> interrupt handlers")
[...]
> diff --git a/drivers/tty/serial/8250/8250_omap.c
> b/drivers/tty/serial/8250/8250_omap.c

Your mailer wrapped these two lines, so git am rejects the patch. The
subject also lacks a "the": upstream's is "serial: 8250_omap: set
priv->line before enabling the IRQ".

The change itself is right for 6.12. Could you resend it with git
send-email, unwrapped and with the upstream subject? Please send a 6.6.y
backport as well, 6.6 has the same bug.

-- 
Thanks,
Sasha
