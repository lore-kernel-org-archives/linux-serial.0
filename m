Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381097;
	b=og98vcYFDDSirUlXXO9hEiCBLE89GZH4MvtNOlweytpfjl/XfyiVg74MVIIBNWVtt5O0
	 aC0mWepvPxe0bOs/K6vqoSAsXx0UQ0ALigScETt7EnqAEe22DH0gQz8CrVe8a9HmXaNc/
	 GBY6d7SvU8iQMxv+r339lyMnTlQRGQ3L2jOmicMXE+/d84WDOYrr81+58oPh74j/BHC31
	 MtyYC8MhMn7UkO3hT1ODwFPu163fEUc/CT1OgspqJKvszW/IGOWx4WBmHtmlTNTNqlMeB
	 FE0TUhPehaQhKgmpDZuIpF3VThCIlrVugJM1zShLwC+q2AOdvZh9Ogr33dfXU274YtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=G+gcOvl565BBKIZ2ahfA2864+aar8/MrZfk/44cS5vM=;
	b=j7aTx75fOKCZNkj9tDhXTS4iDSJsaPGFK9BKK+jHnSaPab5TjWMyEEOTh8mzw/DymZH7
	 cKXJWXBpfknqwVtve78PSi4lr8/LT4pO9YKh5NGhZFeLe7KZGGTay39S/UaQ8W1BU/LVA
	 xrQWxptQPoO1y1RweZ60nIsduegJ4GmnfIN1+kDl9tlaaipr2nJs8oyAiLg45mneOXsX3
	 j+2BOgfbo0ap9dp6P+FOHzaS8lYdVz8fjLfjLkw+s7wRGaZ8DpHcxFUgu/rZTGTtLbbkM
	 V6I8JuNowtW0Q9OEDbxu4EgLUwdkOcsuZZXP9jfnGWQmNs7+/2xYX5RhlrkxOTViMxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/ENVK1U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A34606A330
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/ENVK1U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD0781F000CE;
	Fri,  4 Dec 2026 10:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796381097;
	bh=G+gcOvl565BBKIZ2ahfA2864+aar8/MrZfk/44cS5vM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m/ENVK1UluzqEWLugt66HRsmyegEh9o/tA1SADHHylIh7yeQPp1mPBanwqfxZGTm2
	 +nDQzrNoub3YjMQE1LU+Ikq09WX86aobUSbQ+fciID/CitLz2WX7yquiaPBrGG7oz5
	 rACtH8LXPbi5njgFbZ4PPKOJPUqVbYYJB1IkGQccjLW9hfqaL+f1M3XI1sDi4vK3+L
	 BTzUxtVhqmdPLYhQ4UeM/vflxIz0LGHzKqFsOaYpWwMnbPFdJZWHLZxebH4LCuqUvO
	 QUdUdqIQVfGC91Oe1BRbwv4f1aqMDLuaxX0RB/CU3OOGFMGw82zTLkMhxN+xyxaOvK
	 KxQXXJ977NRww==
Message-ID: <sashiko-outbox-249621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 0/8] serial: 8250: serialize DMA cancellation with
 buffer reuse
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
References: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 10:44:56 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 8-patch series:

- Patches 4 and 8: no issues found.
- Patch 1 ("serial: 8250_omap: separate locked TX DMA completion..."): 2
  potential issues (2 Low)
- Patch 2 ("serial: serialize asynchronous write wakeups with th..."): 3
  potential issues (1 High, 2 Medium)
- Patch 3 ("serial: 8250_omap: serialize RX DMA completion and f..."): 2
  potential issues (1 High, 1 Low)
- Patch 5 ("serial: core: allow drivers to reserve flushed trans..."): 2
  potential issues (2 Medium)
- Patch 6 ("serial: 8250: drain canceled TX DMA before reusing i..."): 1
  potential issue (1 Medium)
- Patch 7 ("serial: 8250: retire canceled RX DMA before reusing..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 1-3 and
5-7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-submit-ser=
ial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com
